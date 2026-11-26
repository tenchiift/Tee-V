package f4;

import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import android.util.Log;
import android.util.SparseArray;
import androidx.appcompat.widget.y;
import b5.h;
import b5.i;
import c4.g0;
import com.google.android.exoplayer.MediaFormat;
import com.google.android.gms.internal.cast.m;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import e4.e;
import e4.l;
import e4.o;
import e4.p;
import e4.r;
import e4.s;
import e4.t;
import g4.f;
import g4.g;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f22652a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f22653b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a5.l f22654c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final p f22655d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p.b f22656e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h<g4.d> f22657f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final f4.d f22658g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList<C0225b> f22659h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SparseArray<c> f22660i;
    public final a4.b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f22661k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f22662l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long[] f22663m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f22664n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f22665o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public g4.d f22666p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public g4.d f22667q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public C0225b f22668r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f22669s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public g0 f22670t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f22671v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f22672w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public IOException f22673x;

    public interface a {
        void f(int i10, g0 g0Var);
    }

    /* JADX INFO: renamed from: f4.b$b, reason: collision with other inner class name */
    public static final class C0225b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaFormat f22674a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22675b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22676c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22677d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final o f22678e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final o[] f22679f;

        public C0225b(MediaFormat mediaFormat, int i10, o oVar) {
            this.f22674a = mediaFormat;
            this.f22677d = i10;
            this.f22678e = oVar;
            this.f22679f = null;
            this.f22675b = -1;
            this.f22676c = -1;
        }

        public C0225b(MediaFormat mediaFormat, int i10, o[] oVarArr, int i11, int i12) {
            this.f22674a = mediaFormat;
            this.f22677d = i10;
            this.f22679f = oVarArr;
            this.f22675b = i11;
            this.f22676c = i12;
            this.f22678e = null;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22680a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f22681b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final HashMap<String, d> f22682c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int[] f22683d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public h4.a f22684e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f22685f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f22686g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f22687h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f22688i;

        public c(int i10, g4.d dVar, int i11, C0225b c0225b) {
            this.f22680a = i10;
            f fVarB = dVar.b(i11);
            long jA = a(dVar, i11);
            List<g4.a> list = fVarB.f23130b;
            int i12 = c0225b.f22677d;
            o[] oVarArr = c0225b.f22679f;
            g4.a aVar = list.get(i12);
            List<g4.h> list2 = aVar.f23112b;
            this.f22681b = fVarB.f23129a * 1000;
            List<g4.b> list3 = aVar.f23113c;
            h4.a.C0238a c0238a = null;
            if (!list3.isEmpty()) {
                for (int i13 = 0; i13 < list3.size(); i13++) {
                    g4.b bVar = list3.get(i13);
                    UUID uuid = bVar.f23115b;
                    h4.a.b bVar2 = bVar.f23116c;
                    if (uuid != null && bVar2 != null) {
                        c0238a = c0238a == null ? new h4.a.C0238a() : c0238a;
                        c0238a.f23827a.put(bVar.f23115b, bVar2);
                    }
                }
            }
            this.f22684e = c0238a;
            if (oVarArr != null) {
                this.f22683d = new int[oVarArr.length];
                for (int i14 = 0; i14 < oVarArr.length; i14++) {
                    this.f22683d[i14] = b(oVarArr[i14].f22102a, list2);
                }
            } else {
                this.f22683d = new int[]{b(c0225b.f22678e.f22102a, list2)};
            }
            this.f22682c = new HashMap<>();
            int i15 = 0;
            while (true) {
                int[] iArr = this.f22683d;
                if (i15 >= iArr.length) {
                    d(jA, list2.get(iArr[0]));
                    return;
                } else {
                    g4.h hVar = list2.get(iArr[i15]);
                    this.f22682c.put(hVar.f23135a.f22102a, new d(this.f22681b, jA, hVar));
                    i15++;
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:12:0x0035 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:13:0x0036  */
        public static long a(g4.d dVar, int i10) {
            long j;
            long j10;
            long j11;
            List<f> list = dVar.f23126h;
            if (i10 == list.size() - 1) {
                j = dVar.f23120b;
                if (j == -1) {
                    j11 = -1;
                } else {
                    j10 = list.get(i10).f23129a;
                }
                if (j11 == -1) {
                    return -1L;
                }
                return j11 * 1000;
            }
            j = list.get(i10 + 1).f23129a;
            j10 = list.get(i10).f23129a;
            j11 = j - j10;
            if (j11 == -1) {
                return -1L;
            }
            return j11 * 1000;
        }

        public static int b(String str, List list) {
            for (int i10 = 0; i10 < list.size(); i10++) {
                if (str.equals(((g4.h) list.get(i10)).f23135a.f22102a)) {
                    return i10;
                }
            }
            throw new IllegalStateException(y.e("Missing format id: ", str));
        }

        public final void c(g4.d dVar, int i10, C0225b c0225b) throws c4.a {
            f fVarB = dVar.b(i10);
            long jA = a(dVar, i10);
            List<g4.h> list = fVarB.f23130b.get(c0225b.f22677d).f23112b;
            int i11 = 0;
            while (true) {
                int[] iArr = this.f22683d;
                if (i11 >= iArr.length) {
                    d(jA, list.get(iArr[0]));
                    return;
                }
                g4.h hVar = list.get(iArr[i11]);
                d dVar2 = this.f22682c.get(hVar.f23135a.f22102a);
                f4.c cVarA = dVar2.f22690b.a();
                f4.c cVarA2 = hVar.a();
                dVar2.f22694f = jA;
                dVar2.f22690b = hVar;
                if (cVarA != null) {
                    dVar2.f22691c = cVarA2;
                    if (cVarA.c()) {
                        int iL = cVarA.l(dVar2.f22694f);
                        long jG = cVarA.g(iL, dVar2.f22694f) + cVarA.m(iL);
                        int iD = cVarA2.d();
                        long jM = cVarA2.m(iD);
                        if (jG == jM) {
                            dVar2.f22695g = ((cVarA.l(dVar2.f22694f) + 1) - iD) + dVar2.f22695g;
                        } else {
                            if (jG < jM) {
                                throw new c4.a();
                            }
                            dVar2.f22695g = (cVarA.b(jM, dVar2.f22694f) - iD) + dVar2.f22695g;
                        }
                    } else {
                        continue;
                    }
                }
                i11++;
            }
        }

        public final void d(long j, g4.h hVar) {
            f4.c cVarA = hVar.a();
            long j10 = this.f22681b;
            if (cVarA == null) {
                this.f22685f = false;
                this.f22686g = true;
                this.f22687h = j10;
                this.f22688i = j10 + j;
                return;
            }
            int iD = cVarA.d();
            int iL = cVarA.l(j);
            this.f22685f = iL == -1;
            this.f22686g = cVarA.c();
            this.f22687h = cVarA.m(iD) + j10;
            if (this.f22685f) {
                return;
            }
            this.f22688i = cVarA.g(iL, j) + cVarA.m(iL) + j10;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e4.d f22689a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public g4.h f22690b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public f4.c f22691c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public MediaFormat f22692d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f22693e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f22694f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f22695g;

        public d(long j, long j10, g4.h hVar) {
            e4.d dVar;
            this.f22693e = j;
            this.f22694f = j10;
            this.f22690b = hVar;
            String str = hVar.f23135a.f22103b;
            if (b.k(str)) {
                dVar = null;
            } else {
                dVar = new e4.d((str.startsWith(MimeTypes.VIDEO_WEBM) || str.startsWith("audio/webm") || str.startsWith("application/webm")) ? new p4.d(new p4.a(), 1) : new l4.d());
            }
            this.f22689a = dVar;
            this.f22691c = hVar.a();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public b(h hVar, f4.d dVar, a5.l lVar, p.a aVar, long j, Handler handler, a aVar2, int i10) {
        g4.d dVar2 = (g4.d) hVar.f4480l;
        a4.b bVar = new a4.b();
        this.f22657f = hVar;
        this.f22666p = dVar2;
        this.f22658g = dVar;
        this.f22654c = lVar;
        this.f22655d = aVar;
        this.j = bVar;
        this.f22661k = aw.dK;
        this.f22662l = j * 1000;
        this.f22671v = true;
        this.f22652a = handler;
        this.f22653b = aVar2;
        this.f22665o = i10;
        this.f22656e = new p.b();
        this.f22663m = new long[2];
        this.f22660i = new SparseArray<>();
        this.f22659h = new ArrayList<>();
        this.f22664n = dVar2.f23121c;
    }

    public static String h(o oVar) {
        String str = oVar.f22103b;
        String str2 = oVar.f22110i;
        if (i.d(str).equals(MimeTypes.BASE_TYPE_AUDIO)) {
            return i.c(str2);
        }
        if (i.d(str).equals(MimeTypes.BASE_TYPE_VIDEO)) {
            return i.e(str2);
        }
        if (k(str)) {
            return str;
        }
        if (!"application/mp4".equals(str)) {
            return null;
        }
        if ("stpp".equals(str2)) {
            return "application/ttml+xml";
        }
        if ("wvtt".equals(str2)) {
            return "application/x-mp4vtt";
        }
        return null;
    }

    public static MediaFormat i(int i10, o oVar, String str, long j) {
        if (i10 == 0) {
            return MediaFormat.i(oVar.f22102a, str, oVar.f22104c, -1, j, oVar.f22105d, oVar.f22106e, null, -1, -1.0f, null, -1, null);
        }
        if (i10 == 1) {
            return MediaFormat.f(oVar.f22102a, str, oVar.f22104c, -1, j, oVar.f22108g, oVar.f22109h, null, oVar.j, -1);
        }
        if (i10 != 2) {
            return null;
        }
        return MediaFormat.g(oVar.f22104c, j, Long.MAX_VALUE, oVar.f22102a, str, oVar.j);
    }

    public static boolean k(String str) {
        return "text/vtt".equals(str) || "application/ttml+xml".equals(str);
    }

    @Override // e4.l
    public final void a() throws IOException {
        h.b bVar;
        IOException iOException = this.f22673x;
        if (iOException != null) {
            throw iOException;
        }
        h<g4.d> hVar = this.f22657f;
        if (hVar != null && (bVar = hVar.f4479k) != null && hVar.f4478i > hVar.f4472c) {
            throw bVar;
        }
    }

    @Override // e4.l
    public final MediaFormat b(int i10) {
        return this.f22659h.get(i10).f22674a;
    }

    @Override // e4.l
    public final void c(e4.c cVar) {
        h4.a aVar;
        i4.l lVar;
        if (cVar instanceof r) {
            r rVar = (r) cVar;
            String str = rVar.f22033c.f22102a;
            c cVar2 = this.f22660i.get(rVar.f22035e);
            if (cVar2 == null) {
                return;
            }
            d dVar = cVar2.f22682c.get(str);
            MediaFormat mediaFormat = rVar.f22119h;
            if (mediaFormat != null) {
                dVar.f22692d = mediaFormat;
            }
            if (dVar.f22691c == null && (lVar = rVar.j) != null) {
                rVar.f22034d.f347a.toString();
                dVar.f22691c = new m((i4.a) lVar);
            }
            if (cVar2.f22684e != null || (aVar = rVar.f22120i) == null) {
                return;
            }
            cVar2.f22684e = aVar;
        }
    }

    /* JADX WARN: Code duplicated, block: B:112:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:113:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:116:0x0253  */
    /* JADX WARN: Code duplicated, block: B:118:0x026a  */
    /* JADX WARN: Code duplicated, block: B:123:0x029f  */
    /* JADX WARN: Code duplicated, block: B:125:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:127:0x02b7  */
    /* JADX WARN: Code duplicated, block: B:128:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:130:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:132:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:135:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:139:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:142:0x02fd  */
    /* JADX WARN: Code duplicated, block: B:144:0x0307  */
    /* JADX WARN: Code duplicated, block: B:146:0x030b  */
    /* JADX WARN: Code duplicated, block: B:148:0x0310  */
    /* JADX WARN: Code duplicated, block: B:153:0x031d  */
    /* JADX WARN: Code duplicated, block: B:154:0x031f  */
    /* JADX WARN: Code duplicated, block: B:93:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:94:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:97:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:98:0x01b2  */
    @Override // e4.l
    public final void d(List<? extends s> list, long j, e eVar) {
        List<? extends s> list2;
        long jMax;
        int i10;
        c cVarValueAt;
        d dVar;
        g4.h hVar;
        MediaFormat mediaFormat;
        g gVar;
        g gVarE;
        e4.d dVar2;
        int i11;
        e4.d dVar3;
        int i12;
        String str;
        String strN;
        g gVar2;
        long j10;
        long j11;
        long j12;
        long j13;
        long j14;
        g gVar3;
        long j15;
        long j16;
        int i13;
        int iD;
        int i14;
        int i15;
        C0225b c0225b;
        int i16;
        boolean z10;
        o oVar;
        long jM;
        long jG;
        a5.g gVar4;
        long j17;
        boolean zK;
        a5.l lVar;
        e4.c mVar;
        e4.c cVar;
        if (this.f22673x != null) {
            eVar.f22043b = null;
            return;
        }
        int size = list.size();
        p.b bVar = this.f22656e;
        bVar.f22115a = size;
        if (bVar.f22117c == null || !this.f22672w) {
            C0225b c0225b2 = this.f22668r;
            o[] oVarArr = c0225b2.f22679f;
            if (oVarArr != null) {
                list2 = list;
                jMax = j;
                this.f22655d.a(list2, jMax, oVarArr, this.f22656e);
            } else {
                list2 = list;
                jMax = j;
                bVar.f22117c = c0225b2.f22678e;
                bVar.f22116b = 2;
            }
        } else {
            list2 = list;
            jMax = j;
        }
        o oVar2 = bVar.f22117c;
        int i17 = bVar.f22115a;
        eVar.f22042a = i17;
        if (oVar2 == null) {
            eVar.f22043b = null;
            return;
        }
        if (i17 == list2.size() && (cVar = eVar.f22043b) != null && cVar.f22033c.equals(oVar2)) {
            return;
        }
        eVar.f22043b = null;
        g0 g0Var = this.f22670t;
        long[] jArr = this.f22663m;
        g0Var.a(jArr);
        boolean zIsEmpty = list2.isEmpty();
        boolean z11 = this.f22664n;
        SparseArray<c> sparseArray = this.f22660i;
        boolean z12 = true;
        if (!zIsEmpty) {
            if (this.f22671v) {
                this.f22671v = false;
            }
            s sVar = list2.get(eVar.f22042a - 1);
            long j18 = sVar.f22124h;
            int i18 = sVar.f22125i;
            o oVar3 = sVar.f22033c;
            int i19 = sVar.f22035e;
            if (z11 && j18 < jArr[0]) {
                this.f22673x = new c4.a();
                return;
            }
            if (!this.f22666p.f23121c || j18 < jArr[1]) {
                c cVarValueAt2 = sparseArray.valueAt(sparseArray.size() - 1);
                if (i19 == cVarValueAt2.f22680a) {
                    d dVar4 = cVarValueAt2.f22682c.get(oVar3.f22102a);
                    int i20 = i18 + 1;
                    int iL = dVar4.f22691c.l(dVar4.f22694f);
                    if (iL != -1 && i20 > iL + dVar4.f22695g) {
                        if (this.f22666p.f23121c) {
                            return;
                        }
                        eVar.f22044c = true;
                        return;
                    }
                }
                c cVar2 = sparseArray.get(i19);
                if (cVar2 == null) {
                    cVarValueAt = sparseArray.valueAt(0);
                    jMax = j;
                } else {
                    if (cVar2.f22685f) {
                        i10 = 1;
                    } else {
                        d dVar5 = cVar2.f22682c.get(oVar3.f22102a);
                        int i21 = i18 + 1;
                        i10 = 1;
                        int iL2 = dVar5.f22691c.l(dVar5.f22694f);
                        if (iL2 != -1 && i21 > iL2 + dVar5.f22695g) {
                            cVarValueAt = sparseArray.get(i19 + 1);
                            jMax = j;
                            z12 = true;
                        }
                    }
                    cVarValueAt = cVar2;
                    z12 = false;
                    jMax = j;
                }
                dVar = cVarValueAt.f22682c.get(oVar2.f22102a);
                hVar = dVar.f22690b;
                long j19 = dVar.f22693e;
                mediaFormat = dVar.f22692d;
                if (mediaFormat == null) {
                    gVar = hVar.f23139e;
                } else {
                    gVar = null;
                }
                if (dVar.f22691c == null) {
                    gVarE = hVar.e();
                } else {
                    gVarE = null;
                }
                if (gVar == null || gVarE != null) {
                    dVar2 = dVar.f22689a;
                    i11 = cVarValueAt.f22680a;
                    int i22 = bVar.f22116b;
                    if (gVar != null) {
                        str = hVar.f23137c;
                        strN = a4.c.n(str, gVar.f23133c);
                        if (gVarE != null) {
                            j10 = gVarE.f23132b;
                            if (strN.equals(a4.c.n(str, gVarE.f23133c))) {
                                j11 = gVar.f23132b;
                                if (j11 != -1) {
                                    j12 = j11;
                                    j16 = gVar.f23131a;
                                    dVar3 = dVar2;
                                    i12 = i11;
                                    j13 = -1;
                                    if (j16 + j12 == gVarE.f23131a) {
                                        if (j10 != -1) {
                                            j13 = j12 + j10;
                                        }
                                        gVar3 = new g(strN, j16, j13);
                                    }
                                    gVar2 = gVar3;
                                } else {
                                    dVar3 = dVar2;
                                    i12 = i11;
                                    j12 = j11;
                                    j13 = -1;
                                }
                                if (j10 != j13) {
                                    j14 = gVarE.f23131a;
                                    if (j14 + j10 == gVar.f23131a) {
                                        if (j11 == -1) {
                                            j15 = -1;
                                        } else {
                                            j15 = j10 + j12;
                                        }
                                        gVar3 = new g(strN, j14, j15);
                                        gVar2 = gVar3;
                                    }
                                }
                            } else {
                                dVar3 = dVar2;
                                i12 = i11;
                            }
                            gVar2 = null;
                        } else {
                            dVar3 = dVar2;
                            i12 = i11;
                            gVar2 = null;
                        }
                        if (gVar2 != null) {
                            gVar = gVar2;
                        }
                    } else {
                        dVar3 = dVar2;
                        i12 = i11;
                        gVar = gVarE;
                    }
                    Uri uriO = a4.c.o(hVar.f23137c, gVar.f23133c);
                    long j20 = gVar.f23131a;
                    r rVar = new r(this.f22654c, new a5.g(uriO, j20, j20, gVar.f23132b, hVar.f23138d, 0), i22, hVar.f23135a, dVar3, i12);
                    this.f22672w = true;
                    eVar.f22043b = rVar;
                }
                if (!list2.isEmpty()) {
                    if (z12) {
                        iD = dVar.f22691c.d();
                        i14 = dVar.f22695g;
                    } else {
                        i13 = list2.get(eVar.f22042a - i10).f22125i + i10;
                    }
                    i15 = i13;
                    c0225b = this.f22668r;
                    i16 = bVar.f22116b;
                    if (mediaFormat != null) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    g4.h hVar2 = dVar.f22690b;
                    oVar = hVar2.f23135a;
                    jM = dVar.f22691c.m(i15 - dVar.f22695g) + j19;
                    jG = dVar.f22691c.g(i15 - dVar.f22695g, dVar.f22694f) + dVar.f22691c.m(i15 - dVar.f22695g) + j19;
                    g gVarH = dVar.f22691c.h(i15 - dVar.f22695g);
                    Uri uriO2 = a4.c.o(hVar2.f23137c, gVarH.f23133c);
                    long j21 = gVarH.f23131a;
                    gVar4 = new a5.g(uriO2, j21, j21, gVarH.f23132b, hVar2.f23138d, 0);
                    j17 = cVarValueAt.f22681b - hVar2.f23136b;
                    zK = k(oVar.f22103b);
                    lVar = this.f22654c;
                    if (zK) {
                        mVar = new t(lVar, gVar4, oVar, jM, jG, i15, c0225b.f22674a, cVarValueAt.f22680a);
                    } else {
                        mVar = new e4.m(lVar, gVar4, i16, oVar, jM, jG, i15, j17, dVar.f22689a, mediaFormat, c0225b.f22675b, c0225b.f22676c, cVarValueAt.f22684e, z10, cVarValueAt.f22680a);
                    }
                    e4.c cVar3 = mVar;
                    this.f22672w = false;
                    eVar.f22043b = cVar3;
                    return;
                }
                iD = dVar.f22691c.b(jMax - j19, dVar.f22694f);
                i14 = dVar.f22695g;
                i13 = iD + i14;
                i15 = i13;
                c0225b = this.f22668r;
                i16 = bVar.f22116b;
                if (mediaFormat != null) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                g4.h hVar3 = dVar.f22690b;
                oVar = hVar3.f23135a;
                jM = dVar.f22691c.m(i15 - dVar.f22695g) + j19;
                jG = dVar.f22691c.g(i15 - dVar.f22695g, dVar.f22694f) + dVar.f22691c.m(i15 - dVar.f22695g) + j19;
                g gVarH2 = dVar.f22691c.h(i15 - dVar.f22695g);
                Uri uriO3 = a4.c.o(hVar3.f23137c, gVarH2.f23133c);
                long j22 = gVarH2.f23131a;
                gVar4 = new a5.g(uriO3, j22, j22, gVarH2.f23132b, hVar3.f23138d, 0);
                j17 = cVarValueAt.f22681b - hVar3.f23136b;
                zK = k(oVar.f22103b);
                lVar = this.f22654c;
                if (zK) {
                    mVar = new t(lVar, gVar4, oVar, jM, jG, i15, c0225b.f22674a, cVarValueAt.f22680a);
                } else {
                    mVar = new e4.m(lVar, gVar4, i16, oVar, jM, jG, i15, j17, dVar.f22689a, mediaFormat, c0225b.f22675b, c0225b.f22676c, cVarValueAt.f22684e, z10, cVarValueAt.f22680a);
                }
                e4.c cVar4 = mVar;
                this.f22672w = false;
                eVar.f22043b = cVar4;
                return;
            }
            return;
        }
        if (z11) {
            if (jMax != 0) {
                this.f22671v = false;
            }
            jMax = this.f22671v ? Math.max(jArr[0], jArr[1] - this.f22661k) : Math.max(Math.min(jMax, jArr[1] - 1), jArr[0]);
        }
        if (jMax >= sparseArray.valueAt(0).f22687h) {
            int i23 = 0;
            while (true) {
                if (i23 >= sparseArray.size() - 1) {
                    cVarValueAt = sparseArray.valueAt(sparseArray.size() - 1);
                    break;
                }
                c cVarValueAt3 = sparseArray.valueAt(i23);
                if (cVarValueAt3.f22685f) {
                    throw new IllegalStateException("Period has unbounded index");
                }
                if (jMax < cVarValueAt3.f22688i) {
                    cVarValueAt = cVarValueAt3;
                    break;
                }
                i23++;
            }
        } else {
            cVarValueAt = sparseArray.valueAt(0);
        }
        i10 = 1;
        dVar = cVarValueAt.f22682c.get(oVar2.f22102a);
        hVar = dVar.f22690b;
        long j110 = dVar.f22693e;
        mediaFormat = dVar.f22692d;
        if (mediaFormat == null) {
            gVar = hVar.f23139e;
        } else {
            gVar = null;
        }
        if (dVar.f22691c == null) {
            gVarE = hVar.e();
        } else {
            gVarE = null;
        }
        if (gVar == null) {
        }
        dVar2 = dVar.f22689a;
        i11 = cVarValueAt.f22680a;
        int i24 = bVar.f22116b;
        if (gVar != null) {
            str = hVar.f23137c;
            strN = a4.c.n(str, gVar.f23133c);
            if (gVarE != null) {
                j10 = gVarE.f23132b;
                if (strN.equals(a4.c.n(str, gVarE.f23133c))) {
                    dVar3 = dVar2;
                    i12 = i11;
                } else {
                    j11 = gVar.f23132b;
                    if (j11 != -1) {
                        j12 = j11;
                        j16 = gVar.f23131a;
                        dVar3 = dVar2;
                        i12 = i11;
                        j13 = -1;
                        if (j16 + j12 == gVarE.f23131a) {
                            if (j10 != -1) {
                                j13 = j12 + j10;
                            }
                            gVar3 = new g(strN, j16, j13);
                        }
                        gVar2 = gVar3;
                    } else {
                        dVar3 = dVar2;
                        i12 = i11;
                        j12 = j11;
                        j13 = -1;
                    }
                    if (j10 != j13) {
                        j14 = gVarE.f23131a;
                        if (j14 + j10 == gVar.f23131a) {
                            if (j11 == -1) {
                                j15 = -1;
                            } else {
                                j15 = j10 + j12;
                            }
                            gVar3 = new g(strN, j14, j15);
                            gVar2 = gVar3;
                        }
                    }
                }
                gVar2 = null;
            } else {
                dVar3 = dVar2;
                i12 = i11;
                gVar2 = null;
            }
            if (gVar2 != null) {
                gVar = gVar2;
            }
        } else {
            dVar3 = dVar2;
            i12 = i11;
            gVar = gVarE;
        }
        Uri uriO4 = a4.c.o(hVar.f23137c, gVar.f23133c);
        long j23 = gVar.f23131a;
        r rVar2 = new r(this.f22654c, new a5.g(uriO4, j23, j23, gVar.f23132b, hVar.f23138d, 0), i24, hVar.f23135a, dVar3, i12);
        this.f22672w = true;
        eVar.f22043b = rVar2;
    }

    @Override // e4.l
    public final void disable() {
        a5.p pVar;
        if (this.f22668r.f22679f != null) {
            this.f22655d.getClass();
        }
        h<g4.d> hVar = this.f22657f;
        if (hVar != null) {
            int i10 = hVar.f4474e - 1;
            hVar.f4474e = i10;
            if (i10 == 0 && (pVar = hVar.f4475f) != null) {
                pVar.b(null);
                hVar.f4475f = null;
            }
        }
        this.f22660i.clear();
        this.f22656e.f22117c = null;
        this.f22670t = null;
        this.f22673x = null;
        this.f22668r = null;
    }

    @Override // e4.l
    public final void e() {
        h<g4.d> hVar = this.f22657f;
        if (hVar != null && this.f22666p.f23121c && this.f22673x == null) {
            g4.d dVar = hVar.f4480l;
            if (dVar != null && dVar != this.f22667q) {
                l(dVar);
                this.f22667q = dVar;
            }
            long j = this.f22666p.f23122d;
            if (j == 0) {
                j = ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT;
            }
            if (SystemClock.elapsedRealtime() > this.f22657f.f4481m + j) {
                this.f22657f.a();
            }
        }
    }

    @Override // e4.l
    public final void f(int i10) {
        C0225b c0225b = this.f22659h.get(i10);
        this.f22668r = c0225b;
        if (c0225b.f22679f != null) {
            this.f22655d.getClass();
        }
        h<g4.d> hVar = this.f22657f;
        if (hVar == null) {
            l(this.f22666p);
            return;
        }
        int i11 = hVar.f4474e;
        hVar.f4474e = i11 + 1;
        if (i11 == 0) {
            hVar.f4478i = 0;
            hVar.f4479k = null;
        }
        l(hVar.f4480l);
    }

    public final void g(g4.d dVar, int i10, int i11) {
        g4.a aVar = dVar.b(0).f23130b.get(i10);
        o oVar = aVar.f23112b.get(i11).f23135a;
        String strH = h(oVar);
        String str = oVar.f22102a;
        if (strH == null) {
            Log.w("DashChunkSource", "Skipped track " + str + " (unknown media mime type)");
            return;
        }
        MediaFormat mediaFormatI = i(aVar.f23111a, oVar, strH, dVar.f23121c ? -1L : dVar.f23120b * 1000);
        if (mediaFormatI != null) {
            this.f22659h.add(new C0225b(mediaFormatI, i10, oVar));
            return;
        }
        Log.w("DashChunkSource", "Skipped track " + str + " (unknown media format)");
    }

    @Override // e4.l
    public final int getTrackCount() {
        return this.f22659h.size();
    }

    @Override // e4.l
    public final boolean j() {
        if (!this.u) {
            this.u = true;
            try {
                this.f22658g.a(this.f22666p, this);
            } catch (IOException e10) {
                this.f22673x = e10;
            }
        }
        return this.f22673x == null;
    }

    public final void l(g4.d dVar) {
        SparseArray<c> sparseArray;
        long jCurrentTimeMillis;
        g0 bVar;
        long j;
        f fVarB = dVar.b(0);
        List<f> list = dVar.f23126h;
        while (true) {
            sparseArray = this.f22660i;
            if (sparseArray.size() <= 0 || sparseArray.valueAt(0).f22681b >= fVarB.f23129a * 1000) {
                break;
            } else {
                sparseArray.remove(sparseArray.valueAt(0).f22680a);
            }
        }
        if (sparseArray.size() > list.size()) {
            return;
        }
        try {
            int size = sparseArray.size();
            if (size > 0) {
                sparseArray.valueAt(0).c(dVar, 0, this.f22668r);
                if (size > 1) {
                    int i10 = size - 1;
                    sparseArray.valueAt(i10).c(dVar, i10, this.f22668r);
                }
            }
            for (int size2 = sparseArray.size(); size2 < list.size(); size2++) {
                sparseArray.put(this.f22669s, new c(this.f22669s, dVar, size2, this.f22668r));
                this.f22669s++;
            }
            a4.b bVar2 = this.j;
            long j10 = this.f22662l;
            if (j10 != 0) {
                bVar2.getClass();
                jCurrentTimeMillis = (SystemClock.elapsedRealtime() * 1000) + j10;
            } else {
                jCurrentTimeMillis = System.currentTimeMillis() * 1000;
            }
            c cVarValueAt = sparseArray.valueAt(0);
            c cVarValueAt2 = sparseArray.valueAt(sparseArray.size() - 1);
            if (!this.f22666p.f23121c || cVarValueAt2.f22686g) {
                long j11 = cVarValueAt.f22687h;
                if (cVarValueAt2.f22685f) {
                    throw new IllegalStateException("Period has unbounded index");
                }
                bVar = new g0.b(j11, cVarValueAt2.f22688i);
            } else {
                long j12 = cVarValueAt.f22687h;
                boolean z10 = cVarValueAt2.f22685f;
                if (z10) {
                    j = Long.MAX_VALUE;
                } else {
                    if (z10) {
                        throw new IllegalStateException("Period has unbounded index");
                    }
                    j = cVarValueAt2.f22688i;
                }
                long j13 = j;
                bVar2.getClass();
                long jElapsedRealtime = SystemClock.elapsedRealtime() * 1000;
                g4.d dVar2 = this.f22666p;
                long j14 = jElapsedRealtime - (jCurrentTimeMillis - (dVar2.f23119a * 1000));
                long j15 = dVar2.f23123e;
                bVar = new g0.a(j12, j13, j14, j15 != -1 ? j15 * 1000 : -1L, this.j);
            }
            g0 g0Var = this.f22670t;
            if (g0Var == null || !g0Var.equals(bVar)) {
                this.f22670t = bVar;
                Handler handler = this.f22652a;
                if (handler != null && this.f22653b != null) {
                    handler.post(new f4.a(this, bVar));
                }
            }
            this.f22666p = dVar;
        } catch (c4.a e10) {
            this.f22673x = e10;
        }
    }
}
