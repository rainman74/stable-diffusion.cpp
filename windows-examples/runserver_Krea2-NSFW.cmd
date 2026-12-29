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

:MAIN
echo %~nx0 -^> http://127.0.0.1:1234
echo.

start http://127.0.0.1:1234

sd-server.exe ^
  --listen-ip 127.0.0.1 ^
  --listen-port 1234 ^
  --serve-html-path webui\index.html ^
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
  -p "%PROMPT%" ^
  -n "%NEGATIVE_PROMPT%"

echo.
echo Done (exit code %errorlevel%)

:END
endlocal
