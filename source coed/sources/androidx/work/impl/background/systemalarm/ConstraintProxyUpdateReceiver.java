package androidx.work.impl.background.systemalarm;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import k2.k;
import l2.j;
import u2.f;

/* JADX INFO: loaded from: classes.dex */
public class ConstraintProxyUpdateReceiver extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f4296a = 0;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Intent f4297a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Context f4298b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ BroadcastReceiver.PendingResult f4299c;

        public a(Intent intent, Context context, BroadcastReceiver.PendingResult pendingResult) {
            this.f4297a = intent;
            this.f4298b = context;
            this.f4299c = pendingResult;
        }

        @Override // java.lang.Runnable
        public final void run() {
            BroadcastReceiver.PendingResult pendingResult = this.f4299c;
            Context context = this.f4298b;
            Intent intent = this.f4297a;
            try {
                boolean booleanExtra = intent.getBooleanExtra("KEY_BATTERY_NOT_LOW_PROXY_ENABLED", false);
                boolean booleanExtra2 = intent.getBooleanExtra("KEY_BATTERY_CHARGING_PROXY_ENABLED", false);
                boolean booleanExtra3 = intent.getBooleanExtra("KEY_STORAGE_NOT_LOW_PROXY_ENABLED", false);
                boolean booleanExtra4 = intent.getBooleanExtra("KEY_NETWORK_STATE_PROXY_ENABLED", false);
                k kVarC = k.c();
                int i10 = ConstraintProxyUpdateReceiver.f4296a;
                kVarC.a(new Throwable[0]);
                f.a(context, ConstraintProxy.BatteryNotLowProxy.class, booleanExtra);
                f.a(context, ConstraintProxy.BatteryChargingProxy.class, booleanExtra2);
                f.a(context, ConstraintProxy.StorageNotLowProxy.class, booleanExtra3);
                f.a(context, ConstraintProxy.NetworkStateProxy.class, booleanExtra4);
            } finally {
                pendingResult.finish();
            }
        }
    }

    static {
        k.e("ConstrntProxyUpdtRecvr");
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if ("androidx.work.impl.background.systemalarm.UpdateProxies".equals(intent != null ? intent.getAction() : null)) {
            j.c(context).f27099d.a(new a(intent, context, goAsync()));
        } else {
            k.c().a(new Throwable[0]);
        }
    }
}
