/**
 * Three.js GPU-accelerated procedural geometry & generative AV engine:
 * - GPU GLSL Vertex Shaders (onBeforeCompile & ShaderMaterial) for mesh, obsidian, kinetic core,
 *   24,000-point torus pointcloud, and 64x64 wireframe terrain (zero CPU vertex loops).
 * - Post-processing pipeline via EffectComposer + UnrealBloomPass + OutputPass.
 * - 8 render modes & 16 presets mirroring Cycling '74 Max 9 / Jitter patches.
 */

import * as THREE from "three";
import { OrbitControls } from "three/addons/controls/OrbitControls.js";
import { mergeVertices } from "three/addons/utils/BufferGeometryUtils.js";
import { EffectComposer } from "three/addons/postprocessing/EffectComposer.js";
import { RenderPass } from "three/addons/postprocessing/RenderPass.js";
import { UnrealBloomPass } from "three/addons/postprocessing/UnrealBloomPass.js";
import { OutputPass } from "three/addons/postprocessing/OutputPass.js";

export const PRESETS = {
  cyber_crystal: {
    label: "Cyber Crystal",
    track: "crystal_fm",
    mode: "mesh",
    shape: "icosphere",
    waveFreq: 2.8,
    twist: 0.35,
    dimples: 0.12,
    roughness: 0.22,
    metalness: 0.52,
    color: "#38b6ff",
    emissive: "#0c3b66",
    wireColor: "#38f0ff",
    wireframe: true,
    tempo: 220,
    speed: 0.85,
  },
  neon_torus: {
    label: "Neon Torus",
    track: "kinetic_arp",
    mode: "mesh",
    shape: "torus",
    waveFreq: 4.4,
    twist: 1.35,
    dimples: 0.16,
    roughness: 0.16,
    metalness: 0.65,
    color: "#f43f8e",
    emissive: "#4a0e38",
    wireColor: "#ff79c6",
    wireframe: true,
    tempo: 165,
    speed: 1.2,
  },
  liquid_gold: {
    label: "Liquid Gold",
    track: "liquid_ambient",
    mode: "mesh",
    shape: "sphere",
    waveFreq: 2.0,
    twist: 0.6,
    dimples: 0.06,
    roughness: 0.14,
    metalness: 0.82,
    color: "#f6b93b",
    emissive: "#472c05",
    wireColor: "#fde047",
    wireframe: false,
    tempo: 310,
    speed: 0.55,
  },
  glitch_monolith: {
    label: "Glitch Monolith",
    track: "cyber_glitch",
    mode: "mesh",
    shape: "cube",
    waveFreq: 6.2,
    twist: 2.0,
    dimples: 0.24,
    roughness: 0.28,
    metalness: 0.58,
    color: "#10e88a",
    emissive: "#063b24",
    wireColor: "#6ee7b7",
    wireframe: true,
    tempo: 130,
    speed: 1.55,
  },
  zen_porcelain: {
    label: "Zen Porcelain",
    track: "liquid_ambient",
    mode: "mesh",
    shape: "icosahedron",
    waveFreq: 1.6,
    twist: 0.15,
    dimples: 0.09,
    roughness: 0.10,
    metalness: 0.14,
    color: "#eef2ff",
    emissive: "#1e293b",
    wireColor: "#94a3b8",
    wireframe: false,
    tempo: 420,
    speed: 0.35,
  },
  jitter_kinetic_av: {
    label: "Jitter Kinetic AV",
    track: "kinetic_arp",
    mode: "kinetic",
    shape: "icosphere",
    waveFreq: 3.4,
    twist: 0.85,
    dimples: 0.14,
    roughness: 0.20,
    metalness: 0.72,
    color: "#60a5fa",
    emissive: "#1e1b4b",
    wireColor: "#38bdf8",
    wireframe: true,
    tempo: 185,
    speed: 1.05,
  },
  jitter_pointcloud_02: {
    label: "Pointcloud 02",
    track: "cosmic_particles",
    mode: "pointcloud",
    shape: "torus",
    waveFreq: 3.8,
    twist: 1.15,
    dimples: 0.15,
    roughness: 0.20,
    metalness: 0.4,
    color: "#22d3ee",
    emissive: "#164e63",
    wireColor: "#c084fc",
    wireframe: true,
    tempo: 195,
    speed: 0.9,
  },
  jitter_swarm_01: {
    label: "Swarm 01",
    track: "obsidian_dub",
    mode: "swarm",
    gridSize: 16,
    hasCore: false,
    palette: ["#38bdf8", "#818cf8", "#e879f9"],
    waveFreq: 2.6,
    twist: 0.45,
    dimples: 0.16,
    roughness: 0.24,
    metalness: 0.76,
    color: "#38bdf8",
    emissive: "#0f172a",
    wireColor: "#7dd3fc",
    wireframe: false,
    tempo: 205,
    speed: 0.9,
  },
  jitter_swarm_02_pro: {
    label: "Swarm 02 Pro",
    track: "kinetic_arp",
    mode: "swarm",
    gridSize: 18,
    hasCore: false,
    palette: ["#f43f8e", "#a855f7", "#38bdf8"],
    waveFreq: 3.5,
    twist: 1.1,
    dimples: 0.22,
    roughness: 0.15,
    metalness: 0.85,
    color: "#f43f8e",
    emissive: "#3b0764",
    wireColor: "#f472b6",
    wireframe: false,
    tempo: 170,
    speed: 1.15,
  },
  jitter_swarm_03_ultimate: {
    label: "Swarm 03 Ultimate",
    track: "obsidian_dub",
    mode: "swarm",
    gridSize: 16,
    hasCore: true,
    palette: ["#22d3ee", "#f43f8e", "#f59e0b"],
    waveFreq: 4.1,
    twist: 1.35,
    dimples: 0.20,
    roughness: 0.18,
    metalness: 0.82,
    color: "#22d3ee",
    emissive: "#0e7490",
    wireColor: "#f472b6",
    wireframe: true,
    tempo: 155,
    speed: 1.25,
  },
  jitter_swarm_pure: {
    label: "Swarm Pure",
    track: "liquid_ambient",
    mode: "swarm",
    gridSize: 14,
    hasCore: false,
    palette: ["#e2e8f0", "#38bdf8", "#94a3b8"],
    waveFreq: 2.1,
    twist: 0.25,
    dimples: 0.11,
    roughness: 0.18,
    metalness: 0.65,
    color: "#e2e8f0",
    emissive: "#1e293b",
    wireColor: "#bae6fd",
    wireframe: false,
    tempo: 260,
    speed: 0.7,
  },
  jitter_terrain_04: {
    label: "Terrain 04",
    track: "cyber_glitch",
    mode: "terrain",
    waveFreq: 3.2,
    twist: 0.3,
    dimples: 0.22,
    roughness: 0.30,
    metalness: 0.50,
    color: "#10e88a",
    emissive: "#064e3b",
    wireColor: "#34d399",
    wireframe: true,
    tempo: 190,
    speed: 0.95,
  },
  jitter_vsynth_03: {
    label: "VSynth 03",
    track: "cyber_glitch",
    mode: "vsynth",
    waveFreq: 3.6,
    twist: 0.95,
    dimples: 0.18,
    roughness: 0.20,
    metalness: 0.20,
    color: "#c084fc",
    emissive: "#4c1d95",
    wireColor: "#38bdf8",
    wireframe: false,
    tempo: 160,
    speed: 1.1,
  },
  obsidian_torus: {
    label: "Obsidian Torus",
    track: "obsidian_dub",
    mode: "obsidian",
    shape: "torus",
    waveFreq: 3.0,
    twist: 0.9,
    dimples: 0.18,
    roughness: 0.08,
    metalness: 0.92,
    color: "#1e1b2e",
    emissive: "#3b0764",
    wireColor: "#a855f7",
    wireframe: true,
    tempo: 210,
    speed: 0.8,
  },
  organic_matter: {
    label: "Organic Matter",
    track: "liquid_ambient",
    mode: "mesh",
    shape: "sphere",
    waveFreq: 2.4,
    twist: 0.4,
    dimples: 0.25,
    roughness: 0.16,
    metalness: 0.35,
    color: "#0dd9ff",
    emissive: "#2e1065",
    wireColor: "#c084fc",
    wireframe: false,
    tempo: 280,
    speed: 0.65,
  },
  particle_field: {
    label: "Particle Field",
    track: "cosmic_particles",
    mode: "particles",
    waveFreq: 3.0,
    twist: 0.7,
    dimples: 0.20,
    roughness: 0.20,
    metalness: 0.5,
    color: "#38bdf8",
    emissive: "#312e81",
    wireColor: "#e879f9",
    wireframe: true,
    tempo: 175,
    speed: 1.0,
  },
};

