package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Class<?> f12470a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f12471b;

    static {
        Class<?> cls;
        Class<?> cls2 = null;
        try {
            cls = Class.forName("libcore.io.Memory");
        } catch (Throwable unused) {
            cls = null;
        }
        f12470a = cls;
        try {
            cls2 = Class.forName("org.robolectric.Robolectric");
        } catch (Throwable unused2) {
        }
        f12471b = cls2 != null;
    }

    public static boolean a() {
        return (f12470a == null || f12471b) ? false : true;
    }
}
