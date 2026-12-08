# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:d4c3af146f833faf5aa5200a6bad93eb6d57aea8c1fc4604d667fc3d49a3282f
BASE_IMAGE_DIGEST_8.2-r21 := sha256:7342ecf30d1d9994e0d428e6bf46b479b484eacc3b74397a0ed184e96493b276
BASE_IMAGE_DIGEST_8.4 := sha256:aa144d8e0b2e1721224cd15460d84e948e49d83b74833ce457ecdd9a7c955c46
BASE_IMAGE_DIGEST_8.4-r21 := sha256:5da355fd9ca9018910ac6d86762a1c7ab5e5f3759641a1e6e8b3c6830ce533c1
BASE_IMAGE_DIGEST_8.4-apache := sha256:598ca4a016fe3e923e035ff6c5cffc9ec008072ae34e3dfe367c8810315a948e
BASE_IMAGE_DIGEST_8.4-apache-r21 := sha256:b900b8ce90355463db47676d96d222d8e290d52de0aed947e131d9ebcd79ba7a

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
