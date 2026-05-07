//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/WaterV2" {
Properties {

_MaterialColorMultiplier ("Material Color Multiplier", Float) = 1.0

_MaterialColor ("Material Color", Color) = (1,1,1,1)

[Enum(Off,0, Custom1,1, Custom2,2)] _MaterialColorCurve ("Particle Color Multiplier", Float) = 1.0

[Enum(Off,0, Custom1,1, Custom2,2)] _DissolveCurve ("Particle Dissolve", Float) = 2.0

[Enum(Off,0, Custom1,1, Custom2,2)] _DistortCurve ("Particle Distort", Float) = 0.0

[Enum(2 Point,2, 3 Point,3, 4 Point,4, 5 Point,5)] _GradColorCount ("Gradient Color Count", Float) = 3.0

_MatColor1 ("Grad Color 1", Color) = (1,1,1,1)

_MatColor2 ("Grad Color 2", Color) = (1,0.875,0.5,1)

_MatColor3 ("Grad Color 3", Color) = (1,0.5,0,1)

_MatColor4 ("Grad Color 4", Color) = (0,0,0,1)

_MatColor5 ("Grad Color 5", Color) = (0,0,0,1)

_RgbTex ("Color", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _RgbUV ("Color UV", Float) = 0.0

_RgbSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _RgbRotate ("Rotation", Float) = 0.0

_RgbNormalMult ("Normal Mult", Float) = 1.0

_RgbNormalAdd ("Normal Add", Float) = 1.0

_EmissiveTex ("Emissive", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _EmissiveUV ("Emissive UV", Float) = 0.0

_EmissiveSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _EmissiveRotate ("Rotation", Float) = 0.0

_EmissiveColorMult ("Color Mult", Float) = 1.0

_EmissiveColorAdd ("Color Add", Float) = 0.0

_EmissiveNormalMult ("Normal Mult", Float) = 1.0

_EmissiveNormalAdd ("Normal Add", Float) = 1.0

_NormalTex ("Normal", 2D) = "bump" { }

[Enum(UV0,0, UV1,1)] _NormalUV ("Normal UV", Float) = 0.0

_NormalSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _NormalRotate ("Normal Rotate", Float) = 0.0

_NormalMidValue ("Normal Midtone Value", Range(0, 1)) = 1.0

_NormalShadowValue ("Normal Shadow Value", Range(0, 1)) = 0.0

_NormalColorMult ("Normal Color Mult", Float) = 1.0

[Enum(UV0,0, UV1,1)] _NormalGradientUV ("UV", Float) = 0.0

_NormalGradientColorMult ("Gradient Color Mult", Float) = 1.0

[Enum(World,0, Prefab,1, Object,2, View,3)] _LightSpace ("Normal Light Space", Float) = 0.0

[Enum(Direction,0, Position,1)] _LightType ("Normal Light Type", Float) = 0.0

_LightVector ("Normal Light Vector XYZ", Vector) = (0,1,0,0)

_MaskTex ("Mask", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _MaskUV ("UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _MaskRotate ("Rotate", Float) = 0.0

_MaskSpeed ("Mask Speed XY", Vector) = (0,0,0,0)

_MaskColorMult ("Mask Color Mult", Float) = 1.0

_MaskColorAdd ("Mask Color Add", Float) = 0.0

_MaskDissolveMult ("Mask Dissolve Mult", Float) = 1.0

_MaskDissolveAdd ("Mask Dissolve Add", Float) = 1.0

[Enum(UV0,0, UV1,1)] _MaskGradientUV ("UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _MaskGradientRotate ("Rotate", Float) = 0.0

_MaskGradientColorMult ("Gradient Color Mult", Float) = 1.0

_MaskGradientColorAdd ("Gradient Color Add", Float) = 0.0

_MaskGradientDissolveMult ("Gradient Dissolve Mult", Float) = 1.0

_MaskGradientDissolveAdd ("Gradient Dissolve Add", Float) = 1.0

_MaskGradientDistortMult ("Gradient Distort Mult", Float) = 1.0

_MaskGradientDistortAdd ("Gradient Distort Add", Float) = 1.0

_MaterialDissolve ("Material Dissolve", Range(0, 1)) = 1.0

_DissolveThickness ("Dissolve Thickness", Range(0, 1)) = 0.5

_DissolveTex ("Dissolve", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _DissolveUV ("Dissolve UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _DissolveRotate (" ", Float) = 0.0

_DissolveSpeed ("Dissolve Speed", Vector) = (0,0,0,0)

_DissolveColorMult ("Dissolve Color Mult", Float) = 1.0

_DissolveColorAdd ("Dissolve Color Add", Float) = 0.0

_DistortStrength ("Distort Strength", Vector) = (0.05,0.05,0,0)

_DistortTex ("Distort", 2D) = "bump" { }

[Enum(UV0,0, UV1,1)] _DistortUV ("Distort UV", Float) = 0.0

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _DistortRotate ("Distort Rotate", Float) = 0.0

_DistortSpeed ("Distort Speed", Vector) = (0,1,0,0)

_UnderWaterColorScale ("Underwater Color Mult", Range(0, 2)) = 1.0

_FadeDistance ("Depth Fade Distance", Range(0.01, 100)) = 10.0

_CausticTex ("Caustic Texture", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _CausticUV ("Caustic UV", Float) = 0.0

_CausticSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _CausticRotate ("Rotation", Float) = 0.0

_CausticColorMult ("Color Mult", Float) = 1.0

_CausticColorAdd ("Color Add", Float) = 0.0

_CausticDepthFade ("Caustic Depth Fade", Range(0.01, 100)) = 10.0

_CausticColor ("Caustic Tint", Color) = (1,1,1,1)

_FirstSurfaceTex ("First Surface Texture", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _FirstSurfaceUV ("UV", Float) = 0.0

_FirstSurfaceSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _FirstSurfaceRotate ("Rotation", Float) = 0.0

_FirstSurfaceColorMult ("Color Mult", Float) = 1.0

_FirstSurfaceColorAdd ("Color Add", Float) = 0.0

_SecondSurfaceTex ("Second Surface Texture", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _SecondSurfaceUV ("UV", Float) = 0.0

_SecondSurfaceSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _SecondSurfaceRotate ("Rotation", Float) = 0.0

_SecondSurfaceColorMult ("Color Mult", Float) = 1.0

_SecondSurfaceColorAdd ("Color Add", Float) = 0.0

_FoamTex ("Foam Texture", 2D) = "white" { }

[Enum(UV0,0, UV1,1)] _FoamUV ("Foam UV", Float) = 0.0

_FoamSpeed ("UV Scroll", Vector) = (0,0,0,0)

[Enum(Rot 0,0, Rot 90,1, Rot 180,2, Rot 270,3)] _FoamRotate ("Rotation", Float) = 0.0

_FoamColorMult ("Color Mult", Float) = 1.0

_FoamColorAdd ("Color Add", Float) = 0.0

_FoamSize ("Foam Depth Fade", Range(0.01, 2)) = 1.0

_FoamColor ("Foam Tint", Color) = (1,1,1,1)

_FoamErosion ("Foam Erosion", Range(0, 2)) = 0.0

}
SubShader {
 LOD 300
 Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
  LOD 300
  Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 31072
}
}
CustomEditor "Gryphon.Editor.WaterV2ShaderGUI"
}