/* ============================================================================
   GLSL Shaders — GPU Vertex Deformation, 24k Pointcloud, Terrain & VSynth
   ============================================================================ */

const MESH_DEFORM_GLSL = /* glsl */ `
  uniform float uTime;
  uniform float uWaveFreq;
  uniform float uWaveAmp;
  uniform float uDimpleAmt;
  uniform float uTwistAngle;
  uniform float uUseRadial;

  vec3 deformJitter(vec3 p, vec3 n) {
    vec3 dir = mix(n, normalize(p + vec3(0.0001)), uUseRadial);
    float dist = length(p);
    float wave = sin(dist * uWaveFreq - uTime + p.y * 1.3) * uWaveAmp;
    float dimple = sin(p.x * 6.0 + uTime * 0.5) * cos(p.y * 6.0) * sin(p.z * 6.0) * uDimpleAmt;
    vec3 q = p + dir * (wave + dimple);
    if (uTwistAngle > 0.001) {
      float a = q.y * uTwistAngle * 0.65;
      float c = cos(a);
      float s = sin(a);
      q = vec3(q.x * c - q.z * s, q.y, q.x * s + q.z * c);
    }
    return q;
  }
`;

const POINTCLOUD_VERT = /* glsl */ `
  attribute vec3 aColor;
  varying vec3 vColor;
  uniform float uTime;
  uniform float uWaveFreq;
  uniform float uWaveAmp;
  uniform float uDimpleAmt;
  uniform float uTwistAngle;
  uniform float uPointSize;

  void main() {
    vColor = aColor;
    vec3 p = position;
    vec3 n = normal;
    float wave = sin(p.x * uWaveFreq + p.y * uWaveFreq - uTime) * uWaveAmp;
    float dimp = cos(p.z * 7.0 + uTime) * uDimpleAmt;
    vec3 q = p + n * (wave + dimp);

    if (uTwistAngle > 0.001) {
      float a = q.y * uTwistAngle * 0.55;
      float c = cos(a);
      float s = sin(a);
      q = vec3(q.x * c - q.z * s, q.y, q.x * s + q.z * c);
    }

    vec4 mvPos = modelViewMatrix * vec4(q, 1.0);
    gl_Position = projectionMatrix * mvPos;
    gl_PointSize = clamp(uPointSize * (4.2 / max(1.0, -mvPos.z)), 1.5, 10.0);
  }
`;

const POINTCLOUD_FRAG = /* glsl */ `
  varying vec3 vColor;
  void main() {
    float d = length(gl_PointCoord - vec2(0.5));
    float alpha = smoothstep(0.5, 0.08, d);
    if (alpha < 0.02) discard;
    gl_FragColor = vec4(vColor * 1.15, alpha * 0.85);
  }
`;

const VSYNTH_VERT = /* glsl */ `
  varying vec2 vUv;
  uniform float uTime;
  uniform float uSub;
  void main() {
    vUv = uv;
    vec3 pos = position;
    pos.z += sin(uv.x * 6.2831 + uTime * 1.4) * (0.06 + uSub * 0.16);
    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos, 1.0);
  }
`;

