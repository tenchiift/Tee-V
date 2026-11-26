package m5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.io.EOFException;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.Arrays;
import l5.d;
import l5.h;
import l5.i;
import l5.j;
import l5.t;
import l5.u;
import l5.w;
import p9.c;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int[] f28114p = {13, 14, 16, 18, 20, 21, 27, 32, 6, 7, 6, 6, 1, 1, 1, 1};

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int[] f28115q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final byte[] f28116r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final byte[] f28117s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final int f28118t;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28120b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f28121c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f28122d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28123e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f28124f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f28125g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f28126h;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f28128k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public j f28129l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public w f28130m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public u f28131n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f28132o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f28119a = new byte[1];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f28127i = -1;

    static {
        int[] iArr = {18, 24, 33, 37, 41, 47, 51, 59, 61, 6, 1, 1, 1, 1, 1, 1};
        f28115q = iArr;
        int i10 = j0.f21513a;
        Charset charset = c.f30913c;
        f28116r = "#!AMR\n".getBytes(charset);
        f28117s = "#!AMR-WB\n".getBytes(charset);
        f28118t = iArr[8];
    }

    public a(int i10) {
        this.f28120b = i10;
    }

    public final int a(i iVar) throws IOException {
        boolean z10;
        iVar.d();
        byte[] bArr = this.f28119a;
        iVar.f(0, bArr, 1);
        byte b10 = bArr[0];
        if ((b10 & 131) > 0) {
            throw c1.a(null, "Invalid padding bits for frame header " + ((int) b10));
        }
        int i10 = (b10 >> 3) & 15;
        if (i10 >= 0 && i10 <= 15 && (((z10 = this.f28121c) && (i10 < 10 || i10 > 13)) || (!z10 && (i10 < 12 || i10 > 14)))) {
            return z10 ? f28115q[i10] : f28114p[i10];
        }
        StringBuilder sb2 = new StringBuilder("Illegal AMR ");
        sb2.append(this.f28121c ? "WB" : "NB");
        sb2.append(" frame type ");
        sb2.append(i10);
        throw c1.a(null, sb2.toString());
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f28122d = 0L;
        this.f28123e = 0;
        this.f28124f = 0;
        if (j != 0) {
            u uVar = this.f28131n;
            if (uVar instanceof d) {
                d dVar = (d) uVar;
                this.f28128k = (Math.max(0L, j - dVar.f27322b) * 8000000) / ((long) dVar.f27325e);
                return;
            }
        }
        this.f28128k = 0L;
    }

    public final boolean c(i iVar) throws IOException {
        iVar.d();
        byte[] bArr = f28116r;
        byte[] bArr2 = new byte[bArr.length];
        iVar.f(0, bArr2, bArr.length);
        if (Arrays.equals(bArr2, bArr)) {
            this.f28121c = false;
            iVar.n(bArr.length);
            return true;
        }
        iVar.d();
        byte[] bArr3 = f28117s;
        byte[] bArr4 = new byte[bArr3.length];
        iVar.f(0, bArr4, bArr3.length);
        if (!Arrays.equals(bArr4, bArr3)) {
            return false;
        }
        this.f28121c = true;
        iVar.n(bArr3.length);
        return true;
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f28129l = jVar;
        this.f28130m = jVar.b(0, 1);
        jVar.e();
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        return c(iVar);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007a  */
    /* JADX WARN: Code duplicated, block: B:33:0x0087  */
    /* JADX WARN: Code duplicated, block: B:36:0x0090  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws IOException {
        int i10;
        int i11;
        int iE;
        int i12;
        d7.a.e(this.f28130m);
        int i13 = j0.f21513a;
        if (iVar.getPosition() == 0 && !c(iVar)) {
            throw c1.a(null, "Could not find AMR header.");
        }
        if (!this.f28132o) {
            this.f28132o = true;
            boolean z10 = this.f28121c;
            String str = z10 ? "audio/amr-wb" : "audio/3gpp";
            int i14 = z10 ? 16000 : aw.ck;
            w wVar = this.f28130m;
            Format.b bVar = new Format.b();
            bVar.f9448k = str;
            bVar.f9449l = f28118t;
            bVar.f9460x = 1;
            bVar.f9461y = i14;
            wVar.b(new Format(bVar));
        }
        if (this.f28124f == 0) {
            try {
                int iA = a(iVar);
                this.f28123e = iA;
                this.f28124f = iA;
                if (this.f28127i == -1) {
                    this.f28126h = iVar.getPosition();
                    this.f28127i = this.f28123e;
                }
                if (this.f28127i == this.f28123e) {
                    this.j++;
                }
                iE = this.f28130m.e(iVar, this.f28124f, true);
                if (iE == -1) {
                    i10 = -1;
                } else {
                    i12 = this.f28124f - iE;
                    this.f28124f = i12;
                    i10 = 0;
                    if (i12 <= 0) {
                        this.f28130m.d(this.f28128k + this.f28122d, 1, this.f28123e, 0, null);
                        this.f28122d += 20000;
                    }
                }
            } catch (EOFException unused) {
            }
        } else {
            iE = this.f28130m.e(iVar, this.f28124f, true);
            if (iE == -1) {
                i10 = -1;
            } else {
                i12 = this.f28124f - iE;
                this.f28124f = i12;
                i10 = 0;
                if (i12 <= 0) {
                    this.f28130m.d(this.f28128k + this.f28122d, 1, this.f28123e, 0, null);
                    this.f28122d += 20000;
                }
            }
        }
        long length = iVar.getLength();
        if (!this.f28125g) {
            if ((this.f28120b & 1) == 0 || length == -1 || !((i11 = this.f28127i) == -1 || i11 == this.f28123e)) {
                u.b bVar2 = new u.b(-9223372036854775807L);
                this.f28131n = bVar2;
                this.f28129l.a(bVar2);
                this.f28125g = true;
            } else if (this.j >= 20 || i10 == -1) {
                d dVar = new d(length, this.f28126h, (int) ((((long) (i11 * 8)) * 1000000) / 20000), i11);
                this.f28131n = dVar;
                this.f28129l.a(dVar);
                this.f28125g = true;
            }
        }
        return i10;
    }

    @Override // l5.h
    public final void release() {
    }
}
