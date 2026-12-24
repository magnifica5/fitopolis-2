shader_type canvas_item;

// Raza colțurilor rotunjite, raportată la înălțimea imaginii.
uniform float corner_radius : hint_range(0.0, 0.15) = 0.09;

void fragment() {

	// Proporțiile fundalurilor noastre: 766 / 510.
	vec2 image_size = vec2(1.50196, 1.0);

	// Transformăm coordonatele astfel încât centrul să fie (0, 0).
	vec2 position = (UV - vec2(0.5)) * image_size;

	// Jumătate din dimensiunile imaginii.
	vec2 half_size = image_size / 2.0;

	// Calculăm distanța față de marginea dreptunghiului rotunjit.
	vec2 q = abs(position) - (half_size - vec2(corner_radius));

	float distance = length(max(q, vec2(0.0)))
		+ min(max(q.x, q.y), 0.0)
		- corner_radius;

	// Facem colțurile transparente și netezim contururile.
	COLOR.a *= 1.0 - smoothstep(-0.002, 0.002, distance);
}