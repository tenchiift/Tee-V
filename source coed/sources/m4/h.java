package m4;

import android.util.Log;
import androidx.appcompat.view.menu.r;
import b5.m;
import c4.b0;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import i4.j;
import i4.l;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class h extends f implements l {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f28092f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f28093g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f28094h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f28095i;
    public final d j = new d();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f28096k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i.c f28097l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i.a f28098m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f28099n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f28100o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f28101p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f28102q;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i.c f28103a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f28104b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final i.b[] f28105c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f28106d;

        public a(i.c cVar, byte[] bArr, i.b[] bVarArr, int i10) {
            this.f28103a = cVar;
            this.f28104b = bArr;
            this.f28105c = bVarArr;
            this.f28106d = i10;
        }
    }

    /* JADX WARN: Code duplicated, block: B:226:0x057a  */
    /* JADX WARN: Code duplicated, block: B:228:0x0581  */
    /* JADX WARN: Code duplicated, block: B:229:0x0584  */
    /* JADX WARN: Code duplicated, block: B:233:0x0598  */
    /* JADX WARN: Code duplicated, block: B:234:0x059c  */
    /* JADX WARN: Code duplicated, block: B:237:0x05b2 A[LOOP:26: B:235:0x05ac->B:237:0x05b2, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:240:0x05ca  */
    /* JADX WARN: Code duplicated, block: B:242:0x05df  */
    @Override // m4.f
    public final int b(i4.b bVar, j jVar) throws InterruptedException, IOException {
        long j;
        long j10;
        int i10;
        long j11;
        long j12;
        e.b bVar2;
        m mVar;
        long j13;
        long j14;
        long j15;
        int i11;
        int iB;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        long j16 = bVar.f24214b;
        long j17 = this.f28101p;
        d dVar = this.j;
        c cVar = this.f28085c;
        m mVar2 = this.f28084b;
        if (j17 == 0) {
            if (this.f28092f == null) {
                this.f28099n = j16;
                if (this.f28097l == null) {
                    cVar.a(bVar, mVar2);
                    i.a(1, mVar2, false);
                    mVar2.h();
                    int iN = mVar2.n();
                    long jH = mVar2.h();
                    mVar2.g();
                    int iG = mVar2.g();
                    mVar2.g();
                    int iN2 = mVar2.n();
                    int iPow = (int) Math.pow(2.0d, iN2 & 15);
                    int iPow2 = (int) Math.pow(2.0d, (iN2 & ct.f14579i) >> 4);
                    mVar2.n();
                    this.f28097l = new i.c(iN, jH, iG, iPow, iPow2, Arrays.copyOf(mVar2.f4523a, mVar2.f4525c));
                    mVar2.t();
                }
                if (this.f28098m == null) {
                    cVar.a(bVar, mVar2);
                    i.a(3, mVar2, false);
                    mVar2.k((int) mVar2.h());
                    long jH2 = mVar2.h();
                    String[] strArr = new String[(int) jH2];
                    for (int i17 = 0; i17 < jH2; i17++) {
                        strArr[i17] = mVar2.k((int) mVar2.h());
                    }
                    if ((mVar2.n() & 1) == 0) {
                        throw new b0("framing bit expected to be set");
                    }
                    this.f28098m = new i.a();
                    mVar2.t();
                }
                cVar.a(bVar, mVar2);
                int i18 = mVar2.f4525c;
                byte[] bArr = new byte[i18];
                System.arraycopy(mVar2.f4523a, 0, bArr, 0, i18);
                int i19 = this.f28097l.f28108a;
                i.a(5, mVar2, false);
                int iN3 = mVar2.n() + 1;
                g gVar = new g(mVar2.f4523a);
                gVar.c(mVar2.f4524b * 8);
                int i20 = 0;
                while (i20 < iN3) {
                    if (gVar.b(24) != 5653314) {
                        throw new b0("expected code book to start with [0x56, 0x43, 0x42] at " + ((gVar.f28090c * 8) + gVar.f28091d));
                    }
                    int iB2 = gVar.b(16);
                    int iB3 = gVar.b(24);
                    long[] jArr = new long[iB3];
                    if (gVar.a()) {
                        i15 = i19;
                        int iB4 = gVar.b(5) + 1;
                        int i21 = 0;
                        while (i21 < iB3) {
                            int i22 = i21;
                            int i23 = 0;
                            for (int i24 = iB3 - i21; i24 > 0; i24 >>>= 1) {
                                i23++;
                            }
                            int i25 = i22;
                            int i26 = i20;
                            int i27 = 0;
                            for (int iB5 = gVar.b(i23); i27 < iB5 && i25 < iB3; iB5 = iB5) {
                                int i28 = i25;
                                jArr[i28] = iB4;
                                i25 = i28 + 1;
                                i27++;
                            }
                            iB4++;
                            i20 = i26;
                            i21 = i25;
                        }
                    } else {
                        boolean zA = gVar.a();
                        int i29 = 0;
                        while (i29 < iB3) {
                            if (!zA) {
                                i16 = i29;
                                jArr[i16] = gVar.b(5) + 1;
                            } else if (gVar.a()) {
                                i16 = i29;
                                jArr[i16] = gVar.b(5) + 1;
                            } else {
                                i16 = i29;
                                jArr[i16] = 0;
                            }
                            i29 = i16 + 1;
                            i19 = i19;
                        }
                        i15 = i19;
                    }
                    int i30 = i20;
                    int iB6 = gVar.b(4);
                    if (iB6 > 2) {
                        throw new b0(r.f(iB6, "lookup type greater than 2 not decodable: "));
                    }
                    if (iB6 == 1 || iB6 == 2) {
                        gVar.c(32);
                        gVar.c(32);
                        int iB7 = gVar.b(4) + 1;
                        gVar.c(1);
                        gVar.c((int) ((iB6 == 1 ? iB2 != 0 ? (long) Math.floor(Math.pow(iB3, 1.0d / ((double) iB2))) : 0L : iB3 * iB2) * ((long) iB7)));
                    } else {
                        bArr = bArr;
                    }
                    i20 = i30 + 1;
                    j16 = j16;
                    i19 = i15;
                    bArr = bArr;
                }
                j14 = j16;
                int i31 = i19;
                byte[] bArr2 = bArr;
                int i32 = 6;
                int iB8 = gVar.b(6) + 1;
                for (int i33 = 0; i33 < iB8; i33++) {
                    if (gVar.b(16) != 0) {
                        throw new b0("placeholder of time domain transforms not zeroed out");
                    }
                }
                int i34 = 1;
                int iB9 = gVar.b(6) + 1;
                int i35 = 0;
                while (i35 < iB9) {
                    int iB10 = gVar.b(16);
                    if (iB10 == 0) {
                        i13 = iB9;
                        int i36 = 8;
                        gVar.c(8);
                        gVar.c(16);
                        gVar.c(16);
                        gVar.c(6);
                        gVar.c(8);
                        int iB11 = gVar.b(4) + 1;
                        int i37 = 0;
                        while (i37 < iB11) {
                            gVar.c(i36);
                            i37++;
                            i36 = 8;
                        }
                    } else {
                        if (iB10 != i34) {
                            throw new b0(r.f(iB10, "floor type greater than 1 not decodable: "));
                        }
                        int iB12 = gVar.b(5);
                        int[] iArr = new int[iB12];
                        int i38 = -1;
                        for (int i39 = 0; i39 < iB12; i39++) {
                            int iB13 = gVar.b(4);
                            iArr[i39] = iB13;
                            if (iB13 > i38) {
                                i38 = iB13;
                            }
                        }
                        int i40 = i38 + 1;
                        int[] iArr2 = new int[i40];
                        int i41 = 0;
                        while (i41 < i40) {
                            iArr2[i41] = gVar.b(3) + 1;
                            int i42 = 1;
                            int iB14 = gVar.b(2);
                            if (iB14 > 0) {
                                gVar.c(8);
                            }
                            int i43 = 0;
                            while (true) {
                                i14 = iB9;
                                if (i43 < (i42 << iB14)) {
                                    gVar.c(8);
                                    i43++;
                                    iB9 = i14;
                                    i42 = 1;
                                }
                            }
                            i41++;
                            iB9 = i14;
                        }
                        i13 = iB9;
                        gVar.c(2);
                        int iB15 = gVar.b(4);
                        int i44 = 0;
                        int i45 = 0;
                        for (int i46 = 0; i46 < iB12; i46++) {
                            i44 += iArr2[iArr[i46]];
                            while (i45 < i44) {
                                gVar.c(iB15);
                                i45++;
                            }
                        }
                    }
                    i35++;
                    iB9 = i13;
                    i32 = 6;
                    i34 = 1;
                }
                int i47 = 1;
                int iB16 = gVar.b(i32) + 1;
                int i48 = 0;
                while (i48 < iB16) {
                    if (gVar.b(16) > 2) {
                        throw new b0("residueType greater than 2 is not decodable");
                    }
                    gVar.c(24);
                    gVar.c(24);
                    gVar.c(24);
                    int iB17 = gVar.b(i32) + i47;
                    int i49 = 8;
                    gVar.c(8);
                    int[] iArr3 = new int[iB17];
                    for (int i50 = 0; i50 < iB17; i50++) {
                        iArr3[i50] = ((gVar.a() ? gVar.b(5) : 0) * 8) + gVar.b(3);
                    }
                    int i51 = 0;
                    while (i51 < iB17) {
                        int i52 = 0;
                        while (i52 < i49) {
                            if ((iArr3[i51] & (1 << i52)) != 0) {
                                gVar.c(i49);
                            }
                            i52++;
                            i49 = 8;
                        }
                        i51++;
                        i49 = 8;
                    }
                    i48++;
                    i32 = 6;
                    i47 = 1;
                }
                int iB18 = gVar.b(i32) + 1;
                int i53 = 0;
                while (i53 < iB18) {
                    int iB19 = gVar.b(16);
                    if (iB19 != 0) {
                        Log.e("VorbisUtil", "mapping type other than 0 not supported: " + iB19);
                        i12 = i31;
                    } else {
                        if (gVar.a()) {
                            i11 = 1;
                            iB = gVar.b(4) + 1;
                        } else {
                            i11 = 1;
                            iB = 1;
                        }
                        if (gVar.a()) {
                            int iB20 = gVar.b(8) + i11;
                            for (int i54 = 0; i54 < iB20; i54++) {
                                int i55 = i31 - 1;
                                int i56 = 0;
                                for (int i57 = i55; i57 > 0; i57 >>>= 1) {
                                    i56++;
                                }
                                gVar.c(i56);
                                int i58 = 0;
                                while (i55 > 0) {
                                    i58++;
                                    i55 >>>= 1;
                                }
                                gVar.c(i58);
                            }
                        }
                        if (gVar.b(2) != 0) {
                            throw new b0("to reserved bits must be zero after mapping coupling steps");
                        }
                        i12 = i31;
                        if (iB > 1) {
                            for (int i59 = 0; i59 < i12; i59++) {
                                gVar.c(4);
                            }
                        }
                        for (int i60 = 0; i60 < iB; i60++) {
                            gVar.c(8);
                            gVar.c(8);
                            gVar.c(8);
                        }
                    }
                    i53++;
                    i31 = i12;
                }
                int iB21 = gVar.b(6);
                int i61 = iB21 + 1;
                i.b[] bVarArr = new i.b[i61];
                for (int i62 = 0; i62 < i61; i62++) {
                    boolean zA2 = gVar.a();
                    gVar.b(16);
                    gVar.b(16);
                    gVar.b(8);
                    bVarArr[i62] = new i.b(zA2);
                }
                if (!gVar.a()) {
                    throw new b0("framing bit after modes not set as expected");
                }
                int i63 = 0;
                while (iB21 > 0) {
                    i63++;
                    iB21 >>>= 1;
                }
                mVar2.t();
                this.f28092f = new a(this.f28097l, bArr2, bVarArr, i63);
                this.f28100o = bVar.f24215c;
                this.f28087e.d(this);
                if (this.f28099n != -1) {
                    jVar.f24265a = Math.max(0L, j14 - 8000);
                    return 1;
                }
            } else {
                j14 = j16;
                dVar = dVar;
            }
            if (this.f28099n == -1) {
                j15 = -1;
            } else {
                e.b bVar3 = cVar.f28066a;
                a1.h.d(j14 != -1);
                e.c(bVar);
                boolean z10 = false;
                bVar3.f28078a = 0;
                bVar3.f28079b = 0L;
                bVar3.f28080c = 0;
                bVar3.f28081d = 0;
                bVar3.f28082e = 0;
                while ((bVar3.f28078a & 4) != 4 && bVar.f24215c < j14) {
                    e.b(bVar, bVar3, cVar.f28067b, z10);
                    bVar.f(bVar3.f28081d + bVar3.f28082e);
                    z10 = false;
                }
                j15 = bVar3.f28079b;
            }
            this.f28101p = j15;
            ArrayList arrayList = new ArrayList();
            arrayList.add(this.f28092f.f28103a.f28113f);
            arrayList.add(this.f28092f.f28104b);
            long j18 = this.f28099n == -1 ? -1L : (this.f28101p * 1000000) / this.f28092f.f28103a.f28109b;
            this.f28102q = j18;
            i4.m mVar3 = this.f28086d;
            i.c cVar2 = this.f28092f.f28103a;
            mVar3.h(MediaFormat.f(null, "audio/vorbis", cVar2.f28110c, 65025, j18, cVar2.f28108a, (int) cVar2.f28109b, arrayList, null, -1));
            long j19 = this.f28099n;
            if (j19 != -1) {
                long j20 = j19 - this.f28100o;
                long j21 = this.f28101p;
                dVar.getClass();
                a1.h.d(j20 > 0 && j21 > 0);
                dVar.f28073c = j20;
                dVar.f28074d = j21;
                jVar.f24265a = this.f28100o;
                return 1;
            }
        } else {
            dVar = dVar;
        }
        if (!this.f28095i && this.f28096k > -1) {
            e.c(bVar);
            long j22 = this.f28096k;
            e.b bVar4 = dVar.f28071a;
            if (dVar.f28073c != -1) {
                j = 0;
                boolean z11 = dVar.f28074d != 0;
                a1.h.f(z11);
                e.b(bVar, bVar4, dVar.f28072b, false);
                j10 = j22 - bVar4.f28079b;
                if (j10 > j || j10 > 72000) {
                    int i64 = bVar4.f28082e + bVar4.f28081d;
                    if (j10 <= j) {
                        i10 = 2;
                    } else {
                        i10 = 1;
                    }
                    j11 = ((j10 * dVar.f28073c) / dVar.f28074d) + (bVar.f24215c - ((long) (i64 * i10)));
                } else {
                    bVar.f24217e = 0;
                    j11 = -1;
                }
                if (j11 != -1) {
                    jVar.f24265a = j11;
                    return 1;
                }
                j12 = this.f28096k;
                cVar.getClass();
                e.c(bVar);
                bVar2 = cVar.f28066a;
                mVar = cVar.f28067b;
                e.b(bVar, bVar2, mVar, false);
                while (bVar2.f28079b < j12) {
                    bVar.f(bVar2.f28081d + bVar2.f28082e);
                    cVar.f28070e = bVar2.f28079b;
                    e.b(bVar, bVar2, mVar, false);
                }
                j13 = cVar.f28070e;
                if (j13 != 0) {
                    throw new b0();
                }
                bVar.f24217e = 0;
                cVar.f28070e = 0L;
                cVar.f28069d = -1;
                this.f28094h = j13;
                this.f28093g = this.f28097l.f28111d;
                this.f28095i = true;
            } else {
                j = 0;
            }
            a1.h.f(z11);
            e.b(bVar, bVar4, dVar.f28072b, false);
            j10 = j22 - bVar4.f28079b;
            if (j10 > j) {
                int i65 = bVar4.f28082e + bVar4.f28081d;
                if (j10 <= j) {
                    i10 = 2;
                } else {
                    i10 = 1;
                }
                j11 = ((j10 * dVar.f28073c) / dVar.f28074d) + (bVar.f24215c - ((long) (i65 * i10)));
            } else {
                int i66 = bVar4.f28082e + bVar4.f28081d;
                if (j10 <= j) {
                    i10 = 2;
                } else {
                    i10 = 1;
                }
                j11 = ((j10 * dVar.f28073c) / dVar.f28074d) + (bVar.f24215c - ((long) (i66 * i10)));
            }
            if (j11 != -1) {
                jVar.f24265a = j11;
                return 1;
            }
            j12 = this.f28096k;
            cVar.getClass();
            e.c(bVar);
            bVar2 = cVar.f28066a;
            mVar = cVar.f28067b;
            e.b(bVar, bVar2, mVar, false);
            while (bVar2.f28079b < j12) {
                bVar.f(bVar2.f28081d + bVar2.f28082e);
                cVar.f28070e = bVar2.f28079b;
                e.b(bVar, bVar2, mVar, false);
            }
            j13 = cVar.f28070e;
            if (j13 != 0) {
                throw new b0();
            }
            bVar.f24217e = 0;
            cVar.f28070e = 0L;
            cVar.f28069d = -1;
            this.f28094h = j13;
            this.f28093g = this.f28097l.f28111d;
            this.f28095i = true;
        }
        if (!cVar.a(bVar, mVar2)) {
            return -1;
        }
        byte b10 = mVar2.f4523a[0];
        if ((b10 & 1) != 1) {
            a aVar = this.f28092f;
            int i67 = aVar.f28106d;
            i.c cVar3 = aVar.f28103a;
            int i68 = e.f28075a;
            int i69 = !aVar.f28105c[(b10 >> 1) & (SnappyFramed.STREAM_IDENTIFIER_FLAG >>> (8 - i67))].f28107a ? cVar3.f28111d : cVar3.f28112e;
            long j23 = this.f28095i ? (this.f28093g + i69) / 4 : 0;
            if (this.f28094h + j23 >= this.f28096k) {
                mVar2.v(mVar2.f4525c + 4);
                byte[] bArr3 = mVar2.f4523a;
                int i70 = mVar2.f4525c;
                bArr3[i70 - 4] = (byte) (j23 & 255);
                bArr3[i70 - 3] = (byte) ((j23 >>> 8) & 255);
                bArr3[i70 - 2] = (byte) ((j23 >>> 16) & 255);
                bArr3[i70 - 1] = (byte) (255 & (j23 >>> 24));
                long j24 = (this.f28094h * 1000000) / this.f28092f.f28103a.f28109b;
                this.f28086d.i(i70, mVar2);
                this.f28086d.g(j24, 1, mVar2.f4525c, 0, null);
                this.f28096k = -1L;
            }
            this.f28095i = true;
            this.f28094h += j23;
            this.f28093g = i69;
        }
        mVar2.t();
        return 0;
    }

    @Override // i4.l
    public final boolean c() {
        return (this.f28092f == null || this.f28099n == -1) ? false : true;
    }

    @Override // m4.f
    public final void e() {
        super.e();
        this.f28093g = 0;
        this.f28094h = 0L;
        this.f28095i = false;
    }

    @Override // i4.l
    public final long h(long j) {
        if (j == 0) {
            this.f28096k = -1L;
            return this.f28100o;
        }
        this.f28096k = (this.f28092f.f28103a.f28109b * j) / 1000000;
        long j10 = this.f28100o;
        return Math.max(j10, (((this.f28099n - j10) * j) / this.f28102q) - 4000);
    }
}
