package com.google.protobuf;

import com.unity3d.services.core.fid.Constants;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f12600b = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c0 f12601a;

    public class a implements c0 {
        @Override // com.google.protobuf.c0
        public final b0 a(Class<?> cls) {
            throw new IllegalStateException("This should never be called.");
        }

        @Override // com.google.protobuf.c0
        public final boolean b(Class<?> cls) {
            return false;
        }
    }

    public static /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12602a;

        static {
            int[] iArr = new int[ProtoSyntax.values().length];
            f12602a = iArr;
            try {
                iArr[ProtoSyntax.PROTO3.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    public static class c implements c0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c0[] f12603a;

        @Override // com.google.protobuf.c0
        public final b0 a(Class<?> cls) {
            for (c0 c0Var : this.f12603a) {
                if (c0Var.b(cls)) {
                    return c0Var.a(cls);
                }
            }
            throw new UnsupportedOperationException("No factory is available for message type: ".concat(cls.getName()));
        }

        @Override // com.google.protobuf.c0
        public final boolean b(Class<?> cls) {
            for (c0 c0Var : this.f12603a) {
                if (c0Var.b(cls)) {
                    return true;
                }
            }
            return false;
        }
    }

    public x() {
        c0 c0Var;
        try {
            c0Var = (c0) Class.forName("com.google.protobuf.DescriptorMessageInfoFactory").getDeclaredMethod(Constants.GET_INSTANCE, null).invoke(null, null);
        } catch (Exception unused) {
            c0Var = f12600b;
        }
        c0[] c0VarArr = {n.f12531a, c0Var};
        c cVar = new c();
        cVar.f12603a = c0VarArr;
        this.f12601a = (c0) Internal.checkNotNull(cVar, "messageInfoFactory");
    }
}
