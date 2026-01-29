#!/bin/bash
PROMPT_VERSION=llava_v1
CUDA_LAUNCH_BLOCKING=1
task=multi_head
lrs=(1e-5 2e-5 3e-5 4e-5 5e-5 6e-5 7e-5 8e-5 9e-5 1e-4 2e-4 3e-4 4e-4 5e-4 6e-4 7e-4 8e-4 9e-4)
seeds=(42 111 9999)
for lr in "${lrs[@]}" ; do
    for seed in "${seeds[@]}" ; do

        deepspeed --master_port 12347 llava/train/train_mem.py \
            --deepspeed ./scripts/zero2.json \
            --model_name_or_path model_weights \
            --version $PROMPT_VERSION \
            --data_path jsons/fixed_format/hand_made.json \
            --image_folder datasets/ \
            --vision_tower clip_4layers_336 \
            --mm_projector_type mlp2x_gelu \
            --mm_vision_select_layer -2 \
            --mm_use_im_start_end False \
            --mm_use_im_patch_token False \
            --image_aspect_ratio pad \
            --bf16 True \
            --do_train True \
            --output_dir ./checkpoints/$task/$lr \
            --num_train_epochs 300 \
            --per_device_train_batch_size 8 \
            --per_device_eval_batch_size 1 \
            --gradient_accumulation_steps 1 \
            --save_epochs 50 \
            --evaluation_strategy "no" \
            --save_strategy "steps" \
            --save_steps 500000 \
            --save_total_limit 1 \
            --learning_rate $lr \
            --weight_decay 0. \
            --warmup_ratio 0.03 \
            --loss "GIoULoss" \
            --lr_scheduler_type "cosine" \
            --tf32 True \
            --logging_steps 1 \
            --model_max_length 2048 \
            --gradient_checkpointing True \
            --dataloader_num_workers 4 \
            --lazy_preprocess True \
            --report_to wandb \
            --seed $seed \
            --data_seed $seed \
            --full_determinism True \
            --esd_flag False \

    done
done