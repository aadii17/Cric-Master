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
var<private> u_1: vec2<f32>;
var<private> pc_fragColor: vec4<f32>;

fn asinh_(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e16 = x_1;
    let _e18 = x_1;
    let _e20 = x_1;
    let _e21 = x_1;
    return (sign(_e16) * log((abs(_e18) + sqrt(((_e20 * _e21) + 1f)))));
}

fn fl(p: vec2<f32>) -> vec2<f32> {
    var p_1: vec2<f32>;

    p_1 = p;
    let _e16 = p_1;
    let _e19 = p_1;
    return vec2<f32>(_e16.x, (1f - _e19.y));
}

fn modf_(x_2: f32, i: ptr<function, f32>) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e17 = x_3;
    (*i) = trunc(_e17);
    let _e19 = x_3;
    let _e20 = (*i);
    return (_e19 - _e20);
}

fn lin(z: f32) -> f32 {
    var z_1: f32;

    z_1 = z;
    let _e19 = z_1;
    return (1f / max(_e19, 0.002f));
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

    let _e16 = u_1;
    let _e17 = fl(_e16);
    let _e19 = textureSampleLevel(T_t, S_t, _e17, 0f);
    let _e21 = lin(_e19.w);
    z_2 = _e21;
    let _e23 = u_1;
    let _e24 = fl(_e23);
    let _e26 = textureSampleLevel(T_t, S_t, _e24, 0f);
    c0_ = _e26;
    let _e28 = c0_;
    c = _e28.xyz;
    let _e31 = fr;
    if (_e31 > 0.5f) {
        let _e34 = c0_;
        local = clamp(_e34.w, 0f, 1f);
    } else {
        local = 1f;
    }
    let _e41 = local;
    cov = _e41;
    let _e43 = fr;
    let _e46 = cov;
    let _e50 = cov;
    part = (((_e43 > 0.5f) && (_e46 > 0.015f)) && (_e50 < 0.97f));
    let _e55 = part;
    let _e56 = z_2;
    let _e57 = focus;
    if (_e55 && (_e56 < (_e57 + 0.9f))) {
        z_2 = 120f;
    }
    let _e63 = focus;
    let _e66 = focus;
    let _e69 = z_2;
    away = smoothstep((_e63 + 5f), (_e66 + 20f), _e69);
    let _e72 = lv;
    if (_e72 > 0.5f) {
        {
            let _e76 = n;
            s = (1.3f + (_e76 * 0.2f));
            let _e81 = u_1;
            let _e82 = px;
            let _e84 = s;
            let _e89 = fl((_e81 + vec2<f32>((_e82.x * _e84), 0f)));
            let _e91 = textureSampleLevel(T_t, S_t, _e89, 0f);
            let _e93 = lin(_e91.w);
            let _e94 = u_1;
            let _e95 = px;
            let _e97 = s;
            let _e102 = fl((_e94 - vec2<f32>((_e95.x * _e97), 0f)));
            let _e104 = textureSampleLevel(T_t, S_t, _e102, 0f);
            let _e106 = lin(_e104.w);
            let _e107 = u_1;
            let _e109 = px;
            let _e111 = s;
            let _e115 = fl((_e107 + vec2<f32>(0f, (_e109.y * _e111))));
            let _e117 = textureSampleLevel(T_t, S_t, _e115, 0f);
            let _e119 = lin(_e117.w);
            let _e120 = u_1;
            let _e122 = px;
            let _e124 = s;
            let _e128 = fl((_e120 - vec2<f32>(0f, (_e122.y * _e124))));
            let _e130 = textureSampleLevel(T_t, S_t, _e128, 0f);
            let _e132 = lin(_e130.w);
            q = vec4<f32>(_e93, _e106, _e119, _e132);
            let _e135 = q;
            let _e137 = q;
            let _e140 = q;
            let _e142 = q;
            let _e146 = z_2;
            e = (max(max(_e135.x, _e137.y), max(_e140.z, _e142.w)) - _e146);
            let _e151 = e;
            let _e152 = z_2;
            let _e157 = z_2;
            let _e162 = z_2;
            ink = ((smoothstep(0.07f, 0.2f, (_e151 / _e152)) * smoothstep(44f, 26f, _e157)) * smoothstep(4f, 12f, _e162));
            let _e166 = c;
            let _e167 = c;
            let _e173 = ink;
            let _e178 = dof;
            c = mix(_e166, (_e167 * vec3<f32>(0.3f, 0.24f, 0.34f)), vec3(((_e173 * 0.62f) * (1f - (0.9f * _e178)))));
        }
    }
    let _e184 = lv;
    let _e187 = fr;
    if ((_e184 > 2.5f) && (_e187 < 0.5f)) {
        {
            loop {
                let _e195 = i_1;
                if !((_e195 < 12i)) {
                    break;
                }
                {
                    let _e202 = i_1;
                    a = (f32(_e202) * 2.4f);
                    let _e208 = i_1;
                    let _e215 = z_2;
                    r = ((2.5f + (f32(_e208) * 1.75f)) * min(1.6f, (14f / _e215)));
                    let _e220 = u_1;
                    let _e221 = a;
                    let _e223 = a;
                    let _e226 = px;
                    let _e228 = r;
                    let _e231 = fl((_e220 + ((vec2<f32>(cos(_e221), sin(_e223)) * _e226) * _e228)));
                    let _e233 = textureSampleLevel(T_t, S_t, _e231, 0f);
                    let _e235 = lin(_e233.w);
                    q_1 = _e235;
                    let _e237 = z_2;
                    let _e238 = q_1;
                    let _e240 = z_2;
                    f = ((_e237 - _e238) / _e240);
                    let _e243 = o;
                    let _e246 = f;
                    let _e250 = f;
                    o = (_e243 + (smoothstep(0.004f, 0.02f, _e246) * smoothstep(0.12f, 0.04f, _e250)));
                }
                continuing {
                    let _e199 = i_1;
                    i_1 = (_e199 + 1i);
                }
            }
            let _e254 = c;
            let _e261 = o;
            let _e266 = z_2;
            c = (_e254 * mix(vec3(1f), vec3<f32>(0.62f, 0.6f, 0.74f), vec3(((_e261 / 12f) * smoothstep(56f, 26f, _e266)))));
        }
    }
    {
        let _e272 = u_1;
        let _e273 = fl(_e272);
        let _e275 = textureSampleLevel(T_t, S_t, _e273, 1.6f);
        b1_ = _e275.xyz;
        let _e278 = c;
        let _e279 = c;
        let _e280 = b1_;
        let _e290 = away;
        let _e294 = dof;
        let _e295 = away;
        c = max((_e278 + ((clamp((_e279 - _e280), vec3(-0.12f), vec3(0.12f)) * mix(0.32f, 0.2f, _e290)) * (1f - (_e294 * _e295)))), vec3(0f));
    }
    {
        let _e305 = dof;
        let _e309 = dof;
        let _e311 = z_2;
        let _e316 = dof;
        let _e320 = dof;
        let _e322 = z_2;
        hz = (smoothstep(mix(74f, 25f, _e305), mix(125f, 72f, _e309), _e311) * (1f - smoothstep(mix(135f, 190f, _e316), mix(170f, 290f, _e320), _e322)));
        let _e327 = c;
        let _e334 = n;
        let _e344 = n;
        let _e348 = dof;
        let _e351 = hz;
        let _e354 = n;
        let _e360 = dof;
        let _e364 = fr;
        c = mix(_e327, mix((vec3<f32>(0.5f, 0.55f, 0.58f) * mix(1f, 0.16f, _e334)), (vec3<f32>(0.165f, 0.125f, 0.205f) * mix(1f, 0.5f, step(0.9f, _e344))), vec3(_e348)), vec3(((_e351 * mix((0.1f * (1f - (_e354 * 0.5f))), 0.62f, _e360)) * (1f - _e364))));
    }
    let _e369 = dof;
    if (_e369 > 0.01f) {
        {
            let _e372 = focus;
            let _e375 = focus;
            let _e378 = z_2;
            let _e380 = focus;
            let _e383 = focus;
            let _e386 = z_2;
            let _e391 = dof;
            co = (max(smoothstep((_e372 + 2.4f), (_e375 + 23f), _e378), (smoothstep((_e380 - 3.6f), (_e383 - 5.6f), _e386) * 1.6f)) * _e391);
            let _e394 = co;
            if (_e394 > 0.03f) {
                {
                    let _e397 = part;
                    if _e397 {
                        local_1 = 0.02f;
                    } else {
                        local_1 = 1f;
                    }
                    let _e401 = local_1;
                    w = _e401;
                    let _e405 = c;
                    let _e406 = w;
                    s_1 = (_e405 * _e406);
                    loop {
                        let _e411 = i_2;
                        if !((_e411 < 22i)) {
                            break;
                        }
                        {
                            let _e418 = i_2;
                            a_1 = (f32(_e418) * 2.39996f);
                            let _e423 = i_2;
                            let _e430 = co;
                            let _e434 = fr;
                            r_1 = (((sqrt((f32(_e423) + 0.6f)) / 4.7f) * _e430) * mix(0.0048f, 0.0031f, _e434));
                            let _e438 = u_1;
                            let _e439 = a_1;
                            let _e441 = asp;
                            let _e443 = a_1;
                            let _e446 = r_1;
                            q_2 = (_e438 + (vec2<f32>((cos(_e439) / _e441), sin(_e443)) * _e446));
                            let _e450 = q_2;
                            let _e451 = fl(_e450);
                            let _e453 = textureSampleLevel(T_t, S_t, _e451, 0f);
                            let _e455 = lin(_e453.w);
                            zz = _e455;
                            let _e457 = focus;
                            let _e460 = zz;
                            let _e462 = focus;
                            let _e463 = z_2;
                            let _e466 = z_2;
                            let _e467 = focus;
                            k = ((step((_e457 + 0.9f), _e460) * step(_e462, _e463)) + step(_e466, _e467));
                            let _e471 = q_2;
                            let _e472 = fl(_e471);
                            let _e473 = co;
                            let _e476 = fr;
                            let _e479 = textureSampleLevel(T_t, S_t, _e472, (_e473 * mix(0.8f, 0.45f, _e476)));
                            v4_ = _e479;
                            let _e481 = v4_;
                            v = _e481.xyz;
                            let _e484 = fr;
                            if (_e484 > 0.5f) {
                                let _e487 = k;
                                let _e490 = v4_;
                                k = (_e487 * max(0f, (1f - (_e490.w * 1.6f))));
                            }
                            let _e497 = k;
                            let _e499 = v;
                            let _e510 = fr;
                            k = (_e497 * (1f + ((max((dot(_e499, vec3(0.33f)) - 0.7f), 0f) * 2.5f) * (1f - (_e510 * 0.8f)))));
                            let _e517 = s_1;
                            let _e518 = v;
                            let _e519 = k;
                            s_1 = (_e517 + (_e518 * _e519));
                            let _e522 = w;
                            let _e523 = k;
                            w = (_e522 + _e523);
                            let _e525 = nf;
                            let _e526 = zz;
                            nf = (_e525 + step(_e526, 250f));
                        }
                        continuing {
                            let _e415 = i_2;
                            i_2 = (_e415 + 1i);
                        }
                    }
                    let _e532 = co;
                    co = smoothstep(0.03f, 0.2f, _e532);
                    let _e534 = fr;
                    let _e537 = z_2;
                    if ((_e534 > 0.5f) && (_e537 > 250f)) {
                        let _e541 = co;
                        let _e544 = nf;
                        co = (_e541 * smoothstep(0f, 4f, _e544));
                    }
                    let _e547 = c;
                    let _e548 = s_1;
                    let _e549 = w;
                    let _e552 = part;
                    if _e552 {
                        local_2 = 1f;
                    } else {
                        let _e554 = co;
                        local_2 = _e554;
                    }
                    let _e556 = local_2;
                    c = mix(_e547, (_e548 / vec3(_e549)), vec3(_e556));
                }
            }
        }
    }
    let _e559 = part;
    if _e559 {
        let _e560 = c;
        let _e561 = c0_;
        let _e565 = cov;
        c = mix(_e560, _e561.xyz, vec3(smoothstep(0f, 0.4f, _e565)));
    }
    let _e569 = u_1;
    let _e570 = fl(_e569);
    let _e572 = textureSampleLevel(T_t, S_t, _e570, 3f);
    let _e576 = u_1;
    let _e577 = fl(_e576);
    let _e579 = textureSampleLevel(T_t, S_t, _e577, 4.5f);
    let _e584 = u_1;
    let _e585 = fl(_e584);
    let _e587 = textureSampleLevel(T_t, S_t, _e585, 6f);
    g = (((_e572.xyz * 0.4f) + (_e579.xyz * 0.35f)) + (_e587.xyz * 0.25f));
    let _e593 = fr;
    if (_e593 > 0.5f) {
        {
            let _e596 = c;
            let _e597 = g;
            c = (_e596 + (max((_e597 - vec3(0.86f)), vec3(0f)) * 0.42f));
        }
    } else {
        {
            let _e607 = c;
            let _e608 = g;
            let _e617 = n;
            c = (_e607 + (max((_e608 - vec3(0.58f)), vec3(0f)) * mix(0.42f, 0.8f, _e617)));
            let _e621 = c;
            let _e622 = g;
            c = mix(_e621, _e622, vec3(0.05f));
            let _e626 = c;
            let _e632 = dof;
            let _e635 = n;
            c = pow(max(_e626, vec3(0f)), vec3(mix(mix(0.96f, 0.79f, _e632), 1f, _e635)));
            let _e639 = c;
            l = dot(_e639, vec3<f32>(0.3f, 0.59f, 0.11f));
            let _e649 = c;
            let _e651 = c;
            gn = smoothstep(-0.16f, 0f, (_e649.y - _e651.x));
            let _e657 = c;
            let _e659 = c;
            let _e661 = c;
            let _e664 = c;
            let _e669 = gn;
            let _e673 = dof;
            let _e676 = n;
            c.z = (_e657.z + ((max((min(_e659.x, _e661.y) - _e664.z), 0f) * _e669) * mix(mix(0.17f, 0.12f, _e673), 0.03f, _e676)));
            let _e680 = l;
            let _e682 = c;
            let _e685 = dof;
            let _e688 = n;
            c = mix(vec3(_e680), _e682, vec3(mix(1.2f, 1.16f, max((_e685 * 0.6f), _e688))));
            let _e693 = c;
            let _e702 = dof;
            let _e711 = l;
            let _e717 = n;
            c = (_e693 * mix(mix(mix(vec3<f32>(0.82f, 0.98f, 1.2f), vec3<f32>(0.76f, 0.84f, 1.36f), vec3(_e702)), vec3<f32>(1.04f, 1.01f, 0.955f), vec3(smoothstep(0.04f, 0.42f, _e711))), vec3(1f), vec3((_e717 * 0.6f))));
            let _e723 = c;
            let _e725 = c;
            c = (_e723 / (vec3(1f) + (max((_e725 - vec3(0.7f)), vec3(0f)) * 0.6f)));
            {
                let _e737 = c;
                s_2 = sqrt(clamp(dot(_e737, vec3<f32>(0.3f, 0.59f, 0.11f)), 0.0001f, 1f));
                let _e748 = s_2;
                let _e749 = s_2;
                let _e750 = s_2;
                let _e754 = s_2;
                let _e760 = n;
                let _e761 = dof;
                q_3 = mix(_e748, ((_e749 * _e750) * (3f - (2f * _e754))), mix(0.5f, 0.25f, max(_e760, (_e761 * 0.7f))));
                let _e768 = c;
                let _e769 = q_3;
                let _e770 = q_3;
                let _e772 = s_2;
                let _e773 = s_2;
                c = (_e768 * (min(((_e769 * _e770) / (_e772 * _e773)), 1.35f) * 1.03f));
            }
        }
    }
    let _e781 = u_1;
    q_4 = (_e781 - vec2(0.5f));
    let _e786 = c;
    let _e788 = q_4;
    let _e789 = q_4;
    let _e794 = fr;
    c = (_e786 * (1f - ((dot(_e788, _e789) * 0.3f) * (1f - _e794))));
    let _e799 = sl;
    if (_e799 > 0.01f) {
        {
            let _e802 = q_4;
            let _e803 = asp;
            w_1 = (_e802 * vec2<f32>(_e803, 1f));
            let _e808 = w_1;
            let _e810 = w_1;
            a_2 = (atan2(_e808.y, _e810.x) * 22f);
            let _e816 = a_2;
            i_3 = floor(_e816);
            let _e819 = i_3;
            let _e822 = tm;
            h = fract((sin(((_e819 * 91.7f) + (floor((_e822 * 18f)) * 7.3f))) * 4375.5f));
            let _e834 = w_1;
            r_2 = length(_e834);
            let _e837 = a_2;
            e_1 = abs((fract(_e837) - 0.5f));
            let _e843 = c;
            let _e848 = sl;
            let _e850 = h;
            let _e854 = h;
            let _e859 = r_2;
            let _e862 = e_1;
            let _e864 = h;
            let _e868 = r_2;
            c = mix(_e843, vec3<f32>(1f, 0.98f, 0.9f), vec3((((_e848 * step(0.52f, _e850)) * smoothstep((0.34f + (_e854 * 0.3f)), 0.95f, _e859)) * step(_e862, ((0.42f * _e864) * smoothstep(0.3f, 1f, _e868))))));
        }
    }
    let _e875 = c;
    let _e880 = fl_1;
    c = mix(_e875, vec3<f32>(1f, 0.97f, 0.86f), vec3(_e880));
    let _e883 = c;
    c = clamp(_e883, vec3(0f), vec3(1f));
    let _e889 = c;
    let _e893 = c;
    let _e907 = c;
    let _e910 = mix((_e889 * 12.92f), ((1.055f * pow(max(_e893, vec3(0.00001f)), vec3(0.41666666f))) - vec3(0.055f)), step(vec3(0.0031308f), _e907));
    pc_fragColor = vec4<f32>(_e910.x, _e910.y, _e910.z, 1f);
    return;
}

fn main_2() {
    let _e18 = global.u[0];
    px = _e18.xy;
    let _e22 = global.u[0];
    lv = _e22.z;
    let _e26 = global.u[0];
    n = _e26.w;
    let _e30 = global.u[1];
    focus = _e30.x;
    let _e34 = global.u[1];
    sl = _e34.y;
    let _e38 = global.u[1];
    fl_1 = _e38.z;
    let _e42 = global.u[1];
    tm = _e42.w;
    let _e46 = global.u[2];
    asp = _e46.x;
    let _e50 = global.u[2];
    dof = _e50.y;
    let _e54 = global.u[2];
    fr = _e54.z;
    main_1();
    return;
}

@fragment
fn main(@location(0) u: vec2<f32>) -> FragmentOutput {
    u_1 = u;
    main_2();
    let _e33 = pc_fragColor;
    return FragmentOutput(_e33);
}
