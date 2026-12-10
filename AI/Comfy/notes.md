# ComfyUI --- Installation Notes

**Last updated:** 2026-12-02\
**Status:** Setup functional.
** V0.2 **

## 1. Machine and software

  ---------------------------------------------------------------------------------
  Item                                Confirmed value
  ----------------------------------- ---------------------------------------------
  OS                                  Fedora 45

  GPU                                 NVIDIA GeForce GTX 1080

  GPU architecture                    Pascal

  Python                              3.12.16

  ComfyUI repository                  `~/Programming/Experiments/ComfyUI/ComfyUI`

  Python virtual environment          `~/Programming/Experiments/ComfyUI/.venv`

  PyTorch/CUDA                        Installation attempted using a CUDA 12.6
                                      build; installed versions and runtime
                                      compatibility are not yet verified
  ---------------------------------------------------------------------------------

The GTX 1080 is a Pascal GPU with compute capability **6.1**. Preserve
compatibility with this architecture when selecting or changing PyTorch
and related packages.

## 2. Project layout

The established layout is:

``` text
~/Programming/Experiments/ComfyUI/
├── .venv/
└── ComfyUI/
    ├── main.py
    ├── requirements.txt
    └── models/
```

The virtual environment is beside the cloned ComfyUI repository, not
inside it. From the repository directory, activate it with:

``` bash
source ../.venv/bin/activate
```

## 3. Reproducible setup commands

### Enter the repository and activate the environment

``` bash
cd ~/Programming/Experiments/ComfyUI/ComfyUI
source ../.venv/bin/activate
```

### Install ComfyUI dependencies --- next action

``` bash
python -m pip install -r requirements.txt
```

This step has **not yet been completed**. Keep the virtual environment
activated.

### Verify PyTorch and CUDA

After the dependency installation, run:

``` bash
python -c "import torch; print('PyTorch:', torch.__version__); print('CUDA:', torch.version.cuda); print('Available:', torch.cuda.is_available()); print('GPU:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'Not detected')"
```

Record the output. It establishes: - the installed PyTorch version; -
the CUDA version against which that PyTorch build was compiled; -
whether CUDA is available to PyTorch; - whether the GTX 1080 is
detected.

A successful import or a reported CUDA version alone does not prove that
GPU inference works.

## 4. Launch ComfyUI

From the repository directory, with `.venv` activated:

``` bash
python main.py
```

Open the local interface:

``` text
http://127.0.0.1:8188
```

Stop the server from its terminal with `Ctrl+C`.

## 5. Model directory reference

Place model files in the matching ComfyUI directories:

  Model type    Directory
  ------------- --------------------------
  Checkpoints   `models/checkpoints/`
  VAE           `models/vae/`
  LoRAs         `models/loras/`
  ControlNet    `models/controlnet/`
  Upscalers     `models/upscale_models/`

These are paths relative to the ComfyUI repository. The model files
themselves have not yet been selected or installed.

## 6. Validation sequence

Proceed in this order:

1.  Complete `pip install -r requirements.txt`.
2.  Run the PyTorch/CUDA verification command and retain its full
    output.
3.  Confirm that the GTX 1080 is detected and that the installed PyTorch
    build supports Pascal (compute capability 6.1).
4.  Launch ComfyUI and confirm that the local interface loads.
5.  Run a lightweight Stable Diffusion 1.5 workflow to test actual GPU
    inference.
6.  Observe VRAM usage and generation performance.

Do not treat GPU detection as a substitute for the inference test.

## 7. Compatibility and change-control notes

-   Do **not** upgrade PyTorch or change CUDA versions blindly.
-   The GPU is a GTX 1080 (Pascal, compute capability 6.1); check
    support for this architecture before changing the PyTorch build.
-   The CUDA 12.6 PyTorch installation was attempted, but its success
    and Pascal compatibility have not yet been established.
-   Do not add xFormers or other memory optimizations pre-emptively.
    Consider them only if testing shows they are needed, and verify
    compatibility before installing them.

## 8. Current state and next action

  Step                                               State
  -------------------------------------------------- ------------------------------
  Fedora 45 and GTX 1080 identified                  Confirmed
  Python 3.12.16 identified                          Confirmed
  ComfyUI repository cloned at the recorded path     Confirmed
  Virtual environment created at the recorded path   Confirmed
  PyTorch installation using CUDA 12.6               Attempted; result unverified
  ComfyUI requirements installed                     Not yet done
  PyTorch/CUDA/GPU verification                      Pending
  ComfyUI launch                                     Pending
  Model files configured                             Pending
  SD 1.5 GPU inference test                          Pending
  VRAM/performance check                             Pending

**Immediate next action:** run the dependency installation command in
section 3. Do not change the PyTorch/CUDA installation before collecting
and reviewing the verification output.

