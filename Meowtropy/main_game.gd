extends Node2D


# ============================================================
# 01. 隨機事件機率設定 ★ 測試時修改這裡
# ============================================================

@export_group("隨機事件機率設定")

# 疊完幾隻貓咪後解鎖事件
# 測試設定：0
# 正式設定：3
@export var min_cats_for_event: int = 3

# 隨機事件發生機率
# 1.0 = 100%
# 0.8 = 80%
# 0.5 = 50%
# 0.4 = 40%
# 0.0 = 0%
@export_range(0.0, 1.0, 0.01)
var event_chance: float = 0.4


# ============================================================
# 02. 貓咪與地圖場景
# ============================================================

@export_group("場景設定")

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


# ============================================================
# 03. 移動設定
# ============================================================

@export_group("移動設定")

# 瞄準移動速度
@export var move_speed: float = 600.0

# 左右移動限制
@export var min_x: float = 150.0
@export var max_x: float = 950.0

# 空中移動速度
@export var air_move_speed: float = 200.0

# UI 按鈕單次移動距離
@export var step_distance: float = 40.0


# ============================================================
# 04. 物理與難度設定
# ============================================================

@export_group("物理設定")

# 普通貓咪摩擦力
@export_range(0.0, 1.0, 0.01)
var normal_friction: float = 0.5

# 初始重力倍率
@export var initial_gravity: float = 1.0

# 每幾隻增加重力
@export_range(1, 100)
var gravity_interval: int = 3

# 每次增加的重力
@export var gravity_increase: float = 0.1

# 判定停穩時間
@export var settle_time: float = 0.8

# 判定停穩速度
@export var settle_speed: float = 5.0

# 判定停穩旋轉速度
@export var settle_rotation_speed: float = 0.1


# ============================================================
# 05. 特殊事件效果設定
# ============================================================

@export_group("特殊事件效果設定")

# 水貓咪摩擦力
@export_range(0.0, 1.0, 0.01)
var water_friction: float = 0.1

# 巨大化倍率
@export_range(1.0, 3.0, 0.1)
var giant_scale: float = 1.5

# 撐住貓咪摩擦力
@export_range(0.0, 1.0, 0.01)
var strong_friction: float = 1.0

# 颱風停止高度
@export var typhoon_stop_y: float = 950.0

# 颱風風力
@export var typhoon_strength: float = 950.0

# 最短變向時間
@export var typhoon_min_time: float = 0.15

# 最長變向時間
@export var typhoon_max_time: float = 0.35


# ============================================================
# 06. 特殊事件文字設定
# ============================================================

@export_group("特殊事件文字設定")

# 自訂字型，可拖入 TTF 或 OTF
@export var event_font: Font

# 特殊事件小標籤大小
@export_range(10, 150)
var event_header_size: int = 32

# 主標題大小
@export_range(10, 250)
var event_title_size: int = 85

# 副標題大小
@export_range(10, 150)
var event_subtitle_size: int = 38

# 文字描邊粗細
@export_range(0, 50)
var event_outline_size: int = 12

# 文字描邊顏色
@export var event_outline_color: Color = Color("#392637")

# 特殊事件小標籤顏色
@export var event_header_color: Color = Color("#FFE486")

# 副標題顏色
@export var event_subtitle_color: Color = Color("#FFFFFF")

# 文字垂直位置
# 0.25 = 畫面上方
# 0.50 = 畫面中央
# 0.75 = 畫面下方
@export_range(0.0, 1.0, 0.01)
var event_position_y: float = 0.38

# 文字行距
@export_range(0.0, 100.0, 1.0)
var event_spacing: float = 12.0


# ============================================================
# 07. 特殊事件動畫設定
# ============================================================

@export_group("特殊事件動畫設定")

# 彈出動畫時間
@export_range(0.01, 3.0, 0.01)
var event_pop_duration: float = 0.25

# 文字停留時間
@export_range(0.1, 10.0, 0.1)
var event_duration: float = 1.8

# 淡出時間
@export_range(0.01, 3.0, 0.01)
var event_fade_duration: float = 0.4

# 彈出放大倍率
@export_range(1.0, 2.0, 0.05)
var event_pop_scale: float = 1.15

# 消失時向上移動距離
@export var event_fade_distance: float = 40.0


