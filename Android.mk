LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)
LOCAL_PREBUILT_STATIC_JAVA_LIBRARIES := compatdx:build/libs/compatdx.jar
include $(BUILD_HOST_PREBUILT)

BUILDER := $(LOCAL_PATH)/tools/gradle.py
SRC_FILES = $(add-prefix $(LOCAL_PATH), $(call all-java-files-under,src/main))
$(LOCAL_PATH)/build/libs/compatdx.jar: $(LOCAL_PATH)/build.gradle $(BUILDER) $(SRC_FILES)
	 $(BUILDER) compatdx

include $(CLEAR_VARS)
LOCAL_MODULE := d8-gradle
LOCAL_STATIC_JAVA_LIBRARIES := \
    compatdx
include $(BUILD_HOST_JAVA_LIBRARY)

$(call dist-for-goals, d8-gradle, $(HOST_OUT_JAVA_LIBRARIES)/d8-gradle.jar)
