# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:708c695718913e778e4e2ba14ae97ae91fc96cf82efc47f9c2879642111a92db
BASE_IMAGE_DIGEST_8.2-r24 := sha256:5d70b445b3217b70259ae306faec57bec8ce4671d40e9199274ed8bbff777e15
BASE_IMAGE_DIGEST_8.4 := sha256:b4630961b0b626380b0acb501f781e4e2f79b4b63c85e6b7f70231a41ce24ce6
BASE_IMAGE_DIGEST_8.4-apache := sha256:ccfb0cc4cb63a98c1dea3b9cb471490d0f4a73bb1fe7923f0b346fb57c734079
BASE_IMAGE_DIGEST_8.4-apache-r24 := sha256:e689325834815b24608ec66258e60ace677aa2b7e52f3758b43849c113807926
BASE_IMAGE_DIGEST_8.4-r24 := sha256:9e4ec4d094ee72d1779ec7abeb7b3a27cff3c8de372252f6c37e007fa52a116f

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
