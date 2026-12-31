// Animates the mascot printed by fastfetch. Each body part is recognised by its
// exact colour, so the colours here must match mascot.py.
// Note: Ghostty hands over the texture in linear colour, iBackgroundColor is sRGB.
#define TUR 14.0    // length of the movement loop (seconds)
#define HALE 0.40   // strength of the coloured glow

vec3 dogrusal(vec3 c) {
    return mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(0.04045, c));
}
// 0 none, 1 body, 2 left arm, 3 right arm, 4 leg A, 5 leg B, 6 eye
const vec3 RENK[6] = vec3[6](vec3(217, 119, 87), vec3(209, 119, 87), vec3(217, 111, 87),
                             vec3(217, 119, 79), vec3(209, 111, 87), vec3(20, 18, 43));
int parca(vec2 p) {
    vec3 c = texture(iChannel0, p / iResolution.xy).rgb;
    for (int i = 0; i < 6; i++)
        if (length(c - dogrusal(RENK[i] / 255.0)) < (i == 5 ? 0.003 : 0.008)) return i + 1;
    return 0;
}
float arasi(float s, float a, float b) { return smoothstep(a, a + 0.2, s) * (1.0 - smoothstep(b - 0.2, b, s)); }

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 term = texture(iChannel0, fragCoord / iResolution.xy);
    vec3 c = term.rgb, zemin = dogrusal(iBackgroundColor), govde = dogrusal(RENK[0] / 255.0);
    float t = iTime, s = mod(t, TUR), u = max(iCurrentCursor.w, 16.0) * 0.45;

    float salla = arasi(s, 2.0, 4.6), yuru = arasi(s, 6.0, 8.6), zipla = arasi(s, 11.0, 12.8);
    float bak = arasi(s, 4.8, 5.8) - arasi(s, 9.0, 10.2);
    vec2 hepsi = vec2(yuru * u * sin(t * 5.0), zipla * 3.0 * u * abs(sin((s - 11.0) * 3.4907)));
    vec2 oGovde = hepsi - vec2(0.0, 0.30 * u * (0.5 + 0.5 * sin(t * 2.2)) * (1.0 - zipla));
    vec2 oSol = oGovde + vec2(0.0, 2.0 * u * zipla);
    vec2 oSag = oGovde + vec2(0.0, 2.0 * u * zipla + salla * u * (2.2 + 1.3 * sin(t * 13.0)));
    vec2 oA = hepsi + vec2(0.0, yuru * 1.3 * u * max(0.0,  sin(t * 10.0)));
    vec2 oB = hepsi + vec2(0.0, yuru * 1.3 * u * max(0.0, -sin(t * 10.0)));
    vec2 oGoz = oGovde + vec2(-bak * 1.6 * u, 0.0);

    float k = mod(t, 4.2);
    bool kirp = k < 0.13 || (k > 0.30 && k < 0.43);

    int g = parca(fragCoord - floor(oGovde + 0.5));
    bool dolu = g == 1 || g == 6
             || parca(fragCoord - floor(oSol + 0.5)) == 2 || parca(fragCoord - floor(oSag + 0.5)) == 3
             || parca(fragCoord - floor(oA + 0.5)) == 4   || parca(fragCoord - floor(oB + 0.5)) == 5;
    bool eski = parca(fragCoord) != 0;

    if (!kirp && parca(fragCoord - floor(oGoz + 0.5)) == 6) c = dogrusal(RENK[5] / 255.0);
    else if (dolu) c = govde;
    else {
        if (eski) c = zemin;
        if (length(c - zemin) < 0.004) {          // glow only on empty background
            float hale = 0.0;
            for (int i = 0; i < 16; i++) {
                float aci = float(i) * 2.39996, r = 3.0 + float(i) * 2.4;
                if (parca(fragCoord - oGovde + r * vec2(cos(aci), sin(aci))) != 0) hale += 1.0 - r / 42.0;
            }
            vec3 renk = 0.5 + 0.5 * cos(6.28318 * (t * 0.25 + fragCoord.x / 700.0 + vec3(0.0, 0.33, 0.67)));
            c += renk * (hale / 16.0) * HALE;
        }
    }
    fragColor = vec4(c, term.a);
}
