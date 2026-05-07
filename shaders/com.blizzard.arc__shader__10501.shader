//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Hidden/TerrainEngine/Details/WavingDoublePass" {
Properties {

_WavingTint ("Fade Color", Color) = (0.7,0.6,0.5,0)

_MainTex ("Base (RGB) Alpha (A)", 2D) = "white" { }

_WaveAndDistance ("Wave and distance", Vector) = (12,3.6,1,1)

_Cutoff ("Cutoff", Float) = 0.5

}
SubShader {
 LOD 200
 Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "QUEUE" = "Geometry+200" "RenderType" = "Grass" }
 Pass {
 Name "FORWARD"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "FORWARDBASE" "QUEUE" = "Geometry+200" "RenderType" = "Grass" "SHADOWSUPPORT" = "true" }
 Cull Off
  GpuProgramID 56763
}
 Pass {
 Name "FORWARD"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "FORWARDADD" "QUEUE" = "Geometry+200" "RenderType" = "Grass" "SHADOWSUPPORT" = "true" }
 ZWrite Off
 Cull Off
  GpuProgramID 69254
}
 Pass {
 Name "ShadowCaster"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "Geometry+200" "RenderType" = "Grass" "SHADOWSUPPORT" = "true" }
 Cull Off
  GpuProgramID 131903
}
}
SubShader {
 LOD 200
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Geometry+200" "RenderType" = "Grass" }
 Pass {
  LOD 200
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "Vertex" "QUEUE" = "Geometry+200" "RenderType" = "Grass" }
 Cull Off
  GpuProgramID 352680
}
 Pass {
  LOD 200
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "VertexLM" "QUEUE" = "Geometry+200" "RenderType" = "Opaque" }
 Cull Off
  GpuProgramID 286923
}
}
}