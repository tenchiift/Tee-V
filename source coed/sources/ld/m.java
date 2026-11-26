package ld;

import j$.util.DesugarCollections;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public final class m {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final androidx.appcompat.app.m f27698n = new androidx.appcompat.app.m(a.f27711a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CopyOnWriteArraySet f27699a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CopyOnWriteArraySet f27700b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CopyOnWriteArraySet f27701c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final o7.u f27702d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ag.l f27703e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashMap f27704f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final LinkedHashMap f27705g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicBoolean f27706h = new AtomicBoolean();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicBoolean f27707i = new AtomicBoolean();
    public final md.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List<v.a> f27708k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ag.w f27709l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final qd.d f27710m;

    public static final class a extends kotlin.jvm.internal.m implements pc.l<List<? extends kd.m>, List<? extends kd.m>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f27711a = new a(1);

        @Override // pc.l
        public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
            return dc.u.f21755a;
        }
    }

    public static final class b {
        public static void a(kd.f fVar, LinkedHashSet linkedHashSet) {
            linkedHashSet.add(fVar.i());
            ArrayList arrayListH = fVar.h();
            int size = arrayListH.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListH.get(i10);
                i10++;
                androidx.appcompat.app.m mVar = m.f27698n;
                a((kd.f) obj, linkedHashSet);
            }
        }
    }

    public static final class c extends kotlin.jvm.internal.m implements pc.a<String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ kd.f f27712a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(kd.f fVar) {
            super(0);
            this.f27712a = fVar;
        }

        @Override // pc.a
        public final Object invoke() {
            StringBuilder sb2 = new StringBuilder("lostDevice:[");
            kd.f fVar = this.f27712a;
            sb2.append(fVar.j());
            sb2.append("](");
            sb2.append(fVar.f());
            sb2.append(')');
            return sb2.toString();
        }
    }

    public static final class d extends kotlin.jvm.internal.m implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ kd.f f27714b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(kd.f fVar) {
            super(0);
            this.f27714b = fVar;
        }

        @Override // pc.a
        public final Object invoke() {
            Iterator it = m.this.f27699a.iterator();
            while (it.hasNext()) {
                ((kd.c) it.next()).b();
            }
            return cc.r.f5602a;
        }
    }

    public m(Iterable iterable, ff.e eVar) {
        if (!(iterable instanceof Collection ? !((Collection) iterable).isEmpty() : iterable.iterator().hasNext())) {
            throw new IllegalStateException("no valid network interface.");
        }
        this.f27699a = new CopyOnWriteArraySet();
        this.f27700b = new CopyOnWriteArraySet();
        this.f27701c = new CopyOnWriteArraySet();
        new CopyOnWriteArraySet();
        this.f27704f = new LinkedHashMap();
        this.f27708k = DesugarCollections.synchronizedList(new ArrayList());
        qd.d dVar = new qd.d((kd.s) eVar.f22844a);
        this.f27710m = dVar;
        this.f27705g = new LinkedHashMap();
        this.f27702d = new o7.u(dVar, iterable, new h(this));
        ag.l lVar = new ag.l(dVar, iterable, new a1.s(this, 1));
        this.f27703e = lVar;
        ArrayList arrayList = (ArrayList) lVar.f607a;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ((pd.d) obj).getClass();
        }
        this.j = new md.a(this.f27710m, new j(this));
        new k(3, this, m.class, "onReceiveEvent", "onReceiveEvent(Lnet/mm2d/upnp/Service;JLjava/util/List;)V", 0);
        this.f27709l = new ag.w();
    }

    public final void a(v vVar) {
        new n(vVar);
        String str = vVar.f27740i;
        md.a aVar = this.j;
        ReentrantLock reentrantLock = aVar.f28277b;
        LinkedHashMap linkedHashMap = aVar.f28279d;
        reentrantLock.lock();
        try {
            kd.f fVar = (kd.f) linkedHashMap.get(str);
            reentrantLock.unlock();
            if (fVar == null || !fVar.a()) {
                ReentrantLock reentrantLock2 = aVar.f28277b;
                reentrantLock2.lock();
                try {
                    linkedHashMap.put(str, vVar);
                    aVar.f28278c.signalAll();
                    cc.r rVar = cc.r.f5602a;
                    reentrantLock2.unlock();
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    b.a(vVar, linkedHashSet);
                    Iterator it = linkedHashSet.iterator();
                    while (it.hasNext()) {
                        this.f27704f.put((String) it.next(), vVar);
                    }
                    ((ag.l) this.f27710m.f31637a).b(new o(this, vVar));
                } catch (Throwable th2) {
                    reentrantLock2.unlock();
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            reentrantLock.unlock();
            throw th3;
        }
    }

    public final void b() {
        if (this.f27706h.getAndSet(true)) {
            return;
        }
        md.a aVar = this.j;
        aVar.f28276a.c(aVar);
        this.f27709l.getClass();
    }

    public final void c(kd.f fVar) {
        new c(fVar);
        synchronized (this.j) {
            try {
                ArrayList arrayListL = fVar.l();
                int size = arrayListL.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayListL.get(i10);
                    i10++;
                    this.f27709l.getClass();
                }
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                b.a(fVar, linkedHashSet);
                Iterator it = linkedHashSet.iterator();
                while (it.hasNext()) {
                    this.f27704f.remove((String) it.next());
                }
                md.a aVar = this.j;
                ReentrantLock reentrantLock = aVar.f28277b;
                reentrantLock.lock();
                try {
                    reentrantLock.unlock();
                } catch (Throwable th2) {
                    reentrantLock.unlock();
                    throw th2;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        ((ag.l) this.f27710m.f31637a).b(new d(fVar));
    }

    public final boolean d(kd.q qVar, kd.q qVar2) {
        InetAddress localAddress = qVar2.getLocalAddress();
        kd.o.b bVar = kd.o.f26476a;
        kd.o.a aVar = kd.o.f26479d;
        if (aVar == bVar) {
            return localAddress instanceof Inet4Address;
        }
        if (aVar == kd.o.f26477b) {
            return localAddress instanceof Inet6Address;
        }
        InetAddress localAddress2 = qVar.getLocalAddress();
        if (localAddress2 instanceof Inet4Address) {
            if (((Inet4Address) localAddress2).isLinkLocalAddress()) {
                return true;
            }
            return localAddress instanceof Inet4Address;
        }
        if (localAddress instanceof Inet6Address) {
            return true;
        }
        return (localAddress == null || localAddress.isLinkLocalAddress()) ? false : true;
    }

    public final void e(kd.q qVar) {
        String strG = qVar.g();
        boolean zA = kotlin.jvm.internal.l.a(qVar.d(), "ssdp:byebye");
        LinkedHashMap linkedHashMap = this.f27705g;
        if (zA) {
            linkedHashMap.remove(strG);
            return;
        }
        v.a aVar = (v.a) linkedHashMap.get(strG);
        if (aVar != null) {
            if (d(aVar.f27756n, qVar)) {
                aVar.c(qVar);
            }
        } else {
            v.a aVar2 = new v.a(this, qVar);
            linkedHashMap.put(strG, aVar2);
            if (((ag.l) this.f27710m.f31638b).b(new p(this, aVar2))) {
                return;
            }
            linkedHashMap.remove(strG);
        }
    }

    public final void f(kd.q qVar) {
        synchronized (this.j) {
            kd.f fVar = (kd.f) this.f27704f.get(qVar.g());
            if (fVar == null) {
                e(qVar);
                return;
            }
            if (kotlin.jvm.internal.l.a(qVar.d(), "ssdp:byebye")) {
                boolean z10 = true;
                if (!fVar.a()) {
                    z10 = false;
                }
                if (!z10) {
                    c(fVar);
                }
            } else if (d(fVar.k(), qVar)) {
                fVar.d(qVar);
            }
            cc.r rVar = cc.r.f5602a;
        }
    }

    public final void g() {
        if (!this.f27706h.get()) {
            b();
        }
        if (this.f27707i.getAndSet(true)) {
            return;
        }
        this.f27709l.getClass();
        ArrayList arrayList = (ArrayList) this.f27702d.f29728a;
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            pd.q qVar = ((pd.j) obj).f30958c;
            if (qVar.f30973c == null) {
                throw new IllegalStateException("receiver must be set");
            }
            qVar.f30974d.c(qVar);
        }
        ArrayList arrayList2 = (ArrayList) this.f27703e.f607a;
        int size2 = arrayList2.size();
        while (i10 < size2) {
            Object obj2 = arrayList2.get(i10);
            i10++;
            pd.q qVar2 = ((pd.d) obj2).f30944c;
            if (qVar2.f30973c == null) {
                throw new IllegalStateException("receiver must be set");
            }
            qVar2.f30974d.c(qVar2);
        }
    }

    public final void h() {
        int i10 = 0;
        if (this.f27707i.getAndSet(false)) {
            this.f27709l.getClass();
            ArrayList arrayList = (ArrayList) this.f27702d.f29728a;
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                pd.q qVar = ((pd.j) obj).f30958c;
                qVar.f30974d.d();
                a4.c.f(qVar.f30972b);
            }
            ArrayList arrayList2 = (ArrayList) this.f27703e.f607a;
            int size2 = arrayList2.size();
            while (i10 < size2) {
                Object obj2 = arrayList2.get(i10);
                i10++;
                pd.q qVar2 = ((pd.d) obj2).f30944c;
                qVar2.f30974d.d();
                a4.c.f(qVar2.f30972b);
            }
            md.a aVar = this.j;
            ReentrantLock reentrantLock = aVar.f28277b;
            LinkedHashMap linkedHashMap = aVar.f28279d;
            reentrantLock.lock();
            try {
                List listX0 = dc.s.x0(linkedHashMap.values());
                reentrantLock.unlock();
                Iterator it = listX0.iterator();
                while (it.hasNext()) {
                    c((kd.f) it.next());
                }
                ReentrantLock reentrantLock2 = aVar.f28277b;
                reentrantLock2.lock();
                try {
                    linkedHashMap.clear();
                    cc.r rVar = cc.r.f5602a;
                } finally {
                    reentrantLock2.unlock();
                }
            } catch (Throwable th2) {
                reentrantLock.unlock();
                throw th2;
            }
        }
    }

    public final void i() {
        if (this.f27707i.get()) {
            h();
        }
        if (this.f27706h.getAndSet(false)) {
            qd.d dVar = this.f27710m;
            ((ag.l) dVar.f31637a).terminate();
            ((ag.l) dVar.f31638b).terminate();
            ((ag.l) dVar.f31639c).terminate();
            ((ag.l) dVar.f31640d).terminate();
            this.f27709l.getClass();
            this.j.f28276a.d();
        }
    }
}
