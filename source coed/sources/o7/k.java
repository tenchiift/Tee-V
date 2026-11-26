package o7;

import android.database.Cursor;
import android.util.Log;
import androidx.work.impl.WorkDatabase_Impl;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class k implements o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f29693a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f29694b;

    public k(WorkDatabase_Impl workDatabase_Impl, int i10) {
        switch (i10) {
            case 2:
                this.f29693a = workDatabase_Impl;
                this.f29694b = new t2.b(workDatabase_Impl, 1);
                break;
            default:
                this.f29693a = workDatabase_Impl;
                this.f29694b = new t2.b(workDatabase_Impl, 0);
                break;
        }
    }

    public k(n nVar, o oVar) {
        this.f29694b = nVar;
        this.f29693a = oVar;
    }

    @Override // o7.o
    public void a(long j) {
        o oVar = (o) this.f29693a;
        if (oVar != null) {
            oVar.a(j);
        }
    }

    public ArrayList b(String str) {
        WorkDatabase_Impl workDatabase_Impl = (WorkDatabase_Impl) this.f29693a;
        v1.i iVarD = v1.i.d(1, "SELECT work_spec_id FROM dependency WHERE prerequisite_id=?");
        if (str == null) {
            iVarD.i(1);
        } else {
            iVarD.k(1, str);
        }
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

    public ArrayList c(String str) {
        WorkDatabase_Impl workDatabase_Impl = (WorkDatabase_Impl) this.f29693a;
        v1.i iVarD = v1.i.d(1, "SELECT DISTINCT tag FROM worktag WHERE work_spec_id=?");
        if (str == null) {
            iVarD.i(1);
        } else {
            iVarD.k(1, str);
        }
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

    @Override // o7.o
    public void e(Object obj, long j, int i10) {
        n nVar = (n) this.f29694b;
        o oVar = (o) this.f29693a;
        if (oVar != null) {
            if (i10 == 2001) {
                b bVar = nVar.f29723a;
                Log.w(bVar.f29671a, bVar.d("Possibility of local queue out of sync with receiver queue. Refetching sequence number. Current Local Sequence Number = %d", Integer.valueOf(nVar.f29699i)));
                Iterator it = nVar.f29698h.f26350a.f26339h.iterator();
                while (it.hasNext()) {
                    ((k7.d.a) it.next()).s();
                }
                i10 = 2001;
            }
            oVar.e(obj, j, i10);
        }
    }
}
