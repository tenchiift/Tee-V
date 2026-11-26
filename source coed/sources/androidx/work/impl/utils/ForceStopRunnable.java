package androidx.work.impl.utils;

import a2.e;
import android.annotation.SuppressLint;
import android.app.ActivityManager;
import android.app.AlarmManager;
import android.app.ApplicationExitInfo;
import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.sqlite.SQLiteAccessPermException;
import android.database.sqlite.SQLiteCantOpenDatabaseException;
import android.database.sqlite.SQLiteConstraintException;
import android.database.sqlite.SQLiteDatabaseCorruptException;
import android.database.sqlite.SQLiteDatabaseLockedException;
import android.database.sqlite.SQLiteTableLockedException;
import android.os.Build;
import android.os.PersistableBundle;
import android.text.TextUtils;
import android.util.Log;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import com.applovin.impl.mediation.ads.d;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.TimeUnit;
import k2.k;
import l2.j;
import o2.b;
import p0.a;
import t2.c;
import t2.h;
import t2.n;
import t2.o;
import t2.p;
import t2.q;
import t2.z;
import u2.g;
import v1.i;

/* JADX INFO: loaded from: classes.dex */
public final class ForceStopRunnable implements Runnable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f4313d = k.e("ForceStopRunnable");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final long f4314e = TimeUnit.DAYS.toMillis(3650);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4315a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f4316b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4317c = 0;

    public static class BroadcastReceiver extends android.content.BroadcastReceiver {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final String f4318a = k.e("ForceStopRunnable$Rcvr");

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if (intent == null || !"ACTION_FORCE_STOP_RESCHEDULE".equals(intent.getAction())) {
                return;
            }
            if (((k.a) k.c()).f26174b <= 2) {
                Log.v(f4318a, "Rescheduling alarm that keeps track of force-stops.");
            }
            ForceStopRunnable.b(context);
        }
    }

    public ForceStopRunnable(Context context, j jVar) {
        this.f4315a = context.getApplicationContext();
        this.f4316b = jVar;
    }

    @SuppressLint({"ClassVerificationFailure"})
    public static void b(Context context) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        int i10 = a.a() ? 167772160 : 134217728;
        Intent intent = new Intent();
        intent.setComponent(new ComponentName(context, (Class<?>) BroadcastReceiver.class));
        intent.setAction("ACTION_FORCE_STOP_RESCHEDULE");
        PendingIntent broadcast = PendingIntent.getBroadcast(context, -1, intent, i10);
        long jCurrentTimeMillis = System.currentTimeMillis() + f4314e;
        if (alarmManager != null) {
            alarmManager.setExact(0, jCurrentTimeMillis, broadcast);
        }
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0209  */
    /* JADX WARN: Code duplicated, block: B:139:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x008d  */
    public final void a() {
        boolean z10;
        int i10;
        String string;
        int i11 = Build.VERSION.SDK_INT;
        Context context = this.f4315a;
        j jVar = this.f4316b;
        if (i11 >= 23) {
            String str = b.f29258e;
            JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
            ArrayList arrayListE = b.e(context, jobScheduler);
            h hVarK = jVar.f27098c.k();
            hVarK.getClass();
            i iVarD = i.d(0, "SELECT DISTINCT work_spec_id FROM SystemIdInfo");
            WorkDatabase_Impl workDatabase_Impl = hVarK.f34056a;
            workDatabase_Impl.b();
            Cursor cursorG = workDatabase_Impl.g(iVarD);
            try {
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    arrayList.add(cursorG.getString(0));
                }
                cursorG.close();
                iVarD.l();
                HashSet hashSet = new HashSet(arrayListE != null ? arrayListE.size() : 0);
                if (arrayListE != null && !arrayListE.isEmpty()) {
                    int size = arrayListE.size();
                    int i12 = 0;
                    while (i12 < size) {
                        Object obj = arrayListE.get(i12);
                        i12++;
                        JobInfo jobInfo = (JobInfo) obj;
                        PersistableBundle extras = jobInfo.getExtras();
                        if (extras != null) {
                            try {
                                if (extras.containsKey("EXTRA_WORK_SPEC_ID")) {
                                    string = extras.getString("EXTRA_WORK_SPEC_ID");
                                } else {
                                    string = null;
                                }
                            } catch (NullPointerException unused) {
                            }
                        } else {
                            string = null;
                        }
                        if (TextUtils.isEmpty(string)) {
                            b.b(jobScheduler, jobInfo.getId());
                        } else {
                            hashSet.add(string);
                        }
                    }
                }
                int size2 = arrayList.size();
                int i13 = 0;
                while (true) {
                    if (i13 >= size2) {
                        z10 = false;
                        break;
                    }
                    Object obj2 = arrayList.get(i13);
                    i13++;
                    if (!hashSet.contains((String) obj2)) {
                        k kVarC = k.c();
                        String str2 = b.f29258e;
                        kVarC.a(new Throwable[0]);
                        z10 = true;
                        break;
                    }
                }
                if (z10) {
                    WorkDatabase workDatabase = jVar.f27098c;
                    workDatabase.c();
                    try {
                        q qVarN = workDatabase.n();
                        int size3 = arrayList.size();
                        int i14 = 0;
                        while (i14 < size3) {
                            Object obj3 = arrayList.get(i14);
                            i14++;
                            ((z) qVarN).k(-1L, (String) obj3);
                        }
                        workDatabase.h();
                        workDatabase.f();
                    } catch (Throwable th2) {
                        workDatabase.f();
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                cursorG.close();
                iVarD.l();
                throw th3;
            }
        } else {
            z10 = false;
        }
        WorkDatabase workDatabase2 = jVar.f27098c;
        q qVarN2 = workDatabase2.n();
        o oVarM = workDatabase2.m();
        workDatabase2.c();
        try {
            z zVar = (z) qVarN2;
            ArrayList arrayListD = zVar.d();
            boolean zIsEmpty = arrayListD.isEmpty();
            if (!zIsEmpty) {
                int size4 = arrayListD.size();
                int i15 = 0;
                while (i15 < size4) {
                    Object obj4 = arrayListD.get(i15);
                    i15++;
                    p pVar = (p) obj4;
                    zVar.o(k2.p.f26188a, pVar.f34066a);
                    zVar.k(-1L, pVar.f34066a);
                }
            }
            WorkDatabase_Impl workDatabase_Impl2 = oVarM.f34062a;
            workDatabase_Impl2.b();
            n nVar = oVarM.f34065d;
            e eVarA = nVar.a();
            workDatabase_Impl2.c();
            try {
                eVarA.i();
                workDatabase_Impl2.h();
                workDatabase_Impl2.f();
                nVar.c(eVarA);
                workDatabase2.h();
                workDatabase2.f();
                boolean z11 = !zIsEmpty || z10;
                Long lA = jVar.f27102g.f34569a.j().a("reschedule_needed");
                if (lA != null && lA.longValue() == 1) {
                    k.c().a(new Throwable[0]);
                    jVar.f();
                    g gVar = jVar.f27102g;
                    gVar.getClass();
                    gVar.f34569a.j().b(new c("reschedule_needed", 0L));
                    return;
                }
                try {
                    int i16 = a.a() ? 570425344 : 536870912;
                    Intent intent = new Intent();
                    intent.setComponent(new ComponentName(context, (Class<?>) BroadcastReceiver.class));
                    intent.setAction("ACTION_FORCE_STOP_RESCHEDULE");
                    PendingIntent broadcast = PendingIntent.getBroadcast(context, -1, intent, i16);
                    if (Build.VERSION.SDK_INT < 30) {
                        if (broadcast == null) {
                            b(context);
                            i10 = 0;
                        }
                        if (z11) {
                            k.c().a(new Throwable[0]);
                            l2.e.a(jVar.f27097b, jVar.f27098c, jVar.f27100e);
                            return;
                        }
                        return;
                    }
                    if (broadcast != null) {
                        broadcast.cancel();
                    }
                    List<ApplicationExitInfo> historicalProcessExitReasons = ((ActivityManager) context.getSystemService("activity")).getHistoricalProcessExitReasons(null, 0, 0);
                    if (historicalProcessExitReasons != null && !historicalProcessExitReasons.isEmpty()) {
                        int i17 = 0;
                        while (true) {
                            if (i17 < historicalProcessExitReasons.size()) {
                                if (d.b(historicalProcessExitReasons.get(i17)).getReason() == 10) {
                                    i10 = 0;
                                } else {
                                    i17++;
                                }
                            }
                        }
                    }
                    if (z11) {
                        k.c().a(new Throwable[0]);
                        l2.e.a(jVar.f27097b, jVar.f27098c, jVar.f27100e);
                        return;
                    }
                    return;
                } catch (IllegalArgumentException e10) {
                    e = e10;
                    i10 = 0;
                    k.c().f(f4313d, "Ignoring exception", e);
                } catch (SecurityException e11) {
                    e = e11;
                    i10 = 0;
                    k.c().f(f4313d, "Ignoring exception", e);
                }
                k.c().a(new Throwable[i10]);
                jVar.f();
            } catch (Throwable th4) {
                workDatabase_Impl2.f();
                nVar.c(eVarA);
                throw th4;
            }
        } catch (Throwable th5) {
            workDatabase2.f();
            throw th5;
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean zA;
        String str = f4313d;
        j jVar = this.f4316b;
        try {
            androidx.work.a aVar = jVar.f27097b;
            aVar.getClass();
            boolean zIsEmpty = TextUtils.isEmpty(null);
            Context context = this.f4315a;
            if (zIsEmpty) {
                k.c().a(new Throwable[0]);
                zA = true;
            } else {
                zA = u2.h.a(context, aVar);
                k.c().a(new Throwable[0]);
            }
            if (!zA) {
                jVar.e();
                return;
            }
            while (true) {
                l2.i.a(context);
                k.c().a(new Throwable[0]);
                try {
                    a();
                    jVar.e();
                    return;
                } catch (SQLiteAccessPermException | SQLiteCantOpenDatabaseException | SQLiteConstraintException | SQLiteDatabaseCorruptException | SQLiteDatabaseLockedException | SQLiteTableLockedException e10) {
                    int i10 = this.f4317c + 1;
                    this.f4317c = i10;
                    if (i10 >= 3) {
                        k.c().b(str, "The file system on the device is in a bad state. WorkManager cannot access the app's internal data store.", e10);
                        IllegalStateException illegalStateException = new IllegalStateException("The file system on the device is in a bad state. WorkManager cannot access the app's internal data store.", e10);
                        jVar.f27097b.getClass();
                        throw illegalStateException;
                    }
                    k.c().a(e10);
                    try {
                        Thread.sleep(((long) this.f4317c) * 300);
                    } catch (InterruptedException unused) {
                    }
                }
            }
        } catch (Throwable th2) {
            jVar.e();
            throw th2;
        }
    }
}
