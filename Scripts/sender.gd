extends Node
var udp = PacketPeerUDP.new()
var target_ip ="192.168.1.50"
var target_port = 4210
@onready var timer: Timer = $Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var error = udp.connect_to_host(target_ip, target_port)
	if error != OK:
		print("whoops! couldn't connect", error)
	else:
		print("Conectado a ", target_ip, ":", target_port)
		send_udp_inputs(str(Global.send))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func send_udp_inputs(mensaje: String) -> void:
	# Godot 4 exige convertir el String a PackedByteArray antes de enviarlo
	var packet_data = mensaje.to_utf8_buffer()
	
	# Enviamos el paquete
	var error = udp.put_packet(packet_data)
	if error != OK:
		print("error while sending udp packet")
	else:
		timer.start


func _on_timer_timeout() -> void:
	pass # Replace with function body.
