package t7;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.internal.ConnectionTelemetryConfiguration;
import com.google.android.gms.common.internal.RootTelemetryConfiguration;
import com.google.android.gms.common.internal.zzj;

/* JADX INFO: loaded from: classes.dex */
public abstract class z extends g8.b {
    @Override // g8.b
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 == 1) {
            int i11 = parcel.readInt();
            IBinder strongBinder = parcel.readStrongBinder();
            Bundle bundle = (Bundle) g8.c.a(parcel, Bundle.CREATOR);
            f0 f0Var = (f0) this;
            g.g(f0Var.f34342a, "onPostInitComplete can be called only once per call to getRemoteService");
            f0Var.f34342a.A(i11, strongBinder, bundle, f0Var.f34343b);
            f0Var.f34342a = null;
        } else if (i10 == 2) {
            parcel.readInt();
            Log.wtf("GmsClient", "received deprecated onAccountValidationComplete callback, ignoring", new Exception());
        } else {
            if (i10 != 3) {
                return false;
            }
            int i12 = parcel.readInt();
            IBinder strongBinder2 = parcel.readStrongBinder();
            zzj zzjVar = (zzj) g8.c.a(parcel, zzj.CREATOR);
            f0 f0Var2 = (f0) this;
            a aVar = f0Var2.f34342a;
            g.g(aVar, "onPostInitCompleteWithConnectionInfo can be called only once per call togetRemoteService");
            g.f(zzjVar);
            aVar.f34313v = zzjVar;
            if (aVar.B()) {
                ConnectionTelemetryConfiguration connectionTelemetryConfiguration = zzjVar.f10862d;
                h hVarA = h.a();
                RootTelemetryConfiguration rootTelemetryConfiguration = connectionTelemetryConfiguration == null ? null : connectionTelemetryConfiguration.f10809a;
                synchronized (hVarA) {
                    try {
                        if (rootTelemetryConfiguration == null) {
                            rootTelemetryConfiguration = h.f34347c;
                        } else {
                            RootTelemetryConfiguration rootTelemetryConfiguration2 = hVarA.f34348a;
                            if (rootTelemetryConfiguration2 == null || rootTelemetryConfiguration2.f10837a < rootTelemetryConfiguration.f10837a) {
                            }
                        }
                        hVarA.f34348a = rootTelemetryConfiguration;
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            Bundle bundle2 = zzjVar.f10859a;
            g.g(f0Var2.f34342a, "onPostInitComplete can be called only once per call to getRemoteService");
            f0Var2.f34342a.A(i12, strongBinder2, bundle2, f0Var2.f34343b);
            f0Var2.f34342a = null;
        }
        parcel2.writeNoException();
        return true;
    }
}
