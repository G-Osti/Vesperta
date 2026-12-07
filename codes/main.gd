extends Node

var COMMON_RESOLUTIONS := PackedVector2Array([
	Vector2(512, 288),
	Vector2(768, 1024),
	Vector2(1280, 720),
	Vector2(1280, 800),
	Vector2(1536, 864),
	Vector2(1920, 1080)
])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#get_tree().get_root().size_changed.connect(resize)
	#resize()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func resize() -> void:
	var vps = Vector2(480,270)#Vector2(512,288) #get_viewport().get_visible_rect().size
	var scs = Vector2(get_window().size)
	print(vps)
	print(scs)
	print("resizing: ", Vector2(floor(scs/vps)))
	%Arena.scale = Vector2(floor(scs/vps))
	%Arena.position = Vector2((scs-vps*%Arena.scale)/2)
	for child in %Interface.get_children():
		child.scale = Vector2(floor(scs/vps))

func _unhandled_key_input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_RIGHT):
		var scs = Vector2i(get_window().size)
		print(scs)
		if COMMON_RESOLUTIONS.find(scs)+1 <= COMMON_RESOLUTIONS.size():
			var res = (Vector2i(COMMON_RESOLUTIONS[COMMON_RESOLUTIONS.find(scs)+1]))
			get_tree().get_root().size = res
			#get_window().size = res
			#ProjectSettings.set_setting("size/viewport_width",res.x)
			#ProjectSettings.set_setting("size/viewport_height",res.y)
		else:
			var res = (Vector2i(COMMON_RESOLUTIONS[0]))
			ProjectSettings.set_setting("display/window/size/width",res.x)
			ProjectSettings.set_setting("display/window/size/height",res.y)
