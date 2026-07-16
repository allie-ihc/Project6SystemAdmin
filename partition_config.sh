# enable MIG mode on the GPU
sudo nvidia-smi -i "$GPU" -mig 1

# Create partitions in the GPU (3g for cs dept, 2 1g for library and registrar)
sudo nvidia-smi mig -i "$GPU" -cgi 9,19,19

# pin an ollama workload to the first partition
CUDA_VISIBLE_DEVICES=MIG-<UUID> ollama ollama 3.1:8b

# because I don't have access to an actual large GPU, I cannot run these commands
