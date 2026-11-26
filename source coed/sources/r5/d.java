package r5;

import c5.c1;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.id3.MlltFrame;
import com.google.android.exoplayer2.metadata.id3.TextInformationFrame;
import d7.j0;
import d7.p;
import d7.x;
import java.io.EOFException;
import java.io.IOException;
import l5.h;
import l5.i;
import l5.j;
import l5.q;
import l5.r;
import l5.t;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class d implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f32017a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f32018b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f32019c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e5.x.a f32020d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final q f32021e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final r f32022f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final l5.g f32023g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j f32024h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public w f32025i;
    public w j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f32026k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Metadata f32027l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f32028m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f32029n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f32030o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f32031p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public e f32032q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f32033r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f32034s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f32035t;

    public d(int i10) {
        this(i10, -9223372036854775807L);
    }

    public d(int i10, long j) {
        this.f32017a = i10;
        this.f32018b = j;
        this.f32019c = new x(10);
        this.f32020d = new e5.x.a();
        this.f32021e = new q();
        this.f32028m = -9223372036854775807L;
        this.f32022f = new r();
        l5.g gVar = new l5.g();
        this.f32023g = gVar;
        this.j = gVar;
    }

    public final a a(i iVar) throws IOException {
        x xVar = this.f32019c;
        iVar.f(0, xVar.f21581a, 4);
        xVar.A(0);
        int iD = xVar.d();
        e5.x.a aVar = this.f32020d;
        aVar.a(iD);
        return new a(iVar.getLength(), iVar.getPosition(), aVar.f22336f, aVar.f22333c);
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f32026k = 0;
        this.f32028m = -9223372036854775807L;
        this.f32029n = 0L;
        this.f32031p = 0;
        this.f32035t = j10;
        e eVar = this.f32032q;
        if (!(eVar instanceof b) || ((b) eVar).b(j10)) {
            return;
        }
        this.f32034s = true;
        this.j = this.f32023g;
    }

    public final boolean c(i iVar) throws IOException {
        e eVar = this.f32032q;
        if (eVar != null) {
            long jH = eVar.h();
            if (jH == -1 || iVar.i() <= jH - 4) {
            }
            return true;
        }
        try {
            return !iVar.b(this.f32019c.f21581a, 0, 4, true);
        } catch (EOFException unused) {
        }
    }

    public final boolean d(i iVar, boolean z10) throws Throwable {
        int i10;
        int i11;
        int iA;
        int i12 = z10 ? 32768 : InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID;
        iVar.d();
        if (iVar.getPosition() == 0) {
            x xVar = this.f32022f.f27358a;
            Metadata metadataS = null;
            int i13 = 0;
            while (true) {
                try {
                    iVar.f(0, xVar.f21581a, 10);
                    xVar.A(0);
                    if (xVar.s() != 4801587) {
                        break;
                    }
                    xVar.B(3);
                    int iP = xVar.p();
                    int i14 = iP + 10;
                    if (metadataS == null) {
                        byte[] bArr = new byte[i14];
                        System.arraycopy(xVar.f21581a, 0, bArr, 0, 10);
                        iVar.f(10, bArr, iP);
                        metadataS = new c6.a(null).s(i14, bArr);
                    } else {
                        iVar.k(iP);
                    }
                    i13 += i14;
                } catch (EOFException unused) {
                }
            }
            iVar.d();
            iVar.k(i13);
            this.f32027l = metadataS;
            if (metadataS != null) {
                this.f32021e.b(metadataS);
            }
            i11 = (int) iVar.i();
            if (!z10) {
                iVar.n(i11);
            }
            i10 = 0;
        } else {
            i10 = 0;
            i11 = 0;
        }
        int i15 = 0;
        int i16 = 0;
        while (true) {
            if (c(iVar)) {
                if (i15 > 0) {
                    break;
                }
                throw new EOFException();
            }
            x xVar2 = this.f32019c;
            xVar2.A(0);
            int iD = xVar2.d();
            if ((i10 == 0 || ((-128000) & iD) == (((long) i10) & (-128000))) && (iA = e5.x.a(iD)) != -1) {
                i15++;
                if (i15 != 1) {
                    if (i15 == 4) {
                        break;
                    }
                } else {
                    this.f32020d.a(iD);
                    i10 = iD;
                }
                iVar.k(iA - 4);
            } else {
                int i17 = i16 + 1;
                if (i16 == i12) {
                    if (z10) {
                        return false;
                    }
                    throw c1.a(null, "Searched too many bytes.");
                }
                if (z10) {
                    iVar.d();
                    iVar.k(i11 + i17);
                } else {
                    iVar.n(1);
                }
                i16 = i17;
                i10 = 0;
                i15 = 0;
            }
        }
        if (z10) {
            iVar.n(i11 + i16);
        } else {
            iVar.d();
        }
        this.f32026k = i10;
        return true;
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f32024h = jVar;
        w wVarB = jVar.b(0, 1);
        this.f32025i = wVarB;
        this.j = wVarB;
        this.f32024h.e();
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        return d(iVar, true);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x022a  */
    /* JADX WARN: Code duplicated, block: B:106:0x023e  */
    /* JADX WARN: Code duplicated, block: B:108:0x0244  */
    /* JADX WARN: Code duplicated, block: B:112:0x0250  */
    /* JADX WARN: Code duplicated, block: B:114:0x0256  */
    /* JADX WARN: Code duplicated, block: B:116:0x025c  */
    /* JADX WARN: Code duplicated, block: B:11:0x0040  */
    /* JADX WARN: Code duplicated, block: B:120:0x0276 A[EDGE_INSN: B:120:0x0276->B:121:0x027b BREAK  A[LOOP:1: B:113:0x0254->B:119:0x0273]] */
    /* JADX WARN: Code duplicated, block: B:123:0x028d A[LOOP:2: B:122:0x028b->B:123:0x028d, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:125:0x02b9 A[LOOP:0: B:107:0x0242->B:125:0x02b9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:126:0x02bc A[EDGE_INSN: B:126:0x02bc->B:127:0x02be BREAK  A[LOOP:0: B:107:0x0242->B:125:0x02b9]] */
    /* JADX WARN: Code duplicated, block: B:129:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:130:0x02cd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:131:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:132:0x02d2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:134:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:13:0x0044  */
    /* JADX WARN: Code duplicated, block: B:142:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:144:0x0328  */
    /* JADX WARN: Code duplicated, block: B:146:0x0337  */
    /* JADX WARN: Code duplicated, block: B:148:0x0341  */
    /* JADX WARN: Code duplicated, block: B:14:0x0047  */
    /* JADX WARN: Code duplicated, block: B:151:0x034a  */
    /* JADX WARN: Code duplicated, block: B:154:0x0355  */
    /* JADX WARN: Code duplicated, block: B:173:0x03dc  */
    /* JADX WARN: Code duplicated, block: B:179:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:17:0x004c  */
    /* JADX WARN: Code duplicated, block: B:180:0x03f5  */
    /* JADX WARN: Code duplicated, block: B:183:0x03fd  */
    /* JADX WARN: Code duplicated, block: B:193:0x02bc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:194:0x024a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:195:0x0276 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:196:0x0268 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:197:0x0273 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:198:0x0273 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:20:0x0061  */
    /* JADX WARN: Code duplicated, block: B:24:0x006d  */
    /* JADX WARN: Code duplicated, block: B:26:0x0073  */
    /* JADX WARN: Code duplicated, block: B:28:0x007c  */
    /* JADX WARN: Code duplicated, block: B:29:0x0080  */
    /* JADX WARN: Code duplicated, block: B:33:0x008b  */
    /* JADX WARN: Code duplicated, block: B:70:0x0187  */
    /* JADX WARN: Code duplicated, block: B:86:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:89:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:93:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:9:0x0026  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws Throwable {
        e5.x.a aVar;
        int i10;
        int i11;
        long j;
        e eVar;
        x xVar;
        x xVar2;
        Throwable th2;
        long j10;
        long position;
        long j11;
        int iE;
        int i12;
        int iD;
        x xVar3;
        int i13;
        int iD2;
        q qVar;
        int iD3;
        e eVarA;
        q qVar2;
        int iT;
        g gVar;
        Metadata metadata;
        long position2;
        c cVar;
        e eVarA2;
        Metadata.Entry[] entryArr;
        int length;
        int i14;
        Metadata.Entry entry;
        MlltFrame mlltFrame;
        int[] iArr;
        long jB;
        int length2;
        long[] jArr;
        long[] jArr2;
        long j12;
        int i15;
        Metadata.Entry[] entryArr2;
        int length3;
        int i16;
        Metadata.Entry entry2;
        TextInformationFrame textInformationFrame;
        q qVar3;
        x xVar4;
        int iQ;
        d7.a.e(this.f32025i);
        int i17 = j0.f21513a;
        int i18 = this.f32026k;
        e5.x.a aVar2 = this.f32020d;
        if (i18 == 0) {
            try {
                d(iVar, false);
                eVar = this.f32032q;
                xVar = this.f32019c;
                if (eVar == null) {
                    xVar3 = new x(aVar2.f22333c);
                    j = 1000000;
                    iVar.f(0, xVar3.f21581a, aVar2.f22333c);
                    i13 = 21;
                    if ((aVar2.f22331a & 1) != 0) {
                        if (aVar2.f22335e != 1) {
                            i13 = 36;
                        }
                    } else if (aVar2.f22335e == 1) {
                        i13 = 13;
                    }
                    th2 = null;
                    j10 = 0;
                    if (xVar3.f21583c >= i13 + 4) {
                        xVar3.A(i13);
                        iD2 = xVar3.d();
                        if (iD2 != 1483304551 && iD2 != 1231971951) {
                            if (xVar3.f21583c >= 40) {
                                xVar3.A(36);
                                if (xVar3.d() == 1447187017) {
                                    iD2 = 1447187017;
                                } else {
                                    iD2 = 0;
                                }
                            } else {
                                iD2 = 0;
                            }
                        }
                    } else if (xVar3.f21583c >= 40) {
                        xVar3.A(36);
                        if (xVar3.d() == 1447187017) {
                            iD2 = 1447187017;
                        } else {
                            iD2 = 0;
                        }
                    } else {
                        iD2 = 0;
                    }
                    qVar = this.f32021e;
                    if (iD2 != 1483304551 || iD2 == 1231971951) {
                        aVar = aVar2;
                        long length4 = iVar.getLength();
                        long position3 = iVar.getPosition();
                        int i19 = aVar.f22337g;
                        int i20 = aVar.f22334d;
                        iD3 = xVar3.d();
                        if ((iD3 & 1) == 1 || (iT = xVar3.t()) == 0) {
                            eVarA = null;
                        } else {
                            long jK = j0.K(iT, ((long) i19) * 1000000, i20);
                            if ((iD3 & 6) != 6) {
                                gVar = new g(position3, aVar.f22333c, jK, -1L, null);
                            } else {
                                long jR = xVar3.r();
                                long[] jArr3 = new long[100];
                                for (int i21 = 0; i21 < 100; i21++) {
                                    jArr3[i21] = xVar3.q();
                                }
                                if (length4 != -1) {
                                    long j13 = position3 + jR;
                                    if (length4 != j13) {
                                        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("XING data size mismatch: ", length4, ", ");
                                        sbD.append(j13);
                                        p.f("XingSeeker", sbD.toString());
                                    }
                                }
                                gVar = new g(position3, aVar.f22333c, jK, jR, jArr3);
                            }
                            eVarA = gVar;
                        }
                        qVar2 = qVar;
                        if (eVarA == null && (qVar2.f27356a == -1 || qVar2.f27357b == -1)) {
                            iVar.d();
                            iVar.k(i13 + 141);
                            xVar2 = xVar;
                            iVar.f(0, xVar2.f21581a, 3);
                            xVar2.A(0);
                            int iS = xVar2.s();
                            int i22 = iS >> 12;
                            int i23 = iS & 4095;
                            if (i22 > 0 || i23 > 0) {
                                qVar2.f27356a = i22;
                                qVar2.f27357b = i23;
                            }
                        } else {
                            xVar2 = xVar;
                        }
                        iVar.n(aVar.f22333c);
                        if (eVarA != null && !eVarA.c() && iD2 == 1231971951) {
                            eVarA = a(iVar);
                        }
                    } else {
                        if (iD2 == 1447187017) {
                            long length5 = iVar.getLength();
                            long position4 = iVar.getPosition();
                            xVar3.B(10);
                            int iD4 = xVar3.d();
                            if (iD4 > 0) {
                                int i24 = aVar2.f22334d;
                                long jK2 = j0.K(iD4, ((long) (i24 >= 32000 ? 1152 : 576)) * 1000000, i24);
                                int iV = xVar3.v();
                                int iV2 = xVar3.v();
                                int iV3 = xVar3.v();
                                xVar3.B(2);
                                aVar = aVar2;
                                qVar3 = qVar;
                                long j14 = ((long) aVar.f22333c) + position4;
                                long[] jArr4 = new long[iV];
                                long[] jArr5 = new long[iV];
                                int i25 = 0;
                                while (true) {
                                    if (i25 >= iV) {
                                        long[] jArr6 = jArr4;
                                        xVar4 = xVar;
                                        if (length5 != -1 && length5 != position4) {
                                            StringBuilder sbD2 = com.applovin.impl.mediation.ads.d.d("VBRI data size mismatch: ", length5, ", ");
                                            sbD2.append(position4);
                                            p.f("VbriSeeker", sbD2.toString());
                                        }
                                        eVarA = new f(jArr6, jArr5, jK2, position4);
                                        break;
                                    }
                                    long[] jArr7 = jArr4;
                                    xVar4 = xVar;
                                    jArr7[i25] = (((long) i25) * jK2) / ((long) iV);
                                    jArr5[i25] = Math.max(position4, j14);
                                    if (iV3 == 1) {
                                        iQ = xVar3.q();
                                    } else if (iV3 == 2) {
                                        iQ = xVar3.v();
                                    } else if (iV3 == 3) {
                                        iQ = xVar3.s();
                                    } else {
                                        if (iV3 != 4) {
                                            eVarA = null;
                                            break;
                                        }
                                        iQ = xVar3.t();
                                    }
                                    position4 += (long) (iQ * iV2);
                                    i25++;
                                    xVar = xVar4;
                                    jArr4 = jArr7;
                                }
                            } else {
                                eVarA = null;
                                aVar = aVar2;
                                qVar3 = qVar;
                                xVar4 = xVar;
                            }
                            iVar.n(aVar.f22333c);
                        } else {
                            aVar = aVar2;
                            qVar3 = qVar;
                            xVar4 = xVar;
                            iVar.d();
                            eVarA = null;
                        }
                        qVar2 = qVar3;
                        xVar2 = xVar4;
                    }
                    metadata = this.f32027l;
                    position2 = iVar.getPosition();
                    if (metadata != null) {
                        cVar = null;
                        break;
                    }
                    entryArr = metadata.f9548a;
                    length = entryArr.length;
                    i14 = 0;
                    while (true) {
                        if (i14 < length) {
                            cVar = null;
                            break;
                        }
                        entry = entryArr[i14];
                        if (entry instanceof MlltFrame) {
                            mlltFrame = (MlltFrame) entry;
                            iArr = mlltFrame.f9617e;
                            if (metadata != null) {
                                jB = -9223372036854775807L;
                                break;
                            }
                            entryArr2 = metadata.f9548a;
                            length3 = entryArr2.length;
                            i16 = 0;
                            while (true) {
                                if (i16 < length3) {
                                    jB = -9223372036854775807L;
                                    break;
                                }
                                entry2 = entryArr2[i16];
                                if (entry2 instanceof TextInformationFrame) {
                                    textInformationFrame = (TextInformationFrame) entry2;
                                    if (textInformationFrame.f9610a.equals("TLEN")) {
                                        jB = c5.f.b(Long.parseLong(textInformationFrame.f9622c));
                                        break;
                                    }
                                }
                                i16++;
                            }
                            length2 = iArr.length;
                            int i26 = length2 + 1;
                            jArr = new long[i26];
                            jArr2 = new long[i26];
                            jArr[0] = position2;
                            jArr2[0] = 0;
                            j12 = 0;
                            i15 = 1;
                            while (i15 <= length2) {
                                int i27 = i15 - 1;
                                long j15 = position2 + ((long) (mlltFrame.f9615c + iArr[i27]));
                                j12 += (long) (mlltFrame.f9616d + mlltFrame.f9618f[i27]);
                                jArr[i15] = j15;
                                jArr2[i15] = j12;
                                i15++;
                                length2 = length2;
                                position2 = j15;
                            }
                            cVar = new c(jB, jArr, jArr2);
                            break;
                        }
                        i14++;
                    }
                    if (this.f32033r) {
                        eVarA2 = new e.a(-9223372036854775807L);
                    } else {
                        if (cVar != null) {
                            eVarA = cVar;
                        } else if (eVarA == null) {
                            eVarA = null;
                        }
                        if (eVarA == null && (eVarA.c() || (this.f32017a & 1) == 0)) {
                            eVarA2 = eVarA;
                        } else {
                            eVarA2 = a(iVar);
                        }
                    }
                    this.f32032q = eVarA2;
                    this.f32024h.a(eVarA2);
                    w wVar = this.j;
                    Format.b bVar = new Format.b();
                    bVar.f9448k = aVar.f22332b;
                    bVar.f9449l = 4096;
                    bVar.f9460x = aVar.f22335e;
                    bVar.f9461y = aVar.f22334d;
                    bVar.A = qVar2.f27356a;
                    bVar.B = qVar2.f27357b;
                    bVar.f9447i = this.f32027l;
                    wVar.b(new Format(bVar));
                    this.f32030o = iVar.getPosition();
                } else {
                    aVar = aVar2;
                    xVar2 = xVar;
                    th2 = null;
                    j = 1000000;
                    j10 = 0;
                    if (this.f32030o != 0) {
                        position = iVar.getPosition();
                        j11 = this.f32030o;
                        if (position < j11) {
                            iVar.n((int) (j11 - position));
                        }
                    }
                }
                if (this.f32031p == 0) {
                    iVar.d();
                    if (c(iVar)) {
                        i10 = -1;
                        i11 = -1;
                    } else {
                        xVar2.A(0);
                        iD = xVar2.d();
                        if (((-128000) & iD) == (((long) this.f32026k) & (-128000)) || e5.x.a(iD) == -1) {
                            iVar.n(1);
                            this.f32026k = 0;
                        } else {
                            aVar.a(iD);
                            if (this.f32028m == -9223372036854775807L) {
                                this.f32028m = this.f32032q.a(iVar.getPosition());
                                long j16 = this.f32018b;
                                if (j16 != -9223372036854775807L) {
                                    this.f32028m = (j16 - this.f32032q.a(j10)) + this.f32028m;
                                }
                            }
                            this.f32031p = aVar.f22333c;
                            e eVar2 = this.f32032q;
                            if (eVar2 instanceof b) {
                                b bVar2 = (b) eVar2;
                                long j17 = (((this.f32029n + ((long) aVar.f22337g)) * j) / ((long) aVar.f22334d)) + this.f32028m;
                                iVar.getPosition();
                                if (!bVar2.b(j17)) {
                                    throw th2;
                                }
                                if (this.f32034s && bVar2.b(this.f32035t)) {
                                    this.f32034s = false;
                                    this.j = this.f32025i;
                                }
                            }
                            iE = this.j.e(iVar, this.f32031p, true);
                            if (iE == -1) {
                                i10 = -1;
                                i11 = -1;
                            } else {
                                i12 = this.f32031p - iE;
                                this.f32031p = i12;
                                if (i12 <= 0) {
                                    this.j.d(this.f32028m + ((this.f32029n * j) / ((long) aVar.f22334d)), 1, aVar.f22333c, 0, null);
                                    this.f32029n += (long) aVar.f22337g;
                                    this.f32031p = 0;
                                }
                            }
                        }
                        i10 = -1;
                        i11 = 0;
                    }
                } else {
                    iE = this.j.e(iVar, this.f32031p, true);
                    if (iE == -1) {
                        i10 = -1;
                        i11 = -1;
                    } else {
                        i12 = this.f32031p - iE;
                        this.f32031p = i12;
                        if (i12 <= 0) {
                            this.j.d(this.f32028m + ((this.f32029n * j) / ((long) aVar.f22334d)), 1, aVar.f22333c, 0, null);
                            this.f32029n += (long) aVar.f22337g;
                            this.f32031p = 0;
                        }
                        i10 = -1;
                        i11 = 0;
                    }
                }
            } catch (EOFException unused) {
                aVar = aVar2;
                i10 = -1;
                i11 = -1;
                j = 1000000;
            }
        } else {
            eVar = this.f32032q;
            xVar = this.f32019c;
            if (eVar == null) {
                xVar3 = new x(aVar2.f22333c);
                j = 1000000;
                iVar.f(0, xVar3.f21581a, aVar2.f22333c);
                i13 = 21;
                if ((aVar2.f22331a & 1) != 0) {
                    if (aVar2.f22335e != 1) {
                        i13 = 36;
                    }
                } else if (aVar2.f22335e == 1) {
                    i13 = 13;
                }
                th2 = null;
                j10 = 0;
                if (xVar3.f21583c >= i13 + 4) {
                    xVar3.A(i13);
                    iD2 = xVar3.d();
                    if (iD2 != 1483304551) {
                        if (xVar3.f21583c >= 40) {
                            xVar3.A(36);
                            if (xVar3.d() == 1447187017) {
                                iD2 = 1447187017;
                            } else {
                                iD2 = 0;
                            }
                        } else {
                            iD2 = 0;
                        }
                    }
                } else if (xVar3.f21583c >= 40) {
                    xVar3.A(36);
                    if (xVar3.d() == 1447187017) {
                        iD2 = 1447187017;
                    } else {
                        iD2 = 0;
                    }
                } else {
                    iD2 = 0;
                }
                qVar = this.f32021e;
                if (iD2 != 1483304551) {
                    aVar = aVar2;
                    long length6 = iVar.getLength();
                    long position5 = iVar.getPosition();
                    int i110 = aVar.f22337g;
                    int i28 = aVar.f22334d;
                    iD3 = xVar3.d();
                    if ((iD3 & 1) == 1) {
                        eVarA = null;
                    } else {
                        eVarA = null;
                    }
                    qVar2 = qVar;
                    if (eVarA == null) {
                        xVar2 = xVar;
                    } else {
                        xVar2 = xVar;
                    }
                    iVar.n(aVar.f22333c);
                    if (eVarA != null) {
                        eVarA = a(iVar);
                    }
                } else {
                    aVar = aVar2;
                    long length7 = iVar.getLength();
                    long position6 = iVar.getPosition();
                    int i111 = aVar.f22337g;
                    int i29 = aVar.f22334d;
                    iD3 = xVar3.d();
                    if ((iD3 & 1) == 1) {
                        eVarA = null;
                    } else {
                        eVarA = null;
                    }
                    qVar2 = qVar;
                    if (eVarA == null) {
                        xVar2 = xVar;
                    } else {
                        xVar2 = xVar;
                    }
                    iVar.n(aVar.f22333c);
                    if (eVarA != null) {
                        eVarA = a(iVar);
                    }
                }
                metadata = this.f32027l;
                position2 = iVar.getPosition();
                if (metadata != null) {
                    cVar = null;
                    break;
                }
                entryArr = metadata.f9548a;
                length = entryArr.length;
                i14 = 0;
                while (true) {
                    if (i14 < length) {
                        cVar = null;
                        break;
                    }
                    entry = entryArr[i14];
                    if (entry instanceof MlltFrame) {
                        mlltFrame = (MlltFrame) entry;
                        iArr = mlltFrame.f9617e;
                        if (metadata != null) {
                            jB = -9223372036854775807L;
                            break;
                        }
                        entryArr2 = metadata.f9548a;
                        length3 = entryArr2.length;
                        i16 = 0;
                        while (true) {
                            if (i16 < length3) {
                                jB = -9223372036854775807L;
                                break;
                            }
                            entry2 = entryArr2[i16];
                            if (entry2 instanceof TextInformationFrame) {
                                textInformationFrame = (TextInformationFrame) entry2;
                                if (textInformationFrame.f9610a.equals("TLEN")) {
                                    jB = c5.f.b(Long.parseLong(textInformationFrame.f9622c));
                                    break;
                                }
                            }
                            i16++;
                        }
                        length2 = iArr.length;
                        int i210 = length2 + 1;
                        jArr = new long[i210];
                        jArr2 = new long[i210];
                        jArr[0] = position2;
                        jArr2[0] = 0;
                        j12 = 0;
                        i15 = 1;
                        while (i15 <= length2) {
                            int i211 = i15 - 1;
                            long j18 = position2 + ((long) (mlltFrame.f9615c + iArr[i211]));
                            j12 += (long) (mlltFrame.f9616d + mlltFrame.f9618f[i211]);
                            jArr[i15] = j18;
                            jArr2[i15] = j12;
                            i15++;
                            length2 = length2;
                            position2 = j18;
                        }
                        cVar = new c(jB, jArr, jArr2);
                        break;
                    }
                    i14++;
                }
                if (this.f32033r) {
                    eVarA2 = new e.a(-9223372036854775807L);
                } else {
                    if (cVar != null) {
                        eVarA = cVar;
                    } else if (eVarA == null) {
                        eVarA = null;
                    }
                    if (eVarA == null) {
                        eVarA2 = a(iVar);
                    } else {
                        eVarA2 = a(iVar);
                    }
                }
                this.f32032q = eVarA2;
                this.f32024h.a(eVarA2);
                w wVar2 = this.j;
                Format.b bVar3 = new Format.b();
                bVar3.f9448k = aVar.f22332b;
                bVar3.f9449l = 4096;
                bVar3.f9460x = aVar.f22335e;
                bVar3.f9461y = aVar.f22334d;
                bVar3.A = qVar2.f27356a;
                bVar3.B = qVar2.f27357b;
                bVar3.f9447i = this.f32027l;
                wVar2.b(new Format(bVar3));
                this.f32030o = iVar.getPosition();
            } else {
                aVar = aVar2;
                xVar2 = xVar;
                th2 = null;
                j = 1000000;
                j10 = 0;
                if (this.f32030o != 0) {
                    position = iVar.getPosition();
                    j11 = this.f32030o;
                    if (position < j11) {
                        iVar.n((int) (j11 - position));
                    }
                }
            }
            if (this.f32031p == 0) {
                iVar.d();
                if (c(iVar)) {
                    i10 = -1;
                    i11 = -1;
                } else {
                    xVar2.A(0);
                    iD = xVar2.d();
                    if (((-128000) & iD) == (((long) this.f32026k) & (-128000))) {
                    }
                    iVar.n(1);
                    this.f32026k = 0;
                    i10 = -1;
                    i11 = 0;
                }
            } else {
                iE = this.j.e(iVar, this.f32031p, true);
                if (iE == -1) {
                    i10 = -1;
                    i11 = -1;
                } else {
                    i12 = this.f32031p - iE;
                    this.f32031p = i12;
                    if (i12 <= 0) {
                        this.j.d(this.f32028m + ((this.f32029n * j) / ((long) aVar.f22334d)), 1, aVar.f22333c, 0, null);
                        this.f32029n += (long) aVar.f22337g;
                        this.f32031p = 0;
                    }
                    i10 = -1;
                    i11 = 0;
                }
            }
        }
        if (i11 == i10) {
            e eVar3 = this.f32032q;
            if (eVar3 instanceof b) {
                long j19 = ((this.f32029n * j) / ((long) aVar.f22334d)) + this.f32028m;
                if (eVar3.d() != j19) {
                    e eVar4 = this.f32032q;
                    ((b) eVar4).f32013a = j19;
                    this.f32024h.a(eVar4);
                }
            }
        }
        return i11;
    }

    @Override // l5.h
    public final void release() {
    }
}
