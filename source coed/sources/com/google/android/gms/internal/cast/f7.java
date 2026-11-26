package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class f7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d7 f10996a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d7 f10997b;

    static {
        d7 d7Var = null;
        try {
            d7Var = (d7) Class.forName("com.google.protobuf.MapFieldSchemaFull").getDeclaredConstructor(null).newInstance(null);
        } catch (Exception unused) {
        }
        f10996a = d7Var;
        f10997b = new d7();
    }
}
