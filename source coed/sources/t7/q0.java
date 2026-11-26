package t7;

import android.content.Context;
import android.os.Looper;
import com.unity3d.services.core.di.ServiceProvider;
import java.util.HashMap;
import java.util.concurrent.Executor;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @GuardedBy("connectionStatus")
    public final HashMap<n0, o0> f34374d = new HashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f34375e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile g8.e f34376f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final w7.a f34377g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f34378h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f34379i;

    public q0(Context context, Looper looper) {
        p0 p0Var = new p0(this);
        this.f34375e = context.getApplicationContext();
        this.f34376f = new g8.e(looper, p0Var);
        this.f34377g = w7.a.a();
        this.f34378h = ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT;
        this.f34379i = 300000L;
    }

    @Override // t7.d
    public final boolean c(n0 n0Var, g0 g0Var, String str, Executor executor) {
        boolean z10;
        synchronized (this.f34374d) {
            try {
                o0 o0Var = this.f34374d.get(n0Var);
                if (o0Var == null) {
                    o0Var = new o0(this, n0Var);
                    o0Var.f34364a.put(g0Var, g0Var);
                    o0Var.a(str, executor);
                    this.f34374d.put(n0Var, o0Var);
                } else {
                    this.f34376f.removeMessages(0, n0Var);
                    if (o0Var.f34364a.containsKey(g0Var)) {
                        String string = n0Var.toString();
                        StringBuilder sb2 = new StringBuilder(string.length() + 81);
                        sb2.append("Trying to bind a GmsServiceConnection that was already connected before.  config=");
                        sb2.append(string);
                        throw new IllegalStateException(sb2.toString());
                    }
                    o0Var.f34364a.put(g0Var, g0Var);
                    int i10 = o0Var.f34365b;
                    if (i10 == 1) {
                        g0Var.onServiceConnected(o0Var.f34369f, o0Var.f34367d);
                    } else if (i10 == 2) {
                        o0Var.a(str, executor);
                    }
                }
                z10 = o0Var.f34366c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }
}
