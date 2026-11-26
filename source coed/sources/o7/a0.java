package o7;

import android.os.IBinder;
import android.os.IInterface;
import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends t7.c {
    @Override // t7.a, r7.a.e
    public final int n() {
        return 12451000;
    }

    @Override // t7.a
    public final IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.internal.ICastService");
        return iInterfaceQueryLocalInterface instanceof h ? (h) iInterfaceQueryLocalInterface : new h(iBinder, "com.google.android.gms.cast.internal.ICastService");
    }

    @Override // t7.a
    public final Feature[] s() {
        return i7.m.f24455e;
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.cast.internal.ICastService";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.cast.service.BIND_CAST_DEVICE_CONTROLLER_SERVICE";
    }
}
