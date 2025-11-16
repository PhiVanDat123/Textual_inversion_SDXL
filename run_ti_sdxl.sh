#!/bin/bash
PRETRAINED_MODEL="stabilityai/stable-diffusion-xl-base-1.0"   
TRAIN_DATA_DIR="/workspace/TI_data"                              
PLACEHOLDER_TOKEN="<myface>"                                   
INITIALIZER_TOKEN="person"                                     
OUTPUT_DIR="/workspace/Textual_inversion_SDXL/checkpoints"                                  


python -u textual_inversion_sdxl.py \
    --pretrained_model_name_or_path "$PRETRAINED_MODEL" \
    --train_data_dir "$TRAIN_DATA_DIR" \
    --placeholder_token "$PLACEHOLDER_TOKEN" \
    --initializer_token "$INITIALIZER_TOKEN" \
    --output_dir "$OUTPUT_DIR" \
    --save_steps 500 \
    --num_vectors 1 \
    --resolution 512 \
    --train_batch_size 2 \
    --learning_rate 1e-4 \
    --max_train_steps 5000 \
    --mixed_precision bf16 \
    --repeats 100 \
    --validation_prompt "a portrait photo of $PLACEHOLDER_TOKEN" \
    --num_validation_images 4 \
    --validation_steps 100 
