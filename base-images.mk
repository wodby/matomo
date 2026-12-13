# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:bf3703eff6267424641ebcbf7880c511c8e718729adff1d06a2f5bbe2429781b
BASE_IMAGE_DIGEST_8.2-r23 := sha256:d40daf3739f55ec2977b784bbb56c245599184c875b8970e74395c4e255a3aab
BASE_IMAGE_DIGEST_8.4 := sha256:93d30b168bab88551cee14afbc22e3498b6c1ef81e42139860ebbc1b321fcdc7
BASE_IMAGE_DIGEST_8.4-apache := sha256:26340f05656f1f78c68677aa91aa778cd2a9dcaa44fce5be64105f968eda2fb5
BASE_IMAGE_DIGEST_8.4-apache-r23 := sha256:e1b458ffc8e4050985e6311066cac4e5de4e7d832896c91c30ec1e8cfff8bbf3
BASE_IMAGE_DIGEST_8.4-r23 := sha256:92545eb45529a4d4701dd0546000ec82791665687d24d24f7d3501be21d2fe2d

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
