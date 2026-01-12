extends Node

# --- SINAIS GLOBAIS ---
# Emitido quando o WindowManager termina de criar e mostrar uma janela
signal window_opened(window: WindowBase)

# Emitido quando uma janela vai ser fechada (antes de sumir)
signal window_closed(window: WindowBase)

# Para pedir foco de qualquer lugar
signal request_window_focus(window: WindowBase)

signal window_minimized(window: WindowBase)
signal window_restored(window: WindowBase)