# ============================================================
# 08. 特殊事件顏色
# ============================================================

@export_group("特殊事件顏色")

# 貓咪是水做的
@export var water_color: Color = Color("#62DFFF")

# 飼料加倍
@export var giant_color: Color = Color("#FFB347")

# 我要撐住
@export var strong_color: Color = Color("#8BE86B")

# 颱風來襲
@export var typhoon_color: Color = Color("#C69BFF")

# 貓咪大逃亡
@export var escape_color: Color = Color("#FF6B7A")


# ============================================================
# 09. 特殊事件文字內容
# ============================================================

@export_group("特殊事件文字內容")

# 所有事件共同小標題
@export var event_header_text: String = "✦ 特殊事件 ✦"

# 事件一
@export var water_title: String = "貓咪是水做的！"
@export var water_subtitle: String = "滑溜溜～小心滑走！"

# 事件二
@export var giant_title: String = "飼料加倍！"
@export var giant_subtitle: String = "誰又偷偷多餵了一碗？"

# 事件三
@export var strong_title: String = "這裡我罩的！"
@export var strong_subtitle: String = "肉球抓緊，誰也推不動！"

# 事件四
@export var typhoon_title: String = "喵級颱風來襲！"
@export var typhoon_subtitle: String = "抓緊你的貓，風向不對勁！"

# 事件五
@export var escape_title: String = "有貓落跑啦！"
@export var escape_subtitle: String = "剛剛那隻貓跑去哪了？！"


# ============================================================
# 10. 場景節點
# ============================================================

@onready var map_container: Node2D = $map

@onready var spawn_point: Marker2D = $spawncat

@onready var dead_zone: Area2D = $deadzone


# ============================================================
# 11. 遊戲狀態
# ============================================================

enum GameState {
	AIM,
	AIR,
	LAND,
	NEXT,
	OVER
}

var game_state: GameState = GameState.NEXT


# ============================================================
# 12. 特殊事件種類
# ============================================================

enum EventType {
	NONE,
	WATER_CAT,
	GIANT_CAT,
	STRONG_CAT,
	TYPHOON,
	ESCAPE_CAT
}

var current_event: EventType = EventType.NONE


# ============================================================
# 13. 遊戲資料
# ============================================================

# 目前操作的貓咪
var current_cat: RigidBody2D = null

# 已經放置完成的貓咪
var settled_cats: Array[RigidBody2D] = []

# 目前放置數量
var placed_cat_count: int = 0

# 本局最高放置數量
var highest_cat_count: int = 0

# 目前重力倍率
var current_g: float = 1.0

# 停穩計時器
var stable_timer: float = 0.0

# 是否解鎖特殊事件
var is_event_unlocked: bool = false

# 本回合是否已經抽選事件
var event_rolled: bool = false


# ============================================================
# 14. 颱風事件資料
# ============================================================

var is_typhoon_active: bool = false

var typhoon_timer: float = 0.0

var typhoon_wind_force: float = 0.0


# ============================================================
# 15. 特殊事件 UI 資料
# ============================================================

var event_canvas: CanvasLayer

var event_group: Control

var event_header_label: Label

var event_title_label: Label

var event_subtitle_label: Label

var event_tween: Tween


# ============================================================
# 16. 遊戲初始化
# ============================================================

func _ready() -> void:

	current_g = initial_gravity

	# 自動建立特殊事件 UI
	_setup_special_event_ui()

	# 連接死亡區域
	if not dead_zone.body_entered.is_connected(
		_on_dead_zone_body_entered
	):
		dead_zone.body_entered.connect(
			_on_dead_zone_body_entered
		)

	# 生成地圖
	spawn_random_map()

	# 生成第一隻貓咪
	spawn_next_cat()


# ============================================================
# 17. 鍵盤操作
# ============================================================

func _unhandled_input(event: InputEvent) -> void:

	if game_state == GameState.OVER:
		return

	if event.is_action_pressed("ui_accept"):
		drop_cat()

	elif event.is_action_pressed("ui_down"):
		drop_cat()


# ============================================================
# 18. 物理更新
# ============================================================

func _physics_process(delta: float) -> void:

	if game_state == GameState.OVER:
		return

	if game_state == GameState.NEXT:
		return

	if not is_instance_valid(current_cat):
		return

	match game_state:

		GameState.AIM:
			_update_aim(delta)

		GameState.AIR:
			_update_air(delta)

		GameState.LAND:
			_check_cat_stability(delta)


