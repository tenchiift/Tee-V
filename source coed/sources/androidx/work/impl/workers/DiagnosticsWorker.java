package androidx.work.impl.workers;

import a0.g;
import android.content.Context;
import android.database.Cursor;
import android.os.Build;
import android.text.TextUtils;
import androidx.transition.j;
import androidx.work.ListenableWorker;
import androidx.work.Worker;
import androidx.work.WorkerParameters;
import androidx.work.b;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import java.util.ArrayList;
import java.util.concurrent.TimeUnit;
import jd.a;
import k2.c;
import k2.k;
import k7.u0;
import t2.b0;
import t2.e;
import t2.h;
import t2.p;
import t2.q;
import t2.z;
import v1.i;

/* JADX INFO: loaded from: classes.dex */
public class DiagnosticsWorker extends Worker {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f4326b = k.e("DiagnosticsWrkr");

    public DiagnosticsWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
    }

    public static String c(u0 u0Var, o7.k kVar, h hVar, ArrayList arrayList) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append("\n Id \t Class Name\t " + (Build.VERSION.SDK_INT >= 23 ? "Job Id" : "Alarm Id") + "\t State\t Unique Name\t Tags\t");
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            p pVar = (p) obj;
            e eVarA = hVar.a(pVar.f34066a);
            Integer numValueOf = eVarA != null ? Integer.valueOf(eVarA.f34055b) : null;
            String str = pVar.f34066a;
            WorkDatabase_Impl workDatabase_Impl = (WorkDatabase_Impl) u0Var.f26391a;
            i iVarD = i.d(1, "SELECT name FROM workname WHERE work_spec_id=?");
            if (str == null) {
                iVarD.i(1);
            } else {
                iVarD.k(1, str);
            }
            workDatabase_Impl.b();
            Cursor cursorG = workDatabase_Impl.g(iVarD);
            try {
                ArrayList arrayList2 = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    arrayList2.add(cursorG.getString(0));
                }
                cursorG.close();
                iVarD.l();
                ArrayList arrayListC = kVar.c(pVar.f34066a);
                String strJoin = TextUtils.join(",", arrayList2);
                String strJoin2 = TextUtils.join(",", arrayListC);
                String str2 = pVar.f34066a;
                String str3 = pVar.f34068c;
                String strName = pVar.f34067b.name();
                StringBuilder sbF = g.f("\n", str2, "\t ", str3, "\t ");
                sbF.append(numValueOf);
                sbF.append("\t ");
                sbF.append(strName);
                sbF.append("\t ");
                sb2.append(j.g(sbF, strJoin, "\t ", strJoin2, "\t"));
            } catch (Throwable th2) {
                cursorG.close();
                iVarD.l();
                throw th2;
            }
        }
        return sb2.toString();
    }

    @Override // androidx.work.Worker
    public final ListenableWorker.a a() throws Throwable {
        i iVar;
        h hVar;
        u0 u0Var;
        o7.k kVar;
        int i10;
        WorkDatabase workDatabase = l2.j.c(getApplicationContext()).f27098c;
        q qVarN = workDatabase.n();
        u0 u0VarL = workDatabase.l();
        o7.k kVarO = workDatabase.o();
        h hVarK = workDatabase.k();
        long jCurrentTimeMillis = System.currentTimeMillis() - TimeUnit.DAYS.toMillis(1L);
        z zVar = (z) qVarN;
        zVar.getClass();
        i iVarD = i.d(1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE period_start_time >= ? AND state IN (2, 3, 5) ORDER BY period_start_time DESC");
        iVarD.h(1, jCurrentTimeMillis);
        WorkDatabase_Impl workDatabase_Impl = zVar.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = a.d(cursorG, "required_network_type");
            int iD2 = a.d(cursorG, "requires_charging");
            int iD3 = a.d(cursorG, "requires_device_idle");
            int iD4 = a.d(cursorG, "requires_battery_not_low");
            int iD5 = a.d(cursorG, "requires_storage_not_low");
            int iD6 = a.d(cursorG, "trigger_content_update_delay");
            int iD7 = a.d(cursorG, "trigger_max_content_delay");
            int iD8 = a.d(cursorG, "content_uri_triggers");
            int iD9 = a.d(cursorG, "id");
            int iD10 = a.d(cursorG, "state");
            int iD11 = a.d(cursorG, "worker_class_name");
            iVar = iVarD;
            try {
                int iD12 = a.d(cursorG, "input_merger_class_name");
                int iD13 = a.d(cursorG, "input");
                int iD14 = a.d(cursorG, "output");
                int iD15 = a.d(cursorG, "initial_delay");
                int iD16 = a.d(cursorG, "interval_duration");
                int iD17 = a.d(cursorG, "flex_duration");
                int iD18 = a.d(cursorG, "run_attempt_count");
                int iD19 = a.d(cursorG, "backoff_policy");
                int iD20 = a.d(cursorG, "backoff_delay_duration");
                int iD21 = a.d(cursorG, "period_start_time");
                int iD22 = a.d(cursorG, "minimum_retention_duration");
                int iD23 = a.d(cursorG, "schedule_requested_at");
                int iD24 = a.d(cursorG, "run_in_foreground");
                int iD25 = a.d(cursorG, "out_of_quota_policy");
                int i11 = iD14;
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    String string = cursorG.getString(iD9);
                    int i12 = iD9;
                    String string2 = cursorG.getString(iD11);
                    int i13 = iD11;
                    c cVar = new c();
                    int i14 = iD;
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    int i15 = iD2;
                    int i16 = iD3;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    p pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = b.a(cursorG.getBlob(iD13));
                    int i17 = i11;
                    pVar.f34071f = b.a(cursorG.getBlob(i17));
                    int i18 = iD10;
                    int i19 = iD15;
                    pVar.f34072g = cursorG.getLong(i19);
                    int i20 = iD16;
                    int i21 = iD12;
                    pVar.f34073h = cursorG.getLong(i20);
                    int i22 = iD4;
                    int i23 = iD17;
                    pVar.f34074i = cursorG.getLong(i23);
                    int i24 = iD18;
                    pVar.f34075k = cursorG.getInt(i24);
                    int i25 = iD19;
                    int i26 = iD13;
                    pVar.f34076l = b0.b(cursorG.getInt(i25));
                    int i27 = iD20;
                    pVar.f34077m = cursorG.getLong(i27);
                    int i28 = iD21;
                    pVar.f34078n = cursorG.getLong(i28);
                    int i29 = iD22;
                    pVar.f34079o = cursorG.getLong(i29);
                    int i30 = iD23;
                    pVar.f34080p = cursorG.getLong(i30);
                    int i31 = iD24;
                    pVar.f34081q = cursorG.getInt(i31) != 0;
                    int i32 = iD25;
                    pVar.f34082r = b0.d(cursorG.getInt(i32));
                    pVar.j = cVar;
                    arrayList.add(pVar);
                    iD18 = i24;
                    iD12 = i21;
                    iD16 = i20;
                    iD21 = i28;
                    iD4 = i22;
                    i11 = i17;
                    iD24 = i31;
                    iD2 = i15;
                    iD15 = i19;
                    iD13 = i26;
                    iD17 = i23;
                    iD19 = i25;
                    iD22 = i29;
                    iD20 = i27;
                    iD11 = i13;
                    iD = i14;
                    iD25 = i32;
                    iD23 = i30;
                    iD10 = i18;
                    iD9 = i12;
                    iD3 = i16;
                }
                cursorG.close();
                iVar.l();
                ArrayList arrayListD = zVar.d();
                ArrayList arrayListB = zVar.b();
                boolean zIsEmpty = arrayList.isEmpty();
                String str = f4326b;
                if (zIsEmpty) {
                    hVar = hVarK;
                    u0Var = u0VarL;
                    kVar = kVarO;
                    i10 = 0;
                } else {
                    i10 = 0;
                    k.c().d(str, "Recently completed work:\n\n", new Throwable[0]);
                    hVar = hVarK;
                    u0Var = u0VarL;
                    kVar = kVarO;
                    k.c().d(str, c(u0Var, kVar, hVar, arrayList), new Throwable[0]);
                }
                if (!arrayListD.isEmpty()) {
                    k.c().d(str, "Running work:\n\n", new Throwable[i10]);
                    k.c().d(str, c(u0Var, kVar, hVar, arrayListD), new Throwable[i10]);
                }
                if (!arrayListB.isEmpty()) {
                    k.c().d(str, "Enqueued work:\n\n", new Throwable[i10]);
                    k.c().d(str, c(u0Var, kVar, hVar, arrayListB), new Throwable[i10]);
                }
                return new ListenableWorker.a.c();
            } catch (Throwable th2) {
                th = th2;
                cursorG.close();
                iVar.l();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            iVar = iVarD;
        }
    }
}
