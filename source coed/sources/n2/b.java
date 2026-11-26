package n2;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.background.systemalarm.ConstraintProxy;
import androidx.work.impl.background.systemalarm.ConstraintProxyUpdateReceiver;
import androidx.work.impl.background.systemalarm.SystemAlarmService;
import java.util.ArrayList;
import java.util.HashMap;
import k2.k;
import k2.l;
import l2.j;
import t2.h;
import t2.p;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l2.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f28575d = k.e("CommandHandler");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28576a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f28577b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f28578c = new Object();

    public b(Context context) {
        this.f28576a = context;
    }

    public static Intent a(Context context, String str) {
        Intent intent = new Intent(context, (Class<?>) SystemAlarmService.class);
        intent.setAction("ACTION_DELAY_MET");
        intent.putExtra("KEY_WORKSPEC_ID", str);
        return intent;
    }

    public static Intent b(Context context, String str) {
        Intent intent = new Intent(context, (Class<?>) SystemAlarmService.class);
        intent.setAction("ACTION_SCHEDULE_WORK");
        intent.putExtra("KEY_WORKSPEC_ID", str);
        return intent;
    }

    public final boolean c() {
        boolean z10;
        synchronized (this.f28578c) {
            z10 = !this.f28577b.isEmpty();
        }
        return z10;
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        synchronized (this.f28578c) {
            try {
                l2.a aVar = (l2.a) this.f28577b.remove(str);
                if (aVar != null) {
                    aVar.d(str, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void e(int i10, Intent intent, e eVar) {
        String action = intent.getAction();
        if ("ACTION_CONSTRAINTS_CHANGED".equals(action)) {
            k kVarC = k.c();
            String.format("Handling constraints changed %s", intent);
            kVarC.a(new Throwable[0]);
            Context context = this.f28576a;
            c cVar = new c(context, i10, eVar);
            p2.d dVar = cVar.f28581b;
            ArrayList arrayListE = ((z) eVar.f28596e.f27098c.n()).e();
            int i11 = ConstraintProxy.f4295a;
            int size = arrayListE.size();
            boolean z10 = false;
            boolean z11 = false;
            boolean z12 = false;
            boolean z13 = false;
            int i12 = 0;
            while (i12 < size) {
                Object obj = arrayListE.get(i12);
                i12++;
                k2.c cVar2 = ((p) obj).j;
                z10 |= cVar2.f26153d;
                z11 |= cVar2.f26151b;
                z12 |= cVar2.f26154e;
                z13 |= cVar2.f26150a != l.f26175a;
                if (z10 && z11 && z12 && z13) {
                    break;
                }
            }
            int i13 = ConstraintProxyUpdateReceiver.f4296a;
            Intent intent2 = new Intent("androidx.work.impl.background.systemalarm.UpdateProxies");
            intent2.setComponent(new ComponentName(context, (Class<?>) ConstraintProxyUpdateReceiver.class));
            intent2.putExtra("KEY_BATTERY_NOT_LOW_PROXY_ENABLED", z10).putExtra("KEY_BATTERY_CHARGING_PROXY_ENABLED", z11).putExtra("KEY_STORAGE_NOT_LOW_PROXY_ENABLED", z12).putExtra("KEY_NETWORK_STATE_PROXY_ENABLED", z13);
            context.sendBroadcast(intent2);
            dVar.c(arrayListE);
            ArrayList arrayList = new ArrayList(arrayListE.size());
            long jCurrentTimeMillis = System.currentTimeMillis();
            int size2 = arrayListE.size();
            int i14 = 0;
            while (i14 < size2) {
                Object obj2 = arrayListE.get(i14);
                i14++;
                p pVar = (p) obj2;
                String str = pVar.f34066a;
                if (jCurrentTimeMillis >= pVar.a() && (!pVar.b() || dVar.a(str))) {
                    arrayList.add(pVar);
                }
            }
            int size3 = arrayList.size();
            int i15 = 0;
            while (i15 < size3) {
                Object obj3 = arrayList.get(i15);
                i15++;
                Intent intentA = a(context, ((p) obj3).f34066a);
                k kVarC2 = k.c();
                int i16 = c.f28579c;
                kVarC2.a(new Throwable[0]);
                eVar.f(new e.b(cVar.f28580a, intentA, eVar));
            }
            dVar.d();
            return;
        }
        if ("ACTION_RESCHEDULE".equals(action)) {
            k kVarC3 = k.c();
            String.format("Handling reschedule %s, %s", intent, Integer.valueOf(i10));
            kVarC3.a(new Throwable[0]);
            eVar.f28596e.f();
            return;
        }
        Bundle extras = intent.getExtras();
        String[] strArr = {"KEY_WORKSPEC_ID"};
        if (extras == null || extras.isEmpty() || extras.get(strArr[0]) == null) {
            k.c().b(f28575d, a0.a.b("Invalid request for ", action, ", requires KEY_WORKSPEC_ID."), new Throwable[0]);
            return;
        }
        if ("ACTION_SCHEDULE_WORK".equals(action)) {
            Context context2 = this.f28576a;
            String string = intent.getExtras().getString("KEY_WORKSPEC_ID");
            k kVarC4 = k.c();
            String str2 = f28575d;
            kVarC4.a(new Throwable[0]);
            j jVar = eVar.f28596e;
            WorkDatabase workDatabase = jVar.f27098c;
            workDatabase.c();
            try {
                p pVarH = ((z) workDatabase.n()).h(string);
                if (pVarH == null) {
                    k.c().f(str2, "Skipping scheduling " + string + " because it's no longer in the DB", new Throwable[0]);
                    return;
                }
                if (pVarH.f34067b.k()) {
                    k.c().f(str2, "Skipping scheduling " + string + "because it is finished.", new Throwable[0]);
                    return;
                }
                long jA = pVarH.a();
                if (pVarH.b()) {
                    k.c().a(new Throwable[0]);
                    a.b(context2, jVar, string, jA);
                    Intent intent3 = new Intent(context2, (Class<?>) SystemAlarmService.class);
                    intent3.setAction("ACTION_CONSTRAINTS_CHANGED");
                    eVar.f(new e.b(i10, intent3, eVar));
                } else {
                    k.c().a(new Throwable[0]);
                    a.b(context2, jVar, string, jA);
                }
                workDatabase.h();
                return;
            } finally {
                workDatabase.f();
            }
        }
        if ("ACTION_DELAY_MET".equals(action)) {
            Bundle extras2 = intent.getExtras();
            synchronized (this.f28578c) {
                try {
                    String string2 = extras2.getString("KEY_WORKSPEC_ID");
                    k.c().a(new Throwable[0]);
                    if (this.f28577b.containsKey(string2)) {
                        k.c().a(new Throwable[0]);
                    } else {
                        d dVar2 = new d(this.f28576a, i10, string2, eVar);
                        this.f28577b.put(string2, dVar2);
                        dVar2.f();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return;
        }
        if (!"ACTION_STOP_WORK".equals(action)) {
            if (!"ACTION_EXECUTION_COMPLETED".equals(action)) {
                k.c().f(f28575d, String.format("Ignoring intent %s", intent), new Throwable[0]);
                return;
            }
            Bundle extras3 = intent.getExtras();
            String string3 = extras3.getString("KEY_WORKSPEC_ID");
            boolean z14 = extras3.getBoolean("KEY_NEEDS_RESCHEDULE");
            k kVarC5 = k.c();
            String.format("Handling onExecutionCompleted %s, %s", intent, Integer.valueOf(i10));
            kVarC5.a(new Throwable[0]);
            d(string3, z14);
            return;
        }
        String string4 = intent.getExtras().getString("KEY_WORKSPEC_ID");
        k.c().a(new Throwable[0]);
        eVar.f28596e.h(string4);
        Context context3 = this.f28576a;
        j jVar2 = eVar.f28596e;
        int i17 = a.f28574a;
        h hVarK = jVar2.f27098c.k();
        t2.e eVarA = hVarK.a(string4);
        if (eVarA != null) {
            a.a(context3, eVarA.f34055b, string4);
            k.c().a(new Throwable[0]);
            hVarK.c(string4);
        }
        eVar.d(string4, false);
    }
}