# ============================================================
# 19. 瞄準移動
# ============================================================

func _update_aim(delta: float) -> void:

	var direction := Input.get_axis(
		"ui_left",
		"ui_right"
	)

	current_cat.position.x = clampf(
		current_cat.position.x
		+ direction * move_speed * delta,
		min_x,
		max_x
	)


# ============================================================
# 20. 放下貓咪
# ============================================================

func drop_cat() -> void:

	if game_state != GameState.AIM:
		return

	if not is_instance_valid(current_cat):
		return

	game_state = GameState.AIR

	current_cat.freeze = false

	current_cat.sleeping = false

	stable_timer = 0.0


# ============================================================
# 21. 判定是否碰到貓咪或地板
# ============================================================

func _has_landed() -> bool:

	if not is_instance_valid(current_cat):
		return false

	var bodies := current_cat.get_colliding_bodies()

	for body in bodies:

		if not is_instance_valid(body):
			continue

		if body.is_queued_for_deletion():
			continue

		# 碰到其他貓咪
		if body.is_in_group("cats"):
			return true

		# 碰到底部場地
		if body.is_in_group("ground"):
			return true

	# 碰到左右側牆仍然可以操作
	return false


# ============================================================
# 22. 空中移動
# ============================================================

func _update_air(delta: float) -> void:

	# 碰到貓咪或地板才停止操作
	if _has_landed():

		_enter_landing_state()

		return

	var direction := Input.get_axis(
		"ui_left",
		"ui_right"
	)

	var velocity_x := current_cat.linear_velocity.x

	# 玩家空中控制
	if direction != 0.0:

		velocity_x = direction * air_move_speed

	# 颱風事件
	if is_typhoon_active:

		_update_typhoon(delta)

		if is_typhoon_active:

			velocity_x += typhoon_wind_force * delta

	# 左右移動限制
	var left_limit := (
		min_x - current_cat.position.x
	) / delta

	var right_limit := (
		max_x - current_cat.position.x
	) / delta

	current_cat.linear_velocity.x = clampf(
		velocity_x,
		left_limit,
		right_limit
	)


# ============================================================
# 23. 第一次落地
# ============================================================

func _enter_landing_state() -> void:

	if game_state != GameState.AIR:
		return

	# 永久停止該隻貓咪的操作
	game_state = GameState.LAND

	_stop_typhoon()

	stable_timer = 0.0


# ============================================================
# 24. 檢查貓咪是否停穩
# ============================================================

func _check_cat_stability(delta: float) -> void:

	if game_state != GameState.LAND:
		return

	# 必須接觸其他貓咪或場地
	if not _has_landed():

		stable_timer = 0.0

		return

	# Godot 已判定休眠
	if current_cat.sleeping:

		_finish_cat_placement()

		return

	# 移動速度
	var is_slow := (
		current_cat.linear_velocity.length()
		< settle_speed
	)

	# 旋轉速度
	var is_rotation_slow := (
		absf(current_cat.angular_velocity)
		< settle_rotation_speed
	)

	if is_slow and is_rotation_slow:

		stable_timer += delta

	else:

		stable_timer = 0.0

	if stable_timer >= settle_time:

		_finish_cat_placement()


# ============================================================
# 25. 完成貓咪放置
# ============================================================

func _finish_cat_placement() -> void:

	if game_state != GameState.LAND:
		return

	game_state = GameState.NEXT

	_stop_typhoon()

	stable_timer = 0.0

	if not settled_cats.has(current_cat):

		settled_cats.append(current_cat)

	# 等待物理更新完成
	advance_round.call_deferred()


# ============================================================
# 26. 下一回合
# ============================================================

func advance_round() -> void:

	if game_state != GameState.NEXT:
		return

	_sync_settled_cats()

	highest_cat_count = maxi(
		highest_cat_count,
		placed_cat_count
	)

	_update_gravity()

	if highest_cat_count >= min_cats_for_event:

		is_event_unlocked = true

	spawn_next_cat()


# ============================================================
# 27. 更新重力
# ============================================================

