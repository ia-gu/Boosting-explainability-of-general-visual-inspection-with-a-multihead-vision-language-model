# #!/bin/bash
# PROMPT_VERSION=llava_v1
# CUDA_LAUNCH_BLOCKING=1
# # DATA_ROOT=./playground/data
# model_size=7b
# task=hessian_added_data
# # /home/ueno/vip-llava/checkpoints/hand_made_v3_batch_size-8/2e-5/10
# # /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/15
# # jsons/for_conversation/rename_full_hand_made_v3.json

# deepspeed --master_port 12347 llava/train/train_mem.py \
#     --deepspeed ./scripts/zero1.json \
#     --model_name_or_path /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/15 \
#     --version $PROMPT_VERSION \
#     --data_path jsons/for_conversation/hand_made.json \
#     --image_folder datasets/ \
#     --vision_tower clip_4layers_336 \
#     --mm_projector_type mlp2x_gelu \
#     --mm_vision_select_layer -2 \
#     --mm_use_im_start_end False \
#     --mm_use_im_patch_token False \
#     --image_aspect_ratio pad \
#     --bf16 True \
#     --do_train True \
#     --output_dir ./checkpoints/$task/vip-llava-$model_size \
#     --num_train_epochs 1 \
#     --per_device_train_batch_size 4 \
#     --per_device_eval_batch_size 1 \
#     --gradient_accumulation_steps 1 \
#     --save_epochs 10 \
#     --evaluation_strategy "no" \
#     --save_strategy "steps" \
#     --save_steps 500000 \
#     --save_total_limit 1 \
#     --learning_rate 1e-5 \
#     --weight_decay 0. \
#     --warmup_ratio 0.03 \
#     --loss "CrossEntropyLoss" \
#     --lr_scheduler_type "cosine" \
#     --logging_steps 1 \
#     --model_max_length 2048 \
#     --gradient_checkpointing True \
#     --dataloader_num_workers 4 \
#     --lazy_preprocess True \
#     --report_to wandb \
#     --seed 42 \
#     --data_seed 42 \
#     --full_determinism True \
#     --esd_flag True \

# #!/bin/bash
# PROMPT_VERSION=llava_v1
# CUDA_LAUNCH_BLOCKING=1
# # DATA_ROOT=./playground/data
# model_size=7b
# task=hessian_added_data
# # /home/ueno/vip-llava/checkpoints/hand_made_v3_batch_size-8/2e-5/10
# # /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/15
# # jsons/for_conversation/rename_full_hand_made_v3.json

# deepspeed --master_port 12347 llava/train/train_mem.py \
#     --deepspeed ./scripts/zero1.json \
#     --model_name_or_path /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/final \
#     --version $PROMPT_VERSION \
#     --data_path jsons/for_conversation/hand_made.json \
#     --image_folder datasets/ \
#     --vision_tower clip_4layers_336 \
#     --mm_projector_type mlp2x_gelu \
#     --mm_vision_select_layer -2 \
#     --mm_use_im_start_end False \
#     --mm_use_im_patch_token False \
#     --image_aspect_ratio pad \
#     --bf16 True \
#     --do_train True \
#     --output_dir ./checkpoints/$task/vip-llava-$model_size \
#     --num_train_epochs 1 \
#     --per_device_train_batch_size 4 \
#     --per_device_eval_batch_size 1 \
#     --gradient_accumulation_steps 1 \
#     --save_epochs 10 \
#     --evaluation_strategy "no" \
#     --save_strategy "steps" \
#     --save_steps 500000 \
#     --save_total_limit 1 \
#     --learning_rate 1e-5 \
#     --weight_decay 0. \
#     --warmup_ratio 0.03 \
#     --loss "CrossEntropyLoss" \
#     --lr_scheduler_type "cosine" \
#     --logging_steps 1 \
#     --model_max_length 2048 \
#     --gradient_checkpointing True \
#     --dataloader_num_workers 4 \
#     --lazy_preprocess True \
#     --report_to wandb \
#     --seed 42 \
#     --data_seed 42 \
#     --full_determinism True \
#     --esd_flag True \

