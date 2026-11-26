package o4;

import android.util.Log;
import b5.r;
import c4.b0;
import com.google.android.exoplayer.MediaFormat;
import i4.e;
import i4.f;
import i4.j;
import i4.l;
import i4.m;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class a implements e, l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f29600b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public m f29601c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f29602d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f29603e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f29604f;

    @Override // i4.e
    public final void b() {
        this.f29604f = 0;
    }

    @Override // i4.l
    public final boolean c() {
        return true;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        return c.a(bVar) != null;
    }

    @Override // i4.e
    public final void f(f fVar) {
        this.f29600b = fVar;
        this.f29601c = fVar.k(0);
        this.f29602d = null;
        fVar.e();
    }

    @Override // i4.e
    public final int g(i4.b bVar, j jVar) throws InterruptedException, IOException {
        if (this.f29602d == null) {
            b bVarA = c.a(bVar);
            this.f29602d = bVarA;
            if (bVarA == null) {
                throw new b0("Error initializing WavHeader. Did you sniff first?");
            }
            this.f29603e = bVarA.f29608d;
        }
        b bVar2 = this.f29602d;
        if (bVar2.f29611g == 0 || bVar2.f29612h == 0) {
            bVar.f24217e = 0;
            b5.m mVar = new b5.m(8);
            c.a aVarA = c.a.a(bVar, mVar);
            while (true) {
                long j = aVarA.f29614b;
                int i10 = aVarA.f29613a;
                if (i10 == r.g("data")) {
                    bVar.f(8);
                    bVar2.f29611g = bVar.f24215c;
                    bVar2.f29612h = j;
                    m mVar2 = this.f29601c;
                    b bVar3 = this.f29602d;
                    int i11 = bVar3.f29606b;
                    int i12 = bVar3.f29609e * i11;
                    int i13 = bVar3.f29605a;
                    mVar2.h(MediaFormat.f(null, "audio/raw", i12 * i13, 32768, ((bVar3.f29612h / ((long) bVar3.f29608d)) * 1000000) / ((long) i11), i13, i11, null, null, bVar3.f29610f));
                    this.f29600b.d(this);
                    break;
                }
                Log.w("WavHeaderReader", "Ignoring unknown WAV chunk: " + i10);
                long j10 = j + 8;
                if (i10 == r.g("RIFF")) {
                    j10 = 12;
                }
                if (j10 > 2147483647L) {
                    throw new b0(androidx.appcompat.view.menu.r.f(i10, "Chunk is too large (~2GB+) to skip; id: "));
                }
                bVar.f((int) j10);
                aVarA = c.a.a(bVar, mVar);
            }
        }
        int iJ = this.f29601c.j(bVar, 32768 - this.f29604f, true);
        if (iJ != -1) {
            this.f29604f += iJ;
        }
        int i14 = this.f29604f;
        int i15 = this.f29603e;
        int i16 = (i14 / i15) * i15;
        if (i16 > 0) {
            long j11 = bVar.f24215c - ((long) i14);
            int i17 = i14 - i16;
            this.f29604f = i17;
            this.f29601c.g((j11 * 1000000) / ((long) this.f29602d.f29607c), 1, i16, i17, null);
        }
        return iJ == -1 ? -1 : 0;
    }

    @Override // i4.l
    public final long h(long j) {
        b bVar = this.f29602d;
        long j10 = (j * ((long) bVar.f29607c)) / 1000000;
        long j11 = bVar.f29608d;
        return ((j10 / j11) * j11) + bVar.f29611g;
    }
}
