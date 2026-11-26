package m4;

import b5.m;
import c4.b0;
import i4.j;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class b implements i4.e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f28065b;

    @Override // i4.e
    public final void b() {
        this.f28065b.e();
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        boolean zA;
        try {
            try {
                m mVar = new m(new byte[27], 0);
                e.b bVar2 = new e.b();
                if (e.b(bVar, bVar2, mVar, true) && (bVar2.f28078a & 2) == 2 && bVar2.f28082e >= 7) {
                    mVar.t();
                    bVar.b(mVar.f4523a, 0, 7, false);
                    if (mVar.n() == 127 && mVar.o() == 1179402563) {
                        this.f28065b = new a();
                        return true;
                    }
                    mVar.t();
                    try {
                        zA = i.a(1, mVar, true);
                    } catch (b0 unused) {
                        zA = false;
                    }
                    if (zA) {
                        this.f28065b = new h();
                        return true;
                    }
                }
            } catch (b0 unused2) {
            }
            return false;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        i4.m mVarK = fVar.k(0);
        fVar.e();
        f fVar2 = this.f28065b;
        fVar2.f28087e = fVar;
        fVar2.f28086d = mVarK;
    }

    @Override // i4.e
    public final int g(i4.b bVar, j jVar) throws InterruptedException, IOException {
        return this.f28065b.b(bVar, jVar);
    }
}
