package com.google.protobuf;

import j$.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class m0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final m0 f12528c = new m0();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f12530b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f12529a = new x();

    public final <T> r0<T> a(Class<T> cls) {
        r0<T> r0VarA;
        Class<?> cls2;
        Internal.checkNotNull(cls, "messageType");
        ConcurrentHashMap concurrentHashMap = this.f12530b;
        r0<T> r0Var = (r0) concurrentHashMap.get(cls);
        if (r0Var != null) {
            return r0Var;
        }
        x xVar = this.f12529a;
        xVar.getClass();
        Class<?> cls3 = s0.f12560a;
        if (!GeneratedMessageLite.class.isAssignableFrom(cls) && (cls2 = s0.f12560a) != null && !cls2.isAssignableFrom(cls)) {
            throw new IllegalArgumentException("Message classes must extend GeneratedMessageV3 or GeneratedMessageLite");
        }
        b0 b0VarA = xVar.f12601a.a(cls);
        if (b0VarA.a()) {
            if (GeneratedMessageLite.class.isAssignableFrom(cls)) {
                r0VarA = new f0(s0.f12562c, l.f12523a, b0VarA.b());
            } else {
                v0<?, ?> v0Var = s0.f12561b;
                j<?> jVar = l.f12524b;
                if (jVar == null) {
                    throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
                }
                r0VarA = new f0(v0Var, jVar, b0VarA.b());
            }
        } else if (GeneratedMessageLite.class.isAssignableFrom(cls)) {
            r0VarA = x.b.f12602a[b0VarA.getSyntax().ordinal()] != 1 ? e0.A(b0VarA, i0.f12519b, v.f12595b, s0.f12562c, l.f12523a, a0.f12469b) : e0.A(b0VarA, i0.f12519b, v.f12595b, s0.f12562c, null, a0.f12469b);
        } else if (x.b.f12602a[b0VarA.getSyntax().ordinal()] != 1) {
            g0 g0Var = i0.f12518a;
            v.a aVar = v.f12594a;
            v0<?, ?> v0Var2 = s0.f12561b;
            j<?> jVar2 = l.f12524b;
            if (jVar2 == null) {
                throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
            }
            r0VarA = e0.A(b0VarA, g0Var, aVar, v0Var2, jVar2, a0.f12468a);
        } else {
            r0VarA = e0.A(b0VarA, i0.f12518a, v.f12594a, s0.f12561b, null, a0.f12468a);
        }
        Internal.checkNotNull(cls, "messageType");
        Internal.checkNotNull(r0VarA, "schema");
        r0<T> r0Var2 = (r0) concurrentHashMap.putIfAbsent(cls, r0VarA);
        return r0Var2 != null ? r0Var2 : r0VarA;
    }
}
