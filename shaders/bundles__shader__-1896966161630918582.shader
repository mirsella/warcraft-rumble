//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/Unlit" {
Properties {

_BaseMap ("Texture", 2D) = "white" { }

_BaseColor ("Color", Color) = (1,1,1,1)

_Cutoff ("AlphaCutout", Range(0, 1)) = 0.5

_Surface ("__surface", Float) = 0.0

_Blend ("__mode", Float) = 0.0

_Cull ("__cull", Float) = 2.0

[ToggleUI] _AlphaClip ("__clip", Float) = 0.0

_BlendOp ("__blendop", Float) = 0.0

_SrcBlend ("__src", Float) = 1.0

_DstBlend ("__dst", Float) = 0.0

_SrcBlendAlpha ("__srcA", Float) = 1.0

_DstBlendAlpha ("__dstA", Float) = 0.0

_ZWrite ("__zw", Float) = 1.0

_AlphaToMask ("__alphaToMask", Float) = 0.0

_AddPrecomputedVelocity ("_AddPrecomputedVelocity", Float) = 0.0

_QueueOffset ("Queue offset", Float) = 0.0

_MainTex ("BaseMap", 2D) = "white" { }

_Color ("Base Color", Color) = (0.5,0.5,0.5,1)

_SampleGI ("SampleGI", Float) = 0.0

}
SubShader {
 LOD 100
 Tags { "IGNOREPROJECTOR" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Unlit" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Unlit" }
 ZWrite Off
 Cull Off
  GpuProgramID 22497
}
 Pass {
 Name "DepthOnly"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Unlit" }
 Cull Off
  GpuProgramID 131528
}
 Pass {
 Name "DepthNormalsOnly"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthNormalsOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Unlit" }
 Cull Off
  GpuProgramID 226412
}
 Pass {
 Name "MotionVectors"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "MOTIONVECTORS" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Unlit" }
 ZWrite Off
 Cull Off
  GpuProgramID 371559
}
}
Fall back "Hidden/Universal Render Pipeline/FallbackError"
CustomEditor "UnityEditor.Rendering.Universal.ShaderGUI.UnlitShader"
}