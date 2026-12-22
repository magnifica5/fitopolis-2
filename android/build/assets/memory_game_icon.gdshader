shader_type canvas_item;

uniform float corner_radius : hint_range(0.0, 200.0) = 24.0;
varying vec2 rect_size;

void vertex() {
	rect_size = vec2(length(MODEL_MATRIX[0].xyz), length(MODEL_MATRIX[1].xyz));
}

float rounded_box_sdf(vec2 p, vec2 b, float r) {
	vec2 q = abs(p) - b + vec2(r);
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

void fragment() {
	vec2 pixel_pos = UV * rect_size;
	vec2 half_size = rect_size * 0.5;
	vec2 centered = pixel_pos - half_size;

	float r = min(corner_radius, min(half_size.x, half_size.y));
	float dist = rounded_box_sdf(centered, half_size, r);

	// Taie complet pixelii din afara formei rotunjite, fără să estompeze interiorul
	if (dist > 0.0) {
		discard;
	}

	vec4 tex = texture(TEXTURE, UV);
	COLOR = vec4(tex.rgb, tex.a);
}