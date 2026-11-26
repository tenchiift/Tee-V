package m4;

import b5.m;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e.b f28066a = new e.b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f28067b = new m(282);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e.a f28068c = new e.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f28069d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f28070e;

    public final boolean a(i4.b bVar, m mVar) throws InterruptedException, IOException {
        int i10;
        boolean z10 = false;
        while (!z10) {
            int i11 = this.f28069d;
            e.a aVar = this.f28068c;
            e.b bVar2 = this.f28066a;
            if (i11 < 0) {
                if (!e.b(bVar, bVar2, this.f28067b, true)) {
                    return false;
                }
                int i12 = bVar2.f28081d;
                if ((bVar2.f28078a & 1) == 1 && mVar.f4525c == 0) {
                    e.a(bVar2, 0, aVar);
                    i10 = aVar.f28077b;
                    i12 += aVar.f28076a;
                } else {
                    i10 = 0;
                }
                bVar.f(i12);
                this.f28069d = i10;
            }
            e.a(bVar2, this.f28069d, aVar);
            int i13 = this.f28069d + aVar.f28077b;
            int i14 = aVar.f28076a;
            if (i14 > 0) {
                bVar.e(mVar.f4523a, mVar.f4525c, i14, false);
                mVar.v(mVar.f4525c + aVar.f28076a);
                z10 = bVar2.f28083f[i13 + (-1)] != 255;
            }
            if (i13 == bVar2.f28080c) {
                i13 = -1;
            }
            this.f28069d = i13;
        }
        return true;
    }
}
