package androidx.work.impl;

import android.content.Context;
import c4.a0;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import k7.u0;
import o7.k;
import t2.d;
import t2.h;
import t2.o;
import t2.q;
import t2.z;
import v1.f;
import z1.b;

/* JADX INFO: loaded from: classes.dex */
public final class WorkDatabase_Impl extends WorkDatabase {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final /* synthetic */ int f4277s = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public volatile z f4278l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile k f4279m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public volatile k f4280n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile h f4281o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public volatile u0 f4282p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public volatile o f4283q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public volatile a0 f4284r;

    public class a extends v1.h.a {
        public a() {
        }

        public final void a(z1.a aVar) {
            a2.a aVar2 = (a2.a) aVar;
            aVar2.d("CREATE TABLE IF NOT EXISTS `Dependency` (`work_spec_id` TEXT NOT NULL, `prerequisite_id` TEXT NOT NULL, PRIMARY KEY(`work_spec_id`, `prerequisite_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE , FOREIGN KEY(`prerequisite_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_Dependency_work_spec_id` ON `Dependency` (`work_spec_id`)");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_Dependency_prerequisite_id` ON `Dependency` (`prerequisite_id`)");
            aVar2.d("CREATE TABLE IF NOT EXISTS `WorkSpec` (`id` TEXT NOT NULL, `state` INTEGER NOT NULL, `worker_class_name` TEXT NOT NULL, `input_merger_class_name` TEXT, `input` BLOB NOT NULL, `output` BLOB NOT NULL, `initial_delay` INTEGER NOT NULL, `interval_duration` INTEGER NOT NULL, `flex_duration` INTEGER NOT NULL, `run_attempt_count` INTEGER NOT NULL, `backoff_policy` INTEGER NOT NULL, `backoff_delay_duration` INTEGER NOT NULL, `period_start_time` INTEGER NOT NULL, `minimum_retention_duration` INTEGER NOT NULL, `schedule_requested_at` INTEGER NOT NULL, `run_in_foreground` INTEGER NOT NULL, `out_of_quota_policy` INTEGER NOT NULL, `required_network_type` INTEGER, `requires_charging` INTEGER NOT NULL, `requires_device_idle` INTEGER NOT NULL, `requires_battery_not_low` INTEGER NOT NULL, `requires_storage_not_low` INTEGER NOT NULL, `trigger_content_update_delay` INTEGER NOT NULL, `trigger_max_content_delay` INTEGER NOT NULL, `content_uri_triggers` BLOB, PRIMARY KEY(`id`))");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_WorkSpec_schedule_requested_at` ON `WorkSpec` (`schedule_requested_at`)");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_WorkSpec_period_start_time` ON `WorkSpec` (`period_start_time`)");
            aVar2.d("CREATE TABLE IF NOT EXISTS `WorkTag` (`tag` TEXT NOT NULL, `work_spec_id` TEXT NOT NULL, PRIMARY KEY(`tag`, `work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_WorkTag_work_spec_id` ON `WorkTag` (`work_spec_id`)");
            aVar2.d("CREATE TABLE IF NOT EXISTS `SystemIdInfo` (`work_spec_id` TEXT NOT NULL, `system_id` INTEGER NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("CREATE TABLE IF NOT EXISTS `WorkName` (`name` TEXT NOT NULL, `work_spec_id` TEXT NOT NULL, PRIMARY KEY(`name`, `work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("CREATE INDEX IF NOT EXISTS `index_WorkName_work_spec_id` ON `WorkName` (`work_spec_id`)");
            aVar2.d("CREATE TABLE IF NOT EXISTS `WorkProgress` (`work_spec_id` TEXT NOT NULL, `progress` BLOB NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("CREATE TABLE IF NOT EXISTS `Preference` (`key` TEXT NOT NULL, `long_value` INTEGER, PRIMARY KEY(`key`))");
            aVar2.d("CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)");
            aVar2.d("INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, 'c103703e120ae8cc73c9248622f3cd1e')");
        }

        public final v1.h.b b(z1.a aVar) {
            HashMap map = new HashMap(2);
            map.put("work_spec_id", new x1.a.C0388a(1, 1, "work_spec_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map.put("prerequisite_id", new x1.a.C0388a(2, 1, "prerequisite_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            HashSet hashSet = new HashSet(2);
            hashSet.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("work_spec_id"), Arrays.asList("id")));
            hashSet.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("prerequisite_id"), Arrays.asList("id")));
            HashSet hashSet2 = new HashSet(2);
            hashSet2.add(new x1.a.d("index_Dependency_work_spec_id", Arrays.asList("work_spec_id"), false));
            hashSet2.add(new x1.a.d("index_Dependency_prerequisite_id", Arrays.asList("prerequisite_id"), false));
            x1.a aVar2 = new x1.a("Dependency", map, hashSet, hashSet2);
            x1.a aVarA = x1.a.a(aVar, "Dependency");
            if (!aVar2.equals(aVarA)) {
                return new v1.h.b(false, "Dependency(androidx.work.impl.model.Dependency).\n Expected:\n" + aVar2 + "\n Found:\n" + aVarA);
            }
            HashMap map2 = new HashMap(25);
            map2.put("id", new x1.a.C0388a(1, 1, "id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map2.put("state", new x1.a.C0388a(0, 1, "state", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("worker_class_name", new x1.a.C0388a(0, 1, "worker_class_name", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map2.put("input_merger_class_name", new x1.a.C0388a(0, 1, "input_merger_class_name", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, false));
            map2.put("input", new x1.a.C0388a(0, 1, "input", "BLOB", null, true));
            map2.put("output", new x1.a.C0388a(0, 1, "output", "BLOB", null, true));
            map2.put("initial_delay", new x1.a.C0388a(0, 1, "initial_delay", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("interval_duration", new x1.a.C0388a(0, 1, "interval_duration", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("flex_duration", new x1.a.C0388a(0, 1, "flex_duration", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("run_attempt_count", new x1.a.C0388a(0, 1, "run_attempt_count", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("backoff_policy", new x1.a.C0388a(0, 1, "backoff_policy", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("backoff_delay_duration", new x1.a.C0388a(0, 1, "backoff_delay_duration", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("period_start_time", new x1.a.C0388a(0, 1, "period_start_time", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("minimum_retention_duration", new x1.a.C0388a(0, 1, "minimum_retention_duration", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("schedule_requested_at", new x1.a.C0388a(0, 1, "schedule_requested_at", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("run_in_foreground", new x1.a.C0388a(0, 1, "run_in_foreground", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("out_of_quota_policy", new x1.a.C0388a(0, 1, "out_of_quota_policy", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("required_network_type", new x1.a.C0388a(0, 1, "required_network_type", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, false));
            map2.put("requires_charging", new x1.a.C0388a(0, 1, "requires_charging", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("requires_device_idle", new x1.a.C0388a(0, 1, "requires_device_idle", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("requires_battery_not_low", new x1.a.C0388a(0, 1, "requires_battery_not_low", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("requires_storage_not_low", new x1.a.C0388a(0, 1, "requires_storage_not_low", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("trigger_content_update_delay", new x1.a.C0388a(0, 1, "trigger_content_update_delay", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("trigger_max_content_delay", new x1.a.C0388a(0, 1, "trigger_max_content_delay", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            map2.put("content_uri_triggers", new x1.a.C0388a(0, 1, "content_uri_triggers", "BLOB", null, false));
            HashSet hashSet3 = new HashSet(0);
            HashSet hashSet4 = new HashSet(2);
            hashSet4.add(new x1.a.d("index_WorkSpec_schedule_requested_at", Arrays.asList("schedule_requested_at"), false));
            hashSet4.add(new x1.a.d("index_WorkSpec_period_start_time", Arrays.asList("period_start_time"), false));
            x1.a aVar3 = new x1.a("WorkSpec", map2, hashSet3, hashSet4);
            x1.a aVarA2 = x1.a.a(aVar, "WorkSpec");
            if (!aVar3.equals(aVarA2)) {
                return new v1.h.b(false, "WorkSpec(androidx.work.impl.model.WorkSpec).\n Expected:\n" + aVar3 + "\n Found:\n" + aVarA2);
            }
            HashMap map3 = new HashMap(2);
            map3.put(TemplateStyleRecord.TAG, new x1.a.C0388a(1, 1, TemplateStyleRecord.TAG, com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map3.put("work_spec_id", new x1.a.C0388a(2, 1, "work_spec_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            HashSet hashSet5 = new HashSet(1);
            hashSet5.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("work_spec_id"), Arrays.asList("id")));
            HashSet hashSet6 = new HashSet(1);
            hashSet6.add(new x1.a.d("index_WorkTag_work_spec_id", Arrays.asList("work_spec_id"), false));
            x1.a aVar4 = new x1.a("WorkTag", map3, hashSet5, hashSet6);
            x1.a aVarA3 = x1.a.a(aVar, "WorkTag");
            if (!aVar4.equals(aVarA3)) {
                return new v1.h.b(false, "WorkTag(androidx.work.impl.model.WorkTag).\n Expected:\n" + aVar4 + "\n Found:\n" + aVarA3);
            }
            HashMap map4 = new HashMap(2);
            map4.put("work_spec_id", new x1.a.C0388a(1, 1, "work_spec_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map4.put("system_id", new x1.a.C0388a(0, 1, "system_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, true));
            HashSet hashSet7 = new HashSet(1);
            hashSet7.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("work_spec_id"), Arrays.asList("id")));
            x1.a aVar5 = new x1.a("SystemIdInfo", map4, hashSet7, new HashSet(0));
            x1.a aVarA4 = x1.a.a(aVar, "SystemIdInfo");
            if (!aVar5.equals(aVarA4)) {
                return new v1.h.b(false, "SystemIdInfo(androidx.work.impl.model.SystemIdInfo).\n Expected:\n" + aVar5 + "\n Found:\n" + aVarA4);
            }
            HashMap map5 = new HashMap(2);
            map5.put("name", new x1.a.C0388a(1, 1, "name", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map5.put("work_spec_id", new x1.a.C0388a(2, 1, "work_spec_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            HashSet hashSet8 = new HashSet(1);
            hashSet8.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("work_spec_id"), Arrays.asList("id")));
            HashSet hashSet9 = new HashSet(1);
            hashSet9.add(new x1.a.d("index_WorkName_work_spec_id", Arrays.asList("work_spec_id"), false));
            x1.a aVar6 = new x1.a("WorkName", map5, hashSet8, hashSet9);
            x1.a aVarA5 = x1.a.a(aVar, "WorkName");
            if (!aVar6.equals(aVarA5)) {
                return new v1.h.b(false, "WorkName(androidx.work.impl.model.WorkName).\n Expected:\n" + aVar6 + "\n Found:\n" + aVarA5);
            }
            HashMap map6 = new HashMap(2);
            map6.put("work_spec_id", new x1.a.C0388a(1, 1, "work_spec_id", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map6.put(fv.f15046p, new x1.a.C0388a(0, 1, fv.f15046p, "BLOB", null, true));
            HashSet hashSet10 = new HashSet(1);
            hashSet10.add(new x1.a.b("WorkSpec", "CASCADE", "CASCADE", Arrays.asList("work_spec_id"), Arrays.asList("id")));
            x1.a aVar7 = new x1.a("WorkProgress", map6, hashSet10, new HashSet(0));
            x1.a aVarA6 = x1.a.a(aVar, "WorkProgress");
            if (!aVar7.equals(aVarA6)) {
                return new v1.h.b(false, "WorkProgress(androidx.work.impl.model.WorkProgress).\n Expected:\n" + aVar7 + "\n Found:\n" + aVarA6);
            }
            HashMap map7 = new HashMap(2);
            map7.put("key", new x1.a.C0388a(1, 1, "key", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a, null, true));
            map7.put("long_value", new x1.a.C0388a(0, 1, "long_value", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, null, false));
            x1.a aVar8 = new x1.a("Preference", map7, new HashSet(0), new HashSet(0));
            x1.a aVarA7 = x1.a.a(aVar, "Preference");
            if (aVar8.equals(aVarA7)) {
                return new v1.h.b(true, null);
            }
            return new v1.h.b(false, "Preference(androidx.work.impl.model.Preference).\n Expected:\n" + aVar8 + "\n Found:\n" + aVarA7);
        }
    }

    @Override // v1.g
    public final f d() {
        return new f(this, new HashMap(0), new HashMap(0), "Dependency", "WorkSpec", "WorkTag", "SystemIdInfo", "WorkName", "WorkProgress", "Preference");
    }

    @Override // v1.g
    public final b e(v1.a aVar) {
        v1.h hVar = new v1.h(aVar, new a());
        Context context = aVar.f34898b;
        String str = aVar.f34899c;
        if (context == null) {
            throw new IllegalArgumentException("Must set a non-null context to create the configuration.");
        }
        return aVar.f34897a.a(new b.C0402b(context, str, hVar, false));
    }

    @Override // androidx.work.impl.WorkDatabase
    public final k i() {
        k kVar;
        if (this.f4279m != null) {
            return this.f4279m;
        }
        synchronized (this) {
            try {
                if (this.f4279m == null) {
                    this.f4279m = new k(this, 1);
                }
                kVar = this.f4279m;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kVar;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final a0 j() {
        a0 a0Var;
        if (this.f4284r != null) {
            return this.f4284r;
        }
        synchronized (this) {
            try {
                if (this.f4284r == null) {
                    a0 a0Var2 = new a0();
                    a0Var2.f4745a = this;
                    a0Var2.f4746b = new d(this);
                    this.f4284r = a0Var2;
                }
                a0Var = this.f4284r;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return a0Var;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final h k() {
        h hVar;
        if (this.f4281o != null) {
            return this.f4281o;
        }
        synchronized (this) {
            try {
                if (this.f4281o == null) {
                    this.f4281o = new h(this);
                }
                hVar = this.f4281o;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return hVar;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final u0 l() {
        u0 u0Var;
        if (this.f4282p != null) {
            return this.f4282p;
        }
        synchronized (this) {
            try {
                if (this.f4282p == null) {
                    this.f4282p = new u0(this);
                }
                u0Var = this.f4282p;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return u0Var;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final o m() {
        o oVar;
        if (this.f4283q != null) {
            return this.f4283q;
        }
        synchronized (this) {
            try {
                if (this.f4283q == null) {
                    this.f4283q = new o(this);
                }
                oVar = this.f4283q;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return oVar;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final q n() {
        z zVar;
        if (this.f4278l != null) {
            return this.f4278l;
        }
        synchronized (this) {
            try {
                if (this.f4278l == null) {
                    this.f4278l = new z(this);
                }
                zVar = this.f4278l;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return zVar;
    }

    @Override // androidx.work.impl.WorkDatabase
    public final k o() {
        k kVar;
        if (this.f4280n != null) {
            return this.f4280n;
        }
        synchronized (this) {
            try {
                if (this.f4280n == null) {
                    this.f4280n = new k(this, 2);
                }
                kVar = this.f4280n;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kVar;
    }
}
