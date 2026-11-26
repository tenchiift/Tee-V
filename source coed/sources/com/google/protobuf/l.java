package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final k f12523a = new k();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final j<?> f12524b;

    static {
        j<?> jVar = null;
        try {
            jVar = (j) Class.forName("com.google.protobuf.ExtensionSchemaFull").getDeclaredConstructor(null).newInstance(null);
        } catch (Exception unused) {
        }
        f12524b = jVar;
    }
}
