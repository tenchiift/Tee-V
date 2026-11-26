package t2;

import android.database.Cursor;
import android.database.sqlite.SQLiteStatement;
import androidx.work.impl.WorkDatabase_Impl;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class z implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WorkDatabase_Impl f34085a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f34086b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f34087c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final t f34088d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u f34089e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final v f34090f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final w f34091g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final x f34092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final y f34093i;

    public z(WorkDatabase_Impl workDatabase_Impl) {
        this.f34085a = workDatabase_Impl;
        this.f34086b = new r(workDatabase_Impl);
        this.f34087c = new s(workDatabase_Impl);
        this.f34088d = new t(workDatabase_Impl);
        this.f34089e = new u(workDatabase_Impl);
        this.f34090f = new v(workDatabase_Impl);
        this.f34091g = new w(workDatabase_Impl);
        this.f34092h = new x(workDatabase_Impl);
        this.f34093i = new y(workDatabase_Impl);
        new AtomicBoolean(false);
    }

    public final void a(String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        s sVar = this.f34087c;
        a2.e eVarA = sVar.a();
        if (str == null) {
            eVarA.d(1);
        } else {
            eVarA.h(1, str);
        }
        workDatabase_Impl.c();
        try {
            eVarA.i();
            workDatabase_Impl.h();
        } finally {
            workDatabase_Impl.f();
            sVar.c(eVarA);
        }
    }

    public final ArrayList b() throws Throwable {
        v1.i iVar;
        v1.i iVarD = v1.i.d(1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 ORDER BY period_start_time LIMIT ?");
        iVarD.h(1, 200);
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "required_network_type");
            int iD2 = jd.a.d(cursorG, "requires_charging");
            int iD3 = jd.a.d(cursorG, "requires_device_idle");
            int iD4 = jd.a.d(cursorG, "requires_battery_not_low");
            int iD5 = jd.a.d(cursorG, "requires_storage_not_low");
            int iD6 = jd.a.d(cursorG, "trigger_content_update_delay");
            int iD7 = jd.a.d(cursorG, "trigger_max_content_delay");
            int iD8 = jd.a.d(cursorG, "content_uri_triggers");
            int iD9 = jd.a.d(cursorG, "id");
            int iD10 = jd.a.d(cursorG, "state");
            int iD11 = jd.a.d(cursorG, "worker_class_name");
            int iD12 = jd.a.d(cursorG, "input_merger_class_name");
            int iD13 = jd.a.d(cursorG, "input");
            iVar = iVarD;
            try {
                int iD14 = jd.a.d(cursorG, "output");
                int iD15 = jd.a.d(cursorG, "initial_delay");
                int iD16 = jd.a.d(cursorG, "interval_duration");
                int iD17 = jd.a.d(cursorG, "flex_duration");
                int iD18 = jd.a.d(cursorG, "run_attempt_count");
                int iD19 = jd.a.d(cursorG, "backoff_policy");
                int iD20 = jd.a.d(cursorG, "backoff_delay_duration");
                int iD21 = jd.a.d(cursorG, "period_start_time");
                int iD22 = jd.a.d(cursorG, "minimum_retention_duration");
                int iD23 = jd.a.d(cursorG, "schedule_requested_at");
                int iD24 = jd.a.d(cursorG, "run_in_foreground");
                int iD25 = jd.a.d(cursorG, "out_of_quota_policy");
                int i10 = iD14;
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    String string = cursorG.getString(iD9);
                    int i11 = iD9;
                    String string2 = cursorG.getString(iD11);
                    int i12 = iD11;
                    k2.c cVar = new k2.c();
                    int i13 = iD;
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    int i14 = iD2;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    p pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = androidx.work.b.a(cursorG.getBlob(iD13));
                    int i15 = i10;
                    pVar.f34071f = androidx.work.b.a(cursorG.getBlob(i15));
                    int i16 = iD13;
                    i10 = i15;
                    int i17 = iD15;
                    pVar.f34072g = cursorG.getLong(i17);
                    iD15 = i17;
                    int i18 = iD3;
                    int i19 = iD16;
                    pVar.f34073h = cursorG.getLong(i19);
                    iD16 = i19;
                    int i20 = iD17;
                    pVar.f34074i = cursorG.getLong(i20);
                    int i21 = iD18;
                    pVar.f34075k = cursorG.getInt(i21);
                    int i22 = iD19;
                    iD18 = i21;
                    pVar.f34076l = b0.b(cursorG.getInt(i22));
                    iD17 = i20;
                    int i23 = iD20;
                    pVar.f34077m = cursorG.getLong(i23);
                    iD20 = i23;
                    int i24 = iD21;
                    pVar.f34078n = cursorG.getLong(i24);
                    iD21 = i24;
                    int i25 = iD22;
                    pVar.f34079o = cursorG.getLong(i25);
                    iD22 = i25;
                    int i26 = iD23;
                    pVar.f34080p = cursorG.getLong(i26);
                    int i27 = iD24;
                    pVar.f34081q = cursorG.getInt(i27) != 0;
                    int i28 = iD25;
                    iD24 = i27;
                    pVar.f34082r = b0.d(cursorG.getInt(i28));
                    pVar.j = cVar;
                    arrayList.add(pVar);
                    iD19 = i22;
                    iD3 = i18;
                    iD25 = i28;
                    iD23 = i26;
                    iD13 = i16;
                    iD9 = i11;
                    iD11 = i12;
                    iD = i13;
                    iD2 = i14;
                }
                cursorG.close();
                iVar.l();
                return arrayList;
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

    public final ArrayList c(int i10) throws Throwable {
        v1.i iVar;
        v1.i iVarD = v1.i.d(1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 AND schedule_requested_at=-1 ORDER BY period_start_time LIMIT (SELECT MAX(?-COUNT(*), 0) FROM workspec WHERE schedule_requested_at<>-1 AND state NOT IN (2, 3, 5))");
        iVarD.h(1, i10);
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "required_network_type");
            int iD2 = jd.a.d(cursorG, "requires_charging");
            int iD3 = jd.a.d(cursorG, "requires_device_idle");
            int iD4 = jd.a.d(cursorG, "requires_battery_not_low");
            int iD5 = jd.a.d(cursorG, "requires_storage_not_low");
            int iD6 = jd.a.d(cursorG, "trigger_content_update_delay");
            int iD7 = jd.a.d(cursorG, "trigger_max_content_delay");
            int iD8 = jd.a.d(cursorG, "content_uri_triggers");
            int iD9 = jd.a.d(cursorG, "id");
            int iD10 = jd.a.d(cursorG, "state");
            int iD11 = jd.a.d(cursorG, "worker_class_name");
            int iD12 = jd.a.d(cursorG, "input_merger_class_name");
            int iD13 = jd.a.d(cursorG, "input");
            iVar = iVarD;
            try {
                int iD14 = jd.a.d(cursorG, "output");
                int iD15 = jd.a.d(cursorG, "initial_delay");
                int iD16 = jd.a.d(cursorG, "interval_duration");
                int iD17 = jd.a.d(cursorG, "flex_duration");
                int iD18 = jd.a.d(cursorG, "run_attempt_count");
                int iD19 = jd.a.d(cursorG, "backoff_policy");
                int iD20 = jd.a.d(cursorG, "backoff_delay_duration");
                int iD21 = jd.a.d(cursorG, "period_start_time");
                int iD22 = jd.a.d(cursorG, "minimum_retention_duration");
                int iD23 = jd.a.d(cursorG, "schedule_requested_at");
                int iD24 = jd.a.d(cursorG, "run_in_foreground");
                int iD25 = jd.a.d(cursorG, "out_of_quota_policy");
                int i11 = iD14;
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    String string = cursorG.getString(iD9);
                    int i12 = iD9;
                    String string2 = cursorG.getString(iD11);
                    int i13 = iD11;
                    k2.c cVar = new k2.c();
                    int i14 = iD;
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    int i15 = iD2;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    p pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = androidx.work.b.a(cursorG.getBlob(iD13));
                    int i16 = i11;
                    pVar.f34071f = androidx.work.b.a(cursorG.getBlob(i16));
                    int i17 = iD15;
                    int i18 = iD13;
                    i11 = i16;
                    pVar.f34072g = cursorG.getLong(i17);
                    int i19 = iD3;
                    int i20 = iD16;
                    pVar.f34073h = cursorG.getLong(i20);
                    iD16 = i20;
                    int i21 = iD17;
                    pVar.f34074i = cursorG.getLong(i21);
                    int i22 = iD18;
                    pVar.f34075k = cursorG.getInt(i22);
                    int i23 = iD19;
                    iD18 = i22;
                    pVar.f34076l = b0.b(cursorG.getInt(i23));
                    iD17 = i21;
                    int i24 = iD20;
                    pVar.f34077m = cursorG.getLong(i24);
                    iD20 = i24;
                    int i25 = iD21;
                    pVar.f34078n = cursorG.getLong(i25);
                    iD21 = i25;
                    int i26 = iD22;
                    pVar.f34079o = cursorG.getLong(i26);
                    iD22 = i26;
                    int i27 = iD23;
                    pVar.f34080p = cursorG.getLong(i27);
                    int i28 = iD24;
                    pVar.f34081q = cursorG.getInt(i28) != 0;
                    int i29 = iD25;
                    iD24 = i28;
                    pVar.f34082r = b0.d(cursorG.getInt(i29));
                    pVar.j = cVar;
                    arrayList.add(pVar);
                    iD19 = i23;
                    iD3 = i19;
                    iD13 = i18;
                    iD25 = i29;
                    iD23 = i27;
                    iD15 = i17;
                    iD9 = i12;
                    iD11 = i13;
                    iD = i14;
                    iD2 = i15;
                }
                cursorG.close();
                iVar.l();
                return arrayList;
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

    public final ArrayList d() throws Throwable {
        v1.i iVar;
        v1.i iVarD = v1.i.d(0, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=1");
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "required_network_type");
            int iD2 = jd.a.d(cursorG, "requires_charging");
            int iD3 = jd.a.d(cursorG, "requires_device_idle");
            int iD4 = jd.a.d(cursorG, "requires_battery_not_low");
            int iD5 = jd.a.d(cursorG, "requires_storage_not_low");
            int iD6 = jd.a.d(cursorG, "trigger_content_update_delay");
            int iD7 = jd.a.d(cursorG, "trigger_max_content_delay");
            int iD8 = jd.a.d(cursorG, "content_uri_triggers");
            int iD9 = jd.a.d(cursorG, "id");
            int iD10 = jd.a.d(cursorG, "state");
            int iD11 = jd.a.d(cursorG, "worker_class_name");
            int iD12 = jd.a.d(cursorG, "input_merger_class_name");
            int iD13 = jd.a.d(cursorG, "input");
            iVar = iVarD;
            try {
                int iD14 = jd.a.d(cursorG, "output");
                int iD15 = jd.a.d(cursorG, "initial_delay");
                int iD16 = jd.a.d(cursorG, "interval_duration");
                int iD17 = jd.a.d(cursorG, "flex_duration");
                int iD18 = jd.a.d(cursorG, "run_attempt_count");
                int iD19 = jd.a.d(cursorG, "backoff_policy");
                int iD20 = jd.a.d(cursorG, "backoff_delay_duration");
                int iD21 = jd.a.d(cursorG, "period_start_time");
                int iD22 = jd.a.d(cursorG, "minimum_retention_duration");
                int iD23 = jd.a.d(cursorG, "schedule_requested_at");
                int iD24 = jd.a.d(cursorG, "run_in_foreground");
                int iD25 = jd.a.d(cursorG, "out_of_quota_policy");
                int i10 = iD14;
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    String string = cursorG.getString(iD9);
                    int i11 = iD9;
                    String string2 = cursorG.getString(iD11);
                    int i12 = iD11;
                    k2.c cVar = new k2.c();
                    int i13 = iD;
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    int i14 = iD2;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    p pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = androidx.work.b.a(cursorG.getBlob(iD13));
                    int i15 = i10;
                    pVar.f34071f = androidx.work.b.a(cursorG.getBlob(i15));
                    int i16 = iD13;
                    i10 = i15;
                    int i17 = iD15;
                    pVar.f34072g = cursorG.getLong(i17);
                    iD15 = i17;
                    int i18 = iD3;
                    int i19 = iD16;
                    pVar.f34073h = cursorG.getLong(i19);
                    iD16 = i19;
                    int i20 = iD17;
                    pVar.f34074i = cursorG.getLong(i20);
                    int i21 = iD18;
                    pVar.f34075k = cursorG.getInt(i21);
                    int i22 = iD19;
                    iD18 = i21;
                    pVar.f34076l = b0.b(cursorG.getInt(i22));
                    iD17 = i20;
                    int i23 = iD20;
                    pVar.f34077m = cursorG.getLong(i23);
                    iD20 = i23;
                    int i24 = iD21;
                    pVar.f34078n = cursorG.getLong(i24);
                    iD21 = i24;
                    int i25 = iD22;
                    pVar.f34079o = cursorG.getLong(i25);
                    iD22 = i25;
                    int i26 = iD23;
                    pVar.f34080p = cursorG.getLong(i26);
                    int i27 = iD24;
                    pVar.f34081q = cursorG.getInt(i27) != 0;
                    int i28 = iD25;
                    iD24 = i27;
                    pVar.f34082r = b0.d(cursorG.getInt(i28));
                    pVar.j = cVar;
                    arrayList.add(pVar);
                    iD19 = i22;
                    iD3 = i18;
                    iD25 = i28;
                    iD23 = i26;
                    iD13 = i16;
                    iD9 = i11;
                    iD11 = i12;
                    iD = i13;
                    iD2 = i14;
                }
                cursorG.close();
                iVar.l();
                return arrayList;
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

    public final ArrayList e() {
        v1.i iVar;
        v1.i iVarD = v1.i.d(0, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 AND schedule_requested_at<>-1");
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "required_network_type");
            int iD2 = jd.a.d(cursorG, "requires_charging");
            int iD3 = jd.a.d(cursorG, "requires_device_idle");
            int iD4 = jd.a.d(cursorG, "requires_battery_not_low");
            int iD5 = jd.a.d(cursorG, "requires_storage_not_low");
            int iD6 = jd.a.d(cursorG, "trigger_content_update_delay");
            int iD7 = jd.a.d(cursorG, "trigger_max_content_delay");
            int iD8 = jd.a.d(cursorG, "content_uri_triggers");
            int iD9 = jd.a.d(cursorG, "id");
            int iD10 = jd.a.d(cursorG, "state");
            int iD11 = jd.a.d(cursorG, "worker_class_name");
            int iD12 = jd.a.d(cursorG, "input_merger_class_name");
            int iD13 = jd.a.d(cursorG, "input");
            iVar = iVarD;
            try {
                int iD14 = jd.a.d(cursorG, "output");
                int iD15 = jd.a.d(cursorG, "initial_delay");
                int iD16 = jd.a.d(cursorG, "interval_duration");
                int iD17 = jd.a.d(cursorG, "flex_duration");
                int iD18 = jd.a.d(cursorG, "run_attempt_count");
                int iD19 = jd.a.d(cursorG, "backoff_policy");
                int iD20 = jd.a.d(cursorG, "backoff_delay_duration");
                int iD21 = jd.a.d(cursorG, "period_start_time");
                int iD22 = jd.a.d(cursorG, "minimum_retention_duration");
                int iD23 = jd.a.d(cursorG, "schedule_requested_at");
                int iD24 = jd.a.d(cursorG, "run_in_foreground");
                int iD25 = jd.a.d(cursorG, "out_of_quota_policy");
                int i10 = iD14;
                ArrayList arrayList = new ArrayList(cursorG.getCount());
                while (cursorG.moveToNext()) {
                    String string = cursorG.getString(iD9);
                    int i11 = iD9;
                    String string2 = cursorG.getString(iD11);
                    int i12 = iD11;
                    k2.c cVar = new k2.c();
                    int i13 = iD;
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    int i14 = iD2;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    p pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = androidx.work.b.a(cursorG.getBlob(iD13));
                    int i15 = i10;
                    pVar.f34071f = androidx.work.b.a(cursorG.getBlob(i15));
                    int i16 = iD13;
                    i10 = i15;
                    int i17 = iD15;
                    pVar.f34072g = cursorG.getLong(i17);
                    iD15 = i17;
                    int i18 = iD3;
                    int i19 = iD16;
                    pVar.f34073h = cursorG.getLong(i19);
                    iD16 = i19;
                    int i20 = iD17;
                    pVar.f34074i = cursorG.getLong(i20);
                    int i21 = iD18;
                    pVar.f34075k = cursorG.getInt(i21);
                    int i22 = iD19;
                    iD18 = i21;
                    pVar.f34076l = b0.b(cursorG.getInt(i22));
                    iD17 = i20;
                    int i23 = iD20;
                    pVar.f34077m = cursorG.getLong(i23);
                    iD20 = i23;
                    int i24 = iD21;
                    pVar.f34078n = cursorG.getLong(i24);
                    iD21 = i24;
                    int i25 = iD22;
                    pVar.f34079o = cursorG.getLong(i25);
                    iD22 = i25;
                    int i26 = iD23;
                    pVar.f34080p = cursorG.getLong(i26);
                    int i27 = iD24;
                    pVar.f34081q = cursorG.getInt(i27) != 0;
                    int i28 = iD25;
                    iD24 = i27;
                    pVar.f34082r = b0.d(cursorG.getInt(i28));
                    pVar.j = cVar;
                    arrayList.add(pVar);
                    iD19 = i22;
                    iD3 = i18;
                    iD25 = i28;
                    iD23 = i26;
                    iD13 = i16;
                    iD9 = i11;
                    iD11 = i12;
                    iD = i13;
                    iD2 = i14;
                }
                cursorG.close();
                iVar.l();
                return arrayList;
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

    public final k2.p f(String str) {
        v1.i iVarD = v1.i.d(1, "SELECT state FROM workspec WHERE id=?");
        if (str == null) {
            iVarD.i(1);
        } else {
            iVarD.k(1, str);
        }
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            return cursorG.moveToFirst() ? b0.e(cursorG.getInt(0)) : null;
        } finally {
            cursorG.close();
            iVarD.l();
        }
    }

    public final ArrayList g() {
        v1.i iVarD = v1.i.d(1, "SELECT id FROM workspec WHERE state NOT IN (2, 3, 5) AND id IN (SELECT work_spec_id FROM workname WHERE name=?)");
        iVarD.i(1);
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            ArrayList arrayList = new ArrayList(cursorG.getCount());
            while (cursorG.moveToNext()) {
                arrayList.add(cursorG.getString(0));
            }
            cursorG.close();
            iVarD.l();
            return arrayList;
        } catch (Throwable th2) {
            cursorG.close();
            iVarD.l();
            throw th2;
        }
    }

    public final p h(String str) {
        v1.i iVar;
        p pVar;
        v1.i iVarD = v1.i.d(1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE id=?");
        if (str == null) {
            iVarD.i(1);
        } else {
            iVarD.k(1, str);
        }
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "required_network_type");
            int iD2 = jd.a.d(cursorG, "requires_charging");
            int iD3 = jd.a.d(cursorG, "requires_device_idle");
            int iD4 = jd.a.d(cursorG, "requires_battery_not_low");
            int iD5 = jd.a.d(cursorG, "requires_storage_not_low");
            int iD6 = jd.a.d(cursorG, "trigger_content_update_delay");
            int iD7 = jd.a.d(cursorG, "trigger_max_content_delay");
            int iD8 = jd.a.d(cursorG, "content_uri_triggers");
            int iD9 = jd.a.d(cursorG, "id");
            int iD10 = jd.a.d(cursorG, "state");
            int iD11 = jd.a.d(cursorG, "worker_class_name");
            int iD12 = jd.a.d(cursorG, "input_merger_class_name");
            int iD13 = jd.a.d(cursorG, "input");
            iVar = iVarD;
            try {
                int iD14 = jd.a.d(cursorG, "output");
                int iD15 = jd.a.d(cursorG, "initial_delay");
                int iD16 = jd.a.d(cursorG, "interval_duration");
                int iD17 = jd.a.d(cursorG, "flex_duration");
                int iD18 = jd.a.d(cursorG, "run_attempt_count");
                int iD19 = jd.a.d(cursorG, "backoff_policy");
                int iD20 = jd.a.d(cursorG, "backoff_delay_duration");
                int iD21 = jd.a.d(cursorG, "period_start_time");
                int iD22 = jd.a.d(cursorG, "minimum_retention_duration");
                int iD23 = jd.a.d(cursorG, "schedule_requested_at");
                int iD24 = jd.a.d(cursorG, "run_in_foreground");
                int iD25 = jd.a.d(cursorG, "out_of_quota_policy");
                if (cursorG.moveToFirst()) {
                    String string = cursorG.getString(iD9);
                    String string2 = cursorG.getString(iD11);
                    k2.c cVar = new k2.c();
                    cVar.f26150a = b0.c(cursorG.getInt(iD));
                    cVar.f26151b = cursorG.getInt(iD2) != 0;
                    cVar.f26152c = cursorG.getInt(iD3) != 0;
                    cVar.f26153d = cursorG.getInt(iD4) != 0;
                    cVar.f26154e = cursorG.getInt(iD5) != 0;
                    cVar.f26155f = cursorG.getLong(iD6);
                    cVar.f26156g = cursorG.getLong(iD7);
                    cVar.f26157h = b0.a(cursorG.getBlob(iD8));
                    pVar = new p(string, string2);
                    pVar.f34067b = b0.e(cursorG.getInt(iD10));
                    pVar.f34069d = cursorG.getString(iD12);
                    pVar.f34070e = androidx.work.b.a(cursorG.getBlob(iD13));
                    pVar.f34071f = androidx.work.b.a(cursorG.getBlob(iD14));
                    pVar.f34072g = cursorG.getLong(iD15);
                    pVar.f34073h = cursorG.getLong(iD16);
                    pVar.f34074i = cursorG.getLong(iD17);
                    pVar.f34075k = cursorG.getInt(iD18);
                    pVar.f34076l = b0.b(cursorG.getInt(iD19));
                    pVar.f34077m = cursorG.getLong(iD20);
                    pVar.f34078n = cursorG.getLong(iD21);
                    pVar.f34079o = cursorG.getLong(iD22);
                    pVar.f34080p = cursorG.getLong(iD23);
                    pVar.f34081q = cursorG.getInt(iD24) != 0;
                    pVar.f34082r = b0.d(cursorG.getInt(iD25));
                    pVar.j = cVar;
                } else {
                    pVar = null;
                }
                cursorG.close();
                iVar.l();
                return pVar;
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

    public final ArrayList i() {
        v1.i iVarD = v1.i.d(1, "SELECT id, state FROM workspec WHERE id IN (SELECT work_spec_id FROM workname WHERE name=?)");
        iVarD.i(1);
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            int iD = jd.a.d(cursorG, "id");
            int iD2 = jd.a.d(cursorG, "state");
            ArrayList arrayList = new ArrayList(cursorG.getCount());
            while (cursorG.moveToNext()) {
                p.a aVar = new p.a();
                aVar.f34083a = cursorG.getString(iD);
                aVar.f34084b = b0.e(cursorG.getInt(iD2));
                arrayList.add(aVar);
            }
            cursorG.close();
            iVarD.l();
            return arrayList;
        } catch (Throwable th2) {
            cursorG.close();
            iVarD.l();
            throw th2;
        }
    }

    public final int j(String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        v vVar = this.f34090f;
        a2.e eVarA = vVar.a();
        if (str == null) {
            eVarA.d(1);
        } else {
            eVarA.h(1, str);
        }
        workDatabase_Impl.c();
        try {
            int iExecuteUpdateDelete = eVarA.f277b.executeUpdateDelete();
            workDatabase_Impl.h();
            return iExecuteUpdateDelete;
        } finally {
            workDatabase_Impl.f();
            vVar.c(eVarA);
        }
    }

    public final int k(long j, String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        x xVar = this.f34092h;
        a2.e eVarA = xVar.a();
        eVarA.b(1, j);
        if (str == null) {
            eVarA.d(2);
        } else {
            eVarA.h(2, str);
        }
        workDatabase_Impl.c();
        try {
            int iExecuteUpdateDelete = eVarA.f277b.executeUpdateDelete();
            workDatabase_Impl.h();
            return iExecuteUpdateDelete;
        } finally {
            workDatabase_Impl.f();
            xVar.c(eVarA);
        }
    }

    public final int l(String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        w wVar = this.f34091g;
        a2.e eVarA = wVar.a();
        if (str == null) {
            eVarA.d(1);
        } else {
            eVarA.h(1, str);
        }
        workDatabase_Impl.c();
        try {
            int iExecuteUpdateDelete = eVarA.f277b.executeUpdateDelete();
            workDatabase_Impl.h();
            return iExecuteUpdateDelete;
        } finally {
            workDatabase_Impl.f();
            wVar.c(eVarA);
        }
    }

    public final void m(String str, androidx.work.b bVar) throws Throwable {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        t tVar = this.f34088d;
        a2.e eVarA = tVar.a();
        byte[] bArrD = androidx.work.b.d(bVar);
        if (bArrD == null) {
            eVarA.d(1);
        } else {
            eVarA.a(1, bArrD);
        }
        if (str == null) {
            eVarA.d(2);
        } else {
            eVarA.h(2, str);
        }
        workDatabase_Impl.c();
        try {
            eVarA.i();
            workDatabase_Impl.h();
        } finally {
            workDatabase_Impl.f();
            tVar.c(eVarA);
        }
    }

    public final void n(long j, String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        u uVar = this.f34089e;
        a2.e eVarA = uVar.a();
        eVarA.b(1, j);
        if (str == null) {
            eVarA.d(2);
        } else {
            eVarA.h(2, str);
        }
        workDatabase_Impl.c();
        try {
            eVarA.i();
            workDatabase_Impl.h();
        } finally {
            workDatabase_Impl.f();
            uVar.c(eVarA);
        }
    }

    public final int o(k2.p pVar, String... strArr) {
        WorkDatabase_Impl workDatabase_Impl = this.f34085a;
        workDatabase_Impl.b();
        StringBuilder sb2 = new StringBuilder("UPDATE workspec SET state=? WHERE id IN (");
        int length = strArr.length;
        for (int i10 = 0; i10 < length; i10++) {
            sb2.append(aw.f3do);
            if (i10 < length - 1) {
                sb2.append(",");
            }
        }
        sb2.append(")");
        String string = sb2.toString();
        workDatabase_Impl.a();
        workDatabase_Impl.b();
        SQLiteStatement sQLiteStatementCompileStatement = ((a2.a) workDatabase_Impl.f34924c.I()).f262a.compileStatement(string);
        sQLiteStatementCompileStatement.bindLong(1, b0.f(pVar));
        int i11 = 2;
        for (String str : strArr) {
            if (str == null) {
                sQLiteStatementCompileStatement.bindNull(i11);
            } else {
                sQLiteStatementCompileStatement.bindString(i11, str);
            }
            i11++;
        }
        workDatabase_Impl.c();
        try {
            int iExecuteUpdateDelete = sQLiteStatementCompileStatement.executeUpdateDelete();
            workDatabase_Impl.h();
            return iExecuteUpdateDelete;
        } finally {
            workDatabase_Impl.f();
        }
    }
}
