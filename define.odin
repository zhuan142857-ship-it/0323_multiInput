package a

Position :: struct {
	x, y: f32,
}

Color :: struct {
	r, g, b, a: f32,
}

Colors :: struct {
	c825, c333, c285: Color,
}

Shape :: enum {
	//	noShapeInChoice,
	square,
	triangle,
	triangleInverted,
}

Camera :: struct {
	offset: Position,
	scale:  f32, //scale=2就是看的范围更大,物体更小,相机高度更高
}

Creation :: struct {
	shape:    Shape,
	position: Position,
}
UserInput :: Creation
ShapeAndPosition :: Creation

Agent :: struct {
	inputs:        [dynamic]Creation,
	agentPosition: Position,
}
