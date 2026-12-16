extends Node2D

@export var cat_scenes: Array[PackedScene] = [
	preload("res://c.bin.tscn"),
	preload("res://c.calico.tscn"),
	preload("res://c.hanji.tscn"),
	preload("res://c.siamese.tscn")
]
	
@export var map_scenes: Array[PackedScene] = [
	preload("res://m.catclimbing.tscn"),
	preload("res://m.friger.tscn"),
	preload("res://m.table.tscn")
]

# 可直接在右側屬性檢查器（Inspector）微調的移動速度與左右邊界
@export var move_speed: float = 600.0
@export var min_x: float = 150.0
@export var max_x: float = 950.0
@export var air_move_speed: float = 200.0
@export var step_distance: float = 40.0 # UI 按一下左右移動的距離

# 隨機事件參數（可直接在右側 Inspector 調整）
@export var min_cats_for_event: int = 3               # 疊完第 3 隻之後開始觸發
@export_range(0.0, 1.0) var event_chance: float = 0.4 # 觸發機率（0.4 = 40%）
@export var typhoon_stop_y: float = 950.0             # 颱風停止吹拂的 Y 軸高度（超過此高度就停風）
@export var event_label: Label = null                 # 可拖入自訂 Label，留空則自動生成

@onready var MapContainer: Node2D = $map
@onready var CatContainer: Marker2D = $spawncat
@onready var dead_zone: Area2D = $deadzone

var CurrentCat: RigidBody2D = null
var is_cat_falling: bool = false
var is_advancing: bool = false
var is_game_over: bool = false

var placed_cat_count: int = 0
var current_g: float = 1.0
var is_event_unlocked: bool = false

# 記錄場上所有已經停穩的貓咪（供「貓咪大逃亡」抽籤與重算使用）
var settled_cats: Array[RigidBody2D] = []

# 事件狀態變數
var is_typhoon_active: bool = false
var typhoon_timer: float = 0.0
var typhoon_wind_force: float = 0.0
var notice_ticket: int = 0

func _ready() -> void:
	_setup_event_label()
	spawn_rando_map()
	if dead_zone:
		dead_zone.body_entered.connect(_on_dead_zone_body_entered)
	spawn_next_cat()

func _process(delta: float) -> void:
	if is_game_over or CurrentCat == null:
		return
		
	# 1. 空中瞄準期間（凍結狀態）：直接移動 X 座標並限制在邊界內
	if not is_cat_falling:
		var direction := Input.get_axis("ui_left", "ui_right")
		CurrentCat.position.x += direction * move_speed * delta
		CurrentCat.position.x = clamp(CurrentCat.position.x, min_x, max_x)

func _physics_process(delta: float) -> void:
	if is_game_over or CurrentCat == null or not is_cat_falling:
		return
		
	# 2. 下降過程中（物理接管狀態）
	var direction := Input.get_axis("ui_left", "ui_right")
	if (CurrentCat.position.x <= min_x and direction < 0) or (CurrentCat.position.x >= max_x and direction > 0):
		direction = 0.0
		
	if direction != 0.0:
		CurrentCat.linear_velocity.x = direction * air_move_speed
		
	if is_typhoon_active:
		# 超過中間段高度（往下掉進下半部）或已經碰到貓塔時，立刻停風讓貓咪能安穩停下
		if CurrentCat.position.y >= typhoon_stop_y or CurrentCat.get_contact_count() > 0:
			is_typhoon_active = false
			typhoon_wind_force = 0.0
			return
			
		# 颱風來襲：每隔一小段時間隨機切換左右風向與吹拂力道
		typhoon_timer -= delta
		if typhoon_timer <= 0.0:
			typhoon_timer = randf_range(0.15, 0.35)
			typhoon_wind_force = randf_range(-950.0, 950.0)
			
		# 避免被風吹出左右邊界
		if CurrentCat.position.x <= min_x and typhoon_wind_force < 0.0:
			typhoon_wind_force = abs(typhoon_wind_force)
		elif CurrentCat.position.x >= max_x and typhoon_wind_force > 0.0:
			typhoon_wind_force = -abs(typhoon_wind_force)
			
		CurrentCat.apply_central_force(Vector2(typhoon_wind_force * CurrentCat.mass, 0.0))

