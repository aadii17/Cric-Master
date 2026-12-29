@group(0) @binding(0) var tx: texture_2d<f32>;
@group(0) @binding(1) var sm: sampler;
struct V { @builtin(position) p: vec4<f32>, @location(0) u: vec2<f32> }
@vertex fn vs_main(@builtin(vertex_index) i: u32) -> V { var q = array<vec2<f32>,3>(vec2<f32>(-1.,-1.), vec2<f32>(3.,-1.), vec2<f32>(-1.,3.)); var o: V; o.p = vec4<f32>(q[i], 0., 1.); o.u = vec2<f32>(q[i].x*.5+.5, .5-q[i].y*.5); return o; }
@fragment fn fs_main(i: V) -> @location(0) vec4<f32> { return textureSampleLevel(tx, sm, i.u, 0.); }
