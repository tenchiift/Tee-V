package r2;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import k2.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends d {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f31904g;

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if (intent != null) {
                c.this.g(intent);
            }
        }
    }

    static {
        k.e("BrdcstRcvrCnstrntTrckr");
    }

    public c(Context context, w2.a aVar) {
        super(context, aVar);
        this.f31904g = new a();
    }

    @Override // r2.d
    public final void d() {
        k kVarC = k.c();
        getClass().getSimpleName().concat(": registering receiver");
        kVarC.a(new Throwable[0]);
        this.f31908b.registerReceiver(this.f31904g, f());
    }

    @Override // r2.d
    public final void e() {
        k kVarC = k.c();
        getClass().getSimpleName().concat(": unregistering receiver");
        kVarC.a(new Throwable[0]);
        this.f31908b.unregisterReceiver(this.f31904g);
    }

    public abstract IntentFilter f();

    public abstract void g(Intent intent);
}
