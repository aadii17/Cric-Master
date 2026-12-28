// Final picture: brush-stroke filter, soft glow, warm grade. Players stay crisper than the scenery.
import * as THREE from 'three';
export class Paint {
  constructor(r) { this.lock = false; this.res = 1; this.dof = 0; this.lines = 0; this.flash = 0;
    this.r = r; const gl = r.getContext(), x = gl.getExtension('WEBGL_debug_renderer_info'), gpu = x ? gl.getParameter(x.UNMASKED_RENDERER_WEBGL) : ''; this.level = /nvidia|geforce|radeon rx|apple m|arc/i.test(gpu) ? 3 : 2; this.slow = 0; this.rt = new THREE.WebGLRenderTarget(4, 4, { type: THREE.HalfFloatType, samples: this.level > 2 ? 4 : 2, generateMipmaps: true, minFilter: THREE.LinearMipmapLinearFilter, depthTexture: new THREE.DepthTexture(4, 4) });
    this.m = new THREE.ShaderMaterial({ depthTest: false, depthWrite: false, defines: this.level > 2 ? { R: 3, AO: 1 } : { R: 3 }, uniforms: { t: { value: this.rt.texture }, d: { value: this.rt.depthTexture }, px: { value: new THREE.Vector2() }, n: { value: 0 }, near: { value: 0.1 }, far: { value: 500 }, focus: { value: 24 }, sl: { value: 0 }, fl: { value: 0 }, tm: { value: 0 }, asp: { value: 1.7 }, dof: { value: 0 } }, vertexShader: 'varying vec2 u;void main(){u=uv;gl_Position=vec4(position.xy,0.,1.);}',
      fragmentShader: `varying vec2 u;uniform sampler2D t,d;uniform vec2 px;uniform float n,near,far,focus,sl,fl,tm,asp,dof;
      float lin(float z){return near*far/(far-z*(far-near));}
      vec3 kuwa(float s){vec3 best=vec3(0.);float bv=1e9;for(int k=0;k<4;k++){vec2 g=vec2(k==0||k==2?-1.:1.,k<2?-1.:1.);vec3 a=vec3(0.),b=vec3(0.);float c=0.;for(int i=0;i<2;i++)for(int j=0;j<2;j++){vec3 q=min(textureLod(t,u+g*(vec2(float(i),float(j))*2.+.5)*px*s,0.).rgb,vec3(1.6));a+=q;b+=q*q;c+=1.;}a/=c;b=abs(b/c-a*a);float v=b.r+b.g+b.b;if(v<bv){bv=v;best=a;}}return best;}
      void main(){float z=lin(texture2D(d,u).r);float away=smoothstep(focus+5.,focus+20.,z);vec3 c=textureLod(t,u,0.).rgb;
      #if R>0
      if(away>.02&&dof<.5){vec3 k=kuwa(.8);c=mix(c,k,.42*away);}
      #endif
      #if R>1
      { float s=1.3+n*.2; vec4 q=vec4(lin(texture2D(d,u+vec2(px.x*s,0.)).r),lin(texture2D(d,u-vec2(px.x*s,0.)).r),lin(texture2D(d,u+vec2(0.,px.y*s)).r),lin(texture2D(d,u-vec2(0.,px.y*s)).r)); float e=max(max(q.x,q.y),max(q.z,q.w))-z; float ink=smoothstep(.07,.2,e/z)*smoothstep(260.,90.,z)*smoothstep(4.,12.,z); c=mix(c,c*vec3(.3,.24,.34),ink*.62); }
      #endif
      #ifdef AO
      { float o=0.; for(int i=0;i<12;i++){float a=float(i)*2.4,r=(2.5+float(i)*1.75)*min(1.6,14./z); float q=lin(texture2D(d,u+vec2(cos(a),sin(a))*px*r).r),f=(z-q)/z; o+=smoothstep(.004,.02,f)*smoothstep(.12,.04,f);} c*=mix(vec3(1.),vec3(.62,.6,.74),o/12.*smoothstep(90.,30.,z)); }
      #endif
      // fine detail back into the brush strokes: every blade and fold keeps a clean edge
      { vec3 b1=textureLod(t,u,1.6).rgb; c=max(c+clamp(c-b1,-.12,.12)*mix(.32,.2,away)*(1.-dof*away),0.); }
      // bright air between us and the far side of town
      c=mix(c,vec3(.6,.74,.78)*mix(1.,.16,n),smoothstep(mix(80.,34.,dof),190.,z)*(1.-smoothstep(300.,420.,z))*mix(.14,.34,dof));
      // lens blur for the menu: things well behind or in front of the friends go soft, without smearing them
      if(dof>.01){ float co=max(smoothstep(focus+1.2,focus+15.,z),smoothstep(focus-2.,focus-4.6,z)*.8)*dof; if(co>.03){ vec3 s=c; float w=1.; for(int i=0;i<22;i++){ float a=float(i)*2.39996,r=sqrt(float(i)+.6)/4.7*co*.0115; vec2 q=u+vec2(cos(a)/asp,sin(a))*r; float zz=lin(texture2D(d,q).r),k=step(focus+.9,zz)*step(focus,z)+step(z,focus); vec3 v=textureLod(t,q,co*1.6).rgb; k*=1.+max(dot(v,vec3(.33))-.7,0.)*2.5; s+=v*k; w+=k; } c=mix(c,s/w,smoothstep(.03,.2,co)); } }
      vec3 g=textureLod(t,u,3.).rgb*.4+textureLod(t,u,4.5).rgb*.35+textureLod(t,u,6.).rgb*.25;c+=max(g-.58,0.)*mix(.42,.8,n);c=mix(c,g,.05);
      c=pow(max(c,0.),vec3(mix(mix(.86,.78,dof),1.,n)));float l=dot(c,vec3(.3,.59,.11)),gn=smoothstep(-.07,.02,c.g-c.r);c.b+=max(min(c.r,c.g)-c.b,0.)*gn*mix(mix(.3,.24,dof),.03,n);c=mix(vec3(l),c,mix(1.24,1.16,max(dof,n)));c*=mix(mix(vec3(.8,1.,1.2),vec3(1.05,1.01,.9),smoothstep(.04,.42,l)),vec3(1.),n*.6);c=c/(1.+max(c-.7,0.)*.6);
      vec2 q=u-.5;c*=1.-dot(q,q)*.3;if(sl>.01){vec2 w=q*vec2(asp,1.);float a=atan(w.y,w.x)*22.,i=floor(a),h=fract(sin(i*91.7+floor(tm*18.)*7.3)*4375.5),r=length(w),e=abs(fract(a)-.5);c=mix(c,vec3(1.,.98,.9),sl*step(.52,h)*smoothstep(.34+h*.3,.95,r)*step(e,.42*h*smoothstep(.3,1.,r)));}c=mix(c,vec3(1.,.97,.86),fl);c=clamp(c,0.,1.);gl_FragColor=vec4(mix(c*12.92,1.055*pow(max(c,1e-5),vec3(1./2.4))-.055,step(.0031308,c)),1.);
      }` });
    // Last step: the painted frame is rebuilt at the screen's own resolution. Each pixel looks along the nearest edge, so lines stay thin and clean instead of being stretched.
    this.lo = new THREE.WebGLRenderTarget(4, 4, { depthBuffer: false, minFilter: THREE.LinearFilter, magFilter: THREE.LinearFilter });
    this.up = new THREE.ShaderMaterial({ depthTest: false, depthWrite: false, uniforms: { t: { value: this.lo.texture }, sz: { value: new THREE.Vector2(4, 4) }, k: { value: 0.2 } }, vertexShader: this.m.vertexShader, fragmentShader: `varying vec2 u;uniform sampler2D t;uniform vec2 sz;uniform float k;
      float lu(vec3 c){return dot(c,vec3(.3,.59,.11));}
      void main(){vec2 p=u*sz-.5,f=fract(p),b=floor(p)+.5,i=1./sz;
      vec3 c11=texture2D(t,b*i).rgb,c21=texture2D(t,(b+vec2(1.,0.))*i).rgb,c12=texture2D(t,(b+vec2(0.,1.))*i).rgb,c22=texture2D(t,(b+1.)*i).rgb,lo=min(min(c11,c21),min(c12,c22)),hi=max(max(c11,c21),max(c12,c22));
      if(lu(hi-lo)<.045){gl_FragColor=vec4(mix(mix(c11,c21,f.x),mix(c12,c22,f.x),f.y),1.);return;} // flat area: nothing to rebuild
      vec3 c01=texture2D(t,(b+vec2(-1.,0.))*i).rgb,c31=texture2D(t,(b+vec2(2.,0.))*i).rgb,c02=texture2D(t,(b+vec2(-1.,1.))*i).rgb,c32=texture2D(t,(b+vec2(2.,1.))*i).rgb,c10=texture2D(t,(b+vec2(0.,-1.))*i).rgb,c20=texture2D(t,(b+vec2(1.,-1.))*i).rgb,c13=texture2D(t,(b+vec2(0.,2.))*i).rgb,c23=texture2D(t,(b+vec2(1.,2.))*i).rgb;
      float l11=lu(c11),l21=lu(c21),l12=lu(c12),l22=lu(c22);
      vec2 g=mix(mix(vec2(l21-lu(c01),l12-lu(c10)),vec2(lu(c31)-l11,l22-lu(c20)),f.x),mix(vec2(l22-lu(c02),lu(c13)-l11),vec2(lu(c32)-l12,lu(c23)-l21),f.x),f.y);
      float m=length(g),e=smoothstep(.03,.22,m);vec2 n=m>1e-4?g/m:vec2(1.,0.);
      vec3 s=vec3(0.);float w=0.;
      #define T(cc,xx,yy) {vec2 d=vec2(xx,yy)-f;float a=dot(d,n),q=dot(d,vec2(-n.y,n.x));a*=mix(1.,1.28,e);q*=mix(1.,.62,e);float r=min(a*a+q*q,4.);float o=.4*r-1.,h=.25*r-1.;o*=o;h*=h;float v=(1.5625*o-.5625)*h;s+=cc*v;w+=v;}
      T(c11,0.,0.)T(c21,1.,0.)T(c12,0.,1.)T(c22,1.,1.)T(c01,-1.,0.)T(c31,2.,0.)T(c02,-1.,1.)T(c32,2.,1.)T(c10,0.,-1.)T(c20,1.,-1.)T(c13,0.,2.)T(c23,1.,2.)
      vec3 r=s/w,av=(c01+c31+c02+c32+c10+c20+c13+c23)*.125;
      r+=(r-av)*k*(1.-.45*e);vec3 sp=(hi-lo)*.06+.004;gl_FragColor=vec4(clamp(r,lo-sp,hi+sp),1.);}` });
    this.scene = new THREE.Scene(); this.scene.add(new THREE.Mesh(new THREE.PlaneGeometry(2, 2), this.m)); this.cam = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1); this.scene.children[0].frustumCulled = false;
  }
  size() { const w = innerWidth, h = innerHeight, L = this.level, fit = c => Math.min(devicePixelRatio, 2, Math.sqrt(c / (w * h))), p = fit([0.6e6, 0.95e6, 1.4e6, 3.7e6][L] * this.res), o = Math.max(p, fit([1e6, 2.1e6, 2.1e6, 8.3e6][L])); this.r.setPixelRatio(o); this.r.setSize(w, h, false); const W = Math.max(2, w * p | 0), H = Math.max(2, h * p | 0); this.rt.setSize(W, H); this.lo.setSize(W, H); this.up.uniforms.sz.value.set(W, H); this.m.uniforms.px.value.set(1 / W, 1 / H); }
  // if the computer cannot keep up: first draw slightly fewer pixels, and only then drop a level of detail
  set(l, lock) { this.lock = lock; if (this.res < 1) { this.res = 1; if (l === this.level) this.size(); } if (l === this.level) return; this.level = l; this.slow = -2; this.avg = 0.016; this.m.defines.R = [0, 2, 3, 3][l]; if (l > 2) this.m.defines.AO = 1; else delete this.m.defines.AO; this.rt.samples = l > 2 ? 4 : l > 1 ? 2 : 0; this.rt.dispose(); this.m.needsUpdate = true; this.size(); }
  watch(dt) { if (this.lock) return; this.avg = (this.avg ?? 0.016) + (Math.min(dt, 0.06) - (this.avg ?? 0.016)) * 0.03; this.slow = this.avg > 0.0188 ? this.slow + dt : Math.max(0, this.slow - dt); if (this.slow > 1.8 && this.res > 0.65) { this.res *= 0.78; this.slow = -1; this.avg = 0.016; this.size(); return; } if (this.slow > 2.5 && this.level > 0) { this.set(this.level - 1, false); return this.level; } }
  render(scene, cam, focus, night) { const u = this.m.uniforms; u.focus.value = focus; u.n.value = night; u.near.value = cam.near; u.far.value = cam.far; u.sl.value = this.lines; u.fl.value = this.flash; u.tm.value = performance.now() / 1000 % 100; u.asp.value = cam.aspect; u.dof.value = this.dof || 0; this.r.setRenderTarget(this.rt); this.r.render(scene, cam); const i = this.r.info.render; this.stats = { calls: i.calls, tris: i.triangles }; const q = this.scene.children[0]; q.material = this.m; this.r.setRenderTarget(this.lo); this.r.render(this.scene, this.cam); q.material = this.up; this.r.setRenderTarget(null); this.r.render(this.scene, this.cam); }
}
