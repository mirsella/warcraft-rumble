//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/VFXOpaque" {
Properties {

_MaterialColorMultiplier ("Material Color Multiplier", Float) = 1.0

_MaterialColor ("Material Color", Color) = (1,1,1,1)

_CameraOffset ("Camera Offset", Float) = 0.0

[Enum(Off,0, Front,1, Back,2)] _Cull ("Cull Geometry", Float) = 2.0

_AlphaClip ("Alpha Clip", Range(0, 1)) = 0.0

[Enum(Off,0, Custom1,1, Custom2,2)] _MaterialColorCurve ("Particle Color Multiplier", Float) = 1.0

[Enum(Off,0, Custom1,1, Custom2,2)] _DissolveCurve ("Particle Dissolve", Float) = 2.0

[Enum(Off,0, Custom1,1, Custom2,2)] _DistortCurve ("Particle Distort", Float) = 0.0

[Enum(2 Point,2, 3 Point,3, 4 Point,4, 5 Point,5)] _GradColorCount ("Gradient Color Count", Float) = 3.0

_MatColor1 ("Grad Color 1", Color) = (1,1,1,1)

_MatColor2 ("Grad Color 2", Color) = (1,0.875,0.5,1)

_MatColor3 ("Grad Color 3", Color) = (1,0.5,0,1)

_MatColor4 ("Grad Color 4", Color) = (0,0,0,1)

_MatColor5 ("Grad Color 5", Color) = (0,0,0,1)

[Enum(2 Point,2, 3 Point,3, 4 Point,4, 5 Point,5)] _GradAlphaCount ("Gradient Alpha Count", Float) = 2.0

_MatAlpha1 ("Grad Alpha 1", Range(0, 1)) = 1.0

_MatAlpha2 ("Grad Alpha 2", Range(0, 1)) = 0.0

_MatAlpha3 ("Grad Alpha 3", Range(0, 1)) = 0.0

_MatAlpha4 ("Grad Alpha 4", Range(0, 1)) = 0.0

_MatAlpha5 ("Grad Alpha 5", Range(0, 1)) = 0.0

_RgbTex ("Color", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _RgbUV ("Color UV", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _RgbOffset ("Particle Offset", Float) = 0.0

_RgbSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _RgbRotate ("Rotation", Float) = 0.0

_RgbNormalMult ("Normal Mult", Float) = 1.0

_RgbNormalAdd ("Normal Add", Float) = 1.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _RgbTexWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _RgbTexWrapV ("Wrap V", Float) = 0.0

_EmissiveTex ("Emissive", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _EmissiveUV ("Emissive UV", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _EmissiveOffset ("Particle Offset", Float) = 0.0

_EmissiveSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _EmissiveRotate ("Rotation", Float) = 0.0

_EmissiveColorMult ("Color Mult", Float) = 1.0

_EmissiveColorAdd ("Color Add", Float) = 0.0

_EmissiveAlphaMult ("Alpha Mult", Float) = 1.0

_EmissiveAlphaAdd ("Alpha Add", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _EmissiveWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _EmissiveWrapV ("Wrap V", Float) = 0.0

_EmissiveNormalMult ("Normal Mult", Float) = 1.0

_EmissiveNormalAdd ("Normal Add", Float) = 1.0

_NormalTex ("Normal", 2D) = "bump" { }

[Enum(UV0,0, UV1,1)] _NormalUV ("Normal UV", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _NormalOffset ("Particle Offset", Float) = 0.0

_NormalSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _NormalRotate ("Normal Rotate", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _NormalWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _NormalWrapV ("Wrap V", Float) = 0.0

_NormalMidValue ("Normal Midtone Value", Range(0, 1)) = 1.0

_NormalShadowValue ("Normal Shadow Value", Range(0, 1)) = 0.0

_NormalColorMult ("Normal Color Mult", Float) = 1.0

[Enum(UV0,0, UV1,1)] _NormalGradientUV ("UV", Float) = 0.0

_NormalGradientColorMult ("Gradient Color Mult", Float) = 1.0

[Enum(World,0, Prefab,1, Object,2, View,3)] _LightSpace ("Normal Light Space", Float) = 0.0

[Enum(Direction,0, Position,1)] _LightType ("Normal Light Type", Float) = 0.0

_LightVector ("Normal Light Vector XYZ", Vector) = (0,1,0,0)

_FresnelColorMult ("Fresnel Color Mult", Float) = 1.0

_FresnelColorAdd ("Fresnel Color Add", Float) = 0.0

_FresnelAlphaMult ("Fresnel Alpha Mult", Float) = 1.0

_FresnelAlphaAdd ("Fresnel Alpha Add", Float) = 0.0

_MaskTex ("Mask", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _MaskUV ("UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _MaskRotate ("Rotate", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _MaskOffset ("Mask Particle Offset", Float) = 0.0

_MaskSpeed ("Mask Speed XY", Vector) = (0,0,0,0)

_MaskColorMult ("Mask Color Mult", Float) = 1.0

_MaskColorAdd ("Mask Color Add", Float) = 0.0

_MaskAlphaMult ("Mask Alpha Mult", Float) = 1.0

_MaskAlphaAdd ("Mask Alpha Add", Float) = 0.0

_MaskDissolveMult ("Mask Dissolve Mult", Float) = 1.0

_MaskDissolveAdd ("Mask Dissolve Add", Float) = 1.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _MaskWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _MaskWrapV ("Wrap V", Float) = 0.0

[Enum(UV0,0, UV1,1)] _MaskGradientUV ("UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _MaskGradientRotate ("Rotate", Float) = 0.0

_MaskGradientColorMult ("Gradient Color Mult", Float) = 1.0

_MaskGradientColorAdd ("Gradient Color Add", Float) = 0.0

_MaskGradientAlphaMult ("Gradient Alpha Mult", Float) = 1.0

_MaskGradientAlphaAdd ("Gradient Alpha Add", Float) = 0.0

_MaskGradientDissolveMult ("Gradient Dissolve Mult", Float) = 1.0

_MaskGradientDissolveAdd ("Gradient Dissolve Add", Float) = 1.0

_MaskGradientDistortMult ("Gradient Distort Mult", Float) = 1.0

_MaskGradientDistortAdd ("Gradient Distort Add", Float) = 1.0

_MaterialDissolve ("Material Dissolve", Range(0, 1)) = 1.0

_DissolveThickness ("Dissolve Thickness", Range(0, 1)) = 0.5

_DissolveTex ("Dissolve", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _DissolveUV ("Dissolve UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _DissolveRotate (" ", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _DissolveOffset ("Dissolve Particle Offset", Float) = 0.0

_DissolveSpeed ("Dissolve Speed", Vector) = (0,0,0,0)

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DissolveWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DissolveWrapV ("Wrap V", Float) = 0.0

_DissolveColorMult ("Dissolve Color Mult", Float) = 1.0

_DissolveColorAdd ("Dissolve Color Add", Float) = 0.0

_DissolveAlphaMult ("Dissolve Alpha Mult", Float) = 1.0

_DissolveAlphaAdd ("Dissolve Alpha Add", Float) = 0.0

_DistortStrength ("Distort Strength", Vector) = (0.05,0.05,0,0)

_DistortTex ("Distort", 2D) = "bump" { }

[Enum(UV0,0, UV1,1)] _DistortUV ("Distort UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _DistortRotate ("Distort Rotate", Float) = 0.0

[Enum(Off,0, U,1, V,2, UV,3)] _DistortOffset ("Distort Particle Offset", Float) = 0.0

_DistortSpeed ("Distort Speed", Vector) = (0,1,0,0)

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DistortWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DistortWrapV ("Wrap V", Float) = 0.0

_LightingStrength ("Lighting Strength", Range(0, 1)) = 1.0

_FogStrength ("Fog Strength", Range(0, 1)) = 1.0

_FadeDistance ("Depth Fade Distance", Float) = 0.25

}
SubShader {
 LOD 300
 Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Default"
  LOD 300
  Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Cull Off
  GpuProgramID 3174
}
}
CustomEditor "Gryphon.Editor.VFXOpaqueShaderGUI"
}