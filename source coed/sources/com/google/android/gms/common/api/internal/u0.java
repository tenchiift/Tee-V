package com.google.android.gms.common.api.internal;

import android.os.RemoteException;
import com.google.android.gms.common.Feature;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends s0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final k0 f10788c;

    public u0(k0 k0Var, TaskCompletionSource<Void> taskCompletionSource) {
        super(3, taskCompletionSource);
        this.f10788c = k0Var;
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final /* bridge */ /* synthetic */ void d(q qVar, boolean z10) {
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final boolean f(a0<?> a0Var) {
        return true;
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final Feature[] g(a0<?> a0Var) {
        return this.f10788c.f10757a.f10748b;
    }

    @Override // com.google.android.gms.common.api.internal.s0
    public final void h(a0<?> a0Var) throws RemoteException {
        m0 m0Var = this.f10788c.f10757a;
        m0Var.f10767c.f10752a.accept(a0Var.f10681b, this.f10786b);
        Object obj = this.f10788c.f10757a.f10747a.f10736a;
        if (obj != null) {
            a0Var.f10685f.put(obj, this.f10788c);
        }
    }
}