func _update_gravity() -> void:

	var gravity_level := floori(
		float(highest_cat_count)
		/ float(maxi(gravity_interval, 1))
	)

	current_g = (
		initial_gravity
		+ gravity_level * gravity_increase
	)


# ============================================================
# 28. 隨機生成地圖
# ============================================================

func spawn_random_map() -> void:

	if map_scenes.is_empty():

		push_error("尚未設定地圖場景！")

		return

	var random_map: PackedScene = map_scenes.pick_random()

	if random_map == null:

		push_error("地圖場景不存在！")

		return

	if not random_map.can_instantiate():

		push_error("地圖場景無法生成！")

		return

	var map_instance := random_map.instantiate()

	map_container.add_child(map_instance)


# ============================================================
# 29. 生成下一隻貓咪
# ============================================================

func spawn_next_cat() -> void:

	if game_state != GameState.NEXT:
		return

	if cat_scenes.is_empty():

		push_error("尚未設定貓咪場景！")

		return

	# 重置本回合資料
	_stop_typhoon()

	_hide_special_event()

	stable_timer = 0.0

	event_rolled = false

	current_event = EventType.NONE

	# 隨機選擇貓咪
	var random_cat_scene: PackedScene = cat_scenes.pick_random()

	if random_cat_scene == null:

		push_error("貓咪場景不存在！")

		return

	if not random_cat_scene.can_instantiate():

		push_error("貓咪場景無法生成！")

		return

	var new_cat := random_cat_scene.instantiate()

	if not new_cat is RigidBody2D:

		push_error("貓咪根節點必須是 RigidBody2D！")

		new_cat.free()

		return

	current_cat = new_cat

	# 加入貓咪群組
	current_cat.add_to_group("cats")

	# 設定出生位置
	current_cat.position = to_local(
		spawn_point.global_position
	)

	current_cat.position.x = clampf(
		current_cat.position.x,
		min_x,
		max_x
	)

	# 隨機旋轉
	var random_angles: Array[float] = [
		0.0,
		90.0,
		180.0,
		270.0
	]

	current_cat.rotation_degrees = random_angles.pick_random()

	# 設定物理屬性
	current_cat.freeze = true

	current_cat.freeze_mode = (
		RigidBody2D.FREEZE_MODE_KINEMATIC
	)

	current_cat.can_sleep = true

	current_cat.sleeping = false

	current_cat.gravity_scale = current_g

	current_cat.linear_velocity = Vector2.ZERO

	current_cat.angular_velocity = 0.0

	# 開啟碰撞偵測
	current_cat.contact_monitor = true

	current_cat.max_contacts_reported = 16

	# 加入遊戲場景
	add_child(current_cat)

	# 設定普通摩擦力
	_set_cat_friction(
		current_cat,
		normal_friction
	)

	# 進入瞄準狀態
	game_state = GameState.AIM

	# 判定隨機事件是否解鎖
	if highest_cat_count >= min_cats_for_event:

		is_event_unlocked = true

	# 每隻貓咪只進行一次事件抽選
	if is_event_unlocked:

		trigger_random_event(current_cat)


# ============================================================
# 30. 隨機事件抽選
# 每回合最多只會觸發一個事件
# ============================================================

func trigger_random_event(target_cat: RigidBody2D) -> void:

	if event_rolled:
		return

	if not is_event_unlocked:
		return

	if game_state != GameState.AIM:
		return

	if not is_instance_valid(target_cat):
		return

	if target_cat != current_cat:
		return

	# 鎖定本回合抽選
	event_rolled = true

	# 判定事件發生機率
	if event_chance <= 0.0:
		return

	if event_chance < 1.0 and randf() >= event_chance:
		return

	_sync_settled_cats()

	var event_pool: Array[int] = [
		EventType.WATER_CAT,
		EventType.GIANT_CAT,
		EventType.STRONG_CAT,
		EventType.TYPHOON
	]

	# 場上有已放置貓咪才能發生逃亡事件
	if not settled_cats.is_empty():

		event_pool.append(EventType.ESCAPE_CAT)

	# 只抽選一個事件
	current_event = event_pool.pick_random() as EventType

	match current_event:

		EventType.WATER_CAT:

			_event_water_cat(target_cat)

		EventType.GIANT_CAT:

			_event_giant_cat(target_cat)

		EventType.STRONG_CAT:

			_event_strong_cat(target_cat)

		EventType.TYPHOON:

			_event_typhoon()

		EventType.ESCAPE_CAT:

			_event_escape_cat()


