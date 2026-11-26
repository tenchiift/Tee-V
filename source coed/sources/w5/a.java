package w5;

import android.util.Pair;
import c5.c1;
import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.constant.ag;
import d7.j0;
import d7.p;
import d7.x;
import java.io.IOException;
import l5.h;
import l5.i;
import l5.j;
import l5.t;
import l5.w;
import org.iq80.snappy.SnappyFramed;
import org.videolan.libvlc.RendererDiscoverer;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f36102a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public w f36103b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public b f36104c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36105d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f36106e;

    /* JADX INFO: renamed from: w5.a$a, reason: collision with other inner class name */
    public static final class C0381a implements b {

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final int[] f36107m = {-1, -1, -1, -1, 2, 4, 6, 8, -1, -1, -1, -1, 2, 4, 6, 8};

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final int[] f36108n = {7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21, 23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66, 73, 80, 88, 97, 107, 118, 130, 143, 157, 173, 190, 209, 230, 253, 279, 307, 337, 371, ag.f13169n, 449, 494, 544, 598, 658, 724, 796, 876, 963, 1060, 1166, RendererDiscoverer.Event.ItemAdded, 1411, 1552, 1707, 1878, 2066, 2272, 2499, 2749, 3024, 3327, 3660, 4026, 4428, 4871, 5358, 5894, 6484, 7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350, 22385, 24623, 27086, 29794, 32767};

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j f36109a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final w f36110b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final w5.b f36111c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f36112d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final byte[] f36113e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final x f36114f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f36115g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final Format f36116h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f36117i;
        public long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f36118k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f36119l;

        public C0381a(j jVar, w wVar, w5.b bVar) throws c1 {
            this.f36109a = jVar;
            this.f36110b = wVar;
            this.f36111c = bVar;
            int i10 = bVar.f36130c;
            int iMax = Math.max(1, i10 / 10);
            this.f36115g = iMax;
            byte[] bArr = bVar.f36133f;
            int length = bArr.length;
            byte b10 = bArr[0];
            byte b11 = bArr[1];
            int i11 = ((bArr[3] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 8) | (bArr[2] & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            this.f36112d = i11;
            int i12 = bVar.f36129b;
            int i13 = bVar.f36131d;
            int i14 = (((i13 - (i12 * 4)) * 8) / (bVar.f36132e * i12)) + 1;
            if (i11 != i14) {
                throw c1.a(null, "Expected frames per block: " + i14 + "; got: " + i11);
            }
            int iG = j0.g(iMax, i11);
            this.f36113e = new byte[iG * i13];
            this.f36114f = new x(i11 * 2 * i12 * iG);
            int i15 = ((i13 * i10) * 8) / i11;
            Format.b bVar2 = new Format.b();
            bVar2.f9448k = "audio/raw";
            bVar2.f9444f = i15;
            bVar2.f9445g = i15;
            bVar2.f9449l = iMax * 2 * i12;
            bVar2.f9460x = i12;
            bVar2.f9461y = i10;
            bVar2.f9462z = 2;
            this.f36116h = new Format(bVar2);
        }

        /* JADX WARN: Code duplicated, block: B:16:0x004b  */
        /* JADX WARN: Code duplicated, block: B:19:0x0050  */
        /* JADX WARN: Code duplicated, block: B:22:0x0055  */
        /* JADX WARN: Code duplicated, block: B:25:0x00a4  */
        /* JADX WARN: Code duplicated, block: B:27:0x00bb  */
        /* JADX WARN: Code duplicated, block: B:28:0x00be  */
        /* JADX WARN: Code duplicated, block: B:31:0x00ce  */
        /* JADX WARN: Code duplicated, block: B:37:0x0138  */
        /* JADX WARN: Code duplicated, block: B:43:0x0046 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:47:0x010d A[EDGE_INSN: B:47:0x010d->B:35:0x010d BREAK  A[LOOP:1: B:17:0x004c->B:34:0x0103], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:51:0x00cf A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:8:0x0028  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x003d -> B:4:0x0021). Please report as a decompilation issue!!! */
        @Override // w5.a.b
        public final boolean a(i iVar, long j) throws IOException {
            byte[] bArr;
            int i10;
            int i11;
            int i12;
            x xVar;
            int i13;
            int i14;
            int i15;
            byte[] bArr2;
            int i16;
            int i17;
            int iK;
            int iMin;
            int[] iArr;
            int i18;
            int i19;
            int i20;
            byte b10;
            int i21;
            int i22;
            int i23;
            int i24;
            int i25;
            int i26;
            int i27 = this.f36118k;
            w5.b bVar = this.f36111c;
            int i28 = i27 / (bVar.f36129b * 2);
            int i29 = this.f36115g;
            int i30 = this.f36112d;
            int iG = j0.g(i29 - i28, i30);
            int i31 = bVar.f36131d;
            int i32 = iG * i31;
            boolean z10 = j == 0;
            while (true) {
                bArr = this.f36113e;
                if (z10 && (i25 = this.f36117i) < i32) {
                    i26 = iVar.read(bArr, this.f36117i, (int) Math.min(i32 - i25, j));
                    if (i26 == -1) {
                        break;
                    }
                    this.f36117i += i26;
                    bArr = this.f36113e;
                    if (z10) {
                    }
                }
                i10 = this.f36117i / i31;
                if (i10 > 0) {
                    i12 = 0;
                    while (true) {
                        xVar = this.f36114f;
                        if (i12 < i10) {
                            break;
                        }
                        i14 = 0;
                        while (true) {
                            i15 = bVar.f36129b;
                            if (i14 < i15) {
                                bArr2 = xVar.f21581a;
                                int i33 = (i14 * 4) + (i12 * i31);
                                i16 = (i15 * 4) + i33;
                                i17 = (i31 / i15) - 4;
                                iK = (short) ((bArr[i33] & 255) | ((bArr[i33 + 1] & 255) << 8));
                                int i34 = i10;
                                iMin = Math.min(bArr[i33 + 2] & 255, 88);
                                iArr = f36108n;
                                i18 = iArr[iMin];
                                i19 = ((i12 * i30 * i15) + i14) * 2;
                                bArr2[i19] = (byte) (iK & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                bArr2[i19 + 1] = (byte) (iK >> 8);
                                int i35 = i12;
                                i20 = 0;
                                while (i20 < i17 * 2) {
                                    b10 = bArr[((i20 / 8) * i15 * 4) + i16 + ((i20 / 2) % 4)];
                                    i21 = i20;
                                    i22 = b10 & 255;
                                    if (i21 % 2 == 0) {
                                        i23 = b10 & 15;
                                    } else {
                                        i23 = i22 >> 4;
                                    }
                                    i24 = ((((i23 & 7) * 2) + 1) * i18) >> 3;
                                    if ((i23 & 8) != 0) {
                                        i24 = -i24;
                                    }
                                    iK = j0.k(iK + i24, -32768, 32767);
                                    i19 = (i15 * 2) + i19;
                                    bArr2[i19] = (byte) (iK & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                    bArr2[i19 + 1] = (byte) (iK >> 8);
                                    iMin = j0.k(iMin + f36107m[i23], 0, 88);
                                    i18 = iArr[iMin];
                                    i20 = i21 + 1;
                                }
                                i14++;
                                i10 = i34;
                                i12 = i35;
                            }
                        }
                        i12++;
                    }
                    int i36 = i10;
                    int i37 = i30 * i36 * 2 * bVar.f36129b;
                    xVar.A(0);
                    xVar.z(i37);
                    this.f36117i -= i36 * i31;
                    int i38 = xVar.f21583c;
                    this.f36110b.a(i38, xVar);
                    i13 = this.f36118k + i38;
                    this.f36118k = i13;
                    if (i13 / (bVar.f36129b * 2) >= i29) {
                        d(i29);
                    }
                }
                if (z10 && (i11 = this.f36118k / (bVar.f36129b * 2)) > 0) {
                    d(i11);
                }
                return z10;
            }
            while (true) {
                bArr = this.f36113e;
                if (z10) {
                }
                i10 = this.f36117i / i31;
                if (i10 > 0) {
                    i12 = 0;
                    while (true) {
                        xVar = this.f36114f;
                        if (i12 < i10) {
                            break;
                            break;
                        }
                        i14 = 0;
                        while (true) {
                            i15 = bVar.f36129b;
                            if (i14 < i15) {
                                bArr2 = xVar.f21581a;
                                int i39 = (i14 * 4) + (i12 * i31);
                                i16 = (i15 * 4) + i39;
                                i17 = (i31 / i15) - 4;
                                iK = (short) ((bArr[i39] & 255) | ((bArr[i39 + 1] & 255) << 8));
                                int i310 = i10;
                                iMin = Math.min(bArr[i39 + 2] & 255, 88);
                                iArr = f36108n;
                                i18 = iArr[iMin];
                                i19 = ((i12 * i30 * i15) + i14) * 2;
                                bArr2[i19] = (byte) (iK & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                bArr2[i19 + 1] = (byte) (iK >> 8);
                                int i311 = i12;
                                i20 = 0;
                                while (i20 < i17 * 2) {
                                    b10 = bArr[((i20 / 8) * i15 * 4) + i16 + ((i20 / 2) % 4)];
                                    i21 = i20;
                                    i22 = b10 & 255;
                                    if (i21 % 2 == 0) {
                                        i23 = b10 & 15;
                                    } else {
                                        i23 = i22 >> 4;
                                    }
                                    i24 = ((((i23 & 7) * 2) + 1) * i18) >> 3;
                                    if ((i23 & 8) != 0) {
                                        i24 = -i24;
                                    }
                                    iK = j0.k(iK + i24, -32768, 32767);
                                    i19 = (i15 * 2) + i19;
                                    bArr2[i19] = (byte) (iK & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                    bArr2[i19 + 1] = (byte) (iK >> 8);
                                    iMin = j0.k(iMin + f36107m[i23], 0, 88);
                                    i18 = iArr[iMin];
                                    i20 = i21 + 1;
                                }
                                i14++;
                                i10 = i310;
                                i12 = i311;
                            }
                        }
                        i12++;
                    }
                    int i312 = i10;
                    int i313 = i30 * i312 * 2 * bVar.f36129b;
                    xVar.A(0);
                    xVar.z(i313);
                    this.f36117i -= i312 * i31;
                    int i314 = xVar.f21583c;
                    this.f36110b.a(i314, xVar);
                    i13 = this.f36118k + i314;
                    this.f36118k = i13;
                    if (i13 / (bVar.f36129b * 2) >= i29) {
                        d(i29);
                    }
                }
                if (z10) {
                    d(i11);
                }
                return z10;
                this.f36117i += i26;
            }
        }

        @Override // w5.a.b
        public final void b(int i10, long j) {
            this.f36109a.a(new d(this.f36111c, this.f36112d, i10, j));
            this.f36110b.b(this.f36116h);
        }

        @Override // w5.a.b
        public final void c(long j) {
            this.f36117i = 0;
            this.j = j;
            this.f36118k = 0;
            this.f36119l = 0L;
        }

        public final void d(int i10) {
            long j = this.j;
            long j10 = this.f36119l;
            w5.b bVar = this.f36111c;
            long jK = j + j0.K(j10, 1000000L, bVar.f36130c);
            int i11 = i10 * 2 * bVar.f36129b;
            this.f36110b.d(jK, 1, i11, this.f36118k - i11, null);
            this.f36119l += (long) i10;
            this.f36118k -= i11;
        }
    }

    public interface b {
        boolean a(i iVar, long j) throws IOException;

        void b(int i10, long j) throws c1;

        void c(long j);
    }

    public static final class c implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j f36120a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final w f36121b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final w5.b f36122c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Format f36123d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f36124e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f36125f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f36126g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f36127h;

        public c(j jVar, w wVar, w5.b bVar, String str, int i10) throws c1 {
            this.f36120a = jVar;
            this.f36121b = wVar;
            this.f36122c = bVar;
            int i11 = bVar.f36129b;
            int i12 = bVar.f36130c;
            int i13 = (bVar.f36132e * i11) / 8;
            int i14 = bVar.f36131d;
            if (i14 != i13) {
                throw c1.a(null, "Expected block size: " + i13 + "; got: " + i14);
            }
            int i15 = i12 * i13;
            int i16 = i15 * 8;
            int iMax = Math.max(i13, i15 / 10);
            this.f36124e = iMax;
            Format.b bVar2 = new Format.b();
            bVar2.f9448k = str;
            bVar2.f9444f = i16;
            bVar2.f9445g = i16;
            bVar2.f9449l = iMax;
            bVar2.f9460x = i11;
            bVar2.f9461y = i12;
            bVar2.f9462z = i10;
            this.f36123d = new Format(bVar2);
        }

        @Override // w5.a.b
        public final boolean a(i iVar, long j) throws IOException {
            int i10;
            int i11;
            long j10 = j;
            while (j10 > 0 && (i10 = this.f36126g) < (i11 = this.f36124e)) {
                int iE = this.f36121b.e(iVar, (int) Math.min(i11 - i10, j10), true);
                if (iE == -1) {
                    j10 = 0;
                } else {
                    this.f36126g += iE;
                    j10 -= (long) iE;
                }
            }
            w5.b bVar = this.f36122c;
            int i12 = bVar.f36131d;
            int i13 = this.f36126g / i12;
            if (i13 > 0) {
                long jK = this.f36125f + j0.K(this.f36127h, 1000000L, bVar.f36130c);
                int i14 = i13 * i12;
                int i15 = this.f36126g - i14;
                this.f36121b.d(jK, 1, i14, i15, null);
                this.f36127h += (long) i13;
                this.f36126g = i15;
            }
            return j10 <= 0;
        }

        @Override // w5.a.b
        public final void b(int i10, long j) {
            this.f36120a.a(new d(this.f36122c, 1, i10, j));
            this.f36121b.b(this.f36123d);
        }

        @Override // w5.a.b
        public final void c(long j) {
            this.f36125f = j;
            this.f36126g = 0;
            this.f36127h = 0L;
        }
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        b bVar = this.f36104c;
        if (bVar != null) {
            bVar.c(j10);
        }
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f36102a = jVar;
        this.f36103b = jVar.b(0, 1);
        jVar.e();
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        return w5.c.a(iVar) != null;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x005e  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws IOException {
        int iV;
        d7.a.e(this.f36103b);
        int i10 = j0.f21513a;
        if (this.f36104c == null) {
            w5.b bVarA = w5.c.a(iVar);
            if (bVarA == null) {
                throw c1.a(null, "Unsupported or unrecognized wav header.");
            }
            int i11 = bVarA.f36128a;
            if (i11 == 17) {
                this.f36104c = new C0381a(this.f36102a, this.f36103b, bVarA);
            } else if (i11 == 6) {
                this.f36104c = new c(this.f36102a, this.f36103b, bVarA, "audio/g711-alaw", -1);
            } else if (i11 == 7) {
                this.f36104c = new c(this.f36102a, this.f36103b, bVarA, "audio/g711-mlaw", -1);
            } else {
                int i12 = bVarA.f36132e;
                if (i11 == 1) {
                    iV = j0.v(i12);
                } else {
                    if (i11 != 3) {
                        if (i11 == 65534) {
                            iV = j0.v(i12);
                        }
                    } else if (i12 == 32) {
                        iV = 4;
                    }
                    iV = 0;
                }
                if (iV == 0) {
                    throw c1.c("Unsupported WAV format type: " + i11);
                }
                this.f36104c = new c(this.f36102a, this.f36103b, bVarA, "audio/raw", iV);
            }
        }
        if (this.f36105d == -1) {
            iVar.getClass();
            iVar.d();
            x xVar = new x(8);
            w5.c.a aVarA = w5.c.a.a(iVar, xVar);
            while (true) {
                long j = aVarA.f36135b;
                int i13 = aVarA.f36134a;
                if (i13 == 1684108385) {
                    iVar.n(8);
                    long position = iVar.getPosition();
                    long j10 = j + position;
                    long length = iVar.getLength();
                    if (length != -1 && j10 > length) {
                        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Data exceeds input length: ", j10, ", ");
                        sbD.append(length);
                        p.f("WavHeaderReader", sbD.toString());
                        j10 = length;
                    }
                    Pair pairCreate = Pair.create(Long.valueOf(position), Long.valueOf(j10));
                    this.f36105d = ((Long) pairCreate.first).intValue();
                    long jLongValue = ((Long) pairCreate.second).longValue();
                    this.f36106e = jLongValue;
                    this.f36104c.b(this.f36105d, jLongValue);
                    break;
                }
                if (i13 != 1380533830 && i13 != 1718449184) {
                    a9.b.e(i13, "Ignoring unknown WAV chunk: ", "WavHeaderReader");
                }
                long j11 = j + 8;
                if (i13 == 1380533830) {
                    j11 = 12;
                }
                if (j11 > 2147483647L) {
                    throw c1.c("Chunk is too large (~2GB+) to skip; id: " + i13);
                }
                iVar.n((int) j11);
                aVarA = w5.c.a.a(iVar, xVar);
            }
        } else if (iVar.getPosition() == 0) {
            iVar.n(this.f36105d);
        }
        d7.a.d(this.f36106e != -1);
        return this.f36104c.a(iVar, this.f36106e - iVar.getPosition()) ? -1 : 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
