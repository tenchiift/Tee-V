package com.google.android.gms.internal.cast;

import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends t7.c {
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
