# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:1e75cee50c536c9cfab38851c6d5fa6f4faa0bf13b2116655d4140a650d3bc6a
BASE_IMAGE_DIGEST_8.2-r24 := sha256:5d70b445b3217b70259ae306faec57bec8ce4671d40e9199274ed8bbff777e15
BASE_IMAGE_DIGEST_8.4 := sha256:47ea96357a24f3a76a10f1a9987e560ccc3a2c421a703d9bb3a15bbbe98306eb
BASE_IMAGE_DIGEST_8.4-apache := sha256:e927647c0b3c2729d9d7b1cd4c1866800fbf40e8ec5951f6bcbd991b9243ad40
BASE_IMAGE_DIGEST_8.4-apache-r24 := sha256:e689325834815b24608ec66258e60ace677aa2b7e52f3758b43849c113807926
BASE_IMAGE_DIGEST_8.4-r24 := sha256:9e4ec4d094ee72d1779ec7abeb7b3a27cff3c8de372252f6c37e007fa52a116f

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