# ============================================================
# 31. 事件一：貓咪是水做的
# ============================================================

func _event_water_cat(target_cat: RigidBody2D) -> void:

	_set_cat_friction(
		target_cat,
		water_friction
	)

	show_special_event(
		water_title,
		water_subtitle,
		water_color
	)


# ============================================================
# 32. 事件二：飼料加倍
# ============================================================

func _event_giant_cat(target_cat: RigidBody2D) -> void:

	for child in target_cat.get_children():

		if child is Node2D:

			child.scale *= giant_scale

			child.position *= giant_scale

	show_special_event(
		giant_title,
		giant_subtitle,
		giant_color
	)


# ============================================================
# 33. 事件三：我要撐住
# ============================================================

func _event_strong_cat(target_cat: RigidBody2D) -> void:

	_set_cat_friction(
		target_cat,
		strong_friction
	)

	show_special_event(
		strong_title,
		strong_subtitle,
		strong_color
	)


# ============================================================
# 34. 事件四：颱風來襲
# ============================================================

func _event_typhoon() -> void:

	is_typhoon_active = true

	typhoon_timer = 0.0

	typhoon_wind_force = 0.0

	show_special_event(
		typhoon_title,
		typhoon_subtitle,
		typhoon_color
	)


# ============================================================
# 35. 颱風物理更新
# ============================================================

func _update_typhoon(delta: float) -> void:

	if not is_typhoon_active:
		return

	if game_state != GameState.AIR:
		return

	# 超過高度停止颱風
	if current_cat.position.y >= typhoon_stop_y:

		_stop_typhoon()

		return

	# 碰到貓咪或底部場地停止颱風
	if _has_landed():

		_stop_typhoon()

		return

	typhoon_timer -= delta

	# 隨機改變風向
	if typhoon_timer <= 0.0:

		typhoon_timer = randf_range(
			typhoon_min_time,
			typhoon_max_time
		)

		typhoon_wind_force = randf_range(
			-typhoon_strength,
			typhoon_strength
		)

	# 左側邊界向右吹
	if current_cat.position.x <= min_x:

		typhoon_wind_force = absf(
			typhoon_wind_force
		)

	# 右側邊界向左吹
	elif current_cat.position.x >= max_x:

		typhoon_wind_force = -absf(
			typhoon_wind_force
		)


# ============================================================
# 36. 停止颱風
# ============================================================

func _stop_typhoon() -> void:

	is_typhoon_active = false

	typhoon_timer = 0.0

	typhoon_wind_force = 0.0


# ============================================================
# 37. 事件五：貓咪大逃亡
# ============================================================

func _event_escape_cat() -> void:

	_sync_settled_cats()

	if settled_cats.is_empty():
		return

	var escaped_cat: RigidBody2D = settled_cats.pick_random()

	settled_cats.erase(escaped_cat)

	if is_instance_valid(escaped_cat):

		escaped_cat.queue_free()

	# 喚醒其他貓咪
	for cat in settled_cats:

		if is_instance_valid(cat):

			cat.sleeping = false

	placed_cat_count = settled_cats.size()

	show_special_event(
		escape_title,
		escape_subtitle,
		escape_color
	)


# ============================================================
# 38. 設定貓咪摩擦力
# ============================================================

func _set_cat_friction(
	target_cat: RigidBody2D,
	friction_value: float
) -> void:

	if not is_instance_valid(target_cat):
		return

	var material: PhysicsMaterial

	if target_cat.physics_material_override != null:

		material = (
			target_cat.physics_material_override.duplicate()
			as PhysicsMaterial
		)

	else:

		material = PhysicsMaterial.new()

	material.friction = friction_value

	target_cat.physics_material_override = material


# ============================================================
# 39. 清理失效的貓咪資料
# ============================================================

func _sync_settled_cats() -> void:

	var valid_cats: Array[RigidBody2D] = []

	for cat in settled_cats:

		if not is_instance_valid(cat):
			continue

		if cat.is_queued_for_deletion():
			continue

		valid_cats.append(cat)

	settled_cats = valid_cats

	placed_cat_count = settled_cats.size()


