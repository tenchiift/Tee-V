package androidx.work.impl.background.systemalarm;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import k2.k;
import l2.j;
import n2.b;

/* JADX INFO: loaded from: classes.dex */
public class RescheduleReceiver extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f4300a = k.e("RescheduleReceiver");

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        k kVarC = k.c();
        String.format("Received intent %s", intent);
        kVarC.a(new Throwable[0]);
        if (Build.VERSION.SDK_INT < 23) {
            String str = b.f28575d;
            Intent intent2 = new Intent(context, (Class<?>) SystemAlarmService.class);
            intent2.setAction("ACTION_RESCHEDULE");
            context.startService(intent2);
            return;
        }
        try {
            j jVarC = j.c(context);
            BroadcastReceiver.PendingResult pendingResultGoAsync = goAsync();
            jVarC.getClass();
            synchronized (j.f27095l) {
                try {
                    jVarC.f27104i = pendingResultGoAsync;
                    if (jVarC.f27103h) {
                        pendingResultGoAsync.finish();
                        jVarC.f27104i = null;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        } catch (IllegalStateException e10) {
            k.c().b(f4300a, "Cannot reschedule jobs. WorkManager needs to be initialized via a ContentProvider#onCreate() or an Application#onCreate().", e10);
        }
    }
}
