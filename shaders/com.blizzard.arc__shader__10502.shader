//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Hidden/TerrainEngine/Details/BillboardWavingDoublePass" {
Properties {

_WavingTint ("Fade Color", Color) = (0.7,0.6,0.5,0)

_MainTex ("Base (RGB) Alpha (A)", 2D) = "white" { }

_WaveAndDistance ("Wave and distance", Vector) = (12,3.6,1,1)

_Cutoff ("Cutoff", Float) = 0.5

}
SubShader {
 LOD 200
 Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "QUEUE" = "Geometry+200" "RenderType" = "GrassBillboard" }
 Pass {
 Name "FORWARD"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "FORWARDBASE" "QUEUE" = "Geometry+200" "RenderType" = "GrassBillboard" "SHADOWSUPPORT" = "true" }
 Cull Off
  GpuProgramID 30279
}
 Pass {
 Name "FORWARD"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "FORWARDADD" "QUEUE" = "Geometry+200" "RenderType" = "GrassBillboard" "SHADOWSUPPORT" = "true" }
 ZWrite Off
 Cull Off
  GpuProgramID 100272
}
 Pass {
 Name "ShadowCaster"
  LOD 200
  Tags { "DisableBatching" = "true" "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "Geometry+200" "RenderType" = "GrassBillboard" "SHADOWSUPPORT" = "true" }
 Cull Off
  GpuProgramID 181447
}
}
}