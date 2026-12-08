@echo off
setlocal DisableDelayedExpansion

:INIT
cd /d "%~dp0"
if not exist "output" md "output"

set "PROMPT=%~1"
if "%PROMPT%"=="" (
    set "PROMPT=Extremely beautiful young Latina woman early 20s, walking sensually and confidently towards the viewer along the wet sand at the shoreline during golden hour, full body front view head to toe, legs in natural stride with slight spread, highly explicit and detailed view of her pussy and labia, very explicit nudity, long light brown wavy hair blowing in the wind, light natural freckles on nose and cheeks, gorgeous delicate face with high cheekbones, large captivating almond-shaped eyes, full plump lips, soft devoted submissive seductive gaze directly at the viewer, gentle vulnerable yet lustful eyes, slightly open mouth with tender inviting expression, cinematic masterpiece, epic wide angle shot, dramatic volumetric golden sunlight with god rays, anamorphic bokeh, rich filmic teal-orange color grading, shot on 35mm film, shallow depth of field, hyper detailed photorealistic, completely nude, perfect natural body and bare breasts, gentle waves lapping at her feet with soft foam, highly sensual dreamy erotic atmosphere, masterpiece, best quality, ultra-detailed, 8k"
)

set "NEGATIVE_PROMPT=%~2"
if "%NEGATIVE_PROMPT%"=="" (
    set "NEGATIVE_PROMPT=low quality, blurry, bad anatomy, deformed body, mutated hands, extra limbs, fused fingers, missing limbs, bad proportions, ugly, disfigured, cartoon, anime, painting, 3d render, cgi, plastic skin, doll-like, overexposed, underexposed, harsh lighting, watermark, text, logo, clothes, bikini, underwear, censored, covered pussy, closed legs, legs together, mosaic, pixelated, grainy, bad face, old, wrinkles, child, young girl, flat lighting, dull colors"
)

set "OUTPUT=%~3"
if "%OUTPUT%"=="" set "OUTPUT=output\%~n0.webm"

set "FRAMES=%~4"
if "%FRAMES%"=="" set "FRAMES=16"

:MAIN
echo %~nx0 -^> "%OUTPUT%"
echo.

sd-cli.exe ^
  -M vid_gen ^
  -o "%OUTPUT%" ^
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
  -v ^
  -p "%PROMPT%" ^
  -n "%NEGATIVE_PROMPT%"

echo.
echo Done (exit code %errorlevel%): "%OUTPUT%"

:END
endlocal

