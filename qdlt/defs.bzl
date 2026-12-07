load("@rules_cc//cc:cc_library.bzl", _cc_library = "cc_library")
load("@rules_qt//:qt.bzl", _qt_cc_library = "qt_cc_library")

def _qdlt_local_defines():
    return select({
        "@bazel_tools//src/conditions:windows": ["QDLT_LIBRARY"],
        "//conditions:default": [],
    })

def qdlt_cc_library(**kwargs):
    kwargs["local_defines"] = _qdlt_local_defines() + kwargs.get("local_defines", [])
    _cc_library(**kwargs)

def qdlt_qt_cc_library(**kwargs):
    kwargs["local_defines"] = _qdlt_local_defines() + kwargs.get("local_defines", [])
    _qt_cc_library(**kwargs)
