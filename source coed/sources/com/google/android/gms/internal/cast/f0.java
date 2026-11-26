package com.google.android.gms.internal.cast;

import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public final class f0 extends t7.c implements IBinder.DeathRecipient {
    public static final o7.b A = new o7.b("CastRemoteDisplayClientImpl");

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
    }

    @Override // t7.a, r7.a.e
    public final void l() {
        A.a("disconnect", new Object[0]);
        try {
            g0 g0Var = (g0) v();
            g0Var.u1(g0Var.U0(), 3);
        } catch (RemoteException | IllegalStateException unused) {
        } finally {
            super.l();
        }
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 12451000;
    }

    @Override // t7.a
    public final /* synthetic */ IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.remote_display.ICastRemoteDisplayService");
        return iInterfaceQueryLocalInterface instanceof g0 ? (g0) iInterfaceQueryLocalInterface : new g0(iBinder);
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.cast.remote_display.ICastRemoteDisplayService";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.cast.remote_display.service.START";
    }
}
