package u2;

import androidx.work.impl.WorkDatabase;
import java.util.Iterator;
import java.util.LinkedList;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public abstract class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l2.b f34564a = new l2.b();

    public static void a(l2.j jVar, String str) {
        WorkDatabase workDatabase = jVar.f27098c;
        t2.q qVarN = workDatabase.n();
        o7.k kVarI = workDatabase.i();
        LinkedList linkedList = new LinkedList();
        linkedList.add(str);
        while (!linkedList.isEmpty()) {
            String str2 = (String) linkedList.remove();
            z zVar = (z) qVarN;
            k2.p pVarF = zVar.f(str2);
            if (pVarF != k2.p.f26190c && pVarF != k2.p.f26191d) {
                zVar.o(k2.p.f26193f, str2);
            }
            linkedList.addAll(kVarI.b(str2));
        }
        l2.c cVar = jVar.f27101f;
        synchronized (cVar.f27079k) {
            try {
                k2.k kVarC = k2.k.c();
                String str3 = l2.c.f27069l;
                kVarC.a(new Throwable[0]);
                cVar.f27078i.add(str);
                l2.m mVar = (l2.m) cVar.f27075f.remove(str);
                boolean z10 = mVar != null;
                if (mVar == null) {
                    mVar = (l2.m) cVar.f27076g.remove(str);
                }
                l2.c.b(str, mVar);
                if (z10) {
                    cVar.i();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        Iterator<l2.d> it = jVar.f27100e.iterator();
        while (it.hasNext()) {
            it.next().a(str);
        }
    }

    public abstract void b();

    @Override // java.lang.Runnable
    public final void run() {
        l2.b bVar = this.f34564a;
        try {
            b();
            bVar.a(k2.n.f26182a);
        } catch (Throwable th2) {
            bVar.a(new k2.n.a.C0259a(th2));
        }
    }
}
