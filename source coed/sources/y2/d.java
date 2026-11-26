package y2;

import ah.c1;
import ah.d0;
import android.content.Context;
import cc.n;
import cg.y;
import coil.memory.MemoryCache;
import m3.o;

/* JADX INFO: loaded from: classes.dex */
public interface d {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f37006a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public h3.b f37007b = m3.h.f28035a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public n f37008c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public n f37009d = null;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public cc.b f37010e = null;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public b f37011f = null;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public o f37012g = new o(true, true, true, 4, z2.i.f37292a);

        public a(Context context) {
            this.f37006a = context.getApplicationContext();
        }

        public final f a() {
            h3.b bVar = this.f37007b;
            n nVar = this.f37008c;
            n nVar2 = nVar == null ? new n(new c1(this, 17)) : nVar;
            n nVar3 = this.f37009d;
            n nVar4 = nVar3 == null ? new n(new d0(this, 18)) : nVar3;
            cc.b bVar2 = this.f37010e;
            cc.e nVar5 = bVar2 == null ? new n(new y(16)) : bVar2;
            b bVar3 = this.f37011f;
            if (bVar3 == null) {
                bVar3 = new b();
            }
            return new f(this.f37006a, bVar, nVar2, nVar4, nVar5, bVar3, this.f37012g);
        }
    }

    h3.d a(h3.g gVar);

    a3.a b();

    Object c(h3.g gVar, ic.i iVar);

    MemoryCache d();
}
