package p5;

import l5.j;
import l5.u;
import l5.v;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class d implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f30866a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f30867b;

    public class a implements u {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ u f30868a;

        public a(u uVar) {
            this.f30868a = uVar;
        }

        @Override // l5.u
        public final boolean c() {
            return this.f30868a.c();
        }

        @Override // l5.u
        public final long d() {
            return this.f30868a.d();
        }

        @Override // l5.u
        public final u.a g(long j) {
            u.a aVarG = this.f30868a.g(j);
            v vVar = aVarG.f27364a;
            long j10 = vVar.f27369a;
            long j11 = vVar.f27370b;
            long j12 = d.this.f30866a;
            v vVar2 = new v(j10, j11 + j12);
            v vVar3 = aVarG.f27365b;
            return new u.a(vVar2, new v(vVar3.f27369a, vVar3.f27370b + j12));
        }
    }

    public d(long j, j jVar) {
        this.f30866a = j;
        this.f30867b = jVar;
    }

    @Override // l5.j
    public final void a(u uVar) {
        this.f30867b.a(new a(uVar));
    }

    @Override // l5.j
    public final w b(int i10, int i11) {
        return this.f30867b.b(i10, i11);
    }

    @Override // l5.j
    public final void e() {
        this.f30867b.e();
    }
}
