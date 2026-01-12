class_name WindowManager extends Control

# Lista para rastrear janelas abertas
var active_windows: Array[WindowBase] = []

# Esta é a função que o botão do Menu Iniciar ou Desktop vai chamar
func open_app(app: AppDefinition) -> void:
	# 1. Validar se tem a cena
	if not app.window_scene:
		push_error("ERR_NO_SCENE_IN_APP:" + app.display_name)
		return

	# 2. Instanciar (Criar a cópia)
	var window = app.window_scene.instantiate() as WindowBase
	
	# 3. Adicionar na árvore
	add_child(window)
	
	# 4. Injetar os dados
	window.setup(app)
	
	# 5. Conectar sinais
	window.close_requested.connect(_on_window_close_requested)
	window.focus_requested.connect(_on_window_focus_requested)
	window.minimize_requested.connect(_on_window_minimize_requested)
	
	# 6. Registrar e posicionar
	active_windows.append(window)
	# Centraliza a janela na tela inicialmente
	window.position = (get_viewport_rect().size / 2) - (window.size / 2)
	# AVISA O MUNDO QUE A JANELA NASCEU
	Events.window_opened.emit(window)

# --- REAÇÕES AOS SINAIS ---

func _on_window_close_requested(window: WindowBase) -> void:
	# Remove da lista e deleta o nó
	Events.window_closed.emit(window)
	active_windows.erase(window)
	window.queue_free()

func _on_window_focus_requested(window: WindowBase) -> void:
	# Traz para frente de todas as outras
	move_child(window, -1)
	if not window.visible:
		Events.window_restored.emit(window)
		window.show()
	
func _on_window_minimize_requested(window: WindowBase) -> void:
	Events.window_minimized.emit(window)
	window.hide()
	# --- CÓDIGO TEMPORÁRIO DE TESTE ---
@export var test_app_resource: AppDefinition

func _ready() -> void:
	if test_app_resource:
		# Abre o app automaticamente ao rodar o jogo
		open_app(test_app_resource)
