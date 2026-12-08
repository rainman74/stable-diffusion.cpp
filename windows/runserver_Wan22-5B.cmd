@echo off
setlocal DisableDelayedExpansion

:INIT
cd /d "%~dp0"
if not exist "output" md "output"

set "PROMPT=%~1"
if "%PROMPT%"=="" (
    set "PROMPT=Stunningly beautiful Latina woman, full body shot, entire body clearly visible from head to toe, standing gracefully on a secluded tropical beach at golden hour, cinematic masterpiece, epic wide angle shot, dramatic volumetric golden sunlight, god rays, soft lens flare, anamorphic bokeh, filmic teal-orange color grading, shot on 35mm film, shallow depth of field, highly detailed, photorealistic, sensual elegant pose, explicit, completely naked, bare breasts visible, natural beauty, wind gently blowing her hair, waves at her feet, masterpiece, best quality, ultra-detailed, 8k"
)

set "NEGATIVE_PROMPT=%~2"
if "%NEGATIVE_PROMPT%"=="" (
    set "NEGATIVE_PROMPT=blurry, lowres, bad anatomy, deformed, extra limbs, mutated hands, ugly, cartoon, anime, painting, plastic skin, overexposed, harsh light, text, watermark, clothes, bikini, censorship, child, young, old, wrinkles, bad proportions"
)

set "FRAMES=%~3"
if "%FRAMES%"=="" set "FRAMES=33"

:MAIN
echo %~nx0 -^> http://127.0.0.1:1234
echo.

start http://127.0.0.1:1234

sd-server.exe ^
  --listen-ip 127.0.0.1 ^
  --listen-port 1234 ^
  --serve-html-path webui\index.html ^
  --diffusion-model models\Wan2.2-TI2V-5B-Q4_K_S.gguf ^
  --t5xxl models\umt5-xxl-encoder-Q4_K_M.gguf ^
  --vae models\wan2.2_vae.safetensors ^
  --backend te=cuda0,vae=cuda0,diffusion=cuda0 ^
  -W 640 ^
  -H 352 ^
  --video-frames %FRAMES% ^
  --fps 24 ^
  --steps 30 ^
  --cfg-scale 5.0 ^
  --flow-shift 5.0 ^
  --sampling-method euler ^
  --flash-attn on ^
  --vae-tiling ^
  --max-vram 0 ^
  --offload-to-cpu ^
  -p "%PROMPT%" ^
  -n "%NEGATIVE_PROMPT%"

echo.
echo Done (exit code %errorlevel%)

:END
endlocal