func _input(event: InputEvent) -> void:
	if is_game_over:
		return
		
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_down"):
		drop_cat()

func spawn_rando_map() -> void:
	if map_scenes.is_empty():
		return
	var random_map_scene = map_scenes.pick_random()
	var map_instance = random_map_scene.instantiate()
	MapContainer.add_child(map_instance)

func spawn_next_cat() -> void:
	if cat_scenes.is_empty() or is_game_over:
		return
		
	# 每隻新貓生成前，先重置單回合事件狀態
	is_typhoon_active = false
	typhoon_wind_force = 0.0
		
	var random_cat_scenes = cat_scenes.pick_random()
	var CreateCat = random_cat_scenes.instantiate() as RigidBody2D
	
	CurrentCat = CreateCat
	
	CreateCat.global_position = Vector2(500, 300)
	var random_angles: Array[float] = [0.0, 90.0, 180.0, 270.0]
	CreateCat.rotation_degrees = random_angles.pick_random()
	
	CreateCat.freeze = true
	CreateCat.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	CreateCat.sleeping = false
	CreateCat.gravity_scale = current_g
	
	# 開啟碰撞接觸偵測，讓颱風事件能感應貓咪是否已經碰到下方塔身
	CreateCat.contact_monitor = true
	CreateCat.max_contacts_reported = 1
	
	add_child(CreateCat)
	
	is_cat_falling = false
	is_advancing = false
	CreateCat.sleeping_state_changed.connect(_on_cat_sleeping_changed.bind(CreateCat))
	
	# 達標第 3 隻之後，每次產貓都有 40% 機率觸發隨機事件
	if placed_cat_count >= min_cats_for_event:
		is_event_unlocked = true
		
	if is_event_unlocked and randf() < event_chance:
		trigger_random_event(CreateCat)

# ==========================================
# 👇 獨立的隨機事件 FUNC（之後要改數值或加新事件都改這裡）
# ==========================================

func trigger_random_event(target_cat: RigidBody2D) -> void:
	var event_id: int = [1, 2, 3, 4, 5].pick_random()
	#var event_id: int = 2
	
	match event_id:
		1:
			# 1. 貓咪是水做的：摩擦力變 0.2
			var mat := PhysicsMaterial.new()
			mat.friction = 0.2
			target_cat.physics_material_override = mat
			show_event_notice("【事件】貓咪是水做的！(摩擦力變 0.2)")
		2:
			# 2. 飼料加倍！：變巨大，變大 0.5 倍（原本 1.0 + 0.5 = 1.5 倍）
			for child in target_cat.get_children():
				if child is Node2D:
					child.scale *= 1.5
					child.position *= 1.5
			show_event_notice("【事件】飼料加倍！(貓咪變大 0.5 倍)")
		3:
			# 3. 我要撐住：貓咪摩擦力變 0.8
			var mat := PhysicsMaterial.new()
			mat.friction = 0.8
			target_cat.physics_material_override = mat
			show_event_notice("【事件】我要撐住！(摩擦力變 0.8)")
		4:
			# 4. 颱風來襲：下降過程隨機左右不定向偏移，過中間線後停止
			is_typhoon_active = true
			typhoon_timer = 0.0
			show_event_notice("【事件】颱風來襲！(上半段會亂吹偏移)")
		5:
			# 5. 貓咪大逃亡：隨機讓一隻已停止的貓消失，並重算疊好數量
			_sync_settled_cats()
			if settled_cats.size() > 0:
				var escaped_cat: RigidBody2D = settled_cats.pick_random()
				settled_cats.erase(escaped_cat)
				escaped_cat.queue_free()
				
				for cat in settled_cats:
					if is_instance_valid(cat):
						cat.sleeping = false
						
				placed_cat_count = settled_cats.size()
				print("貓咪逃跑了！重新計算目前疊好數量：", placed_cat_count)
				show_event_notice("【事件】貓咪大逃亡！(一隻疊好的貓不見了，剩 %d 隻)" % placed_cat_count)

