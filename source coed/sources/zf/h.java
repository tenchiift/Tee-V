package zf;

import ag.g0;
import cc.n;
import cc.r;
import dc.s;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicBoolean;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final n f37654a = new n(new ag.d(24));

    public static final class a extends e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile e f37655a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final CopyOnWriteArrayList<e> f37656b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Set<e> f37657c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final e f37658d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final AtomicBoolean f37659e;

        public a(List<? extends e> list) {
            ah.a.f(0L, xa.f.f36804a);
            CopyOnWriteArrayList<e> copyOnWriteArrayList = new CopyOnWriteArrayList<>();
            this.f37656b = copyOnWriteArrayList;
            this.f37657c = Collections.newSetFromMap(new IdentityHashMap());
            this.f37659e = new AtomicBoolean(false);
            copyOnWriteArrayList.addAll(list);
            this.f37658d = (e) s.b0(list);
        }

        @Override // zf.e
        public final void a(zf.a aVar, p<? super Integer, ? super String, r> pVar, l<? super String, r> lVar) {
            String[] strArr = xa.f.f36804a;
            ah.a.f(60129542144L, strArr);
            ah.a.f(94489280512L, strArr);
            ah.a.f(128849018880L, strArr);
            n nVar = g0.f588c;
            xa.f.a(150323855360L);
            e eVar = this.f37655a;
            if (eVar != null) {
                eVar.a(aVar, pVar, lVar);
                return;
            }
            if (!this.f37659e.compareAndSet(false, true)) {
                n nVar2 = g0.f588c;
                Integer num = 100;
                g0.c(num.longValue(), new oh.d(this, aVar, pVar, lVar, 1));
            } else {
                e eVar2 = this.f37655a;
                if (eVar2 == null) {
                    d(aVar, pVar, lVar);
                } else {
                    this.f37659e.set(false);
                    eVar2.a(aVar, pVar, lVar);
                }
            }
        }

        @Override // zf.e
        public final void b(g gVar) {
            ah.a.f(47244640256L, xa.f.f36804a);
            throw new IllegalStateException();
        }

        public final void d(zf.a aVar, p<? super Integer, ? super String, r> pVar, l<? super String, r> lVar) {
            n nVar = g0.f588c;
            xa.f.a(167503724544L);
            CopyOnWriteArrayList<e> copyOnWriteArrayList = this.f37656b;
            e eVarRemove = copyOnWriteArrayList.isEmpty() ? null : copyOnWriteArrayList.remove(0);
            if (eVarRemove != null) {
                eVarRemove.b(new g(this, eVarRemove, aVar, pVar, lVar));
                return;
            }
            xa.f.a(210453397504L);
            this.f37655a = this.f37658d;
            this.f37659e.set(false);
            this.f37658d.a(aVar, pVar, lVar);
        }
    }
}
