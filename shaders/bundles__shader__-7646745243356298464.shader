//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Decal" {
Properties {

_BaseColor ("Color", Color) = (0.5,0.5,0.5,0.5)

_BaseMap ("Texture", 2D) = "white" { }

_BlendMode ("Blend Mode", Float) = 0.0

_SrcBlend ("Src Blend", Float) = 5.0

_DestBlend ("Dest Blend", Float) = 10.0

_DepthFade ("Depth Fade", Float) = 3.0

_MainTex ("Main Tex", 2D) = "white" { }

_Color ("Color", Color) = (1,1,1,1)

_DeployZoneStencilValue ("Deploy Zone Stencil Value", Float) = 2.0

}
SubShader {
 LOD 200
 Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Fade" }
 Pass {
  LOD 200
  Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Fade" }
 ZTest Off
 ZWrite Off
  GpuProgramID 43115
}
}
CustomEditor "Gryphon.Editor.DecalShaderGUI"
}