package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class z6 implements h7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h7[] f11254a;

    public z6(h7... h7VarArr) {
        this.f11254a = h7VarArr;
    }

    @Override // com.google.android.gms.internal.cast.h7
    public final g7 a(Class<?> cls) {
        for (int i10 = 0; i10 < 2; i10++) {
            h7 h7Var = this.f11254a[i10];
            if (h7Var.b(cls)) {
                return h7Var.a(cls);
            }
        }
        String name = cls.getName();
        throw new UnsupportedOperationException(name.length() != 0 ? "No factory is available for message type: ".concat(name) : new String("No factory is available for message type: "));
    }

    @Override // com.google.android.gms.internal.cast.h7
    public final boolean b(Class<?> cls) {
        for (int i10 = 0; i10 < 2; i10++) {
            if (this.f11254a[i10].b(cls)) {
                return true;
            }
        }
        return false;
    }
}
