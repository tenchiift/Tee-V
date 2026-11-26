package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final y f12468a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final z f12469b;

    static {
        y yVar = null;
        try {
            yVar = (y) Class.forName("com.google.protobuf.MapFieldSchemaFull").getDeclaredConstructor(null).newInstance(null);
        } catch (Exception unused) {
        }
        f12468a = yVar;
        f12469b = new z();
    }
}
