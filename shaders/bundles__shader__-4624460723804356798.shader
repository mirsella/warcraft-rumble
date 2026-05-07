//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Unlit/Transparent" {
Properties {

_Color ("Main Color (A=Opacity)", Color) = (1,1,1,1)

_MainTex ("Base (A=Opacity)", 2D) = "" { }

}
SubShader {
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" }
 Pass {
  Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" }
 ZWrite Off
  GpuProgramID 38521
}
}
SubShader {
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" }
 Pass {
  Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" }
 ZWrite Off
  GpuProgramID 80275
}
}
}