const VSYNTH_FRAG = /* glsl */ `
  varying vec2 vUv;
  uniform float uTime;
  uniform float uWaveFreq;
  uniform float uTwist;
  uniform float uDimples;
  uniform float uSub;
  uniform float uFm;

  float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
  }

  float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
  }

  float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++) {
      v += a * noise(p);
      p = p * 2.03 + vec2(1.7, 9.2);
      a *= 0.5;
    }
    return v;
  }

  vec3 palette(float t) {
    vec3 a = vec3(0.45, 0.25, 0.65);
    vec3 b = vec3(0.45, 0.45, 0.45);
    vec3 c = vec3(1.0, 1.0, 1.0);
    vec3 d = vec3(0.10, 0.42, 0.72);
    return a + b * cos(6.28318 * (c * t + d));
  }

  void main() {
    vec2 uv = vUv * 2.0 - 1.0;
    uv.x *= 1.65;

    float r = length(uv);
    float ang = atan(uv.y, uv.x) + r * uTwist * 0.45;
    vec2 p = vec2(cos(ang), sin(ang)) * r * (0.9 + uWaveFreq * 0.28);

    vec2 q = vec2(
      fbm(p + vec2(uTime * 0.25, -uTime * 0.18)),
      fbm(p + vec2(5.2, 1.3) - uTime * 0.2)
    );

    float f = fbm(p + (2.0 + uDimples * 6.0) * q + vec2(uTime * 0.15));
    float edge = abs(dFdx(f)) + abs(dFdy(f));
    float sobel = smoothstep(0.015, 0.09, edge * (2.5 + uFm * 6.0));

    vec3 col = palette(f * 1.4 + uTime * 0.08 + uSub * 0.35);
    col = mix(col * 0.75, vec3(0.22, 0.85, 1.0), sobel * 0.85);
    col += vec3(0.95, 0.35, 0.85) * pow(max(0.0, f), 3.0) * (0.5 + uSub * 1.2);

    float scan = 0.94 + 0.06 * sin(vUv.y * 220.0 + uTime * 8.0);
    float vig = smoothstep(1.35, 0.25, length(vUv * 2.0 - 1.0));
    gl_FragColor = vec4(col * scan * (0.55 + 0.45 * vig), 0.96);
  }
`;

export class JitterWebVisualEngine {
  constructor(canvas) {
    this.canvas = canvas;
    this.currentPresetKey = "cyber_crystal";
    this.params = {
      ...PRESETS.cyber_crystal,
      bloom: window.innerWidth > 860,
    };
    this.smoothParams = {
      waveFreq: this.params.waveFreq,
      twist: this.params.twist,
      dimples: this.params.dimples,
      roughness: this.params.roughness,
      metalness: this.params.metalness,
      speed: this.params.speed,
    };
    this.targetColor = new THREE.Color(this.params.color);
    this.targetEmissive = new THREE.Color(this.params.emissive);
    this.targetWireColor = new THREE.Color(this.params.wireColor);

    this.scene = new THREE.Scene();
    this.camera = new THREE.PerspectiveCamera(42, window.innerWidth / window.innerHeight, 0.1, 100);
    this.camera.position.set(0.55, 0.25, 4.15);

    this.renderer = new THREE.WebGLRenderer({
      canvas,
      antialias: true,
      alpha: true,
      powerPreference: "high-performance",
    });
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    this.renderer.setSize(window.innerWidth, window.innerHeight);
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.12;

    // Post-processing: EffectComposer + subtle UnrealBloomPass + OutputPass
    this.composer = new EffectComposer(this.renderer);
    this.composer.addPass(new RenderPass(this.scene, this.camera));
    this.bloomPass = new UnrealBloomPass(
      new THREE.Vector2(window.innerWidth, window.innerHeight),
      0.38, // subtle gallery-grade strength
      0.55, // soft radius
      0.34  // threshold so dark UI/background stays clean
    );
    this.composer.addPass(this.bloomPass);
    this.composer.addPass(new OutputPass());

    this.controls = new OrbitControls(this.camera, canvas);
    this.controls.enableDamping = true;
    this.controls.dampingFactor = 0.06;
    this.controls.enablePan = false;
    this.controls.minDistance = 2.2;
    this.controls.maxDistance = 8.5;
    this.controls.autoRotate = true;
    this.controls.autoRotateSpeed = 0.7;

    this._setupLights();
    this._setupParticles();

    // Shared GPU vertex uniforms
    this.gpuUniforms = {
      uTime: { value: 0 },
      uWaveFreq: { value: this.params.waveFreq },
      uWaveAmp: { value: 0.08 },
      uDimpleAmt: { value: this.params.dimples },
      uTwistAngle: { value: this.params.twist },
      uUseRadial: { value: 1.0 },
    };

    this.terrainUniforms = {
      uTime: { value: 0 },
      uWaveFreq: { value: 3.0 },
      uWaveAmp: { value: 0.25 },
      uRidge: { value: 0.45 },
    };

    this.sculptureGroup = new THREE.Group();
    this.scene.add(this.sculptureGroup);

    this.mainMat = this._createGpuDeformStandardMaterial();
    this.wireMat = this._createGpuDeformWireMaterial();

    // Mode-specific runtime state
    this.activeMode = null;
    this.activeObjects = [];
    this.mainMesh = null;
    this.wireMesh = null;

    this.swarmMesh = null;
    this.swarmMeta = null;
    this.swarmMat = null;
    this._dummy = new THREE.Object3D();

    this.pointCloud = null;
    this.pointCloudMat = null;

    this.terrainMesh = null;
    this.terrainMat = null;

    this.vsynthMat = null;
    this.vsynthMesh = null;

    this.obsidianInner = null;
    this.obsidianDust = null;

    this.pfPoints = null;
    this.pfPos = null;
    this.pfVel = null;

    this._buildMode();
    this._updateLayoutOffset();

    this.time = 0;
    this.visSub = 0;
    this.visFm = 0;
    window.addEventListener("resize", () => this._onResize());
  }

