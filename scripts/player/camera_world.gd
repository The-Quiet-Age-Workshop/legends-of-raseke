extends Camera2D
var zoomTarget: Vector2
var dragMouseStart = Vector2.ZERO
var dragCameraStart = Vector2.ZERO
var isDragging : bool = false

func _ready() -> void:
	zoomTarget = zoom

func _process(delta):
	Zoom(delta)
	Pan(delta)
	Mouse_Drag()

func Zoom(delta):
	if Input.is_action_just_pressed("Camera_Scroll_In"):
		zoomTarget *= 1.1
	if Input.is_action_just_pressed("Camera_Scroll_Out"):
		zoomTarget *= 0.9
	zoom = zoom.slerp(zoomTarget, 10 * delta)
	pass

func Pan(delta):
	var moveAmount = Vector2.ZERO
	if Input.is_action_pressed("Camera_Move_Right"):
		position.x += 1
	if Input.is_action_pressed("Camera_Move_Left"):
		position.x -= 1
	if Input.is_action_pressed("Camera_Move_Down"):
		position.y += 1
	if Input.is_action_pressed("Camera_Move_Up"):
		position.y -= 1
	moveAmount = moveAmount.normalized()
	position += moveAmount * delta * 1000 * (1/zoom.x)

func Mouse_Drag():
	if !isDragging and Input.is_action_just_pressed("Camera_Drag"):
		dragMouseStart = get_viewport().get_mouse_position()
		dragCameraStart = position
		isDragging = true
	if isDragging and Input.is_action_just_released("Camera_Drag"):
		isDragging = false
	if isDragging:
		var moveVector = get_viewport().get_mouse_position() - dragMouseStart
		position = dragCameraStart - moveVector * 1/zoom.x
