package k4;

import android.util.Pair;
import b5.j;
import b5.m;
import b5.r;
import c4.b0;
import com.ctc.wstx.io.CharsetNames;
import com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector;
import com.google.android.exoplayer.MediaFormat;
import i4.f;
import i4.i;
import i4.l;
import java.io.EOFException;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class c implements i4.e {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int f26210m = r.g("Xing");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f26211n = r.g("Info");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f26212o = r.g("VBRI");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26213b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f26214c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f26215d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f26216e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public i4.m f26217f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f26218g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f26219h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f26220i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f26221k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f26222l;

    public interface a extends l {
        long a(long j);

        long d();
    }

    public c() {
        this(-1L);
    }

    public c(long j) {
        this.f26213b = j;
        this.f26214c = new m(4);
        this.f26215d = new j();
        this.j = -1L;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0165  */
    /* JADX WARN: Code duplicated, block: B:103:0x016f  */
    /* JADX WARN: Code duplicated, block: B:106:0x0181 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:107:0x0183  */
    /* JADX WARN: Code duplicated, block: B:108:0x0188  */
    /* JADX WARN: Code duplicated, block: B:127:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:129:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:130:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:132:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:137:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:190:0x0204 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:191:0x01f1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:192:0x0160 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:196:0x0130 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:200:0x015d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:201:0x016d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:202:0x016d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:208:0x0125 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x012a  */
    /* JADX WARN: Code duplicated, block: B:88:0x0136  */
    public final boolean a(i4.b bVar, boolean z10) throws InterruptedException, IOException {
        int i10;
        int i11;
        int iA;
        int iM;
        Pair pairCreate;
        String strL;
        int iQ;
        int iP;
        int iN;
        Charset[] charsetArr;
        String[] strArrSplit;
        String strL2;
        int iQ2;
        bVar.f24217e = 0;
        int i12 = 4;
        if (bVar.f24215c == 0) {
            int i13 = b.f26208a;
            int i14 = 10;
            m mVar = new m(10);
            i iVarA = null;
            int i15 = 0;
            while (true) {
                bVar.b(mVar.f4523a, 0, i14, false);
                mVar.w(0);
                if (mVar.p() != b.f26208a) {
                    break;
                }
                int iN2 = mVar.n();
                int iN3 = mVar.n();
                int iN4 = mVar.n();
                int iM2 = mVar.m();
                if (iVarA != null || iN3 == 255 || iN2 < 2 || iN2 > i12 || iM2 > 3145728 || ((iN2 == 2 && !((iN4 & 63) == 0 && (iN4 & 64) == 0)) || ((iN2 == 3 && (iN4 & 31) != 0) || (iN2 == i12 && (iN4 & 15) != 0)))) {
                    bVar.a(iM2, false);
                } else {
                    byte[] bArr = new byte[iM2];
                    bVar.b(bArr, 0, iM2, false);
                    m mVar2 = new m(bArr);
                    if (iN2 != i12) {
                        if ((iN4 & 128) != 0) {
                            int i16 = iM2;
                            int i17 = 0;
                            while (true) {
                                int i18 = i17 + 1;
                                if (i18 >= i16) {
                                    break;
                                }
                                if ((bArr[i17] & 255) == 255 && bArr[i18] == 0) {
                                    System.arraycopy(bArr, i17 + 2, bArr, i18, (i16 - i17) - 2);
                                    i16--;
                                }
                                i17 = i18;
                            }
                            mVar2.v(i16);
                        }
                    } else if (b.a(mVar2, false)) {
                        b.b(mVar2, false);
                    } else if (b.a(mVar2, true)) {
                        b.b(mVar2, true);
                    }
                    mVar2.w(0);
                    if (iN2 != 3 || (iN4 & 64) == 0) {
                        if (iN2 == 4 && (iN4 & 64) != 0) {
                            if (mVar2.a() >= 4 && (iM = mVar2.m()) >= 6 && iM <= mVar2.a() + 4) {
                                mVar2.w(iM);
                            } else {
                                iVarA = null;
                            }
                        }
                        while (true) {
                            if (iN2 == 2) {
                                if (mVar2.a() < 10) {
                                    strL = mVar2.l(4, Charset.forName(CharsetNames.CS_US_ASCII));
                                    if (strL.equals("\u0000\u0000\u0000\u0000")) {
                                        if (iN2 == 4) {
                                            iQ = mVar2.m();
                                        } else {
                                            iQ = mVar2.q();
                                        }
                                        if (iQ == 0 && iQ <= mVar2.a() - 2) {
                                            int iS = mVar2.s();
                                            if ((iN2 != 4 || (iS & 12) == 0) && ((iN2 != 3 || (iS & 192) == 0) && strL.equals("COMM"))) {
                                                iP = iQ;
                                                iN = mVar2.n();
                                                if (iN >= 0) {
                                                    charsetArr = b.f26209b;
                                                    if (iN < charsetArr.length) {
                                                        strArrSplit = mVar2.l(iP - 1, charsetArr[iN]).split(PossibleNamesCollector.MAGIC);
                                                        if (strArrSplit.length == 2) {
                                                            pairCreate = Pair.create(strArrSplit[0], strArrSplit[1]);
                                                        }
                                                    }
                                                    pairCreate = null;
                                                }
                                                if (pairCreate == null) {
                                                    iVarA = null;
                                                    break;
                                                    break;
                                                }
                                                if (((String) pairCreate.first).length() <= 3) {
                                                    continue;
                                                }
                                            } else {
                                                iP = iQ;
                                                mVar2.x(iP);
                                            }
                                        }
                                        pairCreate = null;
                                        if (pairCreate == null) {
                                            iVarA = null;
                                            break;
                                            break;
                                        }
                                        if (((String) pairCreate.first).length() <= 3) {
                                            continue;
                                        }
                                    }
                                }
                                pairCreate = null;
                                if (pairCreate == null) {
                                    iVarA = null;
                                    break;
                                    break;
                                }
                                if (((String) pairCreate.first).length() <= 3) {
                                    continue;
                                }
                            } else {
                                if (mVar2.a() < 6) {
                                    strL2 = mVar2.l(3, Charset.forName(CharsetNames.CS_US_ASCII));
                                    if (!strL2.equals("\u0000\u0000\u0000") && (iP = mVar2.p()) != 0 && iP <= mVar2.a()) {
                                        if (strL2.equals("COM")) {
                                            iN = mVar2.n();
                                            if (iN >= 0) {
                                                charsetArr = b.f26209b;
                                                if (iN < charsetArr.length) {
                                                    strArrSplit = mVar2.l(iP - 1, charsetArr[iN]).split(PossibleNamesCollector.MAGIC);
                                                    if (strArrSplit.length == 2) {
                                                        pairCreate = Pair.create(strArrSplit[0], strArrSplit[1]);
                                                    }
                                                }
                                                pairCreate = null;
                                            } else {
                                                pairCreate = null;
                                            }
                                            if (pairCreate == null) {
                                                iVarA = null;
                                                break;
                                            }
                                            if (((String) pairCreate.first).length() <= 3 && (iVarA = i.a(((String) pairCreate.first).substring(3), (String) pairCreate.second)) != null) {
                                                break;
                                            }
                                        } else {
                                            mVar2.x(iP);
                                        }
                                    }
                                }
                                pairCreate = null;
                                if (pairCreate == null) {
                                    iVarA = null;
                                    break;
                                    break;
                                }
                                if (((String) pairCreate.first).length() <= 3) {
                                    continue;
                                }
                            }
                        }
                    } else {
                        if (mVar2.a() >= 4 && (iQ2 = mVar2.q()) <= mVar2.a()) {
                            if (iQ2 >= 6) {
                                mVar2.x(2);
                                int iQ3 = mVar2.q();
                                mVar2.w(4);
                                mVar2.v(mVar2.f4525c - iQ3);
                                if (mVar2.a() < iQ2) {
                                }
                            }
                            mVar2.x(iQ2);
                            while (true) {
                                if (iN2 == 2) {
                                    if (mVar2.a() < 10) {
                                        strL = mVar2.l(4, Charset.forName(CharsetNames.CS_US_ASCII));
                                        if (strL.equals("\u0000\u0000\u0000\u0000")) {
                                            if (iN2 == 4) {
                                                iQ = mVar2.m();
                                            } else {
                                                iQ = mVar2.q();
                                            }
                                            if (iQ == 0) {
                                            }
                                            pairCreate = null;
                                            if (pairCreate == null) {
                                                iVarA = null;
                                                break;
                                                break;
                                            }
                                            if (((String) pairCreate.first).length() <= 3) {
                                                continue;
                                            }
                                        }
                                    }
                                    pairCreate = null;
                                    if (pairCreate == null) {
                                        iVarA = null;
                                        break;
                                        break;
                                    }
                                    if (((String) pairCreate.first).length() <= 3) {
                                        continue;
                                    }
                                } else {
                                    if (mVar2.a() < 6) {
                                        strL2 = mVar2.l(3, Charset.forName(CharsetNames.CS_US_ASCII));
                                        if (!strL2.equals("\u0000\u0000\u0000")) {
                                            if (strL2.equals("COM")) {
                                                iN = mVar2.n();
                                                if (iN >= 0) {
                                                    charsetArr = b.f26209b;
                                                    if (iN < charsetArr.length) {
                                                        strArrSplit = mVar2.l(iP - 1, charsetArr[iN]).split(PossibleNamesCollector.MAGIC);
                                                        if (strArrSplit.length == 2) {
                                                            pairCreate = Pair.create(strArrSplit[0], strArrSplit[1]);
                                                        }
                                                    }
                                                    pairCreate = null;
                                                } else {
                                                    pairCreate = null;
                                                }
                                                if (pairCreate == null) {
                                                    iVarA = null;
                                                    break;
                                                    break;
                                                }
                                                if (((String) pairCreate.first).length() <= 3) {
                                                    continue;
                                                }
                                            } else {
                                                mVar2.x(iP);
                                            }
                                        }
                                    }
                                    pairCreate = null;
                                    if (pairCreate == null) {
                                        iVarA = null;
                                        break;
                                        break;
                                    }
                                    if (((String) pairCreate.first).length() <= 3) {
                                        continue;
                                    }
                                }
                            }
                        }
                        iVarA = null;
                    }
                }
                i15 += iM2 + 10;
                i14 = 10;
                i12 = 4;
            }
            bVar.f24217e = 0;
            bVar.a(i15, false);
            this.f26219h = iVarA;
            i11 = (int) (bVar.f24215c + ((long) bVar.f24217e));
            if (!z10) {
                bVar.f(i11);
            }
            i10 = 0;
        } else {
            i10 = 0;
            i11 = 0;
        }
        int i19 = 0;
        int i20 = 0;
        while (true) {
            if (z10 && i10 == 4096) {
                break;
            }
            if (!z10 && i10 == 131072) {
                throw new b0("Searched too many bytes.");
            }
            m mVar3 = this.f26214c;
            if (!bVar.b(mVar3.f4523a, 0, 4, true)) {
                break;
            }
            mVar3.w(0);
            int iE = mVar3.e();
            if ((i19 == 0 || (iE & (-128000)) == ((-128000) & i19)) && (iA = j.a(iE)) != -1) {
                i20++;
                if (i20 == 1) {
                    j.b(iE, this.f26215d);
                    i19 = iE;
                } else if (i20 == 4) {
                    if (z10) {
                        bVar.f(i11 + i10);
                    } else {
                        bVar.f24217e = 0;
                    }
                    this.f26218g = i19;
                    return true;
                }
                bVar.a(iA - 4, false);
            } else {
                i10++;
                if (z10) {
                    bVar.f24217e = 0;
                    bVar.a(i11 + i10, false);
                } else {
                    bVar.f(1);
                }
                i19 = 0;
                i20 = 0;
            }
        }
        return false;
    }

    @Override // i4.e
    public final void b() {
        this.f26218g = 0;
        this.f26221k = 0L;
        this.j = -1L;
        this.f26222l = 0;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        return a(bVar, true);
    }

    @Override // i4.e
    public final void f(f fVar) {
        this.f26216e = fVar;
        this.f26217f = fVar.k(0);
        fVar.e();
    }

    /* JADX WARN: Code duplicated, block: B:121:0x02ba  */
    /* JADX WARN: Code duplicated, block: B:124:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:15:0x0046  */
    /* JADX WARN: Code duplicated, block: B:62:0x0131  */
    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        boolean zA;
        long j;
        long j10;
        long j11;
        int iJ;
        int i10;
        boolean zA2;
        int i11;
        int iE;
        long j12;
        e eVar;
        int iQ;
        e eVar2;
        long j13;
        d dVar;
        int iN;
        long j14;
        long jMin;
        if (this.f26218g == 0) {
            try {
                zA = a(bVar, false);
            } catch (EOFException unused) {
                zA = false;
            }
            if (!zA) {
                return -1;
            }
        }
        a aVar = this.f26220i;
        int i12 = 1;
        m mVar = this.f26214c;
        j jVar2 = this.f26215d;
        if (aVar == null) {
            m mVar2 = new m(jVar2.f4498c);
            j = -1;
            bVar.b(mVar2.f4523a, 0, jVar2.f4498c, false);
            long j15 = bVar.f24215c;
            j10 = 1000000;
            long j16 = bVar.f24214b;
            int i13 = jVar2.f4496a & 1;
            j11 = 0;
            int i14 = jVar2.f4500e;
            if (i13 != 0) {
                if (i14 != 1) {
                    i11 = 36;
                } else {
                    i11 = 21;
                }
            } else if (i14 != 1) {
                i11 = 21;
            } else {
                i11 = 13;
            }
            if (mVar2.f4525c >= i11 + 4) {
                mVar2.w(i11);
                iE = mVar2.e();
            } else {
                iE = 0;
            }
            if (iE == f26210m || iE == f26211n) {
                int i15 = jVar2.f4502g;
                int i16 = jVar2.f4499d;
                long j17 = j15 + ((long) jVar2.f4498c);
                int iE2 = mVar2.e();
                if ((iE2 & 1) != 1 || (iQ = mVar2.q()) == 0) {
                    j12 = j16;
                    eVar = null;
                } else {
                    long jM = r.m(iQ, ((long) i15) * 1000000, i16);
                    if ((iE2 & 6) != 6) {
                        j12 = j16;
                        eVar2 = new e(j17, jM, j12, null, 0L, 0);
                    } else {
                        j12 = j16;
                        long jQ = mVar2.q();
                        mVar2.x(1);
                        long[] jArr = new long[99];
                        for (int i17 = 0; i17 < 99; i17++) {
                            jArr[i17] = mVar2.n();
                        }
                        eVar2 = new e(j17, jM, j12, jArr, jQ, jVar2.f4498c);
                    }
                    eVar = eVar2;
                }
                this.f26220i = eVar;
                if (eVar != null && this.f26219h == null) {
                    bVar.f24217e = 0;
                    bVar.a(i11 + 141, false);
                    bVar.b(mVar.f4523a, 0, 3, false);
                    mVar.w(0);
                    int iP = mVar.p();
                    Pattern pattern = i.f24262c;
                    int i18 = iP >> 12;
                    int i19 = iP & 4095;
                    this.f26219h = (i18 == 0 && i19 == 0) ? null : new i(i18, i19);
                }
                bVar.f(jVar2.f4498c);
            } else if (mVar2.f4525c >= 40) {
                mVar2.w(36);
                if (mVar2.e() == f26212o) {
                    mVar2.x(10);
                    int iE3 = mVar2.e();
                    if (iE3 <= 0) {
                        j13 = j16;
                    } else {
                        int i20 = jVar2.f4499d;
                        long j18 = j16;
                        long jM2 = r.m(iE3, ((long) (i20 >= 32000 ? 1152 : 576)) * 1000000, i20);
                        int iS = mVar2.s();
                        int iS2 = mVar2.s();
                        int iS3 = mVar2.s();
                        mVar2.x(2);
                        long j19 = j15 + ((long) jVar2.f4498c);
                        int i21 = iS + 1;
                        long[] jArr2 = new long[i21];
                        long[] jArr3 = new long[i21];
                        jArr2[0] = 0;
                        jArr3[0] = j19;
                        int i22 = 1;
                        while (true) {
                            if (i22 >= i21) {
                                j13 = j18;
                                dVar = new d(jM2, jArr2, jArr3);
                                break;
                            }
                            if (iS3 == i12) {
                                iN = mVar2.n();
                            } else if (iS3 == 2) {
                                iN = mVar2.s();
                            } else if (iS3 == 3) {
                                iN = mVar2.p();
                            } else if (iS3 != 4) {
                                j13 = j18;
                            } else {
                                iN = mVar2.q();
                            }
                            int i23 = iN * iS2;
                            int i24 = iS3;
                            j19 += (long) i23;
                            int i25 = i21;
                            int i26 = i22;
                            jArr2[i26] = (((long) i22) * jM2) / ((long) iS);
                            if (j18 == -1) {
                                jMin = j19;
                                j14 = j18;
                            } else {
                                j14 = j18;
                                jMin = Math.min(j14, j19);
                            }
                            jArr3[i26] = jMin;
                            j18 = j14;
                            i22 = i26 + 1;
                            iS3 = i24;
                            i21 = i25;
                            i12 = 1;
                        }
                        this.f26220i = dVar;
                        bVar.f(jVar2.f4498c);
                        j12 = j13;
                    }
                    dVar = null;
                    this.f26220i = dVar;
                    bVar.f(jVar2.f4498c);
                    j12 = j13;
                } else {
                    j12 = j16;
                }
            } else {
                j12 = j16;
            }
            if (this.f26220i == null) {
                bVar.f24217e = 0;
                bVar.b(mVar.f4523a, 0, 4, false);
                mVar.w(0);
                j.b(mVar.e(), jVar2);
                this.f26220i = new k4.a(jVar2.f4501f, bVar.f24215c, j12);
            }
            this.f26216e.d(this.f26220i);
            MediaFormat mediaFormatF = MediaFormat.f(null, jVar2.f4497b, -1, 4096, this.f26220i.d(), jVar2.f4500e, jVar2.f4499d, null, null, -1);
            i iVar = this.f26219h;
            if (iVar != null) {
                mediaFormatF = mediaFormatF.c(iVar.f24263a, iVar.f24264b);
            }
            this.f26217f.h(mediaFormatF);
        } else {
            j = -1;
            j10 = 1000000;
            j11 = 0;
        }
        if (this.f26222l == 0) {
            bVar.f24217e = 0;
            if (bVar.b(mVar.f4523a, 0, 4, true)) {
                mVar.w(0);
                int iE4 = mVar.e();
                if ((iE4 & (-128000)) != ((-128000) & this.f26218g) || j.a(iE4) == -1) {
                    this.f26218g = 0;
                    bVar.f(1);
                    try {
                        zA2 = a(bVar, false);
                    } catch (EOFException unused2) {
                        zA2 = false;
                    }
                } else {
                    j.b(iE4, jVar2);
                    zA2 = true;
                }
            } else {
                zA2 = false;
            }
            if (zA2) {
                if (this.j == j) {
                    this.j = this.f26220i.a(bVar.f24215c);
                    long j20 = this.f26213b;
                    if (j20 != j) {
                        this.j = (j20 - this.f26220i.a(j11)) + this.j;
                    }
                }
                this.f26222l = jVar2.f4498c;
                iJ = this.f26217f.j(bVar, this.f26222l, true);
                if (iJ != -1) {
                    i10 = this.f26222l - iJ;
                    this.f26222l = i10;
                    if (i10 <= 0) {
                        this.f26217f.g(((this.f26221k * j10) / ((long) jVar2.f4499d)) + this.j, 1, jVar2.f4498c, 0, null);
                        this.f26221k += (long) jVar2.f4502g;
                        this.f26222l = 0;
                    }
                    return 0;
                }
            }
        } else {
            iJ = this.f26217f.j(bVar, this.f26222l, true);
            if (iJ != -1) {
                i10 = this.f26222l - iJ;
                this.f26222l = i10;
                if (i10 <= 0) {
                    this.f26217f.g(((this.f26221k * j10) / ((long) jVar2.f4499d)) + this.j, 1, jVar2.f4498c, 0, null);
                    this.f26221k += (long) jVar2.f4502g;
                    this.f26222l = 0;
                }
                return 0;
            }
        }
        return -1;
    }
}
