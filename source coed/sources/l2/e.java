package l2;

import android.os.Build;
import androidx.work.impl.WorkDatabase;
import java.util.ArrayList;
import java.util.List;
import t2.p;
import t2.q;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f27083a = 0;

    static {
        k2.k.e("Schedulers");
    }

    public static void a(androidx.work.a aVar, WorkDatabase workDatabase, List<d> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        q qVarN = workDatabase.n();
        workDatabase.c();
        try {
            int i10 = aVar.f4271h;
            if (Build.VERSION.SDK_INT == 23) {
                i10 /= 2;
            }
            z zVar = (z) qVarN;
            ArrayList arrayListC = zVar.c(i10);
            ArrayList arrayListB = zVar.b();
            if (arrayListC.size() > 0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                int size = arrayListC.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayListC.get(i11);
                    i11++;
                    zVar.k(jCurrentTimeMillis, ((p) obj).f34066a);
                }
            }
            workDatabase.h();
            workDatabase.f();
            if (arrayListC.size() > 0) {
                p[] pVarArr = (p[]) arrayListC.toArray(new p[arrayListC.size()]);
                for (d dVar : list) {
                    if (dVar.c()) {
                        dVar.f(pVarArr);
                    }
                }
            }
            if (arrayListB.size() > 0) {
                p[] pVarArr2 = (p[]) arrayListB.toArray(new p[arrayListB.size()]);
                for (d dVar2 : list) {
                    if (!dVar2.c()) {
                        dVar2.f(pVarArr2);
                    }
                }
            }
        } catch (Throwable th2) {
            workDatabase.f();
            throw th2;
        }
    }
}
