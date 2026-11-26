package e8;

import android.os.IBinder;
import android.os.IInterface;
import com.google.android.gms.appset.zze;
import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class c extends t7.c {
    @Override // t7.a
    public final boolean B() {
        return true;
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 212800000;
    }

    @Override // t7.a
    public final /* synthetic */ IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.appset.internal.IAppSetService");
        return iInterfaceQueryLocalInterface instanceof e ? (e) iInterfaceQueryLocalInterface : new e(iBinder);
    }

    @Override // t7.a
    public final Feature[] s() {
        return zze.zzb;
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.appset.internal.IAppSetService";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.appset.service.START";
    }

    @Override // t7.a
    public final boolean y() {
        return true;
    }
}