# ============================================================
# 40. 死亡區域判定
# ============================================================

func _on_dead_zone_body_entered(body: Node2D) -> void:

	if game_state == GameState.OVER:
		return

	if not body.is_in_group("cats"):
		return

	if body.is_queued_for_deletion():
		return

	_game_over()


# ============================================================
# 41. 遊戲結束
# 不顯示任何結算文字
# ============================================================

func _game_over() -> void:

	if game_state == GameState.OVER:
		return

	game_state = GameState.OVER

	_stop_typhoon()

	_hide_special_event()

	# 直接暫停遊戲
	get_tree().paused = true


# ============================================================
# 42. UI 左右移動控制
# ============================================================

func _move_cat_step(direction: float) -> void:

	if not is_instance_valid(current_cat):
		return

	match game_state:

		GameState.AIM:

			current_cat.position.x = clampf(
				current_cat.position.x
				+ direction * step_distance,
				min_x,
				max_x
			)

		GameState.AIR:

			# 側牆仍然可以操作
			if _has_landed():

				_enter_landing_state()

				return

			if current_cat.position.x <= min_x and direction < 0:
				return

			if current_cat.position.x >= max_x and direction > 0:
				return

			current_cat.linear_velocity.x = (
				direction * air_move_speed
			)


# ============================================================
# 43. 原本 UI 按鈕連接區
# ============================================================

func _on_left_pressed() -> void:

	_move_cat_step(-1.0)


func _on_right_pressed() -> void:

	_move_cat_step(1.0)


func _on_down_pressed() -> void:

	drop_cat()
	
func _on_reset_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


# ============================================================
# 44. 自動建立特殊事件 UI
# ============================================================

func _setup_special_event_ui() -> void:

	# 建立事件圖層
	event_canvas = CanvasLayer.new()

	event_canvas.name = "SpecialEventCanvas"

	event_canvas.layer = 20

	add_child(event_canvas)

	# 建立事件容器
	event_group = Control.new()

	event_group.name = "SpecialEventGroup"

	event_canvas.add_child(event_group)

	event_group.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# 建立特殊事件小標籤
	event_header_label = Label.new()

	event_header_label.name = "EventHeader"

	event_group.add_child(event_header_label)

	_setup_special_label(
		event_header_label,
		event_header_size,
		event_header_color
	)

	# 建立主標題
	event_title_label = Label.new()

	event_title_label.name = "EventTitle"

	event_group.add_child(event_title_label)

	_setup_special_label(
		event_title_label,
		event_title_size,
		Color.WHITE
	)

	# 建立副標題
	event_subtitle_label = Label.new()

	event_subtitle_label.name = "EventSubtitle"

	event_group.add_child(event_subtitle_label)

	_setup_special_label(
		event_subtitle_label,
		event_subtitle_size,
		event_subtitle_color
	)

	# 初始隱藏
	event_group.hide()


# ============================================================
# 45. 特殊事件文字樣式
# ============================================================

func _setup_special_label(
	target_label: Label,
	font_size: int,
	font_color: Color
) -> void:

	# 水平置中
	target_label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_CENTER
	)

	# 垂直置中
	target_label.vertical_alignment = (
		VERTICAL_ALIGNMENT_CENTER
	)

	# 不阻擋玩家操作
	target_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# 自訂字型
	if event_font != null:

		target_label.add_theme_font_override(
			"font",
			event_font
		)

	# 設定文字大小
	target_label.add_theme_font_size_override(
		"font_size",
		font_size
	)

	# 設定文字顏色
	target_label.add_theme_color_override(
		"font_color",
		font_color
	)

	# 設定描邊顏色
	target_label.add_theme_color_override(
		"font_outline_color",
		event_outline_color
	)

	# 設定描邊粗細
	target_label.add_theme_constant_override(
		"outline_size",
		event_outline_size
	)

	# 陰影顏色
	target_label.add_theme_color_override(
		"font_shadow_color",
		Color(0.0, 0.0, 0.0, 0.45)
	)

	# 陰影水平位置
	target_label.add_theme_constant_override(
		"shadow_offset_x",
		4
	)

	# 陰影垂直位置
	target_label.add_theme_constant_override(
		"shadow_offset_y",
		6
	)


# ============================================================
# 46. 顯示特殊事件文字與動畫
# ============================================================

