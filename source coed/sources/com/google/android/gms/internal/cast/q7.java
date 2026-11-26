package com.google.android.gms.internal.cast;

import j$.util.concurrent.ConcurrentHashMap;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class q7 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final q7 f11139c = new q7();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f11141b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a7 f11140a = new a7();

    public final <T> t7<T> a(Class<T> cls) {
        t7<T> t7VarL;
        Class<?> cls2;
        Charset charset = p6.f11107a;
        if (cls == null) {
            throw new NullPointerException("messageType");
        }
        ConcurrentHashMap concurrentHashMap = this.f11141b;
        t7<T> t7Var = (t7) concurrentHashMap.get(cls);
        if (t7Var != null) {
            return t7Var;
        }
        a7 a7Var = this.f11140a;
        a7Var.getClass();
        Class<?> cls3 = u7.f11202a;
        if (!i6.class.isAssignableFrom(cls) && (cls2 = u7.f11202a) != null && !cls2.isAssignableFrom(cls)) {
            throw new IllegalArgumentException("Message classes must extend GeneratedMessage or GeneratedMessageLite");
        }
        g7 g7VarA = a7Var.f10903a.a(cls);
        if (g7VarA.a0()) {
            if (i6.class.isAssignableFrom(cls)) {
                t7VarL = new m7(u7.f11205d, b6.f10919a, g7VarA.b0());
            } else {
                f8<?, ?> f8Var = u7.f11203b;
                z5<?> z5Var = b6.f10920b;
                if (z5Var == null) {
                    throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
                }
                t7VarL = new m7(f8Var, z5Var, g7VarA.b0());
            }
        } else if (i6.class.isAssignableFrom(cls)) {
            if (g7VarA.zzc() == 1) {
                int i10 = o7.f11097a;
                t7VarL = l7.l(g7VarA, w6.f11218b, u7.f11205d, b6.f10919a, f7.f10997b);
            } else {
                int i11 = o7.f11097a;
                t7VarL = l7.l(g7VarA, w6.f11218b, u7.f11205d, null, f7.f10997b);
            }
        } else if (g7VarA.zzc() == 1) {
            int i12 = o7.f11097a;
            u6 u6Var = w6.f11217a;
            f8<?, ?> f8Var2 = u7.f11203b;
            z5<?> z5Var2 = b6.f10920b;
            if (z5Var2 == null) {
                throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
            }
            t7VarL = l7.l(g7VarA, u6Var, f8Var2, z5Var2, f7.f10996a);
        } else {
            int i13 = o7.f11097a;
            t7VarL = l7.l(g7VarA, w6.f11217a, u7.f11204c, null, f7.f10996a);
        }
        t7<T> t7Var2 = (t7) concurrentHashMap.putIfAbsent(cls, t7VarL);
        return t7Var2 == null ? t7VarL : t7Var2;
    }
}