# ==========================================

func _on_cat_sleeping_changed(CreateCat: RigidBody2D) -> void:
	if is_game_over:
		return
	if CreateCat != CurrentCat:
		return
	if not is_cat_falling:
		return
	if not CreateCat.sleeping:
		return
	if is_advancing:
		return
		
	is_advancing = true
	is_cat_falling = false
	is_typhoon_active = false
	
	if not settled_cats.has(CreateCat):
		settled_cats.append(CreateCat)
	
	advance_round()

func advance_round() -> void:
	_sync_settled_cats()
	placed_cat_count = settled_cats.size()
	print("第 ", placed_cat_count, " 隻貓咪已放穩！")
	
	if placed_cat_count % 3 == 0:
		current_g += 0.1
		
	spawn_next_cat()

func _sync_settled_cats() -> void:
	var valid_list: Array[RigidBody2D] = []
	for cat in settled_cats:
		if is_instance_valid(cat):
			valid_list.append(cat)
	settled_cats = valid_list

func drop_cat() -> void:
	if CurrentCat == null or is_cat_falling:
		return
		
	is_cat_falling = true
	CurrentCat.freeze = false

func _on_dead_zone_body_entered(body: Node2D) -> void:
	if is_game_over:
		return
		
	if body is RigidBody2D:
		is_game_over = true
		print("遊戲結束！有貓咪掉出邊界了！總共成功堆疊：", placed_cat_count, " 隻")
		get_tree().paused = true

# 自動建立畫面上方的事件大字提示（若你已在 Inspector 指定 event_label 則直接用你的）
func _setup_event_label() -> void:
	if event_label == null:
		var ui_layer := CanvasLayer.new()
		ui_layer.layer = 10
		add_child(ui_layer)
		
		event_label = Label.new()
		event_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		event_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
		event_label.offset_top = 80.0
		event_label.add_theme_font_size_override("font_size", 36)
		event_label.add_theme_color_override("font_color", Color(1.0, 0.9, 0.2))
		event_label.add_theme_color_override("font_outline_color", Color.BLACK)
		event_label.add_theme_constant_override("outline_size", 8)
		ui_layer.add_child(event_label)
		
	event_label.visible = false

func show_event_notice(msg: String) -> void:
	print(msg)
	if event_label == null:
		return
		
	notice_ticket += 1
	var current_ticket := notice_ticket
	
	event_label.text = msg
	event_label.visible = true
	
	# 顯示 2.5 秒後自動隱藏
	await get_tree().create_timer(2.5).timeout
	if current_ticket == notice_ticket and is_instance_valid(event_label):
		event_label.visible = false

# 統一處理 UI 點擊左右移動的內部函式
func _move_cat_step(dir: float) -> void:
	if is_game_over or CurrentCat == null:
		return
		
	if not is_cat_falling:
		CurrentCat.position.x = clamp(CurrentCat.position.x + dir * step_distance, min_x, max_x)
	else:
		if (CurrentCat.position.x <= min_x and dir < 0) or (CurrentCat.position.x >= max_x and dir > 0):
			return
		CurrentCat.linear_velocity.x = dir * air_move_speed

# ==========================================
# 👇 UI 按鈕連接區
# ==========================================

func _on_left_pressed() -> void:
	_move_cat_step(-1.0)

func _on_right_pressed() -> void:
	_move_cat_step(1.0)

func _on_down_pressed() -> void:
	drop_cat()
