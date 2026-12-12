# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:c961c5416bb6cf0ebec81e77645797ccef8bb64dd2b726d4ffc60106ffd90671
BASE_IMAGE_DIGEST_8.2-r22 := sha256:e7e3fd5bb0eb981cfdbe774b6da7a54174efb69ec78a48d884a0e2299580c7ac
BASE_IMAGE_DIGEST_8.4 := sha256:b54d6a5377b61a76ae37813d9f51489fcf8c3fd56e0c1e7d88391caf0627c01a
BASE_IMAGE_DIGEST_8.4-apache := sha256:e3b2c9e54ca03b845b4298dfacbc099523d45a91b02c2cf724e1eee54e8da60e
BASE_IMAGE_DIGEST_8.4-apache-r22 := sha256:bc0fc7917036d260b75079fce57fa8c4859f2c2f0fbf4d93e5e3a30cee0ab76a
BASE_IMAGE_DIGEST_8.4-r22 := sha256:355767985bc284e0a72eb9195407f60c1e62ee51dcab0da1ad23a143bf9d62fb

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
