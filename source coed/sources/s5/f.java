package s5;

import android.util.Pair;
import androidx.appcompat.widget.y;
import c5.c1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.id3.InternalFrame;
import com.google.android.exoplayer2.metadata.id3.TextInformationFrame;
import com.google.android.exoplayer2.metadata.mp4.MdtaMetadataEntry;
import com.google.android.exoplayer2.metadata.mp4.MotionPhotoMetadata;
import com.google.android.exoplayer2.metadata.mp4.SlowMotionData;
import com.google.android.exoplayer2.metadata.mp4.SmtaMetadataEntry;
import d7.j0;
import d7.p;
import d7.t;
import d7.x;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import l5.q;
import l5.u;
import l5.v;
import l5.w;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class f implements l5.h, u {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f32483i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f32484k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public x f32485l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f32487n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f32488o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f32489p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public l5.j f32490q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public a[] f32491r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long[][] f32492s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f32493t;
    public long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f32494v;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f32482h = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h f32480f = new h();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f32481g = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final x f32478d = new x(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayDeque<s5.a.C0336a> f32479e = new ArrayDeque<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f32475a = new x(t.f21552a);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f32476b = new x(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f32477c = new x();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f32486m = -1;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j f32495a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final m f32496b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final w f32497c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f32498d;

        public a(j jVar, m mVar, w wVar) {
            this.f32495a = jVar;
            this.f32496b = mVar;
            this.f32497c = wVar;
        }
    }

    public f(int i10) {
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f32479e.clear();
        this.f32484k = 0;
        this.f32486m = -1;
        this.f32487n = 0;
        this.f32488o = 0;
        this.f32489p = 0;
        if (j == 0) {
            if (this.f32482h != 3) {
                this.f32482h = 0;
                this.f32484k = 0;
                return;
            } else {
                h hVar = this.f32480f;
                hVar.f32504a.clear();
                hVar.f32505b = 0;
                this.f32481g.clear();
                return;
            }
        }
        a[] aVarArr = this.f32491r;
        if (aVarArr != null) {
            for (a aVar : aVarArr) {
                m mVar = aVar.f32496b;
                int iF = j0.f(mVar.f32547f, j10, false);
                while (true) {
                    if (iF < 0) {
                        iF = -1;
                        break;
                    } else if ((mVar.f32548g[iF] & 1) != 0) {
                        break;
                    } else {
                        iF--;
                    }
                }
                if (iF == -1) {
                    iF = mVar.a(j10);
                }
                aVar.f32498d = iF;
            }
        }
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.u;
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f32490q = jVar;
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        return i.a(iVar, false, false);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0075  */
    /* JADX WARN: Code duplicated, block: B:36:0x0079  */
    /* JADX WARN: Code duplicated, block: B:38:0x008e  */
    /* JADX WARN: Code duplicated, block: B:41:0x0097 A[LOOP:2: B:37:0x008c->B:41:0x0097, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:44:0x009d  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:47:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:50:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c1 A[LOOP:3: B:51:0x00b7->B:55:0x00c1, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:58:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:61:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:62:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:63:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:69:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:73:0x00e3 A[EDGE_INSN: B:73:0x00e3->B:65:0x00e3 BREAK  A[LOOP:1: B:32:0x0070->B:64:0x00de], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x00de A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x009a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x0094 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x00c4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x00bf A[EDGE_INSN: B:81:0x00bf->B:54:0x00bf BREAK  A[LOOP:3: B:51:0x00b7->B:55:0x00c1], SYNTHETIC] */
    @Override // l5.u
    public final u.a g(long j) {
        long j10;
        long j11;
        long j12;
        long jMin;
        int i10;
        a[] aVarArr;
        m mVar;
        long[] jArr;
        int[] iArr;
        long[] jArr2;
        int iF;
        int iA;
        int iF2;
        int iA2;
        a[] aVarArr2 = this.f32491r;
        aVarArr2.getClass();
        int length = aVarArr2.length;
        v vVar = v.f27368c;
        if (length == 0) {
            return new u.a(vVar, vVar);
        }
        int i11 = this.f32493t;
        boolean z10 = false;
        int i12 = -1;
        long jMin2 = -1;
        if (i11 != -1) {
            m mVar2 = this.f32491r[i11].f32496b;
            long[] jArr3 = mVar2.f32547f;
            int iF3 = j0.f(jArr3, j, false);
            while (true) {
                if (iF3 < 0) {
                    iF3 = -1;
                    break;
                }
                if ((mVar2.f32548g[iF3] & 1) != 0) {
                    break;
                }
                iF3--;
            }
            if (iF3 == -1) {
                iF3 = mVar2.a(j);
            }
            long[] jArr4 = mVar2.f32544c;
            if (iF3 == -1) {
                return new u.a(vVar, vVar);
            }
            j11 = jArr3[iF3];
            j10 = jArr4[iF3];
            if (j11 < j && iF3 < mVar2.f32543b - 1 && (iA2 = mVar2.a(j)) != -1 && iA2 != iF3) {
                j12 = jArr3[iA2];
                jMin2 = jArr4[iA2];
            }
            jMin = j10;
            i10 = 0;
            while (true) {
                aVarArr = this.f32491r;
                if (i10 < aVarArr.length) {
                    break;
                }
                if (i10 != this.f32493t) {
                    mVar = aVarArr[i10].f32496b;
                    jArr = mVar.f32544c;
                    iArr = mVar.f32548g;
                    jArr2 = mVar.f32547f;
                    iF = j0.f(jArr2, j11, z10);
                    while (true) {
                        if (iF >= 0) {
                            iA = -1;
                            break;
                        }
                        if ((iArr[iF] & 1) != 0) {
                            iA = iF;
                            break;
                        }
                        iF--;
                    }
                    if (iA == i12) {
                        iA = mVar.a(j11);
                    }
                    if (iA == i12) {
                        jMin = Math.min(jArr[iA], jMin);
                    }
                    if (j12 != -9223372036854775807L) {
                        iF2 = j0.f(jArr2, j12, false);
                        while (true) {
                            if (iF2 >= 0) {
                                iF2 = -1;
                                break;
                            }
                            if ((iArr[iF2] & 1) != 0) {
                                break;
                            }
                            iF2--;
                        }
                        if (iF2 == -1) {
                            iF2 = mVar.a(j12);
                        }
                        if (iF2 == -1) {
                            jMin2 = Math.min(jArr[iF2], jMin2);
                        }
                    }
                }
                i10++;
                z10 = false;
                i12 = -1;
            }
            v vVar2 = new v(j11, jMin);
            return j12 == -9223372036854775807L ? new u.a(vVar2, vVar2) : new u.a(vVar2, new v(j12, jMin2));
        }
        j10 = Long.MAX_VALUE;
        j11 = j;
        j12 = -9223372036854775807L;
        jMin = j10;
        i10 = 0;
        while (true) {
            aVarArr = this.f32491r;
            if (i10 < aVarArr.length) {
                break;
                break;
            }
            if (i10 != this.f32493t) {
                mVar = aVarArr[i10].f32496b;
                jArr = mVar.f32544c;
                iArr = mVar.f32548g;
                jArr2 = mVar.f32547f;
                iF = j0.f(jArr2, j11, z10);
                while (true) {
                    if (iF >= 0) {
                        iA = -1;
                        break;
                    }
                    if ((iArr[iF] & 1) != 0) {
                        iA = iF;
                        break;
                    }
                    iF--;
                }
                if (iA == i12) {
                    iA = mVar.a(j11);
                }
                if (iA == i12) {
                    jMin = Math.min(jArr[iA], jMin);
                }
                if (j12 != -9223372036854775807L) {
                    iF2 = j0.f(jArr2, j12, false);
                    while (true) {
                        if (iF2 >= 0) {
                            iF2 = -1;
                            break;
                        }
                        if ((iArr[iF2] & 1) != 0) {
                            break;
                            break;
                        }
                        iF2--;
                    }
                    if (iF2 == -1) {
                        iF2 = mVar.a(j12);
                    }
                    if (iF2 == -1) {
                        jMin2 = Math.min(jArr[iF2], jMin2);
                    }
                }
            }
            i10++;
            z10 = false;
            i12 = -1;
        }
        v vVar3 = new v(j11, jMin);
        if (j12 == -9223372036854775807L) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:323:0x0113 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:374:0x014b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:376:0x00b8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:379:0x015a A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:46:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:47:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:48:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:49:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:52:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:53:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:65:0x00ff  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        int i10;
        x xVar;
        byte b10;
        char c10;
        int i11;
        ArrayList arrayList;
        List<String> listA;
        int i12;
        List<String> listA2;
        s5.a.C0336a c0336aPeek;
        while (true) {
            int i13 = this.f32482h;
            ArrayDeque<s5.a.C0336a> arrayDeque = this.f32479e;
            x xVar2 = this.f32477c;
            int i14 = 4;
            boolean z10 = false;
            if (i13 != 0) {
                int i15 = 2;
                if (i13 != 1) {
                    if (i13 == 2) {
                        long position = iVar.getPosition();
                        if (this.f32486m == -1) {
                            int i16 = -1;
                            int i17 = -1;
                            boolean z11 = true;
                            boolean z12 = true;
                            int i18 = 0;
                            long j = Long.MAX_VALUE;
                            long j10 = Long.MAX_VALUE;
                            long j11 = Long.MAX_VALUE;
                            while (true) {
                                a[] aVarArr = this.f32491r;
                                int i19 = j0.f21513a;
                                if (i18 >= aVarArr.length) {
                                    break;
                                }
                                a aVar = aVarArr[i18];
                                int i20 = aVar.f32498d;
                                m mVar = aVar.f32496b;
                                if (i20 != mVar.f32543b) {
                                    long j12 = mVar.f32544c[i20];
                                    long j13 = this.f32492s[i18][i20];
                                    long j14 = j12 - position;
                                    boolean z13 = j14 < 0 || j14 >= 262144;
                                    if ((!z13 && z12) || (z13 == z12 && j14 < j11)) {
                                        z12 = z13;
                                        i17 = i18;
                                        j11 = j14;
                                        j10 = j13;
                                    }
                                    if (j13 < j) {
                                        z11 = z13;
                                        i16 = i18;
                                        j = j13;
                                    }
                                }
                                i18++;
                            }
                            if (j == Long.MAX_VALUE || !z11 || j10 < j + 10485760) {
                                i16 = i17;
                            }
                            this.f32486m = i16;
                            if (i16 == -1) {
                                return -1;
                            }
                        }
                        a[] aVarArr2 = this.f32491r;
                        int i21 = j0.f21513a;
                        a aVar2 = aVarArr2[this.f32486m];
                        w wVar = aVar2.f32497c;
                        j jVar = aVar2.f32495a;
                        m mVar2 = aVar2.f32496b;
                        int i22 = aVar2.f32498d;
                        long j15 = mVar2.f32544c[i22];
                        int i23 = mVar2.f32545d[i22];
                        long j16 = (j15 - position) + ((long) this.f32487n);
                        if (j16 < 0 || j16 >= 262144) {
                            tVar.f27363a = j15;
                            return 1;
                        }
                        if (jVar.f32516g == 1) {
                            j16 += 8;
                            i23 -= 8;
                        }
                        iVar.n((int) j16);
                        int i24 = jVar.j;
                        if (i24 == 0) {
                            if ("audio/ac4".equals(jVar.f32515f.f9425l)) {
                                if (this.f32488o == 0) {
                                    e5.c.a(i23, xVar2);
                                    wVar.a(7, xVar2);
                                    this.f32488o += 7;
                                }
                                i23 += 7;
                            }
                            while (true) {
                                int i25 = this.f32488o;
                                if (i25 >= i23) {
                                    break;
                                }
                                int iE = wVar.e(iVar, i23 - i25, false);
                                this.f32487n += iE;
                                this.f32488o += iE;
                                this.f32489p -= iE;
                            }
                        } else {
                            x xVar3 = this.f32476b;
                            byte[] bArr = xVar3.f21581a;
                            bArr[0] = 0;
                            bArr[1] = 0;
                            bArr[2] = 0;
                            int i26 = 4 - i24;
                            while (true) {
                                if (this.f32488o >= i23) {
                                    break;
                                }
                                int i27 = this.f32489p;
                                if (i27 == 0) {
                                    iVar.readFully(bArr, i26, i24);
                                    this.f32487n += i24;
                                    xVar3.A(0);
                                    int iD = xVar3.d();
                                    if (iD < 0) {
                                        throw c1.a(null, "Invalid NAL length");
                                    }
                                    this.f32489p = iD;
                                    x xVar4 = this.f32475a;
                                    xVar4.A(0);
                                    wVar.a(4, xVar4);
                                    this.f32488o += 4;
                                    i23 += i26;
                                } else {
                                    int iE2 = wVar.e(iVar, i27, false);
                                    this.f32487n += iE2;
                                    this.f32488o += iE2;
                                    this.f32489p -= iE2;
                                }
                            }
                        }
                        wVar.d(mVar2.f32547f[i22], mVar2.f32548g[i22], i23, 0, null);
                        aVar2.f32498d++;
                        this.f32486m = -1;
                        this.f32487n = 0;
                        this.f32488o = 0;
                        this.f32489p = 0;
                        return 0;
                    }
                    if (i13 != 3) {
                        throw new IllegalStateException();
                    }
                    h hVar = this.f32480f;
                    ArrayList arrayList2 = hVar.f32504a;
                    int i28 = hVar.f32505b;
                    if (i28 != 0) {
                        if (i28 != 1) {
                            short s10 = 2816;
                            short s11 = 2192;
                            if (i28 == 2) {
                                long length = iVar.getLength();
                                int i29 = hVar.f32506c - 20;
                                x xVar5 = new x(i29);
                                iVar.readFully(xVar5.f21581a, 0, i29);
                                int i30 = 0;
                                while (i30 < i29 / 12) {
                                    xVar5.B(i15);
                                    short sG = xVar5.g();
                                    if (sG != s11 && sG != s10 && sG != 2817 && sG != 2819) {
                                        if (sG != 2820) {
                                            xVar5.B(8);
                                            xVar = xVar5;
                                        }
                                        i30++;
                                        xVar5 = xVar;
                                        s11 = 2192;
                                        i15 = 2;
                                        s10 = 2816;
                                    }
                                    xVar = xVar5;
                                    arrayList2.add(new h.a(xVar.f(), (length - ((long) hVar.f32506c)) - ((long) xVar.f())));
                                    i30++;
                                    xVar5 = xVar;
                                    s11 = 2192;
                                    i15 = 2;
                                    s10 = 2816;
                                }
                                if (arrayList2.isEmpty()) {
                                    tVar.f27363a = 0L;
                                } else {
                                    hVar.f32505b = 3;
                                    tVar.f27363a = ((h.a) arrayList2.get(0)).f32507a;
                                }
                            } else {
                                if (i28 != 3) {
                                    throw new IllegalStateException();
                                }
                                long position2 = iVar.getPosition();
                                int length2 = (int) ((iVar.getLength() - iVar.getPosition()) - ((long) hVar.f32506c));
                                x xVar6 = new x(length2);
                                iVar.readFully(xVar6.f21581a, 0, length2);
                                int i31 = 0;
                                while (true) {
                                    if (i31 >= arrayList2.size()) {
                                        tVar.f27363a = 0L;
                                        break;
                                    }
                                    h.a aVar3 = (h.a) arrayList2.get(i31);
                                    xVar6.A((int) (aVar3.f32507a - position2));
                                    xVar6.B(i14);
                                    int iF = xVar6.f();
                                    Charset charset = p9.c.f30913c;
                                    String strO = xVar6.o(iF, charset);
                                    switch (strO.hashCode()) {
                                        case -1711564334:
                                            if (strO.equals("SlowMotion_Data")) {
                                                b10 = 0;
                                            }
                                            switch (b10) {
                                                case 0:
                                                    c10 = 2192;
                                                    break;
                                                case 1:
                                                    c10 = 2819;
                                                    break;
                                                case 2:
                                                    c10 = 2816;
                                                    break;
                                                case 3:
                                                    c10 = 2820;
                                                    break;
                                                case 4:
                                                    c10 = 2817;
                                                    break;
                                                default:
                                                    throw c1.a(null, "Invalid SEF name");
                                            }
                                            i11 = aVar3.f32508b - (iF + 8);
                                            if (c10 != 2192) {
                                                arrayList = new ArrayList();
                                                listA = h.f32503e.a(xVar6.o(i11, charset));
                                                for (i12 = 0; i12 < listA.size(); i12++) {
                                                    listA2 = h.f32502d.a(listA.get(i12));
                                                    if (listA2.size() == 3) {
                                                        throw c1.a(null, null);
                                                    }
                                                    try {
                                                        arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                                    } catch (NumberFormatException e10) {
                                                        throw c1.a(e10, null);
                                                    }
                                                }
                                                this.f32481g.add(new SlowMotionData(arrayList));
                                            } else if (c10 != 2816 && c10 != 2817 && c10 != 2819 && c10 != 2820) {
                                                throw new IllegalStateException();
                                            }
                                            i31++;
                                            i14 = 4;
                                            break;
                                        case -1332107749:
                                            if (strO.equals("Super_SlowMotion_Edit_Data")) {
                                                b10 = 1;
                                            }
                                            switch (b10) {
                                                case 0:
                                                    c10 = 2192;
                                                    break;
                                                case 1:
                                                    c10 = 2819;
                                                    break;
                                                case 2:
                                                    c10 = 2816;
                                                    break;
                                                case 3:
                                                    c10 = 2820;
                                                    break;
                                                case 4:
                                                    c10 = 2817;
                                                    break;
                                                default:
                                                    throw c1.a(null, "Invalid SEF name");
                                            }
                                            i11 = aVar3.f32508b - (iF + 8);
                                            if (c10 != 2192) {
                                                arrayList = new ArrayList();
                                                listA = h.f32503e.a(xVar6.o(i11, charset));
                                                while (i12 < listA.size()) {
                                                    listA2 = h.f32502d.a(listA.get(i12));
                                                    if (listA2.size() == 3) {
                                                        throw c1.a(null, null);
                                                    }
                                                    arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                                }
                                                this.f32481g.add(new SlowMotionData(arrayList));
                                            } else if (c10 != 2816) {
                                                continue;
                                            }
                                            i31++;
                                            i14 = 4;
                                            break;
                                        case -1251387154:
                                            if (strO.equals("Super_SlowMotion_Data")) {
                                                b10 = 2;
                                            }
                                            switch (b10) {
                                                case 0:
                                                    c10 = 2192;
                                                    break;
                                                case 1:
                                                    c10 = 2819;
                                                    break;
                                                case 2:
                                                    c10 = 2816;
                                                    break;
                                                case 3:
                                                    c10 = 2820;
                                                    break;
                                                case 4:
                                                    c10 = 2817;
                                                    break;
                                                default:
                                                    throw c1.a(null, "Invalid SEF name");
                                            }
                                            i11 = aVar3.f32508b - (iF + 8);
                                            if (c10 != 2192) {
                                                arrayList = new ArrayList();
                                                listA = h.f32503e.a(xVar6.o(i11, charset));
                                                while (i12 < listA.size()) {
                                                    listA2 = h.f32502d.a(listA.get(i12));
                                                    if (listA2.size() == 3) {
                                                        throw c1.a(null, null);
                                                    }
                                                    arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                                }
                                                this.f32481g.add(new SlowMotionData(arrayList));
                                            } else if (c10 != 2816) {
                                                continue;
                                            }
                                            i31++;
                                            i14 = 4;
                                            break;
                                        case -830665521:
                                            if (strO.equals("Super_SlowMotion_Deflickering_On")) {
                                                b10 = 3;
                                            }
                                            switch (b10) {
                                                case 0:
                                                    c10 = 2192;
                                                    break;
                                                case 1:
                                                    c10 = 2819;
                                                    break;
                                                case 2:
                                                    c10 = 2816;
                                                    break;
                                                case 3:
                                                    c10 = 2820;
                                                    break;
                                                case 4:
                                                    c10 = 2817;
                                                    break;
                                                default:
                                                    throw c1.a(null, "Invalid SEF name");
                                            }
                                            i11 = aVar3.f32508b - (iF + 8);
                                            if (c10 != 2192) {
                                                arrayList = new ArrayList();
                                                listA = h.f32503e.a(xVar6.o(i11, charset));
                                                while (i12 < listA.size()) {
                                                    listA2 = h.f32502d.a(listA.get(i12));
                                                    if (listA2.size() == 3) {
                                                        throw c1.a(null, null);
                                                    }
                                                    arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                                }
                                                this.f32481g.add(new SlowMotionData(arrayList));
                                            } else if (c10 != 2816) {
                                                continue;
                                            }
                                            i31++;
                                            i14 = 4;
                                            break;
                                        case 1760745220:
                                            if (strO.equals("Super_SlowMotion_BGM")) {
                                                b10 = 4;
                                            }
                                            switch (b10) {
                                                case 0:
                                                    c10 = 2192;
                                                    break;
                                                case 1:
                                                    c10 = 2819;
                                                    break;
                                                case 2:
                                                    c10 = 2816;
                                                    break;
                                                case 3:
                                                    c10 = 2820;
                                                    break;
                                                case 4:
                                                    c10 = 2817;
                                                    break;
                                                default:
                                                    throw c1.a(null, "Invalid SEF name");
                                            }
                                            i11 = aVar3.f32508b - (iF + 8);
                                            if (c10 != 2192) {
                                                arrayList = new ArrayList();
                                                listA = h.f32503e.a(xVar6.o(i11, charset));
                                                while (i12 < listA.size()) {
                                                    listA2 = h.f32502d.a(listA.get(i12));
                                                    if (listA2.size() == 3) {
                                                        throw c1.a(null, null);
                                                    }
                                                    arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                                }
                                                this.f32481g.add(new SlowMotionData(arrayList));
                                            } else if (c10 != 2816) {
                                                continue;
                                            }
                                            i31++;
                                            i14 = 4;
                                            break;
                                    }
                                    b10 = -1;
                                    switch (b10) {
                                        case 0:
                                            c10 = 2192;
                                            break;
                                        case 1:
                                            c10 = 2819;
                                            break;
                                        case 2:
                                            c10 = 2816;
                                            break;
                                        case 3:
                                            c10 = 2820;
                                            break;
                                        case 4:
                                            c10 = 2817;
                                            break;
                                        default:
                                            throw c1.a(null, "Invalid SEF name");
                                    }
                                    i11 = aVar3.f32508b - (iF + 8);
                                    if (c10 != 2192) {
                                        arrayList = new ArrayList();
                                        listA = h.f32503e.a(xVar6.o(i11, charset));
                                        while (i12 < listA.size()) {
                                            listA2 = h.f32502d.a(listA.get(i12));
                                            if (listA2.size() == 3) {
                                                throw c1.a(null, null);
                                            }
                                            arrayList.add(new SlowMotionData.Segment(Long.parseLong(listA2.get(0)), Long.parseLong(listA2.get(1)), 1 << (Integer.parseInt(listA2.get(2)) - 1)));
                                        }
                                        this.f32481g.add(new SlowMotionData(arrayList));
                                    } else if (c10 != 2816) {
                                        continue;
                                    }
                                    i31++;
                                    i14 = 4;
                                }
                            }
                        } else {
                            x xVar7 = new x(8);
                            iVar.readFully(xVar7.f21581a, 0, 8);
                            hVar.f32506c = xVar7.f() + 8;
                            if (xVar7.d() != 1397048916) {
                                tVar.f27363a = 0L;
                            } else {
                                tVar.f27363a = iVar.getPosition() - ((long) (hVar.f32506c - 12));
                                hVar.f32505b = 2;
                            }
                        }
                        i10 = 1;
                    } else {
                        long length3 = iVar.getLength();
                        tVar.f27363a = (length3 == -1 || length3 < 8) ? 0L : length3 - 8;
                        i10 = 1;
                        hVar.f32505b = 1;
                    }
                    if (tVar.f27363a != 0) {
                        return i10;
                    }
                    this.f32482h = 0;
                    this.f32484k = 0;
                    return i10;
                }
                long j17 = this.j - ((long) this.f32484k);
                long position3 = iVar.getPosition() + j17;
                x xVar8 = this.f32485l;
                if (xVar8 != null) {
                    iVar.readFully(xVar8.f21581a, this.f32484k, (int) j17);
                    if (this.f32483i == 1718909296) {
                        xVar8.A(8);
                        int iD2 = xVar8.d();
                        int i32 = iD2 != 1751476579 ? iD2 != 1903435808 ? 0 : 1 : 2;
                        if (i32 == 0) {
                            xVar8.B(4);
                            do {
                                if (xVar8.a() <= 0) {
                                    i32 = 0;
                                    break;
                                }
                                int iD3 = xVar8.d();
                                i32 = iD3 != 1751476579 ? iD3 != 1903435808 ? 0 : 1 : 2;
                            } while (i32 == 0);
                        }
                        this.f32494v = i32;
                    } else if (!arrayDeque.isEmpty()) {
                        arrayDeque.peek().f32412c.add(new s5.a.b(this.f32483i, xVar8));
                    }
                } else if (j17 < 262144) {
                    iVar.n((int) j17);
                } else {
                    tVar.f27363a = iVar.getPosition() + j17;
                    z10 = true;
                }
                j(position3);
                if (z10 && this.f32482h != 2) {
                    return 1;
                }
            } else {
                int i33 = this.f32484k;
                x xVar9 = this.f32478d;
                if (i33 == 0) {
                    if (!iVar.e(xVar9.f21581a, 0, 8, true)) {
                        return -1;
                    }
                    this.f32484k = 8;
                    xVar9.A(0);
                    this.j = xVar9.r();
                    this.f32483i = xVar9.d();
                }
                long j18 = this.j;
                if (j18 == 1) {
                    iVar.readFully(xVar9.f21581a, 8, 8);
                    this.f32484k += 8;
                    this.j = xVar9.u();
                } else if (j18 == 0) {
                    long length4 = iVar.getLength();
                    if (length4 == -1 && (c0336aPeek = arrayDeque.peek()) != null) {
                        length4 = c0336aPeek.f32411b;
                    }
                    if (length4 != -1) {
                        this.j = (length4 - iVar.getPosition()) + ((long) this.f32484k);
                    }
                }
                long j19 = this.j;
                int i34 = this.f32484k;
                if (j19 < i34) {
                    throw c1.c("Atom size less than header length (unsupported).");
                }
                int i35 = this.f32483i;
                if (i35 == 1836019574 || i35 == 1953653099 || i35 == 1835297121 || i35 == 1835626086 || i35 == 1937007212 || i35 == 1701082227 || i35 == 1835365473) {
                    long position4 = iVar.getPosition();
                    long j20 = this.j;
                    long j21 = this.f32484k;
                    long j22 = (position4 + j20) - j21;
                    if (j20 != j21 && this.f32483i == 1835365473) {
                        xVar2.x(8);
                        iVar.f(0, xVar2.f21581a, 8);
                        byte[] bArr2 = b.f32415a;
                        int i36 = xVar2.f21582b;
                        xVar2.B(4);
                        if (xVar2.d() != 1751411826) {
                            i36 += 4;
                        }
                        xVar2.A(i36);
                        iVar.n(xVar2.f21582b);
                        iVar.d();
                    }
                    arrayDeque.push(new s5.a.C0336a(this.f32483i, j22));
                    if (this.j == this.f32484k) {
                        j(j22);
                    } else {
                        this.f32482h = 0;
                        this.f32484k = 0;
                    }
                } else if (i35 == 1835296868 || i35 == 1836476516 || i35 == 1751411826 || i35 == 1937011556 || i35 == 1937011827 || i35 == 1937011571 || i35 == 1668576371 || i35 == 1701606260 || i35 == 1937011555 || i35 == 1937011578 || i35 == 1937013298 || i35 == 1937007471 || i35 == 1668232756 || i35 == 1953196132 || i35 == 1718909296 || i35 == 1969517665 || i35 == 1801812339 || i35 == 1768715124) {
                    d7.a.d(i34 == 8);
                    d7.a.d(this.j <= 2147483647L);
                    x xVar10 = new x((int) this.j);
                    System.arraycopy(xVar9.f21581a, 0, xVar10.f21581a, 0, 8);
                    this.f32485l = xVar10;
                    this.f32482h = 1;
                } else {
                    long position5 = iVar.getPosition();
                    long j23 = this.f32484k;
                    long j24 = position5 - j23;
                    if (this.f32483i == 1836086884) {
                        new MotionPhotoMetadata(0L, j24, -9223372036854775807L, j24 + j23, this.j - j23);
                    }
                    this.f32485l = null;
                    this.f32482h = 1;
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:234:0x048c  */
    /* JADX WARN: Code duplicated, block: B:268:0x0552 A[PHI: r0
      0x0552: PHI (r0v15 com.google.android.exoplayer2.metadata.Metadata) = 
      (r0v6 com.google.android.exoplayer2.metadata.Metadata)
      (r0v6 com.google.android.exoplayer2.metadata.Metadata)
      (r0v10 com.google.android.exoplayer2.metadata.Metadata)
      (r0v6 com.google.android.exoplayer2.metadata.Metadata)
     binds: [B:270:0x0556, B:271:0x0558, B:371:0x0552, B:266:0x054b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:290:0x0598  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d4  */
    public final void j(long j) throws c1 {
        ArrayDeque<s5.a.C0336a> arrayDeque;
        Metadata metadata;
        Metadata metadata2;
        Metadata metadata3;
        Metadata metadata4;
        s5.a.C0336a c0336a;
        Metadata metadata5;
        int i10;
        Metadata metadata6;
        Metadata.Entry[] entryArr;
        int i11;
        int i12;
        int i13;
        Metadata metadata7;
        Metadata metadata8;
        MdtaMetadataEntry mdtaMetadataEntry;
        ArrayDeque<s5.a.C0336a> arrayDeque2;
        ArrayDeque<s5.a.C0336a> arrayDeque3;
        int i14;
        Object objD;
        String str;
        while (true) {
            ArrayDeque<s5.a.C0336a> arrayDeque4 = this.f32479e;
            if (arrayDeque4.isEmpty() || arrayDeque4.peek().f32411b != j) {
                break;
            }
            s5.a.C0336a c0336aPop = arrayDeque4.pop();
            if (c0336aPop.f32410a == 1836019574) {
                ArrayList arrayList = new ArrayList();
                boolean z10 = this.f32494v == 1;
                q qVar = new q();
                s5.a.b bVarD = c0336aPop.d(1969517665);
                int i15 = 1751411826;
                int i16 = 4;
                int i17 = 1768715124;
                int i18 = 1835365473;
                int i19 = 8;
                String str2 = null;
                if (bVarD != null) {
                    byte[] bArr = b.f32415a;
                    x xVar = bVarD.f32414b;
                    xVar.A(8);
                    Metadata metadata9 = null;
                    Metadata metadata10 = null;
                    while (xVar.a() >= i19) {
                        int i20 = xVar.f21582b;
                        int iD = xVar.d();
                        int iD2 = xVar.d();
                        if (iD2 == i18) {
                            xVar.A(i20);
                            int i21 = i20 + iD;
                            xVar.B(i19);
                            int i22 = xVar.f21582b;
                            xVar.B(i16);
                            if (xVar.d() != i15) {
                                i22 += 4;
                            }
                            xVar.A(i22);
                            while (true) {
                                int i23 = xVar.f21582b;
                                if (i23 < i21) {
                                    int iD3 = xVar.d();
                                    if (xVar.d() == i17) {
                                        xVar.A(i23);
                                        int i24 = i23 + iD3;
                                        xVar.B(i19);
                                        ArrayList arrayList2 = new ArrayList();
                                        while (true) {
                                            int i25 = xVar.f21582b;
                                            if (i25 >= i24) {
                                                break;
                                            }
                                            int iD4 = xVar.d() + i25;
                                            int iD5 = xVar.d();
                                            int i26 = (iD5 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                            if (i26 == 169 || i26 == 253) {
                                                arrayDeque3 = arrayDeque4;
                                                i14 = i24;
                                                int i27 = 16777215 & iD5;
                                                if (i27 == 6516084) {
                                                    objD = e.a(iD5, xVar);
                                                } else if (i27 == 7233901 || i27 == 7631467) {
                                                    objD = e.d(iD5, xVar, "TIT2");
                                                } else if (i27 == 6516589 || i27 == 7828084) {
                                                    objD = e.d(iD5, xVar, "TCOM");
                                                } else if (i27 == 6578553) {
                                                    objD = e.d(iD5, xVar, "TDRC");
                                                } else if (i27 == 4280916) {
                                                    objD = e.d(iD5, xVar, "TPE1");
                                                } else if (i27 == 7630703) {
                                                    objD = e.d(iD5, xVar, "TSSE");
                                                } else if (i27 == 6384738) {
                                                    objD = e.d(iD5, xVar, "TALB");
                                                } else if (i27 == 7108978) {
                                                    objD = e.d(iD5, xVar, "USLT");
                                                } else if (i27 == 6776174) {
                                                    objD = e.d(iD5, xVar, "TCON");
                                                } else if (i27 == 6779504) {
                                                    objD = e.d(iD5, xVar, "TIT1");
                                                } else {
                                                    s5.a.a(iD5);
                                                    xVar.A(iD4);
                                                    objD = null;
                                                }
                                                xVar.A(iD4);
                                            } else {
                                                if (iD5 == 1735291493) {
                                                    try {
                                                        int iF = e.f(xVar);
                                                        if (iF > 0) {
                                                            String[] strArr = e.f32474a;
                                                            if (iF <= 192) {
                                                                str = strArr[iF - 1];
                                                            } else {
                                                                str = str2;
                                                            }
                                                        } else {
                                                            str = str2;
                                                        }
                                                        if (str != null) {
                                                            objD = new TextInformationFrame("TCON", str2, str);
                                                        } else {
                                                            p.f("MetadataUtil", "Failed to parse standard genre code");
                                                            objD = str2;
                                                        }
                                                    } catch (Throwable th2) {
                                                        xVar.A(iD4);
                                                        throw th2;
                                                    }
                                                } else if (iD5 == 1684632427) {
                                                    objD = e.c(iD5, xVar, "TPOS");
                                                } else if (iD5 == 1953655662) {
                                                    objD = e.c(iD5, xVar, "TRCK");
                                                } else if (iD5 == 1953329263) {
                                                    objD = e.e(iD5, "TBPM", xVar, true, false);
                                                } else if (iD5 == 1668311404) {
                                                    objD = e.e(iD5, "TCMP", xVar, true, true);
                                                } else if (iD5 == 1668249202) {
                                                    objD = e.b(xVar);
                                                } else if (iD5 == 1631670868) {
                                                    objD = e.d(iD5, xVar, "TPE2");
                                                } else if (iD5 == 1936682605) {
                                                    objD = e.d(iD5, xVar, "TSOT");
                                                } else if (iD5 == 1936679276) {
                                                    objD = e.d(iD5, xVar, "TSO2");
                                                } else if (iD5 == 1936679282) {
                                                    objD = e.d(iD5, xVar, "TSOA");
                                                } else if (iD5 == 1936679265) {
                                                    objD = e.d(iD5, xVar, "TSOP");
                                                } else if (iD5 == 1936679791) {
                                                    objD = e.d(iD5, xVar, "TSOC");
                                                } else if (iD5 == 1920233063) {
                                                    objD = e.e(iD5, "ITUNESADVISORY", xVar, false, false);
                                                } else if (iD5 == 1885823344) {
                                                    objD = e.e(iD5, "ITUNESGAPLESS", xVar, false, true);
                                                } else if (iD5 == 1936683886) {
                                                    objD = e.d(iD5, xVar, "TVSHOWSORT");
                                                } else if (iD5 == 1953919848) {
                                                    objD = e.d(iD5, xVar, "TVSHOW");
                                                } else if (iD5 == 757935405) {
                                                    String strM = str2;
                                                    String strM2 = strM;
                                                    int i28 = -1;
                                                    int i29 = -1;
                                                    while (true) {
                                                        int i30 = xVar.f21582b;
                                                        if (i30 >= iD4) {
                                                            break;
                                                        }
                                                        int iD6 = xVar.d();
                                                        ArrayDeque<s5.a.C0336a> arrayDeque5 = arrayDeque4;
                                                        int iD7 = xVar.d();
                                                        int i31 = i24;
                                                        xVar.B(4);
                                                        if (iD7 == 1835360622) {
                                                            strM = xVar.m(iD6 - 12);
                                                        } else if (iD7 == 1851878757) {
                                                            strM2 = xVar.m(iD6 - 12);
                                                        } else {
                                                            if (iD7 == 1684108385) {
                                                                i28 = i30;
                                                                i29 = iD6;
                                                            }
                                                            xVar.B(iD6 - 12);
                                                        }
                                                        arrayDeque4 = arrayDeque5;
                                                        i24 = i31;
                                                    }
                                                    arrayDeque3 = arrayDeque4;
                                                    i14 = i24;
                                                    if (strM == null || strM2 == null || i28 == -1) {
                                                        objD = null;
                                                    } else {
                                                        xVar.A(i28);
                                                        xVar.B(16);
                                                        objD = new InternalFrame(strM, strM2, xVar.m(i29 - 16));
                                                    }
                                                    xVar.A(iD4);
                                                } else {
                                                    arrayDeque3 = arrayDeque4;
                                                    i14 = i24;
                                                    s5.a.a(iD5);
                                                    xVar.A(iD4);
                                                    objD = null;
                                                }
                                                xVar.A(iD4);
                                                arrayDeque3 = arrayDeque4;
                                                i14 = i24;
                                            }
                                            if (objD != null) {
                                                arrayList2.add(objD);
                                            }
                                            arrayDeque4 = arrayDeque3;
                                            i24 = i14;
                                            str2 = null;
                                        }
                                        arrayDeque2 = arrayDeque4;
                                        if (!arrayList2.isEmpty()) {
                                            metadata9 = new Metadata(arrayList2);
                                            break;
                                        }
                                    } else {
                                        xVar.A(i23 + iD3);
                                        i19 = 8;
                                        str2 = null;
                                        i17 = 1768715124;
                                    }
                                } else {
                                    arrayDeque2 = arrayDeque4;
                                }
                                metadata9 = null;
                                break;
                            }
                        } else {
                            arrayDeque2 = arrayDeque4;
                            if (iD2 == 1936553057) {
                                xVar.A(i20);
                                int i32 = i20 + iD;
                                xVar.B(12);
                                while (true) {
                                    int i33 = xVar.f21582b;
                                    if (i33 < i32) {
                                        int iD8 = xVar.d();
                                        if (xVar.d() != 1935766900) {
                                            xVar.A(i33 + iD8);
                                        } else if (iD8 >= 14) {
                                            xVar.B(5);
                                            int iQ = xVar.q();
                                            if (iQ == 12 || iQ == 13) {
                                                float f10 = iQ == 12 ? 240.0f : 120.0f;
                                                xVar.B(1);
                                                metadata10 = new Metadata(new SmtaMetadataEntry(xVar.q(), f10));
                                                break;
                                            }
                                        }
                                    }
                                    metadata10 = null;
                                    break;
                                }
                            }
                        }
                        xVar.A(i20 + iD);
                        arrayDeque4 = arrayDeque2;
                        i18 = 1835365473;
                        i15 = 1751411826;
                        i19 = 8;
                        i16 = 4;
                        str2 = null;
                        i17 = 1768715124;
                    }
                    arrayDeque = arrayDeque4;
                    Pair pairCreate = Pair.create(metadata9, metadata10);
                    metadata2 = (Metadata) pairCreate.first;
                    metadata = (Metadata) pairCreate.second;
                    if (metadata2 != null) {
                        qVar.b(metadata2);
                    }
                    i18 = 1835365473;
                } else {
                    arrayDeque = arrayDeque4;
                    metadata = null;
                    metadata2 = null;
                }
                s5.a.C0336a c0336aC = c0336aPop.c(i18);
                if (c0336aC != null) {
                    byte[] bArr2 = b.f32415a;
                    s5.a.b bVarD2 = c0336aC.d(1751411826);
                    s5.a.b bVarD3 = c0336aC.d(1801812339);
                    s5.a.b bVarD4 = c0336aC.d(1768715124);
                    if (bVarD2 == null || bVarD3 == null || bVarD4 == null) {
                        metadata3 = metadata;
                        metadata4 = metadata2;
                        c0336a = c0336aPop;
                        metadata5 = null;
                    } else {
                        x xVar2 = bVarD2.f32414b;
                        xVar2.A(16);
                        if (xVar2.d() != 1835299937) {
                            metadata3 = metadata;
                            metadata4 = metadata2;
                            c0336a = c0336aPop;
                        } else {
                            x xVar3 = bVarD3.f32414b;
                            xVar3.A(12);
                            int iD9 = xVar3.d();
                            String[] strArr2 = new String[iD9];
                            for (int i34 = 0; i34 < iD9; i34++) {
                                int iD10 = xVar3.d();
                                xVar3.B(4);
                                strArr2[i34] = xVar3.o(iD10 - 8, p9.c.f30913c);
                            }
                            x xVar4 = bVarD4.f32414b;
                            xVar4.A(8);
                            ArrayList arrayList3 = new ArrayList();
                            for (int i35 = 8; xVar4.a() > i35; i35 = 8) {
                                int i36 = xVar4.f21582b;
                                int iD11 = xVar4.d();
                                int iD12 = xVar4.d() - 1;
                                if (iD12 < 0 || iD12 >= iD9) {
                                    metadata7 = metadata;
                                    metadata8 = metadata2;
                                    c0336aPop = c0336aPop;
                                    a9.b.e(iD12, "Skipped metadata with unknown key index: ", "AtomParsers");
                                } else {
                                    String str3 = strArr2[iD12];
                                    int i37 = i36 + iD11;
                                    while (true) {
                                        int i38 = xVar4.f21582b;
                                        if (i38 >= i37) {
                                            metadata7 = metadata;
                                            metadata8 = metadata2;
                                            mdtaMetadataEntry = null;
                                            break;
                                        }
                                        int iD13 = xVar4.d();
                                        metadata7 = metadata;
                                        metadata8 = metadata2;
                                        if (xVar4.d() == 1684108385) {
                                            int iD14 = xVar4.d();
                                            int iD15 = xVar4.d();
                                            int i39 = iD13 - 16;
                                            byte[] bArr3 = new byte[i39];
                                            xVar4.c(0, bArr3, i39);
                                            mdtaMetadataEntry = new MdtaMetadataEntry(iD15, iD14, str3, bArr3);
                                            break;
                                        }
                                        xVar4.A(i38 + iD13);
                                        metadata = metadata7;
                                        metadata2 = metadata8;
                                    }
                                    if (mdtaMetadataEntry != null) {
                                        arrayList3.add(mdtaMetadataEntry);
                                    }
                                }
                                xVar4.A(i36 + iD11);
                                metadata = metadata7;
                                metadata2 = metadata8;
                                c0336aPop = c0336aPop;
                            }
                            metadata3 = metadata;
                            metadata4 = metadata2;
                            c0336a = c0336aPop;
                            if (!arrayList3.isEmpty()) {
                                metadata5 = new Metadata(arrayList3);
                            }
                        }
                        metadata5 = null;
                    }
                } else {
                    metadata3 = metadata;
                    metadata4 = metadata2;
                    c0336a = c0336aPop;
                    metadata5 = null;
                }
                ArrayList arrayListE = b.e(c0336a, qVar, -9223372036854775807L, null, false, z10, new y(15));
                l5.j jVar = this.f32490q;
                jVar.getClass();
                int size = arrayListE.size();
                int size2 = -1;
                int i40 = 0;
                long jMax = -9223372036854775807L;
                while (i40 < size) {
                    m mVar = (m) arrayListE.get(i40);
                    if (mVar.f32543b == 0) {
                        metadata6 = metadata5;
                        i11 = i40;
                    } else {
                        j jVar2 = mVar.f32542a;
                        long j10 = jVar2.f32514e;
                        int i41 = jVar2.f32511b;
                        if (j10 == -9223372036854775807L) {
                            j10 = mVar.f32549h;
                        }
                        jMax = Math.max(jMax, j10);
                        a aVar = new a(jVar2, mVar, jVar.b(i40, i41));
                        int i42 = mVar.f32546e + 30;
                        Format.b bVarA = jVar2.f32515f.a();
                        bVarA.f9449l = i42;
                        if (i41 != 2 || j10 <= 0) {
                            i10 = 1;
                        } else {
                            int i43 = mVar.f32543b;
                            i10 = 1;
                            if (i43 > 1) {
                                bVarA.f9455r = i43 / (j10 / 1000000.0f);
                            }
                        }
                        if (i41 == i10 && (i12 = qVar.f27356a) != -1 && (i13 = qVar.f27357b) != -1) {
                            bVarA.A = i12;
                            bVarA.B = i13;
                        }
                        ArrayList arrayList4 = this.f32481g;
                        Metadata[] metadataArr = {metadata3, arrayList4.isEmpty() ? null : new Metadata(arrayList4)};
                        Metadata metadata11 = new Metadata(new Metadata.Entry[0]);
                        if (i41 != 1) {
                            if (i41 != 2 || metadata5 == null) {
                                metadata6 = metadata5;
                                break;
                            }
                            int i44 = 0;
                            while (true) {
                                Metadata.Entry[] entryArr2 = metadata5.f9548a;
                                if (i44 >= entryArr2.length) {
                                    metadata6 = metadata5;
                                    break;
                                }
                                Metadata.Entry entry = entryArr2[i44];
                                if (entry instanceof MdtaMetadataEntry) {
                                    MdtaMetadataEntry mdtaMetadataEntry2 = (MdtaMetadataEntry) entry;
                                    metadata6 = metadata5;
                                    if ("com.android.capture.fps".equals(mdtaMetadataEntry2.f9625a)) {
                                        metadata11 = new Metadata(mdtaMetadataEntry2);
                                        break;
                                    }
                                } else {
                                    metadata6 = metadata5;
                                }
                                i44++;
                                metadata5 = metadata6;
                            }
                        } else if (metadata4 == null) {
                            metadata6 = metadata5;
                            break;
                        } else {
                            metadata6 = metadata5;
                            metadata11 = metadata4;
                        }
                        int i45 = 0;
                        while (true) {
                            entryArr = metadata11.f9548a;
                            if (i45 >= 2) {
                                break;
                            }
                            Metadata metadata12 = metadataArr[i45];
                            if (metadata12 != null) {
                                Metadata.Entry[] entryArr3 = metadata12.f9548a;
                                if (entryArr3.length != 0) {
                                    int i46 = j0.f21513a;
                                    Object[] objArrCopyOf = Arrays.copyOf(entryArr, entryArr.length + entryArr3.length);
                                    System.arraycopy(entryArr3, 0, objArrCopyOf, entryArr.length, entryArr3.length);
                                    metadata11 = new Metadata((Metadata.Entry[]) objArrCopyOf);
                                }
                            }
                            i45++;
                            i40 = i40;
                        }
                        i11 = i40;
                        if (entryArr.length > 0) {
                            bVarA.f9447i = metadata11;
                        }
                        aVar.f32497c.b(new Format(bVarA));
                        if (i41 == 2 && size2 == -1) {
                            size2 = arrayList.size();
                        }
                        arrayList.add(aVar);
                    }
                    i40 = i11 + 1;
                    arrayListE = arrayListE;
                    size = size;
                    qVar = qVar;
                    metadata5 = metadata6;
                }
                long j11 = 0;
                this.f32493t = size2;
                this.u = jMax;
                a[] aVarArr = (a[]) arrayList.toArray(new a[0]);
                this.f32491r = aVarArr;
                long[][] jArr = new long[aVarArr.length][];
                int[] iArr = new int[aVarArr.length];
                long[] jArr2 = new long[aVarArr.length];
                boolean[] zArr = new boolean[aVarArr.length];
                for (int i47 = 0; i47 < aVarArr.length; i47++) {
                    jArr[i47] = new long[aVarArr[i47].f32496b.f32543b];
                    jArr2[i47] = aVarArr[i47].f32496b.f32547f[0];
                }
                int i48 = 0;
                while (i48 < aVarArr.length) {
                    long j12 = Long.MAX_VALUE;
                    int i49 = -1;
                    for (int i50 = 0; i50 < aVarArr.length; i50++) {
                        if (!zArr[i50]) {
                            long j13 = jArr2[i50];
                            if (j13 <= j12) {
                                i49 = i50;
                                j12 = j13;
                            }
                        }
                    }
                    int i51 = iArr[i49];
                    long[] jArr3 = jArr[i49];
                    jArr3[i51] = j11;
                    m mVar2 = aVarArr[i49].f32496b;
                    j11 += (long) mVar2.f32545d[i51];
                    int i52 = i51 + 1;
                    iArr[i49] = i52;
                    if (i52 < jArr3.length) {
                        jArr2[i49] = mVar2.f32547f[i52];
                    } else {
                        zArr[i49] = true;
                        i48++;
                    }
                }
                this.f32492s = jArr;
                jVar.e();
                jVar.a(this);
                arrayDeque.clear();
                this.f32482h = 2;
            } else if (!arrayDeque4.isEmpty()) {
                arrayDeque4.peek().f32413d.add(c0336aPop);
            }
        }
        if (this.f32482h != 2) {
            this.f32482h = 0;
            this.f32484k = 0;
        }
    }

    @Override // l5.h
    public final void release() {
    }
}
