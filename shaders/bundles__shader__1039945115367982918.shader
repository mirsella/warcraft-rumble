//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Locked UI" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

_Color ("Tint", Color) = (1,1,1,1)

_ColorMask ("Color Mask", Float) = 15.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilComp ("Stencil Comparison", Float) = 8.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_NoiseTex ("Noise (Mono)", 2D) = "red" { }

_NoiseMargin ("Noise Margin", Range(0, 1)) = 0.20000000298023224

_Progress ("Progress", Range(0, 1)) = 0.0

_ProgressMin ("Progress Min Value", Range(-5, 5)) = 0.15000000596046448

_ProgressMax ("Progress Max Value", Range(-5, 5)) = 0.800000011920929

_ProgressTint ("Progress Tint", Color) = (0.5,0.5,0.5,1)

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 1646
}
}
}