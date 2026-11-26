package n5;

import c5.b0;
import c5.c1;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.flac.PictureFrame;
import d7.j0;
import d7.x;
import java.util.Arrays;
import java.util.Collections;
import l5.e;
import l5.h;
import l5.i;
import l5.j;
import l5.m;
import l5.n;
import l5.o;
import l5.p;
import l5.t;
import l5.u;
import l5.w;
import p9.c;

/* JADX INFO: loaded from: classes.dex */
public final class b implements h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f28804e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public w f28805f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Metadata f28807h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public p f28808i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f28809k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f28810l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f28811m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f28812n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f28800a = new byte[42];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f28801b = new x(new byte[32768], 0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f28802c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m.a f28803d = new m.a();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f28806g = 0;

    @Override // l5.h
    public final void b(long j, long j10) {
        if (j == 0) {
            this.f28806g = 0;
        } else {
            a aVar = this.f28810l;
            if (aVar != null) {
                aVar.c(j10);
            }
        }
        this.f28812n = j10 != 0 ? -1L : 0L;
        this.f28811m = 0;
        this.f28801b.x(0);
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f28804e = jVar;
        this.f28805f = jVar.b(0, 1);
        jVar.e();
    }

    @Override // l5.h
    public final boolean f(i iVar) throws Throwable {
        n.a(iVar, false);
        byte[] bArr = new byte[4];
        ((e) iVar).b(bArr, 0, 4, false);
        return ((((long) bArr[3]) & 255) | ((((((long) bArr[0]) & 255) << 24) | ((((long) bArr[1]) & 255) << 16)) | ((((long) bArr[2]) & 255) << 8))) == 1716281667;
    }

    /* JADX WARN: Code duplicated, block: B:138:0x02fb  */
    /* JADX WARN: Code duplicated, block: B:150:0x03a3  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws Throwable {
        Metadata metadata;
        Metadata metadata2;
        p pVar;
        int i10;
        u bVar;
        long j;
        long j10;
        boolean zA;
        int i11 = this.f28806g;
        boolean z10 = true;
        if (i11 == 0) {
            boolean z11 = !this.f28802c;
            iVar.d();
            long jI = iVar.i();
            Metadata metadataA = n.a(iVar, z11);
            iVar.n((int) (iVar.i() - jI));
            this.f28807h = metadataA;
            this.f28806g = 1;
            return 0;
        }
        byte[] bArr = this.f28800a;
        if (i11 == 1) {
            iVar.f(0, bArr, bArr.length);
            iVar.d();
            this.f28806g = 2;
            return 0;
        }
        int i12 = 24;
        int i13 = 3;
        if (i11 == 2) {
            byte[] bArr2 = new byte[4];
            iVar.readFully(bArr2, 0, 4);
            if ((((((long) bArr2[0]) & 255) << 24) | ((((long) bArr2[1]) & 255) << 16) | ((((long) bArr2[2]) & 255) << 8) | (((long) bArr2[3]) & 255)) != 1716281667) {
                throw c1.a(null, "Failed to read FLAC stream marker.");
            }
            this.f28806g = 3;
            return 0;
        }
        int i14 = 7;
        if (i11 == 3) {
            p pVar2 = this.f28808i;
            boolean z12 = false;
            while (!z12) {
                iVar.d();
                byte[] bArr3 = new byte[4];
                d7.w wVar = new d7.w(bArr3, 4);
                iVar.f(0, bArr3, 4);
                boolean zE = wVar.e();
                int iF = wVar.f(i14);
                int iF2 = wVar.f(i12) + 4;
                if (iF == 0) {
                    byte[] bArr4 = new byte[38];
                    iVar.readFully(bArr4, 0, 38);
                    pVar2 = new p(bArr4, 4);
                } else {
                    if (pVar2 == null) {
                        throw new IllegalArgumentException();
                    }
                    Metadata metadata3 = pVar2.f27352l;
                    if (iF == i13) {
                        x xVar = new x(iF2);
                        iVar.readFully(xVar.f21581a, 0, iF2);
                        pVar = new p(pVar2.f27342a, pVar2.f27343b, pVar2.f27344c, pVar2.f27345d, pVar2.f27346e, pVar2.f27348g, pVar2.f27349h, pVar2.j, n.b(xVar), pVar2.f27352l);
                    } else if (iF == 4) {
                        x xVar2 = new x(iF2);
                        iVar.readFully(xVar2.f21581a, 0, iF2);
                        xVar2.B(4);
                        Metadata metadataA2 = p.a(Arrays.asList(l5.x.a(xVar2, false, false).f27375a), Collections.EMPTY_LIST);
                        if (metadata3 == null) {
                            metadata2 = metadataA2;
                        } else if (metadataA2 == null) {
                            metadata2 = metadata3;
                        } else {
                            Metadata.Entry[] entryArr = metadataA2.f9548a;
                            if (entryArr.length == 0) {
                                metadata2 = metadata3;
                            } else {
                                Metadata.Entry[] entryArr2 = metadata3.f9548a;
                                int i15 = j0.f21513a;
                                Object[] objArrCopyOf = Arrays.copyOf(entryArr2, entryArr2.length + entryArr.length);
                                System.arraycopy(entryArr, 0, objArrCopyOf, entryArr2.length, entryArr.length);
                                metadata2 = new Metadata((Metadata.Entry[]) objArrCopyOf);
                            }
                        }
                        pVar = new p(pVar2.f27342a, pVar2.f27343b, pVar2.f27344c, pVar2.f27345d, pVar2.f27346e, pVar2.f27348g, pVar2.f27349h, pVar2.j, pVar2.f27351k, metadata2);
                    } else if (iF == 6) {
                        x xVar3 = new x(iF2);
                        iVar.readFully(xVar3.f21581a, 0, iF2);
                        xVar3.B(4);
                        int iD = xVar3.d();
                        String strO = xVar3.o(xVar3.d(), c.f30911a);
                        String strO2 = xVar3.o(xVar3.d(), c.f30913c);
                        int iD2 = xVar3.d();
                        int iD3 = xVar3.d();
                        int iD4 = xVar3.d();
                        int iD5 = xVar3.d();
                        int iD6 = xVar3.d();
                        byte[] bArr5 = new byte[iD6];
                        xVar3.c(0, bArr5, iD6);
                        Metadata metadataA3 = p.a(Collections.EMPTY_LIST, Collections.singletonList(new PictureFrame(iD, strO, strO2, iD2, iD3, iD4, iD5, bArr5)));
                        if (metadata3 == null) {
                            metadata = metadataA3;
                        } else if (metadataA3 == null) {
                            metadata = metadata3;
                        } else {
                            Metadata.Entry[] entryArr3 = metadataA3.f9548a;
                            if (entryArr3.length == 0) {
                                metadata = metadata3;
                            } else {
                                Metadata.Entry[] entryArr4 = metadata3.f9548a;
                                int i16 = j0.f21513a;
                                Object[] objArrCopyOf2 = Arrays.copyOf(entryArr4, entryArr4.length + entryArr3.length);
                                System.arraycopy(entryArr3, 0, objArrCopyOf2, entryArr4.length, entryArr3.length);
                                metadata = new Metadata((Metadata.Entry[]) objArrCopyOf2);
                            }
                        }
                        pVar2 = new p(pVar2.f27342a, pVar2.f27343b, pVar2.f27344c, pVar2.f27345d, pVar2.f27346e, pVar2.f27348g, pVar2.f27349h, pVar2.j, pVar2.f27351k, metadata);
                    } else {
                        iVar.n(iF2);
                    }
                    pVar2 = pVar;
                }
                int i17 = j0.f21513a;
                this.f28808i = pVar2;
                z12 = zE;
                i12 = 24;
                i13 = 3;
                i14 = 7;
            }
            this.f28808i.getClass();
            this.j = Math.max(this.f28808i.f27344c, 6);
            w wVar2 = this.f28805f;
            int i18 = j0.f21513a;
            wVar2.b(this.f28808i.d(bArr, this.f28807h));
            this.f28806g = 4;
            return 0;
        }
        long j11 = 0;
        if (i11 == 4) {
            iVar.d();
            byte[] bArr6 = new byte[2];
            iVar.f(0, bArr6, 2);
            int i19 = (bArr6[1] & 255) | ((bArr6[0] & 255) << 8);
            if ((i19 >> 2) != 16382) {
                iVar.d();
                throw c1.a(null, "First frame does not start with sync code.");
            }
            iVar.d();
            this.f28809k = i19;
            j jVar = this.f28804e;
            int i20 = j0.f21513a;
            long position = iVar.getPosition();
            long length = iVar.getLength();
            this.f28808i.getClass();
            p pVar3 = this.f28808i;
            if (pVar3.f27351k != null) {
                bVar = new o(pVar3, position);
                i10 = 0;
            } else if (length == -1 || pVar3.j <= 0) {
                i10 = 0;
                bVar = new u.b(pVar3.c());
            } else {
                int i21 = this.f28809k;
                int i22 = pVar3.f27344c;
                b0 b0Var = new b0(pVar3);
                a.C0285a c0285a = new a.C0285a(pVar3, i21);
                long jC = pVar3.c();
                long j12 = pVar3.j;
                int i23 = pVar3.f27345d;
                if (i23 > 0) {
                    i10 = 0;
                    j = ((((long) i23) + ((long) i22)) / 2) + 1;
                } else {
                    i10 = 0;
                    int i24 = pVar3.f27342a;
                    j = (((((i24 != pVar3.f27343b || i24 <= 0) ? 4096L : i24) * ((long) pVar3.f27348g)) * ((long) pVar3.f27349h)) / 8) + 64;
                }
                a aVar = new a(b0Var, c0285a, jC, j12, position, length, j, Math.max(6, i22));
                this.f28810l = aVar;
                bVar = aVar.f27293a;
            }
            jVar.a(bVar);
            this.f28806g = 5;
            return i10;
        }
        if (i11 != 5) {
            throw new IllegalStateException();
        }
        this.f28805f.getClass();
        this.f28808i.getClass();
        a aVar2 = this.f28810l;
        if (aVar2 != null && aVar2.f27295c != null) {
            return aVar2.a(iVar, tVar);
        }
        if (this.f28812n == -1) {
            p pVar4 = this.f28808i;
            iVar.d();
            iVar.k(1);
            byte[] bArr7 = new byte[1];
            iVar.f(0, bArr7, 1);
            boolean z13 = (bArr7[0] & 1) == 1;
            iVar.k(2);
            i14 = z13 ? 7 : 6;
            x xVar4 = new x(i14);
            byte[] bArr8 = xVar4.f21581a;
            int i25 = 0;
            while (i25 < i14) {
                int iL = iVar.l(i25, bArr8, i14 - i25);
                if (iL == -1) {
                    break;
                }
                i25 += iL;
            }
            xVar4.z(i25);
            iVar.d();
            try {
                long jW = xVar4.w();
                if (!z13) {
                    jW *= (long) pVar4.f27343b;
                }
                j11 = jW;
            } catch (NumberFormatException unused) {
                z10 = false;
            }
            long j13 = j11;
            if (!z10) {
                throw c1.a(null, null);
            }
            this.f28812n = j13;
        } else {
            x xVar5 = this.f28801b;
            int i26 = xVar5.f21583c;
            if (i26 < 32768) {
                int i27 = iVar.read(xVar5.f21581a, i26, 32768 - i26);
                z10 = i27 == -1;
                if (!z10) {
                    xVar5.z(i26 + i27);
                } else if (xVar5.a() == 0) {
                    long j14 = this.f28812n * 1000000;
                    p pVar5 = this.f28808i;
                    int i28 = j0.f21513a;
                    this.f28805f.d(j14 / ((long) pVar5.f27346e), 1, this.f28811m, 0, null);
                    return -1;
                }
            } else {
                z10 = false;
            }
            int i29 = xVar5.f21582b;
            int i30 = this.f28811m;
            int i31 = this.j;
            if (i30 < i31) {
                xVar5.B(Math.min(i31 - i30, xVar5.a()));
            }
            this.f28808i.getClass();
            int i32 = xVar5.f21582b;
            while (true) {
                int i33 = xVar5.f21583c - 16;
                m.a aVar3 = this.f28803d;
                if (i32 > i33) {
                    if (z10) {
                        while (true) {
                            int i34 = xVar5.f21583c;
                            if (i32 <= i34 - this.j) {
                                xVar5.A(i32);
                                try {
                                    zA = m.a(xVar5, this.f28808i, this.f28809k, aVar3);
                                } catch (IndexOutOfBoundsException unused2) {
                                    zA = false;
                                }
                                if (xVar5.f21582b > xVar5.f21583c) {
                                    zA = false;
                                }
                                if (zA) {
                                    xVar5.A(i32);
                                    j10 = aVar3.f27339a;
                                    break;
                                }
                                i32++;
                            } else {
                                xVar5.A(i34);
                            }
                        }
                    } else {
                        xVar5.A(i32);
                    }
                    j10 = -1;
                    break;
                }
                xVar5.A(i32);
                if (m.a(xVar5, this.f28808i, this.f28809k, aVar3)) {
                    xVar5.A(i32);
                    j10 = aVar3.f27339a;
                    break;
                }
                i32++;
            }
            int i35 = xVar5.f21582b - i29;
            xVar5.A(i29);
            this.f28805f.a(i35, xVar5);
            int i36 = this.f28811m + i35;
            this.f28811m = i36;
            if (j10 != -1) {
                long j15 = this.f28812n * 1000000;
                p pVar6 = this.f28808i;
                int i37 = j0.f21513a;
                this.f28805f.d(j15 / ((long) pVar6.f27346e), 1, i36, 0, null);
                this.f28811m = 0;
                this.f28812n = j10;
            }
            if (xVar5.a() < 16) {
                int iA = xVar5.a();
                byte[] bArr9 = xVar5.f21581a;
                System.arraycopy(bArr9, xVar5.f21582b, bArr9, 0, iA);
                xVar5.A(0);
                xVar5.z(iA);
            }
        }
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
