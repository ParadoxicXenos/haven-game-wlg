shader_type canvas_item;

varying vec2 spritePos;
varying vec2 spriteScale;

uniform float strength : hint_range(0.0, 5.0) = 0.8;

global uniform vec2 player_pos;

void vertex() {
	// Called for every vertex the material is visible on.
	spritePos = (MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xy;
	
	spriteScale = vec2(
		length(MODEL_MATRIX[0].xy),
		length(MODEL_MATRIX[1].xy)
	);
}

void fragment() {
	vec2 sprite_size = 1.0 / TEXTURE_PIXEL_SIZE * spriteScale;
	float playerInteraction = max(0.0 - (distance(player_pos + vec2(0, 89), spritePos + vec2(0, sprite_size.y / 2.0) ) - 100.0), 0) / 50.0;
	float windStrength = strength;
	float wind =  sin(TIME - (spritePos.x / -500.0)) * sin(TIME * 2.83 - (spritePos.x / -500.0));
	
	float playerAddAngle = (playerInteraction * (player_pos.x - spritePos.x) / 120.0) * strength;
	float angle = playerAddAngle + distance(vec2(0.5, 1), vec2(UV)) * wind * windStrength;
	
	vec2 inVec = UV - vec2(0.5, 1);
	vec2 rotatedVec;
	
	rotatedVec.x = (inVec.x * cos(angle)) - (inVec.y * sin(angle));
	rotatedVec.y = (inVec.x * sin(angle)) + (inVec.y * cos(angle));
	
	vec2 ditsortedUV = rotatedVec +  vec2(0.5, 1);
	
	
	vec4 tex_color = texture(TEXTURE, ditsortedUV);
	
	COLOR = tex_color;
}