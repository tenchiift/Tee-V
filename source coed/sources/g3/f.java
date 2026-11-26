package g3;

import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import kotlin.jvm.internal.l;
import m3.r;

/* JADX INFO: loaded from: classes.dex */
public final class f implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ConnectivityManager f23108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f23109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f23110c;

    public f(ConnectivityManager connectivityManager, r rVar) {
        this.f23108a = connectivityManager;
        this.f23109b = rVar;
        e eVar = new e(this);
        this.f23110c = eVar;
        connectivityManager.registerNetworkCallback(new NetworkRequest.Builder().addCapability(12).build(), eVar);
    }

    public static final void b(f fVar, Network network, boolean z10) {
        boolean z11;
        boolean z12 = false;
        for (Network network2 : fVar.f23108a.getAllNetworks()) {
            if (l.a(network2, network)) {
                z11 = z10;
            } else {
                NetworkCapabilities networkCapabilities = fVar.f23108a.getNetworkCapabilities(network2);
                z11 = networkCapabilities != null && networkCapabilities.hasCapability(12);
            }
            if (z11) {
                z12 = true;
                break;
            }
        }
        r rVar = fVar.f23109b;
        synchronized (rVar) {
            try {
                if (rVar.f28055a.get() != null) {
                    rVar.f28059e = z12;
                } else {
                    rVar.b();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // g3.d
    public final boolean a() {
        ConnectivityManager connectivityManager = this.f23108a;
        for (Network network : connectivityManager.getAllNetworks()) {
            NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network);
            if (networkCapabilities != null && networkCapabilities.hasCapability(12)) {
                return true;
            }
        }
        return false;
    }

    @Override // g3.d
    public final void shutdown() {
        this.f23108a.unregisterNetworkCallback(this.f23110c);
    }
}