  _createGpuDeformStandardMaterial() {
    const mat = new THREE.MeshStandardMaterial({
      color: new THREE.Color(this.params.color),
      emissive: new THREE.Color(this.params.emissive),
      emissiveIntensity: 0.65,
      roughness: this.params.roughness,
      metalness: this.params.metalness,
      flatShading: false,
    });
    const uniforms = this.gpuUniforms;
    mat.onBeforeCompile = (shader) => {
      Object.assign(shader.uniforms, uniforms);
      shader.vertexShader = shader.vertexShader
        .replace("#include <common>", `#include <common>\n${MESH_DEFORM_GLSL}`)
        .replace(
          "#include <beginnormal_vertex>",
          `#include <beginnormal_vertex>
           vec3 defP = deformJitter(position, objectNormal);
           vec3 tang = normalize(cross(abs(objectNormal.y) < 0.9 ? vec3(0.0, 1.0, 0.0) : vec3(1.0, 0.0, 0.0), objectNormal));
           vec3 bitang = cross(objectNormal, tang);
           float eps = 0.02;
           vec3 defT = deformJitter(position + tang * eps, objectNormal);
           vec3 defB = deformJitter(position + bitang * eps, objectNormal);
           objectNormal = normalize(cross(defB - defP, defT - defP));`
        )
        .replace("#include <begin_vertex>", `vec3 transformed = defP;`);
    };
    mat.customProgramCacheKey = () => "jitter-gpu-pbr-v1";
    return mat;
  }

  _createGpuDeformWireMaterial() {
    const mat = new THREE.MeshBasicMaterial({
      color: new THREE.Color(this.params.wireColor),
      wireframe: true,
      transparent: true,
      opacity: 0.24,
      blending: THREE.AdditiveBlending,
      depthWrite: false,
    });
    const uniforms = this.gpuUniforms;
    mat.onBeforeCompile = (shader) => {
      Object.assign(shader.uniforms, uniforms);
      shader.vertexShader = shader.vertexShader
        .replace("#include <common>", `#include <common>\n${MESH_DEFORM_GLSL}`)
        .replace("#include <begin_vertex>", `vec3 transformed = deformJitter(position, normal);`);
    };
    mat.customProgramCacheKey = () => "jitter-gpu-wire-v1";
    return mat;
  }

  _setupLights() {
    const ambient = new THREE.AmbientLight(0x3a486e, 1.15);
    this.scene.add(ambient);

    const key = new THREE.DirectionalLight(0xfff1e0, 2.4);
    key.position.set(-2.5, 3.2, 3.5);
    this.scene.add(key);

    const rim = new THREE.DirectionalLight(0x38bdf8, 2.5);
    rim.position.set(3.5, 1.2, -2.0);
    this.scene.add(rim);

    const fill = new THREE.DirectionalLight(0xf43f8e, 1.8);
    fill.position.set(-3.0, -2.0, -1.5);
    this.scene.add(fill);

    this.pulseLight = new THREE.PointLight(0x38bdf8, 1.4, 10);
    this.pulseLight.position.set(0, 0, 2.4);
    this.scene.add(this.pulseLight);
  }