# #!/bin/bash
# PROMPT_VERSION=llava_v1
# CUDA_LAUNCH_BLOCKING=1
# # DATA_ROOT=./playground/data
# model_size=7b
# task=hessian_added_data
# # /home/ueno/vip-llava/checkpoints/hand_made_v3_batch_size-8/2e-5/10
# # /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/15
# # jsons/for_conversation/rename_full_hand_made_v3.json

# deepspeed --master_port 12347 llava/train/train_mem.py \
#     --deepspeed ./scripts/zero1.json \
#     --model_name_or_path /home/ueno/vip-llava/checkpoints/hand_made-8/2e-5/42/20240812-134516/10 \
#     --version $PROMPT_VERSION \
#     --data_path jsons/for_conversation/hand_made.json \
#     --image_folder datasets/ \
#     --vision_tower clip_4layers_336 \
#     --mm_projector_type mlp2x_gelu \
#     --mm_vision_select_layer -2 \
#     --mm_use_im_start_end False \
#     --mm_use_im_patch_token False \
#     --image_aspect_ratio pad \
#     --bf16 True \
#     --do_train True \
#     --output_dir ./checkpoints/$task/vip-llava-$model_size \
#     --num_train_epochs 1 \
#     --per_device_train_batch_size 4 \
#     --per_device_eval_batch_size 1 \
#     --gradient_accumulation_steps 1 \
#     --save_epochs 10 \
#     --evaluation_strategy "no" \
#     --save_strategy "steps" \
#     --save_steps 500000 \
#     --save_total_limit 1 \
#     --learning_rate 1e-5 \
#     --weight_decay 0. \
#     --warmup_ratio 0.03 \
#     --loss "CrossEntropyLoss" \
#     --lr_scheduler_type "cosine" \
#     --logging_steps 1 \
#     --model_max_length 2048 \
#     --gradient_checkpointing True \
#     --dataloader_num_workers 4 \
#     --lazy_preprocess True \
#     --report_to wandb \
#     --seed 42 \
#     --data_seed 42 \
#     --full_determinism True \
#     --esd_flag True \


#!/bin/bash
PROMPT_VERSION=llava_v1
CUDA_LAUNCH_BLOCKING=1
# DATA_ROOT=./playground/data
model_size=7b
task=hessian_added_data
# /home/ueno/vip-llava/checkpoints/hand_made_v3_batch_size-8/2e-5/10
# /home/ueno/vip-llava/checkpoints/hand_made_111/3e-4/111/20240813-235629/15
# jsons/for_conversation/rename_full_hand_made_v3.json

deepspeed --master_port 12347 llava/train/train_mem.py \
    --deepspeed ./scripts/zero1.json \
    --model_name_or_path model_weights \
    --version $PROMPT_VERSION \
    --data_path jsons/for_conversation/hand_made.json \
    --image_folder datasets/ \
    --vision_tower clip_4layers_336 \
    --mm_projector_type mlp2x_gelu \
    --mm_vision_select_layer -2 \
    --mm_use_im_start_end False \
    --mm_use_im_patch_token False \
    --image_aspect_ratio pad \
    --bf16 True \
    --do_train True \
    --output_dir ./checkpoints/$task/vip-llava-$model_size \
    --num_train_epochs 1 \
    --per_device_train_batch_size 4 \
    --per_device_eval_batch_size 1 \
    --gradient_accumulation_steps 1 \
    --save_epochs 10 \
    --evaluation_strategy "no" \
    --save_strategy "steps" \
    --save_steps 500000 \
    --save_total_limit 1 \
    --learning_rate 1e-5 \
    --weight_decay 0. \
    --warmup_ratio 0.03 \
    --loss "CrossEntropyLoss" \
    --lr_scheduler_type "cosine" \
    --logging_steps 1 \
    --model_max_length 2048 \
    --gradient_checkpointing True \
    --dataloader_num_workers 4 \
    --lazy_preprocess True \
    --report_to wandb \
    --seed 42 \
    --data_seed 42 \
    --full_determinism True \
    --esd_flag True \
