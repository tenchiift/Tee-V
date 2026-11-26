package y2;

import dc.u;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<d3.i> f36995a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<cc.j<f3.d<? extends Object, ? extends Object>, Class<? extends Object>>> f36996b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<cc.j<e3.b<? extends Object>, Class<? extends Object>>> f36997c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<cc.j<c3.h.a<? extends Object>, Class<? extends Object>>> f36998d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<z2.f.a> f36999e;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f37000a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f37001b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f37002c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList f37003d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final ArrayList f37004e;

        public a() {
            this.f37000a = new ArrayList();
            this.f37001b = new ArrayList();
            this.f37002c = new ArrayList();
            this.f37003d = new ArrayList();
            this.f37004e = new ArrayList();
        }

        public a(b bVar) {
            this.f37000a = new ArrayList(bVar.f36995a);
            this.f37001b = new ArrayList(bVar.f36996b);
            this.f37002c = new ArrayList(bVar.f36997c);
            this.f37003d = new ArrayList(bVar.f36998d);
            this.f37004e = new ArrayList(bVar.f36999e);
        }

        public final void a(c3.h.a aVar, Class cls) {
            this.f37003d.add(new cc.j(aVar, cls));
        }

        public final void b(f3.d dVar, Class cls) {
            this.f37001b.add(new cc.j(dVar, cls));
        }

        public final b c() {
            return new b(m3.b.a(this.f37000a), m3.b.a(this.f37001b), m3.b.a(this.f37002c), m3.b.a(this.f37003d), m3.b.a(this.f37004e));
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b() {
        u uVar = u.f21755a;
        this(uVar, uVar, uVar, uVar, uVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public b(List<? extends d3.i> list, List<? extends cc.j<? extends f3.d<? extends Object, ? extends Object>, ? extends Class<? extends Object>>> list2, List<? extends cc.j<? extends e3.b<? extends Object>, ? extends Class<? extends Object>>> list3, List<? extends cc.j<? extends c3.h.a<? extends Object>, ? extends Class<? extends Object>>> list4, List<? extends z2.f.a> list5) {
        this.f36995a = list;
        this.f36996b = list2;
        this.f36997c = list3;
        this.f36998d = list4;
        this.f36999e = list5;
    }
}
