package androidx.work.impl;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.sqlite.SQLiteDatabase;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final C0044a f4286a = new C0044a(1, 2);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f4287b = new b(3, 4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f4288c = new c(4, 5);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f4289d = new d(6, 7);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final e f4290e = new e(7, 8);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final f f4291f = new f(8, 9);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final g f4292g = new g(11, 12);

    /* JADX INFO: renamed from: androidx.work.impl.a$a, reason: collision with other inner class name */
    public class C0044a extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            a2.a aVar2 = (a2.a) aVar;
            aVar2.d("CREATE TABLE IF NOT EXISTS `SystemIdInfo` (`work_spec_id` TEXT NOT NULL, `system_id` INTEGER NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
            aVar2.d("INSERT INTO SystemIdInfo(work_spec_id, system_id) SELECT work_spec_id, alarm_id AS system_id FROM alarmInfo");
            aVar2.d("DROP TABLE IF EXISTS alarmInfo");
            aVar2.d("INSERT OR IGNORE INTO worktag(tag, work_spec_id) SELECT worker_class_name AS tag, id AS work_spec_id FROM workspec");
        }
    }

    public class b extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            if (Build.VERSION.SDK_INT >= 23) {
                ((a2.a) aVar).d("UPDATE workspec SET schedule_requested_at=0 WHERE state NOT IN (2, 3, 5) AND schedule_requested_at=-1 AND interval_duration<>0");
            }
        }
    }

    public class c extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            a2.a aVar2 = (a2.a) aVar;
            aVar2.d("ALTER TABLE workspec ADD COLUMN `trigger_content_update_delay` INTEGER NOT NULL DEFAULT -1");
            aVar2.d("ALTER TABLE workspec ADD COLUMN `trigger_max_content_delay` INTEGER NOT NULL DEFAULT -1");
        }
    }

    public class d extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            ((a2.a) aVar).d("CREATE TABLE IF NOT EXISTS `WorkProgress` (`work_spec_id` TEXT NOT NULL, `progress` BLOB NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )");
        }
    }

    public class e extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            ((a2.a) aVar).d("CREATE INDEX IF NOT EXISTS `index_WorkSpec_period_start_time` ON `workspec` (`period_start_time`)");
        }
    }

    public class f extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            ((a2.a) aVar).d("ALTER TABLE workspec ADD COLUMN `run_in_foreground` INTEGER NOT NULL DEFAULT 0");
        }
    }

    public class g extends w1.a {
        @Override // w1.a
        public final void a(z1.a aVar) {
            ((a2.a) aVar).d("ALTER TABLE workspec ADD COLUMN `out_of_quota_policy` INTEGER NOT NULL DEFAULT 0");
        }
    }

    public static class h extends w1.a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Context f4293c;

        public h(Context context, int i10, int i11) {
            super(i10, i11);
            this.f4293c = context;
        }

        @Override // w1.a
        public final void a(z1.a aVar) {
            if (this.f36079b >= 10) {
                ((a2.a) aVar).f262a.execSQL("INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)", new Object[]{"reschedule_needed", 1});
            } else {
                this.f4293c.getSharedPreferences("androidx.work.util.preferences", 0).edit().putBoolean("reschedule_needed", true).apply();
            }
        }
    }

    public static class i extends w1.a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Context f4294c;

        public i(Context context) {
            super(9, 10);
            this.f4294c = context;
        }

        @Override // w1.a
        public final void a(z1.a aVar) {
            a2.a aVar2 = (a2.a) aVar;
            aVar2.d("CREATE TABLE IF NOT EXISTS `Preference` (`key` TEXT NOT NULL, `long_value` INTEGER, PRIMARY KEY(`key`))");
            SQLiteDatabase sQLiteDatabase = aVar2.f262a;
            Context context = this.f4294c;
            SharedPreferences sharedPreferences = context.getSharedPreferences("androidx.work.util.preferences", 0);
            if (sharedPreferences.contains("reschedule_needed") || sharedPreferences.contains("last_cancel_all_time_ms")) {
                long j = sharedPreferences.getLong("last_cancel_all_time_ms", 0L);
                long j10 = sharedPreferences.getBoolean("reschedule_needed", false) ? 1L : 0L;
                aVar2.a();
                try {
                    sQLiteDatabase.execSQL("INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)", new Object[]{"last_cancel_all_time_ms", Long.valueOf(j)});
                    sQLiteDatabase.execSQL("INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)", new Object[]{"reschedule_needed", Long.valueOf(j10)});
                    sharedPreferences.edit().clear().apply();
                    aVar2.k();
                    aVar2.b();
                } catch (Throwable th2) {
                    aVar2.b();
                    throw th2;
                }
            }
            SharedPreferences sharedPreferences2 = context.getSharedPreferences("androidx.work.util.id", 0);
            if (sharedPreferences2.contains("next_job_scheduler_id") || sharedPreferences2.contains("next_job_scheduler_id")) {
                int i10 = sharedPreferences2.getInt("next_job_scheduler_id", 0);
                int i11 = sharedPreferences2.getInt("next_alarm_manager_id", 0);
                aVar2.a();
                try {
                    sQLiteDatabase.execSQL("INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)", new Object[]{"next_job_scheduler_id", Integer.valueOf(i10)});
                    sQLiteDatabase.execSQL("INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)", new Object[]{"next_alarm_manager_id", Integer.valueOf(i11)});
                    sharedPreferences2.edit().clear().apply();
                    aVar2.k();
                } finally {
                    aVar2.b();
                }
            }
        }
    }
}
