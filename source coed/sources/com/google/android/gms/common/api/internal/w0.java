package com.google.android.gms.common.api.internal;

import android.os.RemoteException;
import com.google.android.gms.common.Feature;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends s0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h.a<?> f10795c;

    public w0(h.a<?> aVar, TaskCompletionSource<Boolean> taskCompletionSource) {
        super(4, taskCompletionSource);
        this.f10795c = aVar;
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final /* bridge */ /* synthetic */ void d(q qVar, boolean z10) {
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final boolean f(a0<?> a0Var) {
        return ((k0) a0Var.f10685f.get(this.f10795c)) != null;
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final Feature[] g(a0<?> a0Var) {
        k0 k0Var = (k0) a0Var.f10685f.get(this.f10795c);
        if (k0Var == null) {
            return null;
        }
        return k0Var.f10757a.f10748b;
    }

    @Override // com.google.android.gms.common.api.internal.s0
    public final void h(a0<?> a0Var) throws RemoteException {
        k0 k0Var = (k0) a0Var.f10685f.remove(this.f10795c);
        if (k0Var == null) {
            this.f10786b.trySetResult(Boolean.FALSE);
            return;
        }
        n0 n0Var = k0Var.f10758b;
        n0Var.f10768a.f10753b.accept(a0Var.f10681b, this.f10786b);
        k0Var.f10757a.f10747a.f10736a = null;
    }
}