func show_special_event(
	title: String,
	subtitle: String,
	title_color: Color
) -> void:

	if game_state == GameState.OVER:
		return

	if not is_instance_valid(event_group):
		return

	# 清除上一個動畫
	_hide_special_event()

	# 設定事件文字
	event_header_label.text = event_header_text

	event_title_label.text = title

	event_subtitle_label.text = subtitle

	# 設定標題顏色
	event_title_label.add_theme_color_override(
		"font_color",
		title_color
	)

	# 取得畫面大小
	var screen_size := get_viewport_rect().size

	# 取得各文字需要的尺寸
	var header_size := (
		event_header_label.get_combined_minimum_size()
	)

	var title_size := (
		event_title_label.get_combined_minimum_size()
	)

	var subtitle_size := (
		event_subtitle_label.get_combined_minimum_size()
	)

	# 計算整組文字寬度
	var group_width := maxf(
		header_size.x,
		maxf(title_size.x, subtitle_size.x)
	)

	# 計算整組文字高度
	var group_height := (
		header_size.y
		+ title_size.y
		+ subtitle_size.y
		+ event_spacing * 2.0
	)

	event_group.size = Vector2(
		group_width,
		group_height
	)

	# --------------------------------------------------------
	# 排列小標籤
	# --------------------------------------------------------

	event_header_label.position = Vector2.ZERO

	event_header_label.size = Vector2(
		group_width,
		header_size.y
	)

	# --------------------------------------------------------
	# 排列大標題
	# --------------------------------------------------------

	event_title_label.position = Vector2(
		0.0,
		header_size.y + event_spacing
	)

	event_title_label.size = Vector2(
		group_width,
		title_size.y
	)

	# --------------------------------------------------------
	# 排列副標題
	# --------------------------------------------------------

	event_subtitle_label.position = Vector2(
		0.0,
		header_size.y
		+ title_size.y
		+ event_spacing * 2.0
	)

	event_subtitle_label.size = Vector2(
		group_width,
		subtitle_size.y
	)

	# --------------------------------------------------------
	# 設定文字中心與畫面位置
	# --------------------------------------------------------

	event_group.pivot_offset = event_group.size * 0.5

	event_group.position = Vector2(
		screen_size.x * 0.5,
		screen_size.y * event_position_y
	) - event_group.pivot_offset

	# 自動適應螢幕尺寸
	var fit_scale := minf(
		1.0,
		screen_size.x * 0.90
		/ maxf(group_width * event_pop_scale, 1.0)
	)

	# 動畫初始大小
	event_group.scale = Vector2.ONE * 0.2 * fit_scale

	event_group.modulate.a = 0.0

	event_group.show()

	# --------------------------------------------------------
	# 建立動畫
	# --------------------------------------------------------

	event_tween = create_tween()

	# 第一階段：彈出放大
	event_tween.tween_property(
		event_group,
		"scale",
		Vector2.ONE * event_pop_scale * fit_scale,
		event_pop_duration
	).set_trans(
		Tween.TRANS_BACK
	).set_ease(
		Tween.EASE_OUT
	)

	# 同時淡入
	event_tween.parallel().tween_property(
		event_group,
		"modulate:a",
		1.0,
		0.15
	)

	# 第二階段：回到正常大小
	event_tween.tween_property(
		event_group,
		"scale",
		Vector2.ONE * fit_scale,
		0.15
	).set_trans(
		Tween.TRANS_QUAD
	).set_ease(
		Tween.EASE_OUT
	)

	# 第三階段：停留
	event_tween.tween_interval(
		event_duration
	)

	# 第四階段：逐漸透明
	event_tween.tween_property(
		event_group,
		"modulate:a",
		0.0,
		event_fade_duration
	)

	# 同時向上飄動
	event_tween.parallel().tween_property(
		event_group,
		"position:y",
		event_group.position.y - event_fade_distance,
		event_fade_duration
	)

	# 動畫完成後隱藏
	event_tween.tween_callback(
		event_group.hide
	)


# ============================================================
# 47. 強制關閉特殊事件文字
# ============================================================

func _hide_special_event() -> void:

	if event_tween != null and event_tween.is_valid():

		event_tween.kill()

	if is_instance_valid(event_group):

		event_group.hide()
