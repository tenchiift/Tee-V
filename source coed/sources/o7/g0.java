package o7;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.zzar;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.BinderWrapper;
import com.huawei.openalliance.ad.constant.bk;
import java.util.HashMap;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends t7.c {
    public static final b T = new b("CastClientImpl");
    public static final Object U = new Object();
    public static final Object V = new Object();
    public ApplicationMetadata A;
    public final CastDevice B;
    public final j7.e0 C;
    public final HashMap D;
    public final long E;
    public final Bundle F;
    public f0 G;
    public String H;
    public boolean I;
    public boolean J;
    public boolean K;
    public double L;
    public zzar M;
    public int N;
    public int O;
    public String P;
    public String Q;
    public Bundle R;
    public final HashMap S;

    public g0(Context context, Looper looper, t7.b bVar, CastDevice castDevice, long j, j7.e0 e0Var, Bundle bundle, com.google.android.gms.common.api.internal.a0 a0Var, com.google.android.gms.common.api.internal.a0 a0Var2) {
        super(context, looper, 10, bVar, a0Var, a0Var2);
        this.B = castDevice;
        this.C = e0Var;
        this.E = j;
        this.F = bundle;
        this.D = new HashMap();
        new AtomicLong(0L);
        this.S = new HashMap();
        this.N = -1;
        this.O = -1;
        this.A = null;
        this.H = null;
        this.L = 0.0d;
        H();
        this.I = false;
        this.M = null;
        H();
    }

    public static void F(g0 g0Var, long j, int i10) {
        com.google.android.gms.common.api.internal.c cVar;
        synchronized (g0Var.S) {
            cVar = (com.google.android.gms.common.api.internal.c) g0Var.S.remove(Long.valueOf(j));
        }
        if (cVar != null) {
            new Status(i10, null);
            cVar.a();
        }
    }

    @Override // t7.a
    public final void A(int i10, IBinder iBinder, Bundle bundle, int i11) {
        T.a("in onPostInitHandler; statusCode=%d", Integer.valueOf(i10));
        if (i10 == 0 || i10 == 2300) {
            this.J = true;
            this.K = true;
        }
        if (i10 == 2300) {
            Bundle bundle2 = new Bundle();
            this.R = bundle2;
            bundle2.putBoolean("com.google.android.gms.cast.EXTRA_APP_NO_LONGER_RUNNING", true);
            i10 = 0;
        }
        super.A(i10, iBinder, bundle, i11);
    }

    public final void G() {
        T.a("removing all MessageReceivedCallbacks", new Object[0]);
        synchronized (this.D) {
            this.D.clear();
        }
    }

    public final void H() {
        CastDevice castDevice = this.B;
        t7.g.g(castDevice, "device should not be null");
        if (castDevice.g(2048) || !castDevice.g(4) || castDevice.g(1)) {
            return;
        }
        "Chromecast Audio".equals(castDevice.f10367e);
    }

    @Override // t7.a, r7.a.e
    public final void l() {
        Object[] objArr = {this.G, Boolean.valueOf(m())};
        b bVar = T;
        bVar.a("disconnect(); ServiceListener=%s, isConnected=%b", objArr);
        f0 f0Var = this.G;
        g0 g0Var = null;
        this.G = null;
        if (f0Var != null) {
            g0 andSet = f0Var.f29687a.getAndSet(null);
            if (andSet != null) {
                andSet.N = -1;
                andSet.O = -1;
                andSet.A = null;
                andSet.H = null;
                andSet.L = 0.0d;
                andSet.H();
                andSet.I = false;
                andSet.M = null;
                g0Var = andSet;
            }
            if (g0Var != null) {
                G();
                try {
                    ((e) v()).v1();
                    return;
                } catch (RemoteException | IllegalStateException unused) {
                    bVar.b("Error while disconnecting the controller interface", new Object[0]);
                    return;
                } finally {
                    super.l();
                }
            }
        }
        bVar.a("already disposed, so short-circuiting", new Object[0]);
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 12800000;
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
    public final Bundle t() {
        Bundle bundle = this.R;
        if (bundle == null) {
            return null;
        }
        this.R = null;
        return bundle;
    }

    @Override // t7.a
    public final Bundle u() {
        Bundle bundle = new Bundle();
        T.a("getRemoteService(): mLastApplicationId=%s, mLastSessionId=%s", this.P, this.Q);
        CastDevice castDevice = this.B;
        castDevice.getClass();
        bundle.putParcelable("com.google.android.gms.cast.EXTRA_CAST_DEVICE", castDevice);
        bundle.putLong("com.google.android.gms.cast.EXTRA_CAST_FLAGS", this.E);
        Bundle bundle2 = this.F;
        if (bundle2 != null) {
            bundle.putAll(bundle2);
        }
        f0 f0Var = new f0(this);
        this.G = f0Var;
        BinderWrapper binderWrapper = new BinderWrapper();
        binderWrapper.f10808a = f0Var;
        bundle.putParcelable(bk.f.f13268p, binderWrapper);
        String str = this.P;
        if (str != null) {
            bundle.putString("last_application_id", str);
            String str2 = this.Q;
            if (str2 != null) {
                bundle.putString("last_session_id", str2);
            }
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

    @Override // t7.a
    public final void z(ConnectionResult connectionResult) {
        super.z(connectionResult);
        G();
    }
}
