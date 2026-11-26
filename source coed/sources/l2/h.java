package l2;

import androidx.work.impl.WorkDatabase;

/* JADX INFO: loaded from: classes.dex */
public final class h extends v1.g.b {
    @Override // v1.g.b
    public final void a(a2.a aVar) {
        aVar.a();
        try {
            int i10 = WorkDatabase.f4276k;
            aVar.d("DELETE FROM workspec WHERE state IN (2, 3, 5) AND (period_start_time + minimum_retention_duration) < " + (System.currentTimeMillis() - WorkDatabase.j) + " AND (SELECT COUNT(*)=0 FROM dependency WHERE     prerequisite_id=id AND     work_spec_id NOT IN         (SELECT id FROM workspec WHERE state IN (2, 3, 5)))");
            aVar.k();
        } finally {
            aVar.b();
        }
    }
}
