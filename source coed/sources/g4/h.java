package g4;

import android.net.Uri;
import b5.r;
import e4.o;
import e4.q;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class h implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f23135a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23136b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f23137c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f23138d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f23139e;

    public static class a extends h implements f4.c {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final i.a f23140f;

        public a(long j, o oVar, i.a aVar, String str) {
            super(j, oVar, str, aVar);
            this.f23140f = aVar;
        }

        @Override // g4.h
        public final f4.c a() {
            return this;
        }

        @Override // f4.c
        public final int b(long j, long j10) {
            i.a aVar = this.f23140f;
            int i10 = aVar.f23146d;
            int iB = aVar.b(j10);
            if (aVar.f23148f == null) {
                int i11 = ((int) (j / ((aVar.f23147e * 1000000) / aVar.f23144b))) + i10;
                if (i11 < i10) {
                    return i10;
                }
                return (iB == -1 || i11 <= iB) ? i11 : iB;
            }
            int i12 = i10;
            while (i12 <= iB) {
                int i13 = (i12 + iB) / 2;
                long jC = aVar.c(i13);
                if (jC < j) {
                    i12 = i13 + 1;
                } else {
                    if (jC <= j) {
                        return i13;
                    }
                    iB = i13 - 1;
                }
            }
            return i12 == i10 ? i12 : iB;
        }

        @Override // f4.c
        public final boolean c() {
            return this.f23140f.e();
        }

        @Override // f4.c
        public final int d() {
            return this.f23140f.f23146d;
        }

        @Override // g4.h
        public final g e() {
            return null;
        }

        @Override // f4.c
        public final long g(int i10, long j) {
            i.a aVar = this.f23140f;
            long j10 = aVar.f23144b;
            List<i.d> list = aVar.f23148f;
            if (list != null) {
                return (list.get(i10 - aVar.f23146d).f23153b * 1000000) / j10;
            }
            return i10 == aVar.b(j) ? j - aVar.c(i10) : (aVar.f23147e * 1000000) / j10;
        }

        @Override // f4.c
        public final g h(int i10) {
            return this.f23140f.d(this, i10);
        }

        @Override // f4.c
        public final int l(long j) {
            return this.f23140f.b(j);
        }

        @Override // f4.c
        public final long m(int i10) {
            return this.f23140f.c(i10);
        }
    }

    public static class b extends h {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final g f23141f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final c f23142g;

        public b(long j, o oVar, i.e eVar, String str) {
            super(j, oVar, str, eVar);
            Uri.parse(str);
            long j10 = eVar.f23155e;
            g gVar = j10 <= 0 ? null : new g(null, eVar.f23154d, j10);
            this.f23141f = gVar;
            this.f23142g = gVar == null ? new c(new g("", 0L, -1L), 0) : null;
        }

        @Override // g4.h
        public final f4.c a() {
            return this.f23142g;
        }

        @Override // g4.h
        public final g e() {
            return this.f23141f;
        }
    }

    public h(long j, o oVar, String str, i iVar) {
        this.f23135a = oVar;
        this.f23138d = "null." + oVar.f22102a + "." + j;
        this.f23139e = iVar.a(this);
        this.f23136b = r.m(iVar.f23145c, 1000000L, iVar.f23144b);
        this.f23137c = str;
    }

    public abstract f4.c a();

    public abstract g e();

    @Override // e4.q
    public final o getFormat() {
        return this.f23135a;
    }
}
