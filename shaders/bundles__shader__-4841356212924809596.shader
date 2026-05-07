//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Hidden/AstarPathfindingProject/Navmesh" {
Properties {

_Color ("Main Color", Color) = (1,1,1,0.5)

_MainTex ("Texture", 2D) = "white" { }

_Scale ("Scale", Float) = 1.0

_FadeColor ("Fade Color", Color) = (1,1,1,0.3)

}
SubShader {
 LOD 200
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent+1" "RenderType" = "Transparent" }
 Pass {
  LOD 200
  Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent+1" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
 Offset -2.0, 50.0
  GpuProgramID 52986
}
}
}