  _setupParticles() {
    const count = 420;
    const pos = new Float32Array(count * 3);
    for (let i = 0; i < count; i++) {
      const r = 4.5 + Math.random() * 9.0;
      const theta = Math.random() * Math.PI * 2;
      const phi = Math.acos(2 * Math.random() - 1);
      pos[i * 3] = r * Math.sin(phi) * Math.cos(theta);
      pos[i * 3 + 1] = r * Math.sin(phi) * Math.sin(theta);
      pos[i * 3 + 2] = r * Math.cos(phi);
    }
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.BufferAttribute(pos, 3));
    const mat = new THREE.PointsMaterial({
      color: 0xa1a1aa,
      size: 0.028,
      transparent: true,
      opacity: 0.45,
      blending: THREE.AdditiveBlending,
      depthWrite: false,
    });
    this.particles = new THREE.Points(geo, mat);
    this.scene.add(this.particles);
  }

  _clearStage() {
    for (const obj of this.activeObjects) {
      this.sculptureGroup.remove(obj);
      if (obj.geometry) obj.geometry.dispose();
      if (obj.material && obj.material !== this.mainMat && obj.material !== this.wireMat) {
        obj.material.dispose();
      }
    }
    this.activeObjects = [];
    this.mainMesh = null;
    this.wireMesh = null;
    this.swarmMesh = null;
    this.swarmMeta = null;
    this.swarmMat = null;
    this.pointCloud = null;
    this.pointCloudMat = null;
    this.terrainMesh = null;
    this.terrainMat = null;
    this.vsynthMat = null;
    this.vsynthMesh = null;
    this.obsidianInner = null;
    this.obsidianDust = null;
    this.pfPoints = null;
    this.pfPos = null;
    this.pfVel = null;
    this.sculptureGroup.rotation.set(0, 0, 0);
  }

  _createBaseGeometry(shape) {
    switch (shape) {
      case "torus":
        return new THREE.TorusGeometry(0.95, 0.36, 48, 112);
      case "cube":
        return new THREE.BoxGeometry(1.45, 1.45, 1.45, 24, 24, 24);
      case "sphere":
        return new THREE.SphereGeometry(1.12, 56, 40);
      case "icosahedron":
        return mergeVertices(new THREE.IcosahedronGeometry(1.15, 2));
      case "icosphere":
      default:
        return mergeVertices(new THREE.IcosahedronGeometry(1.1, 4));
    }
  }

  _addDeformableMesh(shape, scale = 1.0) {
    const geo = this._createBaseGeometry(shape);
    if (scale !== 1.0) geo.scale(scale, scale, scale);
    geo.computeVertexNormals();

    this.gpuUniforms.uUseRadial.value =
      shape === "cube" || shape === "icosphere" || shape === "icosahedron" ? 1.0 : 0.0;

    this.mainMesh = new THREE.Mesh(geo, this.mainMat);
    this.wireMesh = new THREE.Mesh(geo, this.wireMat);
    this.wireMesh.scale.setScalar(1.036);
    this.wireMesh.visible = this.params.wireframe;

    this.sculptureGroup.add(this.mainMesh, this.wireMesh);
    this.activeObjects.push(this.mainMesh, this.wireMesh);
  }

  _buildMode() {
    this._clearStage();
    const mode = this.params.mode || "mesh";
    this.activeMode = mode;

    if (mode === "mesh") {
      this._addDeformableMesh(this.params.shape || "icosphere");
    } else if (mode === "kinetic") {
      this._addDeformableMesh("icosphere", 0.72);
      const count = 64;
      const boxGeo = new THREE.BoxGeometry(0.16, 0.16, 0.16);
      this.swarmMat = new THREE.MeshStandardMaterial({
        color: 0xffffff,
        emissive: new THREE.Color(this.params.emissive),
        emissiveIntensity: 0.7,
        roughness: 0.2,
        metalness: 0.8,
      });
      this.swarmMesh = new THREE.InstancedMesh(boxGeo, this.swarmMat, count);
      const c1 = new THREE.Color("#38bdf8");
      const c2 = new THREE.Color("#c084fc");
      const tmp = new THREE.Color();
      for (let i = 0; i < count; i++) {
        tmp.lerpColors(c1, c2, i / count);
        this.swarmMesh.setColorAt(i, tmp);
      }
      this.swarmMesh.instanceColor.needsUpdate = true;
      this.swarmMeta = { count, type: "kinetic" };
      this.sculptureGroup.add(this.swarmMesh);
      this.activeObjects.push(this.swarmMesh);
    } else if (mode === "pointcloud") {
      // 24,000 GPU-deformed points (zero CPU loop)
      const count = 24000;
      const pos = new Float32Array(count * 3);
      const norm = new Float32Array(count * 3);
      const col = new Float32Array(count * 3);
      const R = 1.05;
      const r = 0.40;
      const c1 = new THREE.Color("#22d3ee");
      const c2 = new THREE.Color("#c084fc");
      const c3 = new THREE.Color("#f43f8e");
      const tmp = new THREE.Color();

      for (let i = 0; i < count; i++) {
        const u = Math.random() * Math.PI * 2;
        const v = Math.random() * Math.PI * 2;
        const cu = Math.cos(u);
        const su = Math.sin(u);
        const cv = Math.cos(v);
        const sv = Math.sin(v);

        pos[i * 3] = (R + r * cv) * cu;
        pos[i * 3 + 1] = (R + r * cv) * su;
        pos[i * 3 + 2] = r * sv;

        norm[i * 3] = cv * cu;
        norm[i * 3 + 1] = cv * su;
        norm[i * 3 + 2] = sv;

        const t = (Math.sin(u * 2.0 + v) + 1) * 0.5;
        if (t < 0.5) tmp.lerpColors(c1, c2, t * 2);
        else tmp.lerpColors(c2, c3, (t - 0.5) * 2);
        col[i * 3] = tmp.r;
        col[i * 3 + 1] = tmp.g;
        col[i * 3 + 2] = tmp.b;
      }

      const geo = new THREE.BufferGeometry();
      geo.setAttribute("position", new THREE.BufferAttribute(pos, 3));
      geo.setAttribute("normal", new THREE.BufferAttribute(norm, 3));
      geo.setAttribute("aColor", new THREE.BufferAttribute(col, 3));

      this.pointCloudMat = new THREE.ShaderMaterial({
        vertexShader: POINTCLOUD_VERT,
        fragmentShader: POINTCLOUD_FRAG,
        transparent: true,
        blending: THREE.AdditiveBlending,
        depthWrite: false,
        uniforms: {
          uTime: { value: 0 },
          uWaveFreq: { value: this.params.waveFreq },
          uWaveAmp: { value: 0.08 },
          uDimpleAmt: { value: this.params.dimples },
          uTwistAngle: { value: this.params.twist },
          uPointSize: { value: 3.6 },
        },
      });
      this.pointCloud = new THREE.Points(geo, this.pointCloudMat);
      this.sculptureGroup.add(this.pointCloud);
      this.activeObjects.push(this.pointCloud);
    } else if (mode === "swarm") {
      const grid = this.params.gridSize || 16;
      const count = grid * grid;
      const boxGeo = new THREE.BoxGeometry(0.11, 0.11, 0.11);
      this.swarmMat = new THREE.MeshStandardMaterial({
        color: 0xffffff,
        emissive: new THREE.Color(this.params.emissive),
        emissiveIntensity: 0.55,
        roughness: this.params.roughness,
        metalness: this.params.metalness,
        wireframe: this.params.wireframe,
      });
      this.swarmMesh = new THREE.InstancedMesh(boxGeo, this.swarmMat, count);
      const pal = (this.params.palette || ["#38bdf8", "#818cf8", "#e879f9"]).map((h) => new THREE.Color(h));
      const tmp = new THREE.Color();
      let idx = 0;
      for (let gx = 0; gx < grid; gx++) {
        for (let gz = 0; gz < grid; gz++) {
          const u = gx / (grid - 1);
          const v = gz / (grid - 1);
          const mixVal = (u + v) * 0.5;
          if (mixVal < 0.5) tmp.lerpColors(pal[0], pal[1], mixVal * 2);
          else tmp.lerpColors(pal[1], pal[2], (mixVal - 0.5) * 2);
          this.swarmMesh.setColorAt(idx++, tmp);
        }
      }
      this.swarmMesh.instanceColor.needsUpdate = true;
      this.swarmMeta = { grid, count, type: "grid", hasCore: Boolean(this.params.hasCore) };
      this.sculptureGroup.add(this.swarmMesh);
      this.activeObjects.push(this.swarmMesh);

      if (this.params.hasCore) {
        this._addDeformableMesh("icosphere", 0.58);
      }
    } else if (mode === "terrain") {
      // 64x64 GPU-displaced wireframe terrain
      const geo = new THREE.PlaneGeometry(3.2, 3.2, 64, 64);
      geo.rotateX(-Math.PI * 0.42);
      this.terrainMat = new THREE.MeshStandardMaterial({
        color: new THREE.Color(this.params.color),
        emissive: new THREE.Color(this.params.emissive),
        emissiveIntensity: 0.9,
        roughness: 0.3,
        metalness: 0.5,
        wireframe: this.params.wireframe,
      });
      const tUniforms = this.terrainUniforms;
      this.terrainMat.onBeforeCompile = (shader) => {
        Object.assign(shader.uniforms, tUniforms);
        shader.vertexShader = shader.vertexShader
          .replace(
            "#include <common>",
            `#include <common>
             uniform float uTime;
             uniform float uWaveFreq;
             uniform float uWaveAmp;
             uniform float uRidge;`
          )
          .replace(
            "#include <begin_vertex>",
            `vec3 transformed = vec3(position);
             float w1 = sin(transformed.x * uWaveFreq + uTime) * cos(transformed.z * uWaveFreq - uTime * 0.7);
             float w2 = sin((transformed.x + transformed.z) * uWaveFreq * 1.6 - uTime * 1.2) * uRidge;
             transformed.y += (w1 + w2) * uWaveAmp;`
          );
      };
      this.terrainMat.customProgramCacheKey = () => "jitter-gpu-terrain-v1";
      this.terrainMesh = new THREE.Mesh(geo, this.terrainMat);
      this.terrainMesh.position.y = -0.25;
      this.sculptureGroup.add(this.terrainMesh);
      this.activeObjects.push(this.terrainMesh);
    } else if (mode === "vsynth") {
      const geo = new THREE.PlaneGeometry(3.1, 1.85, 36, 20);
      this.vsynthMat = new THREE.ShaderMaterial({
        vertexShader: VSYNTH_VERT,
        fragmentShader: VSYNTH_FRAG,
        side: THREE.DoubleSide,
        transparent: true,
        uniforms: {
          uTime: { value: 0 },
          uWaveFreq: { value: this.params.waveFreq },
          uTwist: { value: this.params.twist },
          uDimples: { value: this.params.dimples },
          uSub: { value: 0 },
          uFm: { value: 0 },
        },
      });
      this.vsynthMesh = new THREE.Mesh(geo, this.vsynthMat);
      const frameGeo = new THREE.EdgesGeometry(new THREE.PlaneGeometry(3.16, 1.91));
      const frameMat = new THREE.LineBasicMaterial({ color: 0xa1a1aa, transparent: true, opacity: 0.45 });
      const frame = new THREE.LineSegments(frameGeo, frameMat);
      this.sculptureGroup.add(this.vsynthMesh, frame);
      this.activeObjects.push(this.vsynthMesh, frame);
    } else if (mode === "obsidian") {
      this._addDeformableMesh("torus", 1.0);
      const innerGeo = new THREE.IcosahedronGeometry(0.46, 1);
      const innerMat = new THREE.MeshStandardMaterial({
        color: 0xc084fc,
        emissive: 0x7e22ce,
        emissiveIntensity: 1.4,
        roughness: 0.15,
        metalness: 0.7,
        flatShading: true,
      });
      this.obsidianInner = new THREE.Mesh(innerGeo, innerMat);

      const dCount = 1600;
      const dPos = new Float32Array(dCount * 3);
      for (let i = 0; i < dCount; i++) {
        const u = Math.random() * Math.PI * 2;
        const v = Math.random() * Math.PI * 2;
        const R = 1.05 + (Math.random() - 0.5) * 0.25;
        const r = 0.45 + Math.random() * 0.22;
        dPos[i * 3] = (R + r * Math.cos(v)) * Math.cos(u);
        dPos[i * 3 + 1] = (R + r * Math.cos(v)) * Math.sin(u);
        dPos[i * 3 + 2] = r * Math.sin(v);
      }
      const dGeo = new THREE.BufferGeometry();
      dGeo.setAttribute("position", new THREE.BufferAttribute(dPos, 3));
      const dMat = new THREE.PointsMaterial({
        color: 0xd8b4fe,
        size: 0.028,
        transparent: true,
        opacity: 0.75,
        blending: THREE.AdditiveBlending,
        depthWrite: false,
      });
      this.obsidianDust = new THREE.Points(dGeo, dMat);
      this.sculptureGroup.add(this.obsidianInner, this.obsidianDust);
      this.activeObjects.push(this.obsidianInner, this.obsidianDust);
    } else if (mode === "particles") {
      const count = 2800;
      const pos = new Float32Array(count * 3);
      const vel = new Float32Array(count * 3);
      const col = new Float32Array(count * 3);
      const palette = [
        new THREE.Color("#22d3ee"),
        new THREE.Color("#8b5cf6"),
        new THREE.Color("#f43f8e"),
      ];

      for (let i = 0; i < count; i++) {
        const r = 0.5 + Math.random() * 1.4;
        const theta = Math.random() * Math.PI * 2;
        const phi = Math.acos(2 * Math.random() - 1);
        pos[i * 3] = r * Math.sin(phi) * Math.cos(theta);
        pos[i * 3 + 1] = r * Math.sin(phi) * Math.sin(theta);
        pos[i * 3 + 2] = r * Math.cos(phi);

        vel[i * 3] = (Math.random() - 0.5) * 0.4;
        vel[i * 3 + 1] = (Math.random() - 0.5) * 0.4;
        vel[i * 3 + 2] = (Math.random() - 0.5) * 0.4;

        const c = palette[i % palette.length];
        col[i * 3] = c.r;
        col[i * 3 + 1] = c.g;
        col[i * 3 + 2] = c.b;
      }

      const geo = new THREE.BufferGeometry();
      geo.setAttribute("position", new THREE.BufferAttribute(pos, 3));
      geo.setAttribute("color", new THREE.BufferAttribute(col, 3));
      const mat = new THREE.PointsMaterial({
        size: 0.044,
        vertexColors: true,
        transparent: true,
        opacity: 0.9,
        blending: THREE.AdditiveBlending,
        depthWrite: false,
      });
      this.pfPoints = new THREE.Points(geo, mat);
      this.pfPos = pos;
      this.pfVel = vel;
      this.sculptureGroup.add(this.pfPoints);
      this.activeObjects.push(this.pfPoints);
    }
  }

  applyPreset(key) {
    const p = PRESETS[key];
    if (!p) return;
    const prevMode = this.params.mode || "mesh";
    const prevShape = this.params.shape;
    const prevGrid = this.params.gridSize;
    const prevCore = this.params.hasCore;

    this.currentPresetKey = key;
    const keepBloom = this.params.bloom;
    Object.assign(this.params, p, { bloom: keepBloom });
    this.targetColor.set(p.color);
    this.targetEmissive.set(p.emissive);
    this.targetWireColor.set(p.wireColor);

    const needsRebuild =
      prevMode !== (p.mode || "mesh") ||
      (p.mode === "mesh" && prevShape !== p.shape) ||
      (p.mode === "swarm" && (prevGrid !== p.gridSize || Boolean(prevCore) !== Boolean(p.hasCore)));

    if (needsRebuild) {
      this._buildMode();
    } else if (this.wireMesh) {
      this.wireMesh.visible = p.wireframe;
    }

    if (this.swarmMat) {
      this.swarmMat.emissive.set(p.emissive);
      this.swarmMat.wireframe = p.wireframe;
    }
    if (this.terrainMat) {
      this.terrainMat.color.set(p.color);
      this.terrainMat.emissive.set(p.emissive);
      this.terrainMat.wireframe = p.wireframe;
    }
  }

  _updateLayoutOffset() {
    const w = window.innerWidth;
    const isWide = w > 960;
    const isPortrait = w <= 860;
    this.sculptureGroup.position.x = isWide ? 0.55 : 0;
    this.sculptureGroup.position.y = isPortrait ? -0.35 : 0;
    if (isPortrait && this.camera.position.length() < 4.9) {
      this.camera.position.set(0, 0.2, 5.2);
    } else if (!isPortrait && this.camera.position.length() > 4.8 && this.camera.position.x === 0) {
      this.camera.position.set(0.55, 0.25, 4.15);
    }
  }

  _onResize() {
    const w = window.innerWidth;
    const h = window.innerHeight;
    this.camera.aspect = w / h;
    this.camera.updateProjectionMatrix();
    this.renderer.setSize(w, h);
    this.composer.setSize(w, h);
    this.bloomPass.setSize(w, h);
    this._updateLayoutOffset();
  }

  update(dt, audioLevels) {
    const safeDt = Math.min(0.033, Math.max(0.001, dt));
    const lerpFast = 1 - Math.exp(-safeDt * 6.0);
    const lerpParam = 1 - Math.exp(-safeDt * 5.0);

    const sp = this.smoothParams;
    sp.waveFreq += (this.params.waveFreq - sp.waveFreq) * lerpParam;
    sp.twist += (this.params.twist - sp.twist) * lerpParam;
    sp.dimples += (this.params.dimples - sp.dimples) * lerpParam;
    sp.roughness += (this.params.roughness - sp.roughness) * lerpParam;
    sp.metalness += (this.params.metalness - sp.metalness) * lerpParam;
    sp.speed += (this.params.speed - sp.speed) * lerpParam;

    this.time += safeDt * sp.speed;
    const visAlpha = 1 - Math.exp(-safeDt * 4.2);
    this.visSub += (audioLevels.sub - this.visSub) * visAlpha;
    this.visFm += (audioLevels.fm - this.visFm) * visAlpha;
    const sub = this.visSub;
    const fm = this.visFm;

    // Update GPU shader uniforms (zero CPU vertex loops)
    this.gpuUniforms.uTime.value = this.time * 1.85;
    this.gpuUniforms.uWaveFreq.value = sp.waveFreq;
    this.gpuUniforms.uWaveAmp.value = 0.075 + sub * 0.22;
    this.gpuUniforms.uDimpleAmt.value = sp.dimples * (0.45 + fm * 1.15);
    this.gpuUniforms.uTwistAngle.value = sp.twist + fm * 0.22;

    // Smooth material transitions
    this.mainMat.color.lerp(this.targetColor, lerpFast);
    this.mainMat.emissive.lerp(this.targetEmissive, lerpFast);
    this.wireMat.color.lerp(this.targetWireColor, lerpFast);
    this.mainMat.roughness = sp.roughness;
    this.mainMat.metalness = sp.metalness;
    this.mainMat.emissiveIntensity = 0.45 + sub * 1.15;
    this.wireMat.visible = this.params.wireframe;
    if (this.wireMesh) this.wireMesh.visible = this.params.wireframe;
    this.wireMat.opacity = 0.18 + fm * 0.32;

    this.pulseLight.color.copy(this.mainMat.color);
    this.pulseLight.intensity = 1.1 + sub * 2.4;

    const mode = this.activeMode;

    if (mode === "kinetic" && this.swarmMesh) {
      const { count } = this.swarmMeta;
      const t = this.time * 1.15;
      const freq = sp.waveFreq;
      const twist = sp.twist;
      this.swarmMat.roughness = sp.roughness;
      this.swarmMat.wireframe = this.params.wireframe;
      for (let i = 0; i < count; i++) {
        const ang = (i / count) * Math.PI * 2 + t * 0.42;
        const ring = i % 2 === 0 ? 1.45 : 1.72;
        const r = ring + Math.sin(ang * freq + t) * (0.12 + sub * 0.25);
        const y = Math.cos(ang * 3.0 + t * 1.1) * (0.35 + sp.dimples * 1.6);
        this._dummy.position.set(Math.cos(ang) * r, y, Math.sin(ang) * r);
        this._dummy.rotation.set(t + i * 0.1, ang + twist, t * 0.7);
        const s = 0.72 + fm * 0.75 + Math.sin(t * 2 + i) * 0.16;
        this._dummy.scale.setScalar(s);
        this._dummy.updateMatrix();
        this.swarmMesh.setMatrixAt(i, this._dummy.matrix);
      }
      this.swarmMesh.instanceMatrix.needsUpdate = true;
    } else if (mode === "pointcloud" && this.pointCloudMat) {
      this.pointCloudMat.uniforms.uTime.value = this.time * 1.75;
      this.pointCloudMat.uniforms.uWaveFreq.value = sp.waveFreq;
      this.pointCloudMat.uniforms.uWaveAmp.value = 0.08 + sub * 0.24;
      this.pointCloudMat.uniforms.uDimpleAmt.value = sp.dimples * (0.45 + fm * 1.1);
      this.pointCloudMat.uniforms.uTwistAngle.value = sp.twist + fm * 0.25;
      this.pointCloudMat.uniforms.uPointSize.value = this.params.wireframe
        ? 3.2 + fm * 2.0
        : 5.0 + fm * 2.5;
    } else if (mode === "swarm" && this.swarmMesh) {
      const { grid, hasCore } = this.swarmMeta;
      this.swarmMat.roughness = sp.roughness;
      this.swarmMat.wireframe = this.params.wireframe;
      this.swarmMat.emissiveIntensity = 0.45 + sub * 0.9;

      const spacing = 2.65 / grid;
      const half = ((grid - 1) * spacing) / 2;
      const t = this.time * 1.45;
      const freq = sp.waveFreq * 0.7;
      const twist = sp.twist;
      const amp = 0.25 + sp.dimples * 2.0 + sub * 0.55;

      let idx = 0;
      for (let gx = 0; gx < grid; gx++) {
        for (let gz = 0; gz < grid; gz++) {
          let x = gx * spacing - half;
          let z = gz * spacing - half;
          const dist = Math.sqrt(x * x + z * z);

          if (hasCore && dist < 0.78) {
            const push = 0.78 / Math.max(0.05, dist);
            x *= push;
            z *= push;
          }

          const n = Math.sin(x * freq + t) * Math.cos(z * freq - t * 0.8) + Math.sin(dist * freq * 1.4 - t * 1.3) * 0.5;
          const y = n * amp;

          const a = dist * twist * 0.45;
          const c = Math.cos(a);
          const s = Math.sin(a);
          const rx = x * c - z * s;
          const rz = x * s + z * c;

          this._dummy.position.set(rx, y, rz);
          this._dummy.rotation.set(n + t * 0.4, a, n * 0.8);
          const sc = 0.55 + Math.abs(n) * 0.6 + fm * 0.45;
          this._dummy.scale.set(sc, sc * (1.0 + sub * 0.85), sc);
          this._dummy.updateMatrix();
          this.swarmMesh.setMatrixAt(idx++, this._dummy.matrix);
        }
      }
      this.swarmMesh.instanceMatrix.needsUpdate = true;
    } else if (mode === "terrain" && this.terrainMat) {
      this.terrainUniforms.uTime.value = this.time * 1.55;
      this.terrainUniforms.uWaveFreq.value = sp.waveFreq * 0.9;
      this.terrainUniforms.uWaveAmp.value = 0.16 + sp.dimples * 1.3 + sub * 0.35;
      this.terrainUniforms.uRidge.value = 0.4 + sp.twist * 0.18;
      this.terrainMat.wireframe = this.params.wireframe;
      this.terrainMat.roughness = sp.roughness;
      this.terrainMat.emissiveIntensity = 0.65 + fm * 0.95;
    } else if (mode === "vsynth" && this.vsynthMat) {
      this.vsynthMat.uniforms.uTime.value = this.time * 1.25;
      this.vsynthMat.uniforms.uWaveFreq.value = sp.waveFreq;
      this.vsynthMat.uniforms.uTwist.value = sp.twist;
      this.vsynthMat.uniforms.uDimples.value = sp.dimples;
      this.vsynthMat.uniforms.uSub.value = sub;
      this.vsynthMat.uniforms.uFm.value = fm;
      this.vsynthMat.wireframe = this.params.wireframe;
    } else if (mode === "obsidian") {
      if (this.obsidianInner) {
        this.obsidianInner.rotation.x += safeDt * 0.55;
        this.obsidianInner.rotation.y -= safeDt * 0.8;
        this.obsidianInner.scale.setScalar(0.9 + sub * 0.25);
      }
      if (this.obsidianDust) {
        this.obsidianDust.rotation.z += safeDt * 0.22;
        this.obsidianDust.rotation.y -= safeDt * 0.16;
      }
    } else if (mode === "particles" && this.pfPoints) {
      const posAttr = this.pfPoints.geometry.attributes.position;
      const pos = this.pfPos;
      const vel = this.pfVel;
      const t = this.time * 0.95;

      const a0x = Math.cos(t) * 1.05;
      const a0y = Math.sin(t * 1.3) * 0.7;
      const a0z = Math.sin(t) * 1.05;

      const a1x = Math.cos(t * 0.8 + 2.1) * 1.1;
      const a1y = Math.cos(t * 1.1) * 0.85;
      const a1z = Math.sin(t * 0.8 + 2.1) * 0.95;

      const a2x = Math.sin(t * 1.2 + 4.2) * 0.95;
      const a2y = Math.sin(t * 0.7 + 1.4) * 0.9;
      const a2z = Math.cos(t * 1.2 + 4.2) * 1.05;

      const attract = (0.65 + sp.waveFreq * 0.18 + sub * 0.9) * safeDt;
      const turb = (0.28 + sp.dimples * 2.4 + fm * 0.9) * safeDt;
      const swirl = (0.22 + sp.twist * 0.42) * safeDt;
      const damping = Math.exp(-safeDt * 2.2);
      const step = safeDt * (4.5 + sp.speed * 1.5);

      for (let i = 0; i < pos.length; i += 3) {
        const px = pos[i];
        const py = pos[i + 1];
        const pz = pos[i + 2];

        const group = (i / 3) % 3;
        const ax = group === 0 ? a0x : group === 1 ? a1x : a2x;
        const ay = group === 0 ? a0y : group === 1 ? a1y : a2y;
        const az = group === 0 ? a0z : group === 1 ? a1z : a2z;

        const dx = ax - px;
        const dy = ay - py;
        const dz = az - pz;
        const d2 = dx * dx + dy * dy + dz * dz + 0.12;
        const inv = 1.0 / Math.sqrt(d2);

        const force = 1.0 - 0.24 / d2;
        vel[i] = (vel[i] + dx * inv * attract * force - pz * swirl + Math.sin(py * 3.5 + t) * turb) * damping;
        vel[i + 1] = (vel[i + 1] + dy * inv * attract * force + Math.cos(px * 3.5 - t) * turb) * damping;
        vel[i + 2] = (vel[i + 2] + dz * inv * attract * force + px * swirl + Math.sin(px * 3.0 + t) * turb) * damping;

        pos[i] += vel[i] * step;
        pos[i + 1] += vel[i + 1] * step;
        pos[i + 2] += vel[i + 2] * step;
      }
      posAttr.needsUpdate = true;
      this.pfPoints.material.size = this.params.wireframe ? 0.044 + fm * 0.018 : 0.068 + fm * 0.022;
    }

    const sc = 1.0 + sub * 0.065;
    this.sculptureGroup.scale.setScalar(sc);
    this.particles.rotation.y += safeDt * 0.03;

    this.controls.update();

    if (this.params.bloom) {
      this.bloomPass.strength = 0.34 + sub * 0.26;
      this.composer.render();
    } else {
      this.renderer.render(this.scene, this.camera);
    }
  }
}
