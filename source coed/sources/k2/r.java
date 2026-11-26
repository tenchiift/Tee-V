package k2;

import android.os.Build;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public abstract class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public UUID f26195a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public t2.p f26196b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Set<String> f26197c;

    public static abstract class a<B extends a<?, ?>, W extends r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public UUID f26198a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public t2.p f26199b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public HashSet f26200c;

        public final m a() {
            m.a aVar = (m.a) this;
            UUID uuid = aVar.f26198a;
            t2.p pVar = aVar.f26199b;
            HashSet hashSet = aVar.f26200c;
            m mVar = new m();
            mVar.f26195a = uuid;
            mVar.f26196b = pVar;
            mVar.f26197c = hashSet;
            c cVar = this.f26199b.j;
            int i10 = Build.VERSION.SDK_INT;
            boolean z10 = (i10 >= 24 && cVar.f26157h.f26158a.size() > 0) || cVar.f26153d || cVar.f26151b || (i10 >= 23 && cVar.f26152c);
            t2.p pVar2 = this.f26199b;
            if (pVar2.f34081q) {
                if (z10) {
                    throw new IllegalArgumentException("Expedited jobs only support network and storage constraints");
                }
                if (pVar2.f34072g > 0) {
                    throw new IllegalArgumentException("Expedited jobs cannot be delayed");
                }
            }
            this.f26198a = UUID.randomUUID();
            t2.p pVar3 = this.f26199b;
            t2.p pVar4 = new t2.p();
            pVar4.f34067b = p.f26188a;
            androidx.work.b bVar = androidx.work.b.f4273c;
            pVar4.f34070e = bVar;
            pVar4.f34071f = bVar;
            pVar4.j = c.f26149i;
            pVar4.f34076l = k2.a.f26144a;
            pVar4.f34077m = 30000L;
            pVar4.f34080p = -1L;
            pVar4.f34082r = o.f26185a;
            pVar4.f34066a = pVar3.f34066a;
            pVar4.f34068c = pVar3.f34068c;
            pVar4.f34067b = pVar3.f34067b;
            pVar4.f34069d = pVar3.f34069d;
            pVar4.f34070e = new androidx.work.b(pVar3.f34070e);
            pVar4.f34071f = new androidx.work.b(pVar3.f34071f);
            pVar4.f34072g = pVar3.f34072g;
            pVar4.f34073h = pVar3.f34073h;
            pVar4.f34074i = pVar3.f34074i;
            c cVar2 = pVar3.j;
            c cVar3 = new c();
            cVar3.f26150a = l.f26175a;
            cVar3.f26155f = -1L;
            cVar3.f26156g = -1L;
            cVar3.f26157h = new d();
            cVar3.f26151b = cVar2.f26151b;
            cVar3.f26152c = cVar2.f26152c;
            cVar3.f26150a = cVar2.f26150a;
            cVar3.f26153d = cVar2.f26153d;
            cVar3.f26154e = cVar2.f26154e;
            cVar3.f26157h = cVar2.f26157h;
            pVar4.j = cVar3;
            pVar4.f34075k = pVar3.f34075k;
            pVar4.f34076l = pVar3.f34076l;
            pVar4.f34077m = pVar3.f34077m;
            pVar4.f34078n = pVar3.f34078n;
            pVar4.f34079o = pVar3.f34079o;
            pVar4.f34080p = pVar3.f34080p;
            pVar4.f34081q = pVar3.f34081q;
            pVar4.f34082r = pVar3.f34082r;
            this.f26199b = pVar4;
            pVar4.f34066a = this.f26198a.toString();
            return mVar;
        }
    }

    public r() {
        throw null;
    }
}
