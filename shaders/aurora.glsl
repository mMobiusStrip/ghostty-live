// Slow northern lights in the background. Leaves bright pixels (text) alone.
#define GUC 0.13   // strength: 0.10 subtle, 0.35 strong
#define HIZ 0.12   // flow speed

float rasgele(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float gurultu(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(rasgele(i), rasgele(i + vec2(1, 0)), f.x),
               mix(rasgele(i + vec2(0, 1)), rasgele(i + vec2(1, 1)), f.x), f.y);
}
float katman(vec2 p) {
    float t = 0.0, a = 0.5;
    for (int i = 0; i < 4; i++) { t += a * gurultu(p); p = p * 2.03 + 17.0; a *= 0.5; }
    return t;
}
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);
    vec2 p = vec2(uv.x * iResolution.x / iResolution.y, uv.y) * 1.6;
    float t = iTime * HIZ;
    vec2 sap = vec2(katman(p + vec2(t, -t * 0.6)), katman(p + vec2(-t * 0.7, t) + 5.2));
    float n = katman(p + 2.2 * sap + vec2(0.0, t * 0.5));
    vec3 renk = 0.5 + 0.5 * cos(6.28318 * (vec3(0.55, 0.30, 0.10) + n * 0.9 + sap.x * 0.6 + t * 0.25));
    float isik = smoothstep(0.30, 0.80, n) * GUC;
    float bos = 1.0 - smoothstep(0.08, 0.45, max(term.r, max(term.g, term.b)));
    isik += (rasgele(fragCoord) - 0.5) / 255.0;   // avoids colour banding
    fragColor = vec4(term.rgb + renk * isik * bos, term.a);
}
