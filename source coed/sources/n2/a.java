package n2;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.os.Build;
import androidx.work.impl.WorkDatabase;
import k2.k;
import l2.j;
import t2.h;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f28574a = 0;

    static {
        k.e("Alarms");
    }

    public static void a(Context context, int i10, String str) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        PendingIntent service = PendingIntent.getService(context, i10, b.a(context, str), Build.VERSION.SDK_INT >= 23 ? 603979776 : 536870912);
        if (service == null || alarmManager == null) {
            return;
        }
        k.c().a(new Throwable[0]);
        alarmManager.cancel(service);
    }

    public static void b(Context context, j jVar, String str, long j) {
        int iA;
        WorkDatabase workDatabase = jVar.f27098c;
        h hVarK = workDatabase.k();
        t2.e eVarA = hVarK.a(str);
        if (eVarA != null) {
            a(context, eVarA.f34055b, str);
            c(context, eVarA.f34055b, str, j);
            return;
        }
        u2.e eVar = new u2.e(workDatabase);
        synchronized (u2.e.class) {
            iA = eVar.a("next_alarm_manager_id");
        }
        hVarK.b(new t2.e(str, iA));
        c(context, iA, str, j);
    }

    public static void c(Context context, int i10, String str, long j) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        PendingIntent service = PendingIntent.getService(context, i10, b.a(context, str), Build.VERSION.SDK_INT >= 23 ? 201326592 : 134217728);
        if (alarmManager != null) {
            alarmManager.setExact(0, j, service);
        }
    }
}
