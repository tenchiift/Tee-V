package t7;

import android.content.ServiceConnection;
import android.os.HandlerThread;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f34333a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static q0 f34334b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static HandlerThread f34335c;

    public static HandlerThread a() {
        synchronized (f34333a) {
            try {
                HandlerThread handlerThread = f34335c;
                if (handlerThread != null) {
                    return handlerThread;
                }
                HandlerThread handlerThread2 = new HandlerThread("GoogleApiHandler", 9);
                f34335c = handlerThread2;
                handlerThread2.start();
                return f34335c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void b(String str, ServiceConnection serviceConnection, boolean z10) {
        n0 n0Var = new n0(str, z10);
        q0 q0Var = (q0) this;
        g.g(serviceConnection, "ServiceConnection must not be null");
        synchronized (q0Var.f34374d) {
            try {
                o0 o0Var = q0Var.f34374d.get(n0Var);
                if (o0Var == null) {
                    String string = n0Var.toString();
                    StringBuilder sb2 = new StringBuilder(string.length() + 50);
                    sb2.append("Nonexistent connection status for service config: ");
                    sb2.append(string);
                    throw new IllegalStateException(sb2.toString());
                }
                if (!o0Var.f34364a.containsKey(serviceConnection)) {
                    String string2 = n0Var.toString();
                    StringBuilder sb3 = new StringBuilder(string2.length() + 76);
                    sb3.append("Trying to unbind a GmsServiceConnection  that was not bound before.  config=");
                    sb3.append(string2);
                    throw new IllegalStateException(sb3.toString());
                }
                o0Var.f34364a.remove(serviceConnection);
                if (o0Var.f34364a.isEmpty()) {
                    q0Var.f34376f.sendMessageDelayed(q0Var.f34376f.obtainMessage(0, n0Var), q0Var.f34378h);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public abstract boolean c(n0 n0Var, g0 g0Var, String str, Executor executor);
}
