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
if "%FRAMES%"=="" set "FRAMES=16"

:MAIN
echo %~nx0 -^> http://127.0.0.1:1234
echo.

start http://127.0.0.1:1234

sd-server.exe ^
  --listen-ip 127.0.0.1 ^
  --listen-port 1234 ^
  --serve-html-path webui\index.html ^
  --diffusion-model models-backup\ltx-2.3-22b-distilled-Q4_K_M.gguf ^
  --llm models-backup\gemma-3-12b-it-Q4_K_M.gguf ^
  --embeddings-connectors models-backup\ltx-2.3-22b-distilled_embeddings_connectors.safetensors ^
  --vae models-backup\ltx-2.3-22b-distilled_video_vae.safetensors ^
  --audio-vae models-backup\ltx-2.3-22b-distilled_audio_vae.safetensors ^
  --backend te=cpu,vae=cuda0,diffusion=cuda0 ^
  -W 512 ^
  -H 512 ^
  --video-frames %FRAMES% ^
  --fps 16 ^
  --steps 8 ^
  --guidance 1.0 ^
  --flow-shift 3.0 ^
  --hires-upscalers-dir models-backup ^
  --hires-upscaler ltx-2.3-spatial-upscaler-x2-1.1 ^
  --hires ^
  --hires-steps 4 ^
  --vae-tiling ^
  --temporal-tiling ^
  --max-vram 7 ^
  --offload-to-cpu ^
  -p "%PROMPT%" ^
  -n "%NEGATIVE_PROMPT%"

echo.
echo Done (exit code %errorlevel%)

:END
endlocal

