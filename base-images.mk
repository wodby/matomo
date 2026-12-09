# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:a16b484f964cb77fb5fcc9b16a733e511ea8e86123740bb82fe0498cb4ee801a
BASE_IMAGE_DIGEST_8.2-r21 := sha256:7342ecf30d1d9994e0d428e6bf46b479b484eacc3b74397a0ed184e96493b276
BASE_IMAGE_DIGEST_8.4 := sha256:cdce134517215b1bcd39b9bf4315d6badd11cdebaa48bf9a538a622875f01acf
BASE_IMAGE_DIGEST_8.4-apache := sha256:e0cda1015f8ec5c7652450bddda84ce3c8d31ac844ed93519bca952ec507b0e9
BASE_IMAGE_DIGEST_8.4-apache-r21 := sha256:b900b8ce90355463db47676d96d222d8e290d52de0aed947e131d9ebcd79ba7a
BASE_IMAGE_DIGEST_8.4-r21 := sha256:5da355fd9ca9018910ac6d86762a1c7ab5e5f3759641a1e6e8b3c6830ce533c1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
