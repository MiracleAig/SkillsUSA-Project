extends Node

func _ready() -> void:
	disable_mic_monitoring()
	
func disable_mic_monitoring():
	var bus_index = AudioServer.get_bus_index("MicRecord")
	
	for i in AudioServer.get_bus_effect_count(bus_index):
		var effect = AudioServer.get_bus_effect(bus_index, i)
		
		if effect is AudioEffectCapture:
			AudioServer.set_bus_effect_enabled(bus_index, i, false)
			print("Mic Monitoring is disabled")
