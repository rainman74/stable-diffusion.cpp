@echo off
setlocal DisableDelayedExpansion

:INIT
cd /d "%~dp0"
if not exist "output" md "output"

set "PROMPT=%~1"
if "%PROMPT%"=="" (
    set "PROMPT=Candid flash photo, Amateur phone photo, Candid amateur photo, a young woman in a summer dress smiling at the camera, golden hour light, natural skin texture, shallow depth of field, 35mm film look, high detail <lora:Verite_realism:1.0>"
)

set "NEGATIVE_PROMPT=%~2"
if "%NEGATIVE_PROMPT%"=="" (
    set "NEGATIVE_PROMPT=blurry, lowres, bad anatomy, deformed, extra limbs, mutated hands, ugly, cartoon, anime, painting, plastic skin, overexposed, harsh light, text, watermark, censorship, child, young, old, wrinkles, bad proportions"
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
  --diffusion-model models\Krea-2-Turbo-Q4_K_M.gguf ^
  --llm models\Qwen3VL-4B-Instruct-Q4_K_M.gguf ^
  --vae models\wan2.1_vae.safetensors ^
  --lora-model-dir models\loras ^
  --backend te=cpu,vae=cuda0,diffusion=cuda0 ^
  -W 1024 ^
  -H 1024 ^
  --steps 8 ^
  --cfg-scale 1.0 ^
  --sampling-method euler ^
  --hires ^
  --hires-scale 2.0 ^
  --hires-steps 8 ^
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
