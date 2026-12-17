shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float desaturation : hint_range(0.0, 1.0) = 1.0;
uniform vec3 color;
void fragment() {
	vec4 screen_color = texture(screen_texture, SCREEN_UV);
	
	float luminance = dot(screen_color.rgb, vec3(0.2126, 0.7152, 0.0722));
	
	vec3 final_color = mix(screen_color.rgb, vec3(luminance), desaturation);
	final_color = mix(final_color, color, desaturation);
	COLOR = vec4(final_color, screen_color.a);
}
