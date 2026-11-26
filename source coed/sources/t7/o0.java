package t7;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.IBinder;
import android.util.Log;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class o0 implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f34364a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f34365b = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34366c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public IBinder f34367d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final n0 f34368e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ComponentName f34369f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ q0 f34370g;

    public o0(q0 q0Var, n0 n0Var) {
        this.f34370g = q0Var;
        this.f34368e = n0Var;
    }

    public final void a(String str, Executor executor) {
        Bundle bundleCall;
        this.f34365b = 3;
        q0 q0Var = this.f34370g;
        w7.a aVar = q0Var.f34377g;
        Context context = q0Var.f34375e;
        n0 n0Var = this.f34368e;
        String str2 = n0Var.f34360a;
        Intent component = null;
        if (str2 != null) {
            if (n0Var.f34363d) {
                Bundle bundle = new Bundle();
                bundle.putString("serviceActionBundleKey", str2);
                try {
                    bundleCall = context.getContentResolver().call(n0.f34359e, "serviceIntentCall", (String) null, bundle);
                } catch (IllegalArgumentException e10) {
                    Log.w("ConnectionStatusConfig", "Dynamic intent resolution failed: ".concat(e10.toString()));
                    bundleCall = null;
                }
                component = bundleCall != null ? (Intent) bundleCall.getParcelable("serviceResponseIntentKey") : null;
                if (component == null) {
                    Log.w("ConnectionStatusConfig", str2.length() != 0 ? "Dynamic lookup for intent failed for action: ".concat(str2) : new String("Dynamic lookup for intent failed for action: "));
                }
            }
            if (component == null) {
                component = new Intent(str2).setPackage(n0Var.f34361b);
            }
        } else {
            component = new Intent().setComponent(null);
        }
        boolean zC = aVar.c(context, str, component, this, this.f34368e.f34362c, executor);
        this.f34366c = zC;
        if (zC) {
            this.f34370g.f34376f.sendMessageDelayed(this.f34370g.f34376f.obtainMessage(1, this.f34368e), this.f34370g.f34379i);
            return;
        }
        this.f34365b = 2;
        try {
            q0 q0Var2 = this.f34370g;
            q0Var2.f34377g.b(q0Var2.f34375e, this);
        } catch (IllegalArgumentException unused) {
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        synchronized (this.f34370g.f34374d) {
            try {
                this.f34370g.f34376f.removeMessages(1, this.f34368e);
                this.f34367d = iBinder;
                this.f34369f = componentName;
                Iterator it = this.f34364a.values().iterator();
                while (it.hasNext()) {
                    ((ServiceConnection) it.next()).onServiceConnected(componentName, iBinder);
                }
                this.f34365b = 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        synchronized (this.f34370g.f34374d) {
            try {
                this.f34370g.f34376f.removeMessages(1, this.f34368e);
                this.f34367d = null;
                this.f34369f = componentName;
                Iterator it = this.f34364a.values().iterator();
                while (it.hasNext()) {
                    ((ServiceConnection) it.next()).onServiceDisconnected(componentName);
                }
                this.f34365b = 2;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
