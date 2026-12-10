# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:f7c68e7295de709651c3c911f092aecfb7427530b32175843e7396cb319b8bbe
BASE_IMAGE_DIGEST_8.2-r22 := sha256:e7e3fd5bb0eb981cfdbe774b6da7a54174efb69ec78a48d884a0e2299580c7ac
BASE_IMAGE_DIGEST_8.4 := sha256:7439625f63e4fcd84bc109ec86b6051c53889d8c68fe3b689b6dad2df2e72db4
BASE_IMAGE_DIGEST_8.4-apache := sha256:063c50f343360e284be82b64366e232bfe4e404e51b37dd5bcacd4e6baa199a6
BASE_IMAGE_DIGEST_8.4-apache-r22 := sha256:bc0fc7917036d260b75079fce57fa8c4859f2c2f0fbf4d93e5e3a30cee0ab76a
BASE_IMAGE_DIGEST_8.4-r22 := sha256:355767985bc284e0a72eb9195407f60c1e62ee51dcab0da1ad23a143bf9d62fb

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
