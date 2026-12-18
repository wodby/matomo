# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:708c695718913e778e4e2ba14ae97ae91fc96cf82efc47f9c2879642111a92db
BASE_IMAGE_DIGEST_8.2-r23 := sha256:d40daf3739f55ec2977b784bbb56c245599184c875b8970e74395c4e255a3aab
BASE_IMAGE_DIGEST_8.4 := sha256:b4630961b0b626380b0acb501f781e4e2f79b4b63c85e6b7f70231a41ce24ce6
BASE_IMAGE_DIGEST_8.4-apache := sha256:ccfb0cc4cb63a98c1dea3b9cb471490d0f4a73bb1fe7923f0b346fb57c734079
BASE_IMAGE_DIGEST_8.4-apache-r23 := sha256:e1b458ffc8e4050985e6311066cac4e5de4e7d832896c91c30ec1e8cfff8bbf3
BASE_IMAGE_DIGEST_8.4-r23 := sha256:92545eb45529a4d4701dd0546000ec82791665687d24d24f7d3501be21d2fe2d

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
