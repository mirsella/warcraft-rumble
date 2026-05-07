//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/Baked Lit" {
Properties {

_BaseMap ("Texture", 2D) = "white" { }

_BaseColor ("Color", Color) = (1,1,1,1)

_Cutoff ("AlphaCutout", Range(0, 1)) = 0.5

_BumpMap ("Normal Map", 2D) = "bump" { }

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

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 LOD 100
 Tags { "IGNOREPROJECTOR" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "BakedLit"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "UniversalForwardOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 ZWrite Off
 Cull Off
  GpuProgramID 6750
}
 Pass {
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Cull Off
  GpuProgramID 95175
}
 Pass {
 Name "DepthNormalsOnly"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthNormalsOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Cull Off
  GpuProgramID 183648
}
 Pass {
 Name "DepthNormalsOnly"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthNormalsOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Cull Off
  GpuProgramID 205319
}
 Pass {
 Name "MotionVectors"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "MOTIONVECTORS" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 ZWrite Off
 Cull Off
  GpuProgramID 413997
}
}
Fall back "Universal Render Pipeline/Unlit"
CustomEditor "UnityEditor.Rendering.Universal.ShaderGUI.BakedLitShader"
}