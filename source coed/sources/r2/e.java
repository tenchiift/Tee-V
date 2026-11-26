package r2;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.os.Build;
import j$.util.Objects;
import k2.k;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d<p2.b> {
    public static final String j = k.e("NetworkStateTracker");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ConnectivityManager f31914g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f31915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f31916i;

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if (intent == null || intent.getAction() == null || !intent.getAction().equals("android.net.conn.CONNECTIVITY_CHANGE")) {
                return;
            }
            k kVarC = k.c();
            String str = e.j;
            kVarC.a(new Throwable[0]);
            e eVar = e.this;
            eVar.c(eVar.f());
        }
    }

    public class b extends ConnectivityManager.NetworkCallback {
        public b() {
        }

        @Override // android.net.ConnectivityManager.NetworkCallback
        public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
            k kVarC = k.c();
            String str = e.j;
            Objects.toString(networkCapabilities);
            kVarC.a(new Throwable[0]);
            e eVar = e.this;
            eVar.c(eVar.f());
        }

        @Override // android.net.ConnectivityManager.NetworkCallback
        public final void onLost(Network network) {
            k kVarC = k.c();
            String str = e.j;
            kVarC.a(new Throwable[0]);
            e eVar = e.this;
            eVar.c(eVar.f());
        }
    }

    public e(Context context, w2.a aVar) {
        super(context, aVar);
        this.f31914g = (ConnectivityManager) this.f31908b.getSystemService("connectivity");
        if (Build.VERSION.SDK_INT >= 24) {
            this.f31915h = new b();
        } else {
            this.f31916i = new a();
        }
    }

    @Override // r2.d
    public final Object a() {
        return f();
    }

    @Override // r2.d
    public final void d() {
        if (Build.VERSION.SDK_INT < 24) {
            k.c().a(new Throwable[0]);
            this.f31908b.registerReceiver(this.f31916i, new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE"));
            return;
        }
        try {
            k.c().a(new Throwable[0]);
            this.f31914g.registerDefaultNetworkCallback(this.f31915h);
        } catch (IllegalArgumentException | SecurityException e10) {
            k.c().b(j, "Received exception while registering network callback", e10);
        }
    }

    @Override // r2.d
    public final void e() {
        if (Build.VERSION.SDK_INT < 24) {
            k.c().a(new Throwable[0]);
            this.f31908b.unregisterReceiver(this.f31916i);
            return;
        }
        try {
            k.c().a(new Throwable[0]);
            this.f31914g.unregisterNetworkCallback(this.f31915h);
        } catch (IllegalArgumentException | SecurityException e10) {
            k.c().b(j, "Received exception while unregistering network callback", e10);
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0019  */
    public final p2.b f() {
        boolean z10;
        ConnectivityManager connectivityManager = this.f31914g;
        NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
        boolean z11 = false;
        boolean z12 = activeNetworkInfo != null && activeNetworkInfo.isConnected();
        if (Build.VERSION.SDK_INT < 23) {
            z10 = false;
        } else {
            try {
                NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
                if (networkCapabilities == null || !networkCapabilities.hasCapability(16)) {
                    z10 = false;
                } else {
                    z10 = true;
                }
            } catch (SecurityException e10) {
                k.c().b(j, "Unable to validate active network", e10);
            }
        }
        boolean zIsActiveNetworkMetered = connectivityManager.isActiveNetworkMetered();
        if (activeNetworkInfo != null && !activeNetworkInfo.isRoaming()) {
            z11 = true;
        }
        p2.b bVar = new p2.b();
        bVar.f30767a = z12;
        bVar.f30768b = z10;
        bVar.f30769c = zIsActiveNetworkMetered;
        bVar.f30770d = z11;
        return bVar;
    }
}
