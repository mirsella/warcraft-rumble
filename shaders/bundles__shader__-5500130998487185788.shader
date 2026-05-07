//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Graphy/Graph Standard" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

_Color ("Tint", Color) = (1,1,1,1)

[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0.0

_GoodColor ("Good Color", Color) = (1,1,1,1)

_CautionColor ("Caution Color", Color) = (1,1,1,1)

_CriticalColor ("Critical Color", Color) = (1,1,1,1)

_GoodThreshold ("Good Threshold", Float) = 0.5

_CautionThreshold ("Caution Threshold", Float) = 0.25

}
SubShader {
 Pass {
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 30290
}
}
}