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

set "OUTPUT=%~3"
if "%OUTPUT%"=="" set "OUTPUT=output\%~n0.png"
set "HIRES=output\%~n0_hires.png"

:MAIN
echo %~nx0 -^> "%OUTPUT%"
echo.

sd-cli.exe ^
  -M img_gen ^
  -o "%HIRES%" ^
  --diffusion-model models\z_image_turbo-Q8_0.gguf ^
  --llm models\qwen3_4b_f32-q4_0.gguf ^
  --vae models\ae.safetensors ^
  --lora-model-dir models\loras ^
  --backend te=cpu,vae=cuda0,diffusion=cuda0 ^
  -W 1216 ^
  -H 832 ^
  --steps 20 ^
  --cfg-scale 1.0 ^
  --guidance 0.0 ^
  --flow-shift 7.0 ^
  --sampling-method euler ^
  --linear-scale 0.0078125 ^
  --attn-scale 0.0078125 ^
  --flash-attn off,diffusion=on ^
  --hires ^
  --hires-scale 2.0 ^
  --hires-steps 10 ^
  --hires-denoising-strength 0.5 ^
  --vae-tiling ^
  --vae-tile-overlap 0.75 ^
  --max-vram 6 ^
  --offload-to-cpu ^
  -v ^
  -p "%PROMPT%" ^
  -n "%NEGATIVE_PROMPT%"

echo.

sd-cli.exe ^
  -M upscale ^
  -i "%HIRES%" ^
  -o "%OUTPUT%" ^
  --upscale-model models\RealESRGAN_x4plus.pth ^
  --upscale-tile-size 128

echo.
echo Done (exit code %errorlevel%): "%OUTPUT%"

:END
endlocal

