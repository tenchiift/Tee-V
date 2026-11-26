package t2;

import android.database.Cursor;
import androidx.work.impl.WorkDatabase_Impl;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WorkDatabase_Impl f34056a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f34057b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f34058c;

    public h(WorkDatabase_Impl workDatabase_Impl) {
        this.f34056a = workDatabase_Impl;
        this.f34057b = new f(workDatabase_Impl);
        this.f34058c = new g(workDatabase_Impl);
    }

    public final e a(String str) {
        v1.i iVarD = v1.i.d(1, "SELECT `SystemIdInfo`.`work_spec_id` AS `work_spec_id`, `SystemIdInfo`.`system_id` AS `system_id` FROM SystemIdInfo WHERE work_spec_id=?");
        if (str == null) {
            iVarD.i(1);
        } else {
            iVarD.k(1, str);
        }
        WorkDatabase_Impl workDatabase_Impl = this.f34056a;
        workDatabase_Impl.b();
        Cursor cursorG = workDatabase_Impl.g(iVarD);
        try {
            return cursorG.moveToFirst() ? new e(cursorG.getString(jd.a.d(cursorG, "work_spec_id")), cursorG.getInt(jd.a.d(cursorG, "system_id"))) : null;
        } finally {
            cursorG.close();
            iVarD.l();
        }
    }

    public final void b(e eVar) {
        WorkDatabase_Impl workDatabase_Impl = this.f34056a;
        workDatabase_Impl.b();
        workDatabase_Impl.c();
        try {
            this.f34057b.e(eVar);
            workDatabase_Impl.h();
        } finally {
            workDatabase_Impl.f();
        }
    }

    public final void c(String str) {
        WorkDatabase_Impl workDatabase_Impl = this.f34056a;
        workDatabase_Impl.b();
        g gVar = this.f34058c;
        a2.e eVarA = gVar.a();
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
            gVar.c(eVarA);
        }
    }
}
