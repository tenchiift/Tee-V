package oa;

import com.unity3d.services.core.device.MimeTypes;

/* JADX INFO: loaded from: classes3.dex */
public enum f {
    DEFINED_BY_JAVASCRIPT("definedByJavaScript"),
    HTML_DISPLAY("htmlDisplay"),
    NATIVE_DISPLAY("nativeDisplay"),
    VIDEO(MimeTypes.BASE_TYPE_VIDEO),
    AUDIO(MimeTypes.BASE_TYPE_AUDIO);


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f29769a;

    f(String str) {
        this.f29769a = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f29769a;
    }
}
