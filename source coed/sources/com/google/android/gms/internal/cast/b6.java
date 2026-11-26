package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class b6 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a6 f10919a = new a6();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final z5<?> f10920b;

    static {
        z5<?> z5Var = null;
        try {
            z5Var = (z5) Class.forName("com.google.protobuf.ExtensionSchemaFull").getDeclaredConstructor(null).newInstance(null);
        } catch (Exception unused) {
        }
        f10920b = z5Var;
    }
}
