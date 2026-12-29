struct UBO {
    u: array<vec4<f32>, 3>,
}

struct FragmentOutput {
    @location(0) pc_fragColor: vec4<f32>,
}

@group(0) @binding(0)
var<uniform> global: UBO;
var<private> px: vec2<f32>;
var<private> lv: f32;
var<private> n: f32;
var<private> focus: f32;
var<private> sl: f32;
var<private> fl_1: f32;
var<private> tm: f32;
var<private> asp: f32;
var<private> dof: f32;
var<private> fr: f32;
@group(1) @binding(0)
var T_t: texture_2d<f32>;
@group(1) @binding(1)
var S_t: sampler;
@group(1) @binding(2)
var T_d: texture_2d<f32>;
@group(1) @binding(3)
var S_d: sampler;
var<private> u_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e22 = x_1;
    let _e23 = x_1;
    return (sign(_e18) * log((abs(_e20) + sqrt(((_e22 * _e23) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e18 = p_1;
    let _e21 = p_1;
    return vec2<f32>(_e18.x, (1f - _e21.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e19 = x_3;
    (*i) = trunc(_e19);
    let _e21 = x_3;
    let _e22 = (*i);
    return (_e21 - _e22);
}

fn lin(z: f32) -> f32 {
    var z_1: f32;

    z_1 = z;
    let _e21 = z_1;
    return (1f / max(_e21, 0.002f));
}

fn main_1() {
    var z_2: f32;
    var c0_: vec4<f32>;
    var c: vec3<f32>;
    var local: f32;
    var cov: f32;
    var part: bool;
    var away: f32;
    var s: f32;
    var q: vec4<f32>;
    var e: f32;
    var ink: f32;
    var o: f32 = 0f;
    var i_1: i32 = 0i;
    var a: f32;
    var r: f32;
    var q_1: f32;
    var f: f32;
    var b1_: vec3<f32>;
    var hz: f32;
    var co: f32;
    var local_1: f32;
    var w: f32;
    var nf: f32 = 0f;
    var s_1: vec3<f32>;
    var i_2: i32 = 0i;
    var a_1: f32;
    var r_1: f32;
    var q_2: vec2<f32>;
    var zz: f32;
    var k: f32;
    var v4_: vec4<f32>;
    var v: vec3<f32>;
    var local_2: f32;
    var g: vec3<f32>;
    var l: f32;
    var gn: f32;
    var s_2: f32;
    var q_3: f32;
    var q_4: vec2<f32>;
    var w_1: vec2<f32>;
    var a_2: f32;
    var i_3: f32;
    var h: f32;
    var r_2: f32;
    var e_1: f32;

    let _e18 = u_1;
    let _e19 = fl(_e18);
    let _e21 = textureSampleLevel(T_d, S_d, _e19, 0f);
    let _e23 = lin(_e21.x);
    z_2 = _e23;
    let _e25 = u_1;
    let _e26 = fl(_e25);
    let _e28 = textureSampleLevel(T_t, S_t, _e26, 0f);
    c0_ = _e28;
    let _e30 = c0_;
    c = _e30.xyz;
    let _e33 = fr;
    if (_e33 > 0.5f) {
        let _e36 = c0_;
        local = clamp(_e36.w, 0f, 1f);
    } else {
        local = 1f;
    }
    let _e43 = local;
    cov = _e43;
    let _e45 = fr;
    let _e48 = cov;
    let _e52 = cov;
    part = (((_e45 > 0.5f) && (_e48 > 0.015f)) && (_e52 < 0.97f));
    let _e57 = part;
    let _e58 = z_2;
    let _e59 = focus;
    if (_e57 && (_e58 < (_e59 + 0.9f))) {
        z_2 = 120f;
    }
    let _e65 = focus;
    let _e68 = focus;
    let _e71 = z_2;
    away = smoothstep((_e65 + 5f), (_e68 + 20f), _e71);
    let _e74 = lv;
    if (_e74 > 0.5f) {
        {
            let _e78 = n;
            s = (1.3f + (_e78 * 0.2f));
            let _e83 = u_1;
            let _e84 = px;
            let _e86 = s;
            let _e91 = fl((_e83 + vec2<f32>((_e84.x * _e86), 0f)));
            let _e93 = textureSampleLevel(T_d, S_d, _e91, 0f);
            let _e95 = lin(_e93.x);
            let _e96 = u_1;
            let _e97 = px;
            let _e99 = s;
            let _e104 = fl((_e96 - vec2<f32>((_e97.x * _e99), 0f)));
            let _e106 = textureSampleLevel(T_d, S_d, _e104, 0f);
            let _e108 = lin(_e106.x);
            let _e109 = u_1;
            let _e111 = px;
            let _e113 = s;
            let _e117 = fl((_e109 + vec2<f32>(0f, (_e111.y * _e113))));
            let _e119 = textureSampleLevel(T_d, S_d, _e117, 0f);
            let _e121 = lin(_e119.x);
            let _e122 = u_1;
            let _e124 = px;
            let _e126 = s;
            let _e130 = fl((_e122 - vec2<f32>(0f, (_e124.y * _e126))));
            let _e132 = textureSampleLevel(T_d, S_d, _e130, 0f);
            let _e134 = lin(_e132.x);
            q = vec4<f32>(_e95, _e108, _e121, _e134);
            let _e137 = q;
            let _e139 = q;
            let _e142 = q;
            let _e144 = q;
            let _e148 = z_2;
            e = (max(max(_e137.x, _e139.y), max(_e142.z, _e144.w)) - _e148);
            let _e153 = e;
            let _e154 = z_2;
            let _e159 = z_2;
            let _e164 = z_2;
            ink = ((smoothstep(0.07f, 0.2f, (_e153 / _e154)) * smoothstep(44f, 26f, _e159)) * smoothstep(4f, 12f, _e164));
            let _e168 = c;
            let _e169 = c;
            let _e175 = ink;
            let _e180 = dof;
            c = mix(_e168, (_e169 * vec3<f32>(0.3f, 0.24f, 0.34f)), vec3(((_e175 * 0.62f) * (1f - (0.9f * _e180)))));
        }
    }
    let _e186 = lv;
    let _e189 = fr;
    if ((_e186 > 2.5f) && (_e189 < 0.5f)) {
        {
            loop {
                let _e197 = i_1;
                if !((_e197 < 12i)) {
                    break;
                }
                {
                    let _e204 = i_1;
                    a = (f32(_e204) * 2.4f);
                    let _e210 = i_1;
                    let _e217 = z_2;
                    r = ((2.5f + (f32(_e210) * 1.75f)) * min(1.6f, (14f / _e217)));
                    let _e222 = u_1;
                    let _e223 = a;
                    let _e225 = a;
                    let _e228 = px;
                    let _e230 = r;
                    let _e233 = fl((_e222 + ((vec2<f32>(cos(_e223), sin(_e225)) * _e228) * _e230)));
                    let _e235 = textureSampleLevel(T_d, S_d, _e233, 0f);
                    let _e237 = lin(_e235.x);
                    q_1 = _e237;
                    let _e239 = z_2;
                    let _e240 = q_1;
                    let _e242 = z_2;
                    f = ((_e239 - _e240) / _e242);
                    let _e245 = o;
                    let _e248 = f;
                    let _e252 = f;
                    o = (_e245 + (smoothstep(0.004f, 0.02f, _e248) * smoothstep(0.12f, 0.04f, _e252)));
                }
                continuing {
                    let _e201 = i_1;
                    i_1 = (_e201 + 1i);
                }
            }
            let _e256 = c;
            let _e263 = o;
            let _e268 = z_2;
            c = (_e256 * mix(vec3(1f), vec3<f32>(0.62f, 0.6f, 0.74f), vec3(((_e263 / 12f) * smoothstep(56f, 26f, _e268)))));
        }
    }
    {
        let _e274 = u_1;
        let _e275 = fl(_e274);
        let _e277 = textureSampleLevel(T_t, S_t, _e275, 1.6f);
        b1_ = _e277.xyz;
        let _e280 = c;
        let _e281 = c;
        let _e282 = b1_;
        let _e292 = away;
        let _e296 = dof;
        let _e297 = away;
        c = max((_e280 + ((clamp((_e281 - _e282), vec3(-0.12f), vec3(0.12f)) * mix(0.32f, 0.2f, _e292)) * (1f - (_e296 * _e297)))), vec3(0f));
    }
    {
        let _e307 = dof;
        let _e311 = dof;
        let _e313 = z_2;
        let _e318 = dof;
        let _e322 = dof;
        let _e324 = z_2;
        hz = (smoothstep(mix(74f, 25f, _e307), mix(125f, 72f, _e311), _e313) * (1f - smoothstep(mix(135f, 190f, _e318), mix(170f, 290f, _e322), _e324)));
        let _e329 = c;
        let _e336 = n;
        let _e346 = n;
        let _e350 = dof;
        let _e353 = hz;
        let _e356 = n;
        let _e362 = dof;
        let _e366 = fr;
        c = mix(_e329, mix((vec3<f32>(0.5f, 0.55f, 0.58f) * mix(1f, 0.16f, _e336)), (vec3<f32>(0.165f, 0.125f, 0.205f) * mix(1f, 0.5f, step(0.9f, _e346))), vec3(_e350)), vec3(((_e353 * mix((0.1f * (1f - (_e356 * 0.5f))), 0.62f, _e362)) * (1f - _e366))));
    }
    let _e371 = dof;
    if (_e371 > 0.01f) {
        {
            let _e374 = focus;
            let _e377 = focus;
            let _e380 = z_2;
            let _e382 = focus;
            let _e385 = focus;
            let _e388 = z_2;
            let _e393 = dof;
            co = (max(smoothstep((_e374 + 2.4f), (_e377 + 23f), _e380), (smoothstep((_e382 - 3.6f), (_e385 - 5.6f), _e388) * 1.6f)) * _e393);
            let _e396 = co;
            if (_e396 > 0.03f) {
                {
                    let _e399 = part;
                    if _e399 {
                        local_1 = 0.02f;
                    } else {
                        local_1 = 1f;
                    }
                    let _e403 = local_1;
                    w = _e403;
                    let _e407 = c;
                    let _e408 = w;
                    s_1 = (_e407 * _e408);
                    loop {
                        let _e413 = i_2;
                        if !((_e413 < 22i)) {
                            break;
                        }
                        {
                            let _e420 = i_2;
                            a_1 = (f32(_e420) * 2.39996f);
                            let _e425 = i_2;
                            let _e432 = co;
                            let _e436 = fr;
                            r_1 = (((sqrt((f32(_e425) + 0.6f)) / 4.7f) * _e432) * mix(0.0048f, 0.0031f, _e436));
                            let _e440 = u_1;
                            let _e441 = a_1;
                            let _e443 = asp;
                            let _e445 = a_1;
                            let _e448 = r_1;
                            q_2 = (_e440 + (vec2<f32>((cos(_e441) / _e443), sin(_e445)) * _e448));
                            let _e452 = q_2;
                            let _e453 = fl(_e452);
                            let _e455 = textureSampleLevel(T_d, S_d, _e453, 0f);
                            let _e457 = lin(_e455.x);
                            zz = _e457;
                            let _e459 = focus;
                            let _e462 = zz;
                            let _e464 = focus;
                            let _e465 = z_2;
                            let _e468 = z_2;
                            let _e469 = focus;
                            k = ((step((_e459 + 0.9f), _e462) * step(_e464, _e465)) + step(_e468, _e469));
                            let _e473 = q_2;
                            let _e474 = fl(_e473);
                            let _e475 = co;
                            let _e478 = fr;
                            let _e481 = textureSampleLevel(T_t, S_t, _e474, (_e475 * mix(0.8f, 0.45f, _e478)));
                            v4_ = _e481;
                            let _e483 = v4_;
                            v = _e483.xyz;
                            let _e486 = fr;
                            if (_e486 > 0.5f) {
                                let _e489 = k;
                                let _e492 = v4_;
                                k = (_e489 * max(0f, (1f - (_e492.w * 1.6f))));
                            }
                            let _e499 = k;
                            let _e501 = v;
                            let _e512 = fr;
                            k = (_e499 * (1f + ((max((dot(_e501, vec3(0.33f)) - 0.7f), 0f) * 2.5f) * (1f - (_e512 * 0.8f)))));
                            let _e519 = s_1;
                            let _e520 = v;
                            let _e521 = k;
                            s_1 = (_e519 + (_e520 * _e521));
                            let _e524 = w;
                            let _e525 = k;
                            w = (_e524 + _e525);
                            let _e527 = nf;
                            let _e528 = zz;
                            nf = (_e527 + step(_e528, 250f));
                        }
                        continuing {
                            let _e417 = i_2;
                            i_2 = (_e417 + 1i);
                        }
                    }
                    let _e534 = co;
                    co = smoothstep(0.03f, 0.2f, _e534);
                    let _e536 = fr;
                    let _e539 = z_2;
                    if ((_e536 > 0.5f) && (_e539 > 250f)) {
                        let _e543 = co;
                        let _e546 = nf;
                        co = (_e543 * smoothstep(0f, 4f, _e546));
                    }
                    let _e549 = c;
                    let _e550 = s_1;
                    let _e551 = w;
                    let _e554 = part;
                    if _e554 {
                        local_2 = 1f;
                    } else {
                        let _e556 = co;
                        local_2 = _e556;
                    }
                    let _e558 = local_2;
                    c = mix(_e549, (_e550 / vec3(_e551)), vec3(_e558));
                }
            }
        }
    }
    let _e561 = part;
    if _e561 {
        let _e562 = c;
        let _e563 = c0_;
        let _e567 = cov;
        c = mix(_e562, _e563.xyz, vec3(smoothstep(0f, 0.4f, _e567)));
    }
    let _e571 = u_1;
    let _e572 = fl(_e571);
    let _e574 = textureSampleLevel(T_t, S_t, _e572, 3f);
    let _e578 = u_1;
    let _e579 = fl(_e578);
    let _e581 = textureSampleLevel(T_t, S_t, _e579, 4.5f);
    let _e586 = u_1;
    let _e587 = fl(_e586);
    let _e589 = textureSampleLevel(T_t, S_t, _e587, 6f);
    g = (((_e574.xyz * 0.4f) + (_e581.xyz * 0.35f)) + (_e589.xyz * 0.25f));
    let _e595 = fr;
    if (_e595 > 0.5f) {
        {
            let _e598 = c;
            let _e599 = g;
            c = (_e598 + (max((_e599 - vec3(0.86f)), vec3(0f)) * 0.42f));
        }
    } else {
        {
            let _e609 = c;
            let _e610 = g;
            let _e619 = n;
            c = (_e609 + (max((_e610 - vec3(0.58f)), vec3(0f)) * mix(0.42f, 0.8f, _e619)));
            let _e623 = c;
            let _e624 = g;
            c = mix(_e623, _e624, vec3(0.05f));
            let _e628 = c;
            let _e634 = dof;
            let _e637 = n;
            c = pow(max(_e628, vec3(0f)), vec3(mix(mix(0.96f, 0.79f, _e634), 1f, _e637)));
            let _e641 = c;
            l = dot(_e641, vec3<f32>(0.3f, 0.59f, 0.11f));
            let _e651 = c;
            let _e653 = c;
            gn = smoothstep(-0.16f, 0f, (_e651.y - _e653.x));
            let _e659 = c;
            let _e661 = c;
            let _e663 = c;
            let _e666 = c;
            let _e671 = gn;
            let _e675 = dof;
            let _e678 = n;
            c.z = (_e659.z + ((max((min(_e661.x, _e663.y) - _e666.z), 0f) * _e671) * mix(mix(0.17f, 0.12f, _e675), 0.03f, _e678)));
            let _e682 = l;
            let _e684 = c;
            let _e687 = dof;
            let _e690 = n;
            c = mix(vec3(_e682), _e684, vec3(mix(1.2f, 1.16f, max((_e687 * 0.6f), _e690))));
            let _e695 = c;
            let _e704 = dof;
            let _e713 = l;
            let _e719 = n;
            c = (_e695 * mix(mix(mix(vec3<f32>(0.82f, 0.98f, 1.2f), vec3<f32>(0.76f, 0.84f, 1.36f), vec3(_e704)), vec3<f32>(1.04f, 1.01f, 0.955f), vec3(smoothstep(0.04f, 0.42f, _e713))), vec3(1f), vec3((_e719 * 0.6f))));
            let _e725 = c;
            let _e727 = c;
            c = (_e725 / (vec3(1f) + (max((_e727 - vec3(0.7f)), vec3(0f)) * 0.6f)));
            {
                let _e739 = c;
                s_2 = sqrt(clamp(dot(_e739, vec3<f32>(0.3f, 0.59f, 0.11f)), 0.0001f, 1f));
                let _e750 = s_2;
                let _e751 = s_2;
                let _e752 = s_2;
                let _e756 = s_2;
                let _e762 = n;
                let _e763 = dof;
                q_3 = mix(_e750, ((_e751 * _e752) * (3f - (2f * _e756))), mix(0.5f, 0.25f, max(_e762, (_e763 * 0.7f))));
                let _e770 = c;
                let _e771 = q_3;
                let _e772 = q_3;
                let _e774 = s_2;
                let _e775 = s_2;
                c = (_e770 * (min(((_e771 * _e772) / (_e774 * _e775)), 1.35f) * 1.03f));
            }
        }
    }
    let _e783 = u_1;
    q_4 = (_e783 - vec2(0.5f));
    let _e788 = c;
    let _e790 = q_4;
    let _e791 = q_4;
    let _e796 = fr;
    c = (_e788 * (1f - ((dot(_e790, _e791) * 0.3f) * (1f - _e796))));
    let _e801 = sl;
    if (_e801 > 0.01f) {
        {
            let _e804 = q_4;
            let _e805 = asp;
            w_1 = (_e804 * vec2<f32>(_e805, 1f));
            let _e810 = w_1;
            let _e812 = w_1;
            a_2 = (atan2(_e810.y, _e812.x) * 22f);
            let _e818 = a_2;
            i_3 = floor(_e818);
            let _e821 = i_3;
            let _e824 = tm;
            h = fract((sin(((_e821 * 91.7f) + (floor((_e824 * 18f)) * 7.3f))) * 4375.5f));
            let _e836 = w_1;
            r_2 = length(_e836);
            let _e839 = a_2;
            e_1 = abs((fract(_e839) - 0.5f));
            let _e845 = c;
            let _e850 = sl;
            let _e852 = h;
            let _e856 = h;
            let _e861 = r_2;
            let _e864 = e_1;
            let _e866 = h;
            let _e870 = r_2;
            c = mix(_e845, vec3<f32>(1f, 0.98f, 0.9f), vec3((((_e850 * step(0.52f, _e852)) * smoothstep((0.34f + (_e856 * 0.3f)), 0.95f, _e861)) * step(_e864, ((0.42f * _e866) * smoothstep(0.3f, 1f, _e870))))));
        }
    }
    let _e877 = c;
    let _e882 = fl_1;
    c = mix(_e877, vec3<f32>(1f, 0.97f, 0.86f), vec3(_e882));
    let _e885 = c;
    c = clamp(_e885, vec3(0f), vec3(1f));
    let _e891 = c;
    let _e895 = c;
    let _e909 = c;
    let _e912 = mix((_e891 * 12.92f), ((1.055f * pow(max(_e895, vec3(0.00001f)), vec3(0.41666666f))) - vec3(0.055f)), step(vec3(0.0031308f), _e909));
    pc_fragColor = vec4<f32>(_e912.x, _e912.y, _e912.z, 1f);
    return;
}

fn main_2() {
    let _e20 = global.u[0];
    px = _e20.xy;
    let _e24 = global.u[0];
    lv = _e24.z;
    let _e28 = global.u[0];
    n = _e28.w;
    let _e32 = global.u[1];
    focus = _e32.x;
    let _e36 = global.u[1];
    sl = _e36.y;
    let _e40 = global.u[1];
    fl_1 = _e40.z;
    let _e44 = global.u[1];
    tm = _e44.w;
    let _e48 = global.u[2];
    asp = _e48.x;
    let _e52 = global.u[2];
    dof = _e52.y;
    let _e56 = global.u[2];
    fr = _e56.z;
    main_1();
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>) -> FragmentOutput {
    u_1 = u;
    main_2();
    let _e37 = pc_fragColor;
    return FragmentOutput(_e37);
}
