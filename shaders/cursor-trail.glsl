// Soft glow around the cursor and a fading rainbow trail when it moves.
#define SURE 0.35  // trail fade time (seconds)

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 term = texture(iChannel0, fragCoord / iResolution.xy);
    vec2 yari = iCurrentCursor.zw * 0.5;
    vec2 a = iPreviousCursor.xy + vec2(iPreviousCursor.z, -iPreviousCursor.w) * 0.5;
    vec2 b = iCurrentCursor.xy + vec2(yari.x, -yari.y);
    float k = clamp((iTime - iTimeCursorChange) / SURE, 0.0, 1.0);
    a = mix(a, b, k * k * (3.0 - 2.0 * k));       // tail catches up with the cursor
    vec2 ab = b - a;
    float h = clamp(dot(fragCoord - a, ab) / max(dot(ab, ab), 1.0), 0.0, 1.0);
    float d = length(fragCoord - a - ab * h);
    float r = max(yari.y, 1.0);
    float iz = exp(-pow(d / (r * mix(0.35, 0.9, h)), 2.0)) * h * (1.0 - k)
             * smoothstep(0.0, r * 2.0, length(ab));
    float hale = 0.16 * exp(-length(fragCoord - b) / (r * 1.6));
    vec3 renk = 0.5 + 0.5 * cos(6.28318 * (h * 0.6 + iTime * 0.25 + vec3(0.0, 0.33, 0.67)));
    fragColor = vec4(term.rgb + renk * (iz * 0.8 + hale) * (1.0 - term.rgb), term.a);
}
