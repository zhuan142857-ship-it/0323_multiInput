package a
import "core:fmt"
import "core:math/rand"

init :: proc() {

	randManyAgent()

}

randManyAgent :: proc() {
	// agents: [dynamic]Agent
	for i in 0 ..< 13 {
		append(&agents, randAgent())
	}
}

randAgent :: proc() -> Agent {
	_inputs: [dynamic]Creation
	_a_P: Position
	_a_P = randPosition(0, 0, 8000) //这里应该是函数的输入参数,
	agent: Agent
	randomLen := rand.int_max(5)

	for i in 0 ..< 5 {
		append(&_inputs, randInput(_a_P, 1000))
	}
	agent = Agent {
		inputs        = _inputs,
		agentPosition = _a_P,
	}
	return agent
}

randInput :: proc(agentPosition: Position, agentRadius: f32 = 500) -> Creation {
	_ip: Creation
	_rp := randPosition(agentPosition.x, agentPosition.y, agentRadius) //agent的势力范围
	_rS := rand.choice_enum(Shape)
	_ip = Creation {
		position = _rp,
		shape    = _rS,
	}
	return _ip
}

randPosition :: proc(x, y, radius: f32) -> Position {
	x := rand.float32_range(x - radius, x + radius)
	y := rand.float32_range(y - radius, y + radius)
	return Position{x, y}
}
