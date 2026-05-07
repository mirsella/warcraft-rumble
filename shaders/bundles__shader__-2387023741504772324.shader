//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/SpriteStencil" {
Properties {

_MainTex ("Diffuse", 2D) = "white" { }

_MaskTex ("Mask", 2D) = "white" { }

_NormalMap ("Normal Map", 2D) = "bump" { }

_Color ("Tint", Color) = (1,1,1,1)

_RendererColor ("RendererColor", Color) = (1,1,1,1)

_Flip ("Flip", Vector) = (1,1,1,1)

_AlphaTex ("External Alpha", 2D) = "white" { }

_EnableExternalAlpha ("Enable External Alpha", Float) = 0.0

_SpriteStencilValue ("Stencil Value", Float) = 4.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "DefaultUniversal"
  Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Cull Off
  GpuProgramID 46382
}
}
Fall back "Sprites/Default"
}