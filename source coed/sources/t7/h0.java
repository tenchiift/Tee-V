package t7;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends y {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final IBinder f34349g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a f34350h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(a aVar, int i10, IBinder iBinder, Bundle bundle) {
        super(aVar, i10, bundle);
        this.f34350h = aVar;
        this.f34349g = iBinder;
    }

    @Override // t7.y
    public final void d(ConnectionResult connectionResult) {
        a aVar = this.f34350h;
        a.b bVar = aVar.f34308p;
        if (bVar != null) {
            ((q) bVar).f34373a.e1(connectionResult);
        }
        aVar.z(connectionResult);
    }

    @Override // t7.y
    public final boolean e() {
        IBinder iBinder = this.f34349g;
        try {
            g.f(iBinder);
            String interfaceDescriptor = iBinder.getInterfaceDescriptor();
            a aVar = this.f34350h;
            if (!aVar.w().equals(interfaceDescriptor)) {
                String strW = aVar.w();
                Log.w("GmsClient", androidx.transition.j.g(new StringBuilder(strW.length() + 34 + String.valueOf(interfaceDescriptor).length()), "service descriptor mismatch: ", strW, " vs. ", interfaceDescriptor));
                return false;
            }
            IInterface iInterfaceQ = aVar.q(iBinder);
            if (iInterfaceQ == null || !(a.D(aVar, 2, 4, iInterfaceQ) || a.D(aVar, 3, 4, iInterfaceQ))) {
                return false;
            }
            aVar.f34312t = null;
            aVar.t();
            a.InterfaceC0363a interfaceC0363a = aVar.f34307o;
            if (interfaceC0363a == null) {
                return true;
            }
            ((p) interfaceC0363a).f34371a.onConnected();
            return true;
        } catch (RemoteException unused) {
            Log.w("GmsClient", "service probably died");
            return false;
        }
    }
}
