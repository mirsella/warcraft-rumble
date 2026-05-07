//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/GeneralVFX" {
Properties {

_NearFade ("Soft Particles Near Fade", Float) = 0.0

_FarFade ("Soft Particles Far Fade", Float) = 1.0

_TintColor ("Tint Color", Color) = (0.5,0.5,0.5,0.5)

_Multiply ("Multiply Factor", Float) = 1.0

_BloomMultiply ("Bloom Factor", Float) = 1.0

_ColorKey0 ("Gradient Color Key 0", Color) = (1,1,1,1)

_ColorKey1 ("Gradient Color Key 1", Color) = (1,1,1,1)

_ColorKey2 ("Gradient Color Key 2", Color) = (1,1,1,1)

_ColorKey3 ("Gradient Color Key 3", Color) = (1,1,1,1)

_ColorKey4 ("Gradient Color Key 4", Color) = (1,1,1,1)

_ColorKey5 ("Gradient Color Key 5", Color) = (1,1,1,1)

_ColorKey6 ("Gradient Color Key 6", Color) = (1,1,1,1)

_ColorKey7 ("Gradient Color Key 7", Color) = (1,1,1,1)

_TimeKey0 ("Gradient Time Key 0", Float) = 0.0

_TimeKey1 ("Gradient Time Key 1", Float) = 0.0

_TimeKey2 ("Gradient Time Key 2", Float) = 0.0

_TimeKey3 ("Gradient Time Key 3", Float) = 0.0

_TimeKey4 ("Gradient Time Key 4", Float) = 0.0

_TimeKey5 ("Gradient Time Key 5", Float) = 0.0

_TimeKey6 ("Gradient Time Key 6", Float) = 0.0

_TimeKey7 ("Gradient Time Key 7", Float) = 0.0

_BlendMode ("Blend Mode", Float) = 0.0

_SrcBlend ("Src Blend", Float) = 1.0

_DestBlend ("Dest Blend", Float) = 0.0

_Culling ("Cull Mode", Float) = 2.0

_ZWrite ("Z-Write", Float) = 1.0

_AlphaErosion ("Alpha Erosion", Float) = 0.0

_FresnelColor ("Fresnel Color", Color) = (1,1,1,1)

_FresnelPower ("Fresnel Power", Float) = 0.0

_FresnelScale ("Fresnel Scale", Float) = 0.0

_BaseMap ("Primary Texture", 2D) = "white" { }

_MainRandomness ("Primary Randomness", Range(0, 1)) = 0.0

_MainScrollX ("Primary Scroll Speed", Float) = 0.0

_MainScrollY ("Primary Scroll Speed", Float) = 0.0

_SecTex ("Secondary Texture", 2D) = "white" { }

_SecRandomness ("Secondary Randomness", Range(0, 1)) = 0.0

_SecScrollX ("Secondary Scroll Speed", Float) = 0.0

_SecScrollY ("Secondary Scroll Speed", Float) = 0.0

_TerTex ("Tertiary Texture", 2D) = "white" { }

_TerRandomness ("Tertiary Randomness", Range(0, 1)) = 0.0

_TerScrollX ("Tertiary Scroll Speed", Float) = 0.0

_TerScrollY ("Tertiary Scroll Speed", Float) = 0.0

_MainTex ("BaseMap", 2D) = "white" { }

}
SubShader {
 Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 17546
}
}
CustomEditor "Gryphon.Editor.GeneralVFXShaderGUI"
}