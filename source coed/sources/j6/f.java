package j6;

import c5.p0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import f5.g;
import g6.a0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class f implements a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Format f25560a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long[] f25562c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f25563d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k6.f f25564e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f25565f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f25566g;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a6.b f25561b = new a6.b();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f25567h = -9223372036854775807L;

    public f(k6.f fVar, Format format, boolean z10) {
        this.f25560a = format;
        this.f25564e = fVar;
        this.f25562c = fVar.f26272b;
        c(fVar, z10);
    }

    @Override // g6.a0
    public final void a() throws IOException {
    }

    @Override // g6.a0
    public final int b(p0 p0Var, g gVar, int i10) {
        int i11 = this.f25566g;
        boolean z10 = i11 == this.f25562c.length;
        if (z10 && !this.f25563d) {
            gVar.f22699a = 4;
            return -4;
        }
        if ((i10 & 2) != 0 || !this.f25565f) {
            p0Var.f5201b = this.f25560a;
            this.f25565f = true;
            return -5;
        }
        if (z10) {
            return -3;
        }
        this.f25566g = i11 + 1;
        byte[] bArrA = this.f25561b.a(this.f25564e.f26271a[i11]);
        gVar.i(bArrA.length);
        gVar.f22713c.put(bArrA);
        gVar.f22715e = this.f25562c[i11];
        gVar.f22699a = 1;
        return -4;
    }

    public final void c(k6.f fVar, boolean z10) {
        int i10 = this.f25566g;
        long j = -9223372036854775807L;
        long j10 = i10 == 0 ? -9223372036854775807L : this.f25562c[i10 - 1];
        this.f25563d = z10;
        this.f25564e = fVar;
        long[] jArr = fVar.f26272b;
        this.f25562c = jArr;
        long j11 = this.f25567h;
        if (j11 == -9223372036854775807L) {
            if (j10 != -9223372036854775807L) {
                this.f25566g = j0.b(jArr, j10, false);
            }
        } else {
            int iB = j0.b(jArr, j11, true);
            this.f25566g = iB;
            if (this.f25563d && iB == this.f25562c.length) {
                j = j11;
            }
            this.f25567h = j;
        }
    }

    @Override // g6.a0
    public final int e(long j) {
        int iMax = Math.max(this.f25566g, j0.b(this.f25562c, j, true));
        int i10 = iMax - this.f25566g;
        this.f25566g = iMax;
        return i10;
    }

    @Override // g6.a0
    public final boolean isReady() {
        return true;
    }
}
