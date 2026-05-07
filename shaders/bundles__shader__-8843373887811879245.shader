//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/PostProcess/FXAA" {
Properties {

_MainTex ("-", 2D) = "white" { }

_FXAAThreshold ("Threshold", Float) = 5.0

_FXAASharpness ("Sharpness", Float) = 0.6000000238418579

}
SubShader {
 Pass {
 ZTest Always
 ZWrite Off
 Cull Off
  GpuProgramID 37284
}
}
}