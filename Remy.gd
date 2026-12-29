extends Spatial

const PORT: int = 4242

var server: UDPServer

onready var left_foot = get_node("left foot")
onready var left_shoulder = get_node("left shoulder")
onready var left_elbow = get_node("left elbow")
onready var right_elbow = get_node("right elbow")
onready var left_wrist = get_node("left wrist")
onready var right_wrist = get_node("right wrist")
onready var right_shoulder = get_node("right shoulder")
onready var neck = get_node("neck")
onready var left_knee = get_node("left wrist")
onready var right_knee = get_node("right knee")
onready var right_foot = get_node("right foot")


onready var skel_left_foot = get_node("RootNode/Skeleton/left foot")
onready var skel_left_shoulder = get_node("RootNode/Skeleton/left shoulder")
onready var skel_left_elbow = get_node("RootNode/Skeleton/left elbow")
onready var skel_right_elbow = get_node("RootNode/Skeleton/right elbow")
onready var skel_left_wrist = get_node("RootNode/Skeleton/left wrist")
onready var skel_right_wrist = get_node("RootNode/Skeleton/right wrist")
onready var skel_right_shoulder = get_node("RootNode/Skeleton/right shoulder")
onready var skel_neck = get_node("RootNode/Skeleton/neck")
onready var skel_left_knee = get_node("RootNode/Skeleton/left wrist")
onready var skel_right_knee = get_node("RootNode/Skeleton/right knee")
onready var skel_right_foot = get_node("RootNode/Skeleton/right foot")



func _ready() -> void:
		
#	skel_left_foot.start()
#	skel_left_shoulder.start()
#	skel_left_elbow.start()
#	skel_right_elbow .start()
	skel_left_wrist.start()
	skel_right_wrist.start()
#	skel_right_shoulder.start()
#	skel_neck .start()
#	skel_left_knee .start()
#	skel_right_knee.start()
#	skel_right_foot.start()
		
	
	
	server = UDPServer.new()
	server.listen(PORT)
	



func _parse_dic_from_packet(data) -> Dictionary:

	var json_string = data.get_string_from_utf8()

	var json_result = JSON.parse(json_string)
	if json_result.error != OK:
		push_error("Failed to parse JSON: %s" % json_result.error_string)
		return {}

	var data_received = json_result.result
	if typeof(data_received) != TYPE_DICTIONARY:
		push_error("Parsed JSON is not a dictionary")
		return {}

	return data_received







func _physics_process(delta):
	server.poll()
	if server.is_connection_available():
		var peer = server.take_connection()
		var data = peer.get_packet()
		var dic = _parse_dic_from_packet(data)
		var mul = 4
		print(dic["l_wrist"])
		neck.translation = Vector3(dic['nose'][0],dic['nose'][1],dic['nose'][2])*mul
		left_shoulder.translation = Vector3(dic['l_shoulder'][0],dic['l_shoulder'][1],dic['l_shoulder'][2])*mul
		right_shoulder.translation = Vector3(dic['r_shoulder'][0],dic['r_shoulder'][1],dic['r_shoulder'][2])*mul
		left_elbow.translation = Vector3(dic['l_elbow'][0],dic['l_elbow'][1],dic['l_elbow'][2])*mul
		right_elbow.translation = Vector3(dic['r_elbow'][0],dic['r_elbow'][1],dic['r_elbow'][2])*mul
		left_wrist.translation = Vector3(dic['l_wrist'][0],-dic['l_wrist'][1],dic['l_wrist'][2])*mul
		right_wrist.translation = Vector3(dic['r_wrist'][0],dic['r_wrist'][1],dic['r_wrist'][2])*mul
		left_knee.translation = Vector3(dic['l_knee'][0],dic['l_knee'][1],dic['l_knee'][2])*mul
		right_knee.translation = Vector3(dic['r_knee'][0],dic['r_knee'][1],dic['r_knee'][2])*mul
		left_foot.translation = Vector3(dic['l_foot'][0],dic['l_foot'][1],dic['l_foot'][2])*mul
		right_foot.translation = Vector3(dic['r_foot'][0],dic['r_foot'][1],dic['r_foot'][2])*mul
		

















