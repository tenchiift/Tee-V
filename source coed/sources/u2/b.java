package u2;

import androidx.work.impl.WorkDatabase;
import java.util.ArrayList;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l2.j f34563b;

    public b(l2.j jVar) {
        this.f34563b = jVar;
    }

    @Override // u2.c
    public final void b() {
        l2.j jVar = this.f34563b;
        WorkDatabase workDatabase = jVar.f27098c;
        workDatabase.c();
        try {
            ArrayList arrayListG = ((z) workDatabase.n()).g();
            int size = arrayListG.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListG.get(i10);
                i10++;
                c.a(jVar, (String) obj);
            }
            workDatabase.h();
        } finally {
            workDatabase.f();
        }
    }
}
