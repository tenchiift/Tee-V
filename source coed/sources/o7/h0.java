package o7;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.RemoteException;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends t7.c {
    public static final b E = new b("CastClientImplCxless");
    public final CastDevice A;
    public final long B;
    public final Bundle C;
    public final String D;

    public h0(Context context, Looper looper, t7.b bVar, CastDevice castDevice, long j, Bundle bundle, String str, com.google.android.gms.common.api.internal.a0 a0Var, com.google.android.gms.common.api.internal.a0 a0Var2) {
        super(context, looper, 10, bVar, a0Var, a0Var2);
        this.A = castDevice;
        this.B = j;
        this.C = bundle;
        this.D = str;
    }

    @Override // t7.a
    public final boolean B() {
        return true;
    }

    @Override // t7.a, r7.a.e
    public final void l() {
        try {
            ((e) v()).v1();
        } catch (RemoteException | IllegalStateException unused) {
            E.b("Error while disconnecting the controller interface", new Object[0]);
        } finally {
            super.l();
        }
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 19390000;
    }

    @Override // t7.a
    public final /* synthetic */ IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.internal.ICastDeviceController");
        return iInterfaceQueryLocalInterface instanceof e ? (e) iInterfaceQueryLocalInterface : new e(iBinder);
    }

    @Override // t7.a
    public final Feature[] s() {
        return i7.m.f24455e;
    }

    @Override // t7.a
    public final Bundle u() {
        Bundle bundle = new Bundle();
        E.a("getRemoteService()", new Object[0]);
        CastDevice castDevice = this.A;
        castDevice.getClass();
        bundle.putParcelable("com.google.android.gms.cast.EXTRA_CAST_DEVICE", castDevice);
        bundle.putLong("com.google.android.gms.cast.EXTRA_CAST_FLAGS", this.B);
        bundle.putString("connectionless_client_record_id", this.D);
        Bundle bundle2 = this.C;
        if (bundle2 != null) {
            bundle.putAll(bundle2);
        }
        return bundle;
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.cast.internal.ICastDeviceController";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.cast.service.BIND_CAST_DEVICE_CONTROLLER_SERVICE";
    }
}
