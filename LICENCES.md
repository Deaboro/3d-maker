# Licences and credits

This is a plain overview, not legal advice. The real terms are behind the links. Checked on 23 December 2026.

## 3D Maker itself

The maker of 3D Maker has not picked a licence yet. Until then all rights stay with them: you may use the copy you were
given, but ask before you pass it on or publish it.

One exception: `app/nodes/maker3d/` (two files) runs inside ComfyUI and uses its code, so that folder is under the
GNU General Public License, version 3 or later, like ComfyUI. The text is in `licences/GPL-3.0.txt`.

## Inside this package

| Part | Made by | Terms |
|---|---|---|
| three.js r188 (`app/ui/three/`) | the three.js authors | MIT, text in `app/ui/three/LICENSE` |

The example pictures were made for this app: drawn by code, or made with the AI files below.

## Fetched by the installer: AI files

None of these are in the package. Your PC gets them straight from huggingface.co. The one marked **LIMIT** matters most.

| File | What it does | Made by | Terms |
|---|---|---|---|
| pixal3d_int8_convrot, pixal3d_multiview_int8_convrot | picture to 3D | TencentARC, [Pixal3D](https://huggingface.co/TencentARC/Pixal3D) | MIT |
| trellis_2_int8_convrot, trellis_2_shape_vae_bf16, trellis_2_texture_vae_bf16 | picture to 3D, shape and colours | Microsoft, [TRELLIS.2](https://huggingface.co/microsoft/TRELLIS.2-4B) | MIT |
| dino_v3_L_naf_fp32 | reads the picture | Meta, [DINOv3](https://huggingface.co/facebook/dinov3-vitl16-pretrain-lvd1689m), and Valeo.ai, [NAF](https://github.com/valeoai/NAF) | [DINOv3 License](https://ai.meta.com/resources/models-and-libraries/dinov3-license/): selling is allowed, military and weapon uses are not. Apache 2.0 for the NAF part |
| birefnet | cuts out the object | [BiRefNet](https://huggingface.co/ZhengPeng7/BiRefNet) | MIT |
| **LIMIT** moge_2_vitl_normal_fp16 | works out the camera angle | Microsoft, [MoGe-2](https://huggingface.co/Ruicheng/moge-2-vitl-normal) | **Not clear.** The makers now say the weights are [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/), non-commercial only. The copy this installer fetches ([Comfy-Org/MoGe](https://huggingface.co/Comfy-Org/MoGe)) says MIT. Treat it as **not for commercial use** until that is settled |
| flux-2-klein-4b-fp8 | makes and changes pictures | Black Forest Labs, [FLUX.2 klein 4B](https://huggingface.co/black-forest-labs/FLUX.2-klein-4b-fp8) | Apache 2.0 |
| qwen_3_4b | reads your words | Alibaba, [Qwen3-4B](https://huggingface.co/Qwen/Qwen3-4B) | Apache 2.0 |
| flux2-vae | turns AI data into pictures | Black Forest Labs, the copy from [FLUX.2 klein 4B](https://huggingface.co/Comfy-Org/Flux-2-Klein-4B) | Apache 2.0 |
| sam3.1_multiplex_fp16 | finds parts of a model | Meta, [SAM 3.1](https://huggingface.co/facebook/sam3.1) | [SAM License](https://huggingface.co/Comfy-Org/sam3.1/blob/main/LICENSE): selling is allowed, military and weapon uses are not |

Built with DINOv3. The versions for ComfyUI were packed by [Comfy-Org](https://huggingface.co/Comfy-Org).

## Fetched by the installer: programs

| Part | Terms |
|---|---|
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) 0.49.0 | GNU GPL 3 |
| PyTorch, torchvision, torchaudio | BSD style, with parts under other free licences |
| NVIDIA CUDA parts (`nvidia-*`, `cuda-*`) | mostly NVIDIA's own closed licence; they come from pypi.org |
| pynanoinstantmeshes (quad faces) | BSD |
| NumPy, SciPy, Pillow | BSD style / MIT-CMU |
| about 85 smaller Python parts | listed in `python-parts.txt`; mostly MIT, BSD and Apache 2.0, a few MPL 2.0, GPL 3 (ComfyUI's own) and PSF. `comfy-aimdo`, `comfyui_frontend_package` and `cuda-toolkit` do not state a licence in their package details |

GTK, libadwaita, WebKitGTK and PyGObject come from your own Linux and are not part of this package.

Cura, Pixelorama and the names of other products belong to their owners. 3D Maker is not connected to any of them.
