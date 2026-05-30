#!/bin/bash
git clone https://github.com/meituan-longcat/LongCat-Video.git
cd LongCat-Video
pip install torch==2.5.1 torchvision==0.20.1 torchaudio==2.5.1 --index-url https://download.pytorch.org/whl/cu124
pip install -r requirements.txt
pip install ninja packaging
pip install flash-attn==2.7.4.post1
grep -v -E 'libsndfile1|tritonserverclient' requirements_avatar.txt > req_fixed.txt
pip install -r req_fixed.txt
export HF_ENDPOINT=https://hf-mirror.com
huggingface-cli download meituan-longcat/LongCat-Video-Avatar-1.5 --local-dir ./weights/LongCat-Video-Avatar-1.5 --include 'base_model/*' 'config.json' 'whisper-large-v3/*' --resume-download
huggingface-cli download meituan-longcat/LongCat-Video --local-dir ./weights/LongCat-Video --include 'tokenizer/*' 'text_encoder/*' 'vae/*' 'scheduler/*' --resume-download
echo Done
