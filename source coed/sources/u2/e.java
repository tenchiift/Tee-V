package u2;

import androidx.work.impl.WorkDatabase;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WorkDatabase f34568a;

    public e(WorkDatabase workDatabase) {
        this.f34568a = workDatabase;
    }

    public final int a(String str) {
        WorkDatabase workDatabase = this.f34568a;
        workDatabase.c();
        try {
            Long lA = workDatabase.j().a(str);
            int i10 = 0;
            int iIntValue = lA != null ? lA.intValue() : 0;
            if (iIntValue != Integer.MAX_VALUE) {
                i10 = iIntValue + 1;
            }
            workDatabase.j().b(new t2.c(str, i10));
            workDatabase.h();
            return iIntValue;
        } finally {
            workDatabase.f();
        }
    }

    public final int b(int i10) {
        int iA;
        synchronized (e.class) {
            iA = a("next_job_scheduler_id");
            if (iA < 0 || iA > i10) {
                this.f34568a.j().b(new t2.c("next_job_scheduler_id", 1));
                iA = 0;
            }
        }
        return iA;
    }
}
