class_name Taskbar extends PanelContainer

@onready var task_list: Container = $HBoxContainer/TaskList

# Dicionário para ligar janelas aos botões
var task_buttons: Dictionary = {}

func _ready() -> void:
	# Limpa qualquer botão de exemplo deixado na cena
	for child in task_list.get_children():
		child.queue_free()

# Chamada quando uma janela nasce
func add_task_button(window: WindowBase) -> void:
	var btn = Button.new()
	
	# Configura o visual do botão
	btn.text = window.app_data.display_name
	btn.icon = window.app_data.icon
	btn.expand_icon = true # Se o ícone for grande, ele ajusta
	
	# Configura comportamento (Toggle mode deixa o botão "afundado" se a janela tiver foco)
	btn.toggle_mode = true
	btn.button_group = ButtonGroup.new()
	
	# Adiciona na lista visual
	task_list.add_child(btn)
	
	# Guarda a referência para podermos deletar depois
	task_buttons[window] = btn
	
	# Conecta o clique do botão para focar a janela
	btn.pressed.connect(_on_task_button_pressed.bind(window))

# Chamada quando uma janela morre
func remove_task_button(window: WindowBase) -> void:
	if task_buttons.has(window):
		var btn = task_buttons[window]
		btn.queue_free() # Remove visualmente
		task_buttons.erase(window) # Remove da memória

func _on_task_button_pressed(window: WindowBase) -> void:
	# Aqui vamos pedir para o WindowManager minimizar ou focar
	if window.visible:
		# Lógica futura: Se já está focada, minimiza. Se não, foca.
		window.focus_requested.emit(window)
	else:
		window.show()
