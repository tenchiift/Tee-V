package t7;

import android.content.ComponentName;
import android.os.Handler;
import android.os.Message;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q0 f34372a;

    public /* synthetic */ p0(q0 q0Var) {
        this.f34372a = q0Var;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        int i10 = message.what;
        if (i10 == 0) {
            synchronized (this.f34372a.f34374d) {
                try {
                    n0 n0Var = (n0) message.obj;
                    o0 o0Var = this.f34372a.f34374d.get(n0Var);
                    if (o0Var != null && o0Var.f34364a.isEmpty()) {
                        if (o0Var.f34366c) {
                            o0Var.f34370g.f34376f.removeMessages(1, o0Var.f34368e);
                            q0 q0Var = o0Var.f34370g;
                            q0Var.f34377g.b(q0Var.f34375e, o0Var);
                            o0Var.f34366c = false;
                            o0Var.f34365b = 2;
                        }
                        this.f34372a.f34374d.remove(n0Var);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return true;
        }
        if (i10 != 1) {
            return false;
        }
        synchronized (this.f34372a.f34374d) {
            try {
                n0 n0Var2 = (n0) message.obj;
                o0 o0Var2 = this.f34372a.f34374d.get(n0Var2);
                if (o0Var2 != null && o0Var2.f34365b == 3) {
                    String strValueOf = String.valueOf(n0Var2);
                    StringBuilder sb2 = new StringBuilder(strValueOf.length() + 47);
                    sb2.append("Timeout waiting for ServiceConnection callback ");
                    sb2.append(strValueOf);
                    Log.e("GmsClientSupervisor", sb2.toString(), new Exception());
                    ComponentName componentName = o0Var2.f34369f;
                    if (componentName == null) {
                        n0Var2.getClass();
                        componentName = null;
                    }
                    if (componentName == null) {
                        String str = n0Var2.f34361b;
                        g.f(str);
                        componentName = new ComponentName(str, "unknown");
                    }
                    o0Var2.onServiceDisconnected(componentName);
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return true;
    }
}
