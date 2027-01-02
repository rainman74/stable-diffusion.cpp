@echo off
setlocal DisableDelayedExpansion

:INIT
cd /d "%~dp0"
if not exist "output" md "output"

set "PROMPT=%~1"
if "%PROMPT%"=="" (
    set "PROMPT=A poster for a specialty coffee brand, bold sans-serif headline MING COFFEE across the top, warm beige background, clean grid layout, product photo of a ceramic cup, editorial graphic design, sharp typography, high detail, 8k"
)

set "NEGATIVE_PROMPT=%~2"
if "%NEGATIVE_PROMPT%"=="" (
    set "NEGATIVE_PROMPT=blurry, lowres, bad anatomy, deformed, extra limbs, mutated hands, ugly, overexposed, harsh light, misspelled text, garbled letters, clipped letters, cluttered layout, plastic, low contrast, child, young"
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
  --diffusion-model models\ming_image_0.2_design-Q8_0.gguf ^
  --llm models\Ming-Image-0.1-Ling-Mini-2.0-Q4_K_M.gguf ^
  --vae models\ming_image_vae_bf16.safetensors ^
  --tokenizer models\ming_image_tokenizer.json ^
  --backend te=cpu,vae=cuda0,diffusion=cuda0 ^
  -W 1024 ^
  -H 1024 ^
  --steps 12 ^
  --cfg-scale 1.0 ^
  --sampling-method euler ^
  --hires ^
  --hires-scale 2.0 ^
  --hires-steps 8 ^
  --hires-denoising-strength 0.4 ^
  --vae-tiling ^
  --vae-tile-size 1024 ^
  --vae-tile-overlap 0.5 ^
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

