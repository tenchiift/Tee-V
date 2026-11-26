package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class v6 extends w6 {
    @Override // com.google.android.gms.internal.cast.w6
    public final void a(Object obj, long j) {
        ((o6) p8.f11111c.m(obj, j)).a0();
    }

    @Override // com.google.android.gms.internal.cast.w6
    public final void b(long j, Object obj, Object obj2) {
        o8 o8Var = p8.f11111c;
        o6 o6VarC = (o6) o8Var.m(obj, j);
        o6 o6Var = (o6) o8Var.m(obj2, j);
        int size = o6VarC.size();
        int size2 = o6Var.size();
        if (size > 0 && size2 > 0) {
            if (!o6VarC.zzc()) {
                o6VarC = o6VarC.c(size2 + size);
            }
            o6VarC.addAll(o6Var);
        }
        if (size > 0) {
            o6Var = o6VarC;
        }
        p8.h(j, obj, o6Var);
    }
}
