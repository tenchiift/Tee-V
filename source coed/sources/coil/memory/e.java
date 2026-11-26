package coil.memory;

import android.graphics.Bitmap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class e implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f5979a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f5980b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bitmap f5981a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Map<String, Object> f5982b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f5983c;

        public a(Bitmap bitmap, Map<String, ? extends Object> map, int i10) {
            this.f5981a = bitmap;
            this.f5982b = map;
            this.f5983c = i10;
        }
    }

    public static final class b extends v.f<MemoryCache.Key, a> {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ e f5984g;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(int i10, e eVar) {
            super(i10);
            this.f5984g = eVar;
        }

        @Override // v.f
        public final void a(Object obj, Object obj2, Object obj3) {
            a aVar = (a) obj2;
            this.f5984g.f5979a.d((MemoryCache.Key) obj, aVar.f5981a, aVar.f5982b, aVar.f5983c);
        }

        @Override // v.f
        public final int f(Object obj, Object obj2) {
            return ((a) obj2).f5983c;
        }
    }

    public e(int i10, h hVar) {
        this.f5979a = hVar;
        this.f5980b = new b(i10, this);
    }

    @Override // coil.memory.g
    public final void a(int i10) {
        int i11;
        if (i10 >= 40) {
            c();
            return;
        }
        if (10 > i10 || i10 >= 20) {
            return;
        }
        b bVar = this.f5980b;
        synchronized (bVar.f34877c) {
            i11 = bVar.f34878d;
        }
        bVar.g(i11 / 2);
    }

    @Override // coil.memory.g
    public final MemoryCache.b b(MemoryCache.Key key) {
        a aVar = (a) this.f5980b.b(key);
        if (aVar != null) {
            return new MemoryCache.b(aVar.f5981a, aVar.f5982b);
        }
        return null;
    }

    @Override // coil.memory.g
    public final void c() {
        this.f5980b.g(-1);
    }

    @Override // coil.memory.g
    public final void d(MemoryCache.Key key, Bitmap bitmap, Map<String, ? extends Object> map) {
        int i10;
        int iA = m3.a.a(bitmap);
        b bVar = this.f5980b;
        synchronized (bVar.f34877c) {
            i10 = bVar.f34875a;
        }
        if (iA <= i10) {
            this.f5980b.c(key, new a(bitmap, map, iA));
        } else {
            this.f5980b.d(key);
            this.f5979a.d(key, bitmap, map, iA);
        }
    }
}
