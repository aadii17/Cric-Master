@group(0) @binding(0) var a: texture_2d<f32>;
@group(0) @binding(1) var b: texture_2d<f32>;
@vertex fn vs_main(@builtin(vertex_index) i: u32) -> @builtin(position) vec4<f32> { var q = array<vec2<f32>,3>(vec2<f32>(-1.,-1.), vec2<f32>(3.,-1.), vec2<f32>(-1.,3.)); return vec4<f32>(q[i], 0., 1.); }
@fragment fn fs_main(@builtin(position) p: vec4<f32>) -> @location(0) vec4<f32> { let c = vec2<i32>(p.xy); return vec4<f32>(textureLoad(a, c, 0).rgb, textureLoad(b, c, 0).r); }
