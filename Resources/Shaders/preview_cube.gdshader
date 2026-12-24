shader_type spatial;
render_mode unshaded;

varying flat vec3 v_local_normal;

void vertex() {
	v_local_normal = NORMAL; // model/local space in vertex()
}

void fragment() {
	vec3 n = v_local_normal;
	if      (n.x >  0.5) ALBEDO = vec3(1.0, 0.25, 0.25); // +X red
	else if (n.x < -0.5) ALBEDO = vec3(0.25, 1.0, 0.25); // -X green
	else if (n.y >  0.5) ALBEDO = vec3(0.25, 0.25, 1.0); // +Y blue
	else if (n.y < -0.5) ALBEDO = vec3(1.0, 1.0, 0.25);  // -Y yellow
	else if (n.z >  0.5) ALBEDO = vec3(1.0, 0.25, 1.0);  // +Z magenta
	else                 ALBEDO = vec3(0.25, 1.0, 1.0);  // -Z cyan
}
