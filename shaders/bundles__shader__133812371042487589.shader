//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Hearthstone/Hero/Additive_Dissolve_GlowEdge" {
Properties {

_Color ("Color", Color) = (1,1,1,1)

_MainTex ("Main Texture", 2D) = "white" { }

_MainScrollX ("Main Scroll X Speed", Float) = 0.0

_MainScrollY ("Main Scroll Y Speed", Float) = 0.0

_MainScaleX ("Main Scale X", Float) = 1.0

_MainScaleY ("Main Scale Y", Float) = 1.0

_DissolveTex ("Dissolve Texture", 2D) = "white" { }

_EdgeDetailTex ("Edge Detail Texture", 2D) = "white" { }

_EdgeScrollX ("Edge Detail Scroll X Speed", Float) = 0.0

_EdgeScrollY ("Edge Detail Scroll Y Speed", Float) = 0.0

_EdgeScale ("Edge Detail Scale", Float) = 1.0

_Dissolve ("Dissolve", Float) = 1.0

_EdgeColor ("Edge Color", Color) = (1,0,0,1)

_EdgeIntensity ("Edge Intensity", Float) = 1.0

_HotEdgeIntensity ("Hot Edge Intensity", Float) = 2.0

_EdgeSize ("Edge Size", Float) = 0.10000000149011612

_Cutout ("Cutout", Range(10, 60)) = 40.0

_GlowColor ("Glow Color", Color) = (1,1,1,1)

_GlowIntensity ("Glow Intensity", Float) = 0.0

_GlowAddMul ("Glow Add/Multiply", Range(0, 1)) = 0.0

_LightingBlend ("Ambient Lighting Blend", Float) = 0.0

_Fade ("Fade", Range(0, 1)) = 1.0

}
SubShader {
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 45635
}
}
}