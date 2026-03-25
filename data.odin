package a
import "core:sys/posix"
import win "core:sys/windows"
import "core:time"
import "vendor:directx/d3d11"

WINDOW_NAME :: "..."

WIDTH :: 2840
HEIGHT :: 2160

colors := Colors {
	c285 = Color{0.2, 0.8, 0.5, 1},
	c333 = Color{0.3, 0.3, 0.3, 1},
	c825 = Color{0.8, 0.2, 0.5, 1},
}

vertex_buffer: ^d3d11.IBuffer
device_context: ^d3d11.IDeviceContext

hWnd: win.HWND
hInstance := win.HINSTANCE(win.GetModuleHandleW(nil))


sw: time.Stopwatch

userInputs: [dynamic]UserInput

agents: [dynamic]Agent

vertex_count: u32


camera := Camera{Position{0, 0}, 1}

shape := Shape.triangle

keyUp: bool
keyDown: bool
keyLeft: bool
keyRight: bool

keyE: bool
keyQ: bool
