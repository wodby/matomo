# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:61acd562034c2c7e9fa6448ef044ecdc01558cd5442137d4e93ed6063c9e77f3
BASE_IMAGE_DIGEST_8.2-r20 := sha256:6e56b2756e2de8e2487bfb4ac6ae2e49c96f28ad01d4554dbdbeace522927381
BASE_IMAGE_DIGEST_8.4-apache := sha256:71cc2d61163b634b40bc93aac42a35de497a9ff12282f4ad0f2ef1b7660b1921
BASE_IMAGE_DIGEST_8.4-apache-r20 := sha256:6f1509e5ec63bae4b59f1c2e984fff43bbd66256a03b33b2257684eab0375a3d

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
