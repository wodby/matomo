# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:bf3703eff6267424641ebcbf7880c511c8e718729adff1d06a2f5bbe2429781b
BASE_IMAGE_DIGEST_8.2-r22 := sha256:e7e3fd5bb0eb981cfdbe774b6da7a54174efb69ec78a48d884a0e2299580c7ac
BASE_IMAGE_DIGEST_8.4 := sha256:93d30b168bab88551cee14afbc22e3498b6c1ef81e42139860ebbc1b321fcdc7
BASE_IMAGE_DIGEST_8.4-apache := sha256:26340f05656f1f78c68677aa91aa778cd2a9dcaa44fce5be64105f968eda2fb5
BASE_IMAGE_DIGEST_8.4-apache-r22 := sha256:bc0fc7917036d260b75079fce57fa8c4859f2c2f0fbf4d93e5e3a30cee0ab76a
BASE_IMAGE_DIGEST_8.4-r22 := sha256:355767985bc284e0a72eb9195407f60c1e62ee51dcab0da1ad23a143bf9d62fb

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
