package l6;

import ah.o;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Pair;
import android.util.SparseArray;
import android.util.SparseIntArray;
import androidx.appcompat.view.menu.r;
import c7.w;
import c7.x;
import com.applovin.impl.a9;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import com.google.android.exoplayer2.metadata.id3.PrivFrame;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.g0;
import d7.h0;
import d7.j0;
import d7.p;
import d7.s;
import g6.b0;
import g6.u;
import g6.z;
import j$.util.DesugarCollections;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import q9.l0;

/* JADX INFO: loaded from: classes.dex */
public final class l implements x.a<i6.e>, x.e, b0, l5.j, z.c {
    public static final Set<Integer> X = DesugarCollections.unmodifiableSet(new HashSet(Arrays.asList(1, 2, 5)));
    public int A;
    public boolean B;
    public boolean C;
    public int D;
    public Format E;
    public Format F;
    public boolean G;
    public TrackGroupArray H;
    public Set<TrackGroup> I;
    public int[] J;
    public int K;
    public boolean L;
    public boolean[] M;
    public boolean[] N;
    public long O;
    public long P;
    public boolean Q;
    public boolean R;
    public boolean S;
    public boolean T;
    public long U;
    public DrmInitData V;
    public i W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27461a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f27462b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f27463c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c7.m f27464d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Format f27465e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f27466f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f27467g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w f27468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f27469i = new x("Loader:HlsSampleStreamWrapper");
    public final u.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f27470k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f.b f27471l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<i> f27472m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final List<i> f27473n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final a9 f27474o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final o f27475p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Handler f27476q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList<k> f27477r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Map<String, DrmInitData> f27478s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public i6.e f27479t;
    public b[] u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int[] f27480v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final HashSet f27481w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final SparseIntArray f27482x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public a f27483y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f27484z;

    public static class a implements l5.w {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final Format f27485f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final Format f27486g;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f27487a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f27488b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Format f27489c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public byte[] f27490d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f27491e;

        static {
            Format.b bVar = new Format.b();
            bVar.f9448k = "application/id3";
            f27485f = new Format(bVar);
            Format.b bVar2 = new Format.b();
            bVar2.f9448k = "application/x-emsg";
            f27486g = new Format(bVar2);
        }

        public a(b bVar, int i10) {
            this.f27487a = bVar;
            if (i10 == 1) {
                this.f27488b = f27485f;
            } else {
                if (i10 != 3) {
                    throw new IllegalArgumentException(r.f(i10, "Unknown metadataType: "));
                }
                this.f27488b = f27486g;
            }
            this.f27490d = new byte[0];
            this.f27491e = 0;
        }

        @Override // l5.w
        public final /* synthetic */ void a(int i10, d7.x xVar) {
            androidx.mediarouter.media.x.a(this, xVar, i10);
        }

        @Override // l5.w
        public final void b(Format format) {
            this.f27489c = format;
            this.f27487a.b(this.f27488b);
        }

        @Override // l5.w
        public final void c(int i10, d7.x xVar) {
            int i11 = this.f27491e + i10;
            byte[] bArr = this.f27490d;
            if (bArr.length < i11) {
                this.f27490d = Arrays.copyOf(bArr, (i11 / 2) + i11);
            }
            xVar.c(this.f27491e, this.f27490d, i10);
            this.f27491e += i10;
        }

        @Override // l5.w
        public final void d(long j, int i10, int i11, int i12, l5.w.a aVar) {
            this.f27489c.getClass();
            int i13 = this.f27491e - i12;
            d7.x xVar = new d7.x(Arrays.copyOfRange(this.f27490d, i13 - i11, i13));
            byte[] bArr = this.f27490d;
            System.arraycopy(bArr, i13, bArr, 0, i12);
            this.f27491e = i12;
            String str = this.f27489c.f9425l;
            Format format = this.f27488b;
            String str2 = format.f9425l;
            String str3 = format.f9425l;
            if (!j0.a(str, str2)) {
                if (!"application/x-emsg".equals(this.f27489c.f9425l)) {
                    p.f("EmsgUnwrappingTrackOutput", "Ignoring sample for unsupported format: " + this.f27489c.f9425l);
                    return;
                }
                EventMessage eventMessageS = a6.a.s(xVar);
                Format formatP = eventMessageS.p();
                if (formatP == null || !j0.a(str3, formatP.f9425l)) {
                    p.f("EmsgUnwrappingTrackOutput", "Ignoring EMSG. Expected it to contain wrapped " + str3 + " but actual wrapped format: " + eventMessageS.p());
                    return;
                }
                byte[] bArrF = eventMessageS.F();
                bArrF.getClass();
                xVar = new d7.x(bArrF);
            }
            int iA = xVar.a();
            b bVar = this.f27487a;
            bVar.c(iA, xVar);
            bVar.d(j, i10, iA, i12, aVar);
        }

        @Override // l5.w
        public final int e(c7.g gVar, int i10, boolean z10) throws IOException {
            int i11 = this.f27491e + i10;
            byte[] bArr = this.f27490d;
            if (bArr.length < i11) {
                this.f27490d = Arrays.copyOf(bArr, (i11 / 2) + i11);
            }
            int i12 = gVar.read(this.f27490d, this.f27491e, i10);
            if (i12 != -1) {
                this.f27491e += i12;
                return i12;
            }
            if (z10) {
                return -1;
            }
            throw new EOFException();
        }
    }

    public static final class b extends z {
        public final Map<String, DrmInitData> I;
        public DrmInitData J;

        public b() {
            throw null;
        }

        public b(c7.m mVar, Looper looper, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar, Map map) {
            super(mVar, looper, eVar, aVar);
            this.I = map;
        }

        @Override // g6.z
        public final Format m(Format format) {
            DrmInitData drmInitData;
            DrmInitData drmInitData2 = this.J;
            if (drmInitData2 == null) {
                drmInitData2 = format.f9428o;
            }
            if (drmInitData2 != null && (drmInitData = this.I.get(drmInitData2.f9465c)) != null) {
                drmInitData2 = drmInitData;
            }
            Metadata metadata = format.j;
            Metadata metadata2 = null;
            if (metadata == null) {
                metadata = metadata2;
            } else {
                Metadata.Entry[] entryArr = metadata.f9548a;
                int length = entryArr.length;
                int i10 = 0;
                int i11 = 0;
                while (true) {
                    if (i11 >= length) {
                        i11 = -1;
                        break;
                    }
                    Metadata.Entry entry = entryArr[i11];
                    if ((entry instanceof PrivFrame) && "com.apple.streaming.transportStreamTimestamp".equals(((PrivFrame) entry).f9619b)) {
                        break;
                    }
                    i11++;
                }
                if (i11 != -1) {
                    if (length != 1) {
                        Metadata.Entry[] entryArr2 = new Metadata.Entry[length - 1];
                        while (i10 < length) {
                            if (i10 != i11) {
                                entryArr2[i10 < i11 ? i10 : i10 - 1] = entryArr[i10];
                            }
                            i10++;
                        }
                        metadata2 = new Metadata(entryArr2);
                    }
                    metadata = metadata2;
                }
            }
            if (drmInitData2 != format.f9428o || metadata != format.j) {
                Format.b bVarA = format.a();
                bVarA.f9451n = drmInitData2;
                bVarA.f9447i = metadata;
                format = new Format(bVarA);
            }
            return super.m(format);
        }
    }

    public l(int i10, j jVar, f fVar, Map map, c7.m mVar, long j, Format format, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar, w wVar, u.a aVar2, int i11) {
        this.f27461a = i10;
        this.f27462b = jVar;
        this.f27463c = fVar;
        this.f27478s = map;
        this.f27464d = mVar;
        this.f27465e = format;
        this.f27466f = eVar;
        this.f27467g = aVar;
        this.f27468h = wVar;
        this.j = aVar2;
        this.f27470k = i11;
        f.b bVar = new f.b();
        bVar.f27413a = null;
        bVar.f27414b = false;
        bVar.f27415c = null;
        this.f27471l = bVar;
        this.f27480v = new int[0];
        Set<Integer> set = X;
        this.f27481w = new HashSet(set.size());
        this.f27482x = new SparseIntArray(set.size());
        this.u = new b[0];
        this.N = new boolean[0];
        this.M = new boolean[0];
        ArrayList<i> arrayList = new ArrayList<>();
        this.f27472m = arrayList;
        this.f27473n = DesugarCollections.unmodifiableList(arrayList);
        this.f27477r = new ArrayList<>();
        this.f27474o = new a9(this, 5);
        this.f27475p = new o(this, 7);
        this.f27476q = j0.n(null);
        this.O = j;
        this.P = j;
    }

    public static Format w(Format format, Format format2, boolean z10) {
        String strB;
        if (format == null) {
            return format2;
        }
        String str = format.f9423i;
        String strD = format2.f9425l;
        int iH = s.h(strD);
        if (j0.q(iH, str) == 1) {
            strB = j0.r(iH, str);
            strD = s.d(strB);
        } else {
            strB = s.b(str, strD);
        }
        Format.b bVarA = format2.a();
        bVarA.f9439a = format.f9415a;
        bVarA.f9440b = format.f9416b;
        bVarA.f9441c = format.f9417c;
        bVarA.f9442d = format.f9418d;
        bVarA.f9443e = format.f9419e;
        bVarA.f9444f = z10 ? format.f9420f : -1;
        bVarA.f9445g = z10 ? format.f9421g : -1;
        bVarA.f9446h = strB;
        if (iH == 2) {
            bVarA.f9453p = format.f9430q;
            bVarA.f9454q = format.f9431r;
            bVarA.f9455r = format.f9432s;
        }
        if (strD != null) {
            bVarA.f9448k = strD;
        }
        int i10 = format.f9437y;
        if (i10 != -1 && iH == 1) {
            bVarA.f9460x = i10;
        }
        Metadata metadata = format.j;
        if (metadata != null) {
            Metadata metadata2 = format2.j;
            if (metadata2 != null) {
                Metadata.Entry[] entryArr = metadata.f9548a;
                if (entryArr.length == 0) {
                    metadata = metadata2;
                } else {
                    Metadata.Entry[] entryArr2 = metadata2.f9548a;
                    Object[] objArrCopyOf = Arrays.copyOf(entryArr2, entryArr2.length + entryArr.length);
                    System.arraycopy(entryArr, 0, objArrCopyOf, entryArr2.length, entryArr.length);
                    metadata = new Metadata((Metadata.Entry[]) objArrCopyOf);
                }
            }
            bVarA.f9447i = metadata;
        }
        return new Format(bVarA);
    }

    public static int z(int i10) {
        if (i10 == 1) {
            return 2;
        }
        if (i10 != 2) {
            return i10 != 3 ? 0 : 1;
        }
        return 3;
    }

    public final boolean A() {
        return this.P != -9223372036854775807L;
    }

    public final void B() {
        if (!this.G && this.J == null && this.B) {
            int i10 = 0;
            for (b bVar : this.u) {
                if (bVar.t() == null) {
                    return;
                }
            }
            TrackGroupArray trackGroupArray = this.H;
            if (trackGroupArray != null) {
                int i11 = trackGroupArray.f9692a;
                int[] iArr = new int[i11];
                this.J = iArr;
                Arrays.fill(iArr, -1);
                for (int i12 = 0; i12 < i11; i12++) {
                    int i13 = 0;
                    while (true) {
                        b[] bVarArr = this.u;
                        if (i13 >= bVarArr.length) {
                            break;
                        }
                        Format formatT = bVarArr[i13].t();
                        d7.a.e(formatT);
                        Format format = this.H.f9693b[i12].f9689b[0];
                        String str = formatT.f9425l;
                        String str2 = format.f9425l;
                        int iH = s.h(str);
                        if (iH != 3) {
                            if (iH == s.h(str2)) {
                                this.J[i12] = i13;
                                break;
                            }
                            i13++;
                        } else {
                            if (j0.a(str, str2) && (!("application/cea-608".equals(str) || "application/cea-708".equals(str)) || formatT.D == format.D)) {
                                this.J[i12] = i13;
                                break;
                                break;
                            }
                            i13++;
                        }
                    }
                }
                ArrayList<k> arrayList = this.f27477r;
                int size = arrayList.size();
                while (i10 < size) {
                    k kVar = arrayList.get(i10);
                    i10++;
                    kVar.c();
                }
                return;
            }
            int length = this.u.length;
            int i14 = 0;
            int i15 = 7;
            int i16 = -1;
            while (true) {
                int i17 = 1;
                if (i14 >= length) {
                    break;
                }
                Format formatT2 = this.u[i14].t();
                d7.a.e(formatT2);
                String str3 = formatT2.f9425l;
                if (s.l(str3)) {
                    i17 = 2;
                } else if (!s.j(str3)) {
                    i17 = s.k(str3) ? 3 : 7;
                }
                if (z(i17) > z(i15)) {
                    i16 = i14;
                    i15 = i17;
                } else if (i17 == i15 && i16 != -1) {
                    i16 = -1;
                }
                i14++;
            }
            TrackGroup trackGroup = this.f27463c.f27402h;
            int i18 = trackGroup.f9688a;
            Format[] formatArr = trackGroup.f9689b;
            this.K = -1;
            this.J = new int[length];
            for (int i19 = 0; i19 < length; i19++) {
                this.J[i19] = i19;
            }
            TrackGroup[] trackGroupArr = new TrackGroup[length];
            for (int i20 = 0; i20 < length; i20++) {
                Format formatT3 = this.u[i20].t();
                d7.a.e(formatT3);
                if (i20 == i16) {
                    Format[] formatArr2 = new Format[i18];
                    if (i18 == 1) {
                        formatArr2[0] = formatT3.e(formatArr[0]);
                    } else {
                        for (int i21 = 0; i21 < i18; i21++) {
                            formatArr2[i21] = w(formatArr[i21], formatT3, true);
                        }
                    }
                    trackGroupArr[i20] = new TrackGroup(formatArr2);
                    this.K = i20;
                } else {
                    trackGroupArr[i20] = new TrackGroup(w((i15 == 2 && s.j(formatT3.f9425l)) ? this.f27465e : null, formatT3, false));
                }
            }
            this.H = v(trackGroupArr);
            d7.a.d(this.I == null);
            this.I = Collections.EMPTY_SET;
            this.C = true;
            this.f27462b.m();
        }
    }

    public final void C() throws IOException {
        this.f27469i.a();
        f fVar = this.f27463c;
        g6.b bVar = fVar.f27406m;
        if (bVar != null) {
            throw bVar;
        }
        Uri uri = fVar.f27407n;
        if (uri == null || !fVar.f27411r) {
            return;
        }
        fVar.f27401g.b(uri);
    }

    public final void D() {
        for (b bVar : this.u) {
            bVar.B(this.Q);
        }
        this.Q = false;
    }

    public final boolean E(long j, boolean z10) {
        this.O = j;
        if (A()) {
            this.P = j;
            return true;
        }
        if (this.B && !z10) {
            int length = this.u.length;
            for (int i10 = 0; i10 < length; i10++) {
                if (this.u[i10].E(j, false) || (!this.N[i10] && this.L)) {
                }
            }
            return false;
        }
        this.P = j;
        this.S = false;
        this.f27472m.clear();
        x xVar = this.f27469i;
        if (!xVar.d()) {
            xVar.f5515c = null;
            D();
            return true;
        }
        if (this.B) {
            for (b bVar : this.u) {
                bVar.i();
            }
        }
        xVar.b();
        return true;
    }

    @Override // l5.j
    public final void a(l5.u uVar) {
    }

    @Override // l5.j
    public final l5.w b(int i10, int i11) {
        b[] bVarArr;
        b bVar;
        int i12 = 0;
        while (true) {
            bVarArr = this.u;
            if (i12 >= bVarArr.length) {
                bVar = null;
                break;
            }
            if (this.f27480v[i12] == i10) {
                bVar = bVarArr[i12];
                break;
            }
            i12++;
        }
        if (bVar == null) {
            if (this.T) {
                p.f("HlsSampleStreamWrapper", "Unmapped track with id " + i10 + " of type " + i11);
                return new l5.g();
            }
            int length = bVarArr.length;
            boolean z10 = i11 == 1 || i11 == 2;
            b bVar2 = new b(this.f27464d, this.f27476q.getLooper(), this.f27466f, this.f27467g, this.f27478s);
            bVar2.u = this.O;
            if (z10) {
                bVar2.J = this.V;
                bVar2.A = true;
            }
            long j = this.U;
            if (bVar2.G != j) {
                bVar2.G = j;
                bVar2.A = true;
            }
            i iVar = this.W;
            if (iVar != null) {
                bVar2.D = iVar.f27424k;
            }
            bVar2.f23352g = this;
            int i13 = length + 1;
            int[] iArrCopyOf = Arrays.copyOf(this.f27480v, i13);
            this.f27480v = iArrCopyOf;
            iArrCopyOf[length] = i10;
            b[] bVarArr2 = this.u;
            int i14 = j0.f21513a;
            Object[] objArrCopyOf = Arrays.copyOf(bVarArr2, bVarArr2.length + 1);
            objArrCopyOf[bVarArr2.length] = bVar2;
            this.u = (b[]) objArrCopyOf;
            boolean[] zArrCopyOf = Arrays.copyOf(this.N, i13);
            this.N = zArrCopyOf;
            zArrCopyOf[length] = z10;
            this.L |= z10;
            this.f27481w.add(Integer.valueOf(i11));
            this.f27482x.append(i11, length);
            if (z(i11) > z(this.f27484z)) {
                this.A = length;
                this.f27484z = i11;
            }
            this.M = Arrays.copyOf(this.M, i13);
            bVar = bVar2;
        }
        if (i11 != 5) {
            return bVar;
        }
        if (this.f27483y == null) {
            this.f27483y = new a(bVar, this.f27470k);
        }
        return this.f27483y;
    }

    @Override // c7.x.a
    public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
        boolean zC;
        x.b bVar;
        int i11;
        i6.e eVar = (i6.e) dVar;
        boolean z10 = eVar instanceof i;
        if (z10 && !((i) eVar).K && (iOException instanceof c7.u.c) && ((i11 = ((c7.u.c) iOException).f5496b) == 410 || i11 == 404)) {
            return x.f5510d;
        }
        long j11 = eVar.f24372i.f5375b;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        c5.f.c(eVar.f24370g);
        c5.f.c(eVar.f24371h);
        w.c cVar = new w.c(i10, iOException);
        f fVar = this.f27463c;
        w.a aVarA = com.google.android.exoplayer2.trackselection.d.a(fVar.f27409p);
        w wVar = this.f27468h;
        c7.s sVar = (c7.s) wVar;
        w.b bVarA = sVar.a(aVarA, cVar);
        if (bVarA == null || bVarA.f5506a != 2) {
            zC = false;
        } else {
            long j12 = bVarA.f5507b;
            com.google.android.exoplayer2.trackselection.b bVar2 = fVar.f27409p;
            zC = bVar2.c(bVar2.h(fVar.f27402h.a(eVar.f24367d)), j12);
        }
        if (zC) {
            if (z10 && j11 == 0) {
                ArrayList<i> arrayList = this.f27472m;
                d7.a.d(arrayList.remove(arrayList.size() - 1) == eVar);
                if (arrayList.isEmpty()) {
                    this.P = this.O;
                } else {
                    ((i) q9.w.b(arrayList)).J = true;
                }
            }
            bVar = x.f5511e;
        } else {
            long jC = sVar.c(cVar);
            bVar = jC != -9223372036854775807L ? new x.b(0, jC) : x.f5512f;
        }
        x.b bVar3 = bVar;
        boolean zA = bVar3.a();
        this.j.i(kVar, eVar.f24366c, this.f27461a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h, iOException, !zA);
        if (!zA) {
            this.f27479t = null;
            wVar.getClass();
        }
        if (zC) {
            if (!this.C) {
                o(this.O);
                return bVar3;
            }
            this.f27462b.a(this);
        }
        return bVar3;
    }

    @Override // l5.j
    public final void e() {
        this.T = true;
        this.f27476q.post(this.f27475p);
    }

    @Override // g6.b0
    public final long g() {
        if (this.S) {
            return Long.MIN_VALUE;
        }
        if (A()) {
            return this.P;
        }
        long jMax = this.O;
        i iVarY = y();
        if (!iVarY.H) {
            ArrayList<i> arrayList = this.f27472m;
            iVarY = arrayList.size() > 1 ? (i) a9.b.b(2, arrayList) : null;
        }
        if (iVarY != null) {
            jMax = Math.max(jMax, iVarY.f24371h);
        }
        if (this.B) {
            for (b bVar : this.u) {
                jMax = Math.max(jMax, bVar.n());
            }
        }
        return jMax;
    }

    @Override // g6.b0
    public final long i() {
        if (A()) {
            return this.P;
        }
        if (this.S) {
            return Long.MIN_VALUE;
        }
        return y().f24371h;
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f27469i.d();
    }

    @Override // c7.x.e
    public final void j() {
        for (b bVar : this.u) {
            bVar.A();
        }
    }

    @Override // c7.x.a
    public final void m(x.d dVar, long j, long j10, boolean z10) {
        i6.e eVar = (i6.e) dVar;
        this.f27479t = null;
        long j11 = eVar.f24364a;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        this.f27468h.getClass();
        this.j.d(kVar, eVar.f24366c, this.f27461a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h);
        if (z10) {
            return;
        }
        if (A() || this.D == 0) {
            D();
        }
        if (this.D > 0) {
            this.f27462b.a(this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:109:0x0287  */
    /* JADX WARN: Code duplicated, block: B:113:0x0293  */
    /* JADX WARN: Code duplicated, block: B:115:0x0297  */
    /* JADX WARN: Code duplicated, block: B:117:0x029b  */
    /* JADX WARN: Code duplicated, block: B:121:0x02aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:122:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:125:0x02b3  */
    /* JADX WARN: Code duplicated, block: B:132:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:139:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:141:0x02db  */
    /* JADX WARN: Code duplicated, block: B:144:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:147:0x02ea A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:149:0x02ee  */
    /* JADX WARN: Code duplicated, block: B:151:0x030a  */
    /* JADX WARN: Code duplicated, block: B:152:0x0311  */
    /* JADX WARN: Code duplicated, block: B:154:0x031f  */
    /* JADX WARN: Code duplicated, block: B:155:0x0321  */
    /* JADX WARN: Code duplicated, block: B:158:0x0340  */
    /* JADX WARN: Code duplicated, block: B:160:0x0347  */
    /* JADX WARN: Code duplicated, block: B:163:0x035e  */
    /* JADX WARN: Code duplicated, block: B:164:0x0361  */
    /* JADX WARN: Code duplicated, block: B:166:0x0365  */
    /* JADX WARN: Code duplicated, block: B:167:0x036f  */
    /* JADX WARN: Code duplicated, block: B:169:0x0372  */
    /* JADX WARN: Code duplicated, block: B:170:0x037d  */
    /* JADX WARN: Code duplicated, block: B:173:0x0383 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:174:0x0385  */
    /* JADX WARN: Code duplicated, block: B:175:0x0387  */
    /* JADX WARN: Code duplicated, block: B:177:0x038a  */
    /* JADX WARN: Code duplicated, block: B:178:0x0394  */
    /* JADX WARN: Code duplicated, block: B:181:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:182:0x03b6  */
    /* JADX WARN: Code duplicated, block: B:184:0x03be  */
    /* JADX WARN: Code duplicated, block: B:187:0x03d2  */
    /* JADX WARN: Code duplicated, block: B:189:0x03d6 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:197:0x03ef  */
    /* JADX WARN: Code duplicated, block: B:200:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:203:0x03fe  */
    /* JADX WARN: Code duplicated, block: B:206:0x0405 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:212:0x0412  */
    /* JADX WARN: Code duplicated, block: B:214:0x041a  */
    /* JADX WARN: Code duplicated, block: B:217:0x0440  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // g6.b0
    public final boolean o(long j) {
        long jMax;
        List<i> list;
        bg.g gVar;
        Uri[] uriArr;
        long j10;
        long jC;
        f fVar;
        Uri uri;
        int iIntValue;
        int i10;
        x xVar;
        int i11;
        f.e eVar;
        boolean z10;
        m6.e.d dVar;
        m6.e.c cVar;
        long j11;
        Uri uriD;
        int i12;
        f.a aVarD;
        String str;
        Uri uriD2;
        f.a aVarD2;
        long j12;
        long j13;
        boolean z11;
        c7.i iVar;
        byte[] bArr;
        byte[] bArr2;
        int i13;
        boolean z12;
        byte[] bArrF;
        c7.i aVar;
        m6.e.c cVar2;
        c7.l lVar;
        c7.i iVar2;
        boolean z13;
        int i14;
        c6.a aVar2;
        l6.b bVar;
        d7.x xVar2;
        SparseArray sparseArray;
        g0 g0Var;
        c7.l lVar2;
        boolean z14;
        boolean z15;
        boolean z16;
        byte[] bArrF2;
        c7.i aVar3;
        String str2;
        if (this.S) {
            return false;
        }
        x xVar3 = this.f27469i;
        if (xVar3.d() || xVar3.c()) {
            return false;
        }
        if (A()) {
            list = Collections.EMPTY_LIST;
            jMax = this.P;
            for (b bVar2 : this.u) {
                bVar2.u = this.P;
            }
        } else {
            i iVarY = y();
            jMax = iVarY.H ? iVarY.f24371h : Math.max(this.O, iVarY.f24370g);
            list = this.f27473n;
        }
        List<i> list2 = list;
        f.b bVar3 = this.f27471l;
        bVar3.f27413a = null;
        bVar3.f27414b = false;
        bVar3.f27415c = null;
        boolean z17 = this.C || !list2.isEmpty();
        f fVar2 = this.f27463c;
        bg.g gVar2 = fVar2.j;
        Uri[] uriArr2 = fVar2.f27399e;
        m6.i iVar3 = fVar2.f27401g;
        i iVar4 = list2.isEmpty() ? null : (i) q9.w.b(list2);
        int iA = iVar4 == null ? -1 : fVar2.f27402h.a(iVar4.f24367d);
        long jMax2 = jMax - j;
        long j14 = fVar2.f27410q;
        long jMax3 = j14 != -9223372036854775807L ? j14 - j : -9223372036854775807L;
        if (iVar4 == null || fVar2.f27408o) {
            gVar = gVar2;
            uriArr = uriArr2;
        } else {
            long j15 = iVar4.f24371h - iVar4.f24370g;
            gVar = gVar2;
            uriArr = uriArr2;
            jMax2 = Math.max(0L, jMax2 - j15);
            if (jMax3 != -9223372036854775807L) {
                jMax3 = Math.max(0L, jMax3 - j15);
            }
        }
        i6.n[] nVarArrA = fVar2.a(iVar4, jMax);
        int i15 = iA;
        long j16 = jMax3;
        bg.g gVar3 = gVar;
        long j17 = jMax;
        i iVar5 = iVar4;
        fVar2.f27409p.j(jMax2, j16, list2, nVarArrA);
        int iN = fVar2.f27409p.n();
        boolean z18 = i15 != iN;
        Uri uri2 = uriArr[iN];
        if (iVar3.h(uri2)) {
            m6.e eVarG = iVar3.g(true, uri2);
            eVarG.getClass();
            long j18 = eVarG.f28183h;
            fVar2.f27408o = eVarG.f28219c;
            if (eVarG.f28189o) {
                j10 = j18;
                jC = -9223372036854775807L;
            } else {
                j10 = j18;
                jC = (j10 + eVarG.u) - iVar3.c();
            }
            fVar2.f27410q = jC;
            long jC2 = j10 - iVar3.c();
            Pair<Long, Integer> pairC = fVar2.c(iVar5, z18, eVarG, jC2, j17);
            long jLongValue = ((Long) pairC.first).longValue();
            int iIntValue2 = ((Integer) pairC.second).intValue();
            if (jLongValue >= eVarG.f28185k || iVar5 == null || !z18) {
                fVar = fVar2;
                uri = uri2;
                iIntValue = iIntValue2;
                i10 = iN;
            } else {
                Uri uri3 = uriArr[i15];
                eVarG = iVar3.g(true, uri3);
                eVarG.getClass();
                jC2 = eVarG.f28183h - iVar3.c();
                fVar = fVar2;
                Pair<Long, Integer> pairC2 = fVar.c(iVar5, false, eVarG, jC2, j17);
                jLongValue = ((Long) pairC2.first).longValue();
                iIntValue = ((Integer) pairC2.second).intValue();
                i10 = i15;
                uri = uri3;
            }
            long j19 = jC2;
            long j20 = jLongValue;
            String str3 = eVarG.f28217a;
            boolean z19 = eVarG.f28219c;
            xVar = xVar3;
            long j21 = eVarG.f28185k;
            q9.r rVar = eVarG.f28192r;
            if (j20 < j21) {
                fVar.f27406m = new g6.b();
            } else {
                q9.r rVar2 = eVarG.f28193s;
                boolean z20 = z19;
                int i16 = i10;
                int i17 = (int) (j20 - j21);
                if (i17 == rVar.size()) {
                    if (iIntValue == -1) {
                        iIntValue = 0;
                    }
                    if (iIntValue < rVar2.size()) {
                        i11 = i16;
                        eVar = new f.e((m6.e.d) rVar2.get(iIntValue), j20, iIntValue);
                    } else {
                        i11 = i16;
                    }
                } else {
                    m6.e.c cVar3 = (m6.e.c) rVar.get(i17);
                    i11 = i16;
                    if (iIntValue == -1) {
                        eVar = new f.e(cVar3, j20, -1);
                    } else if (iIntValue < cVar3.f28201m.size()) {
                        eVar = new f.e((m6.e.d) cVar3.f28201m.get(iIntValue), j20, iIntValue);
                    } else {
                        int i18 = i17 + 1;
                        eVar = i18 < rVar.size() ? new f.e((m6.e.d) rVar.get(i18), j20 + 1, -1) : !rVar2.isEmpty() ? new f.e((m6.e.d) rVar2.get(0), j20 + 1, 0) : null;
                    }
                }
                if (eVar != null) {
                    z10 = eVar.f27422d;
                    dVar = eVar.f27419a;
                    fVar.f27411r = false;
                    fVar.f27407n = null;
                    cVar = dVar.f28203b;
                    j11 = dVar.f28206e;
                    if (cVar != null || (str2 = cVar.f28208g) == null) {
                        uriD = null;
                    } else {
                        uriD = h0.d(str3, str2);
                    }
                    i12 = i11;
                    aVarD = fVar.d(uriD, i12);
                    bVar3.f27413a = aVarD;
                    if (aVarD == null) {
                        str = dVar.f28208g;
                        if (str == null) {
                            uriD2 = null;
                        } else {
                            uriD2 = h0.d(str3, str);
                        }
                        aVarD2 = fVar.d(uriD2, i12);
                        bVar3.f27413a = aVarD2;
                        if (aVarD2 == null) {
                            if (iVar5 == null) {
                                AtomicInteger atomicInteger = i.L;
                            } else {
                                if (uri.equals(iVar5.f27426m) || !iVar5.H) {
                                    j12 = j19 + j11;
                                    if (dVar instanceof m6.e.a) {
                                        if (!((m6.e.a) dVar).f28196l || (eVar.f27421c == 0 && z20)) {
                                            z20 = true;
                                        } else {
                                            z20 = false;
                                        }
                                    }
                                    if (z20) {
                                        j13 = j11;
                                        if (j12 >= iVar5.f24371h) {
                                        }
                                        if (z11 || !z10) {
                                            h hVar = fVar.f27395a;
                                            iVar = fVar.f27396b;
                                            Format format = fVar.f27400f[i12];
                                            List<Format> list3 = fVar.f27403i;
                                            int iP = fVar.f27409p.p();
                                            Object objG = fVar.f27409p.g();
                                            boolean z21 = fVar.f27404k;
                                            com.google.android.gms.internal.cast.h hVar2 = fVar.f27398d;
                                            if (uriD2 == null) {
                                                gVar3.getClass();
                                                bArr = null;
                                            } else {
                                                bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                            }
                                            if (uriD == null) {
                                                bArr2 = null;
                                            } else {
                                                bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                            }
                                            AtomicInteger atomicInteger2 = i.L;
                                            Map map = Collections.EMPTY_MAP;
                                            Uri uriD3 = h0.d(str3, dVar.f28202a);
                                            long j22 = dVar.f28210i;
                                            long j23 = dVar.j;
                                            if (z10) {
                                                i13 = 8;
                                            } else {
                                                i13 = 0;
                                            }
                                            d7.a.f(uriD3, "The uri must be set.");
                                            c7.l lVar3 = new c7.l(uriD3, 1, null, map, j22, j23, null, i13);
                                            if (bArr != null) {
                                                z12 = true;
                                            } else {
                                                z12 = false;
                                            }
                                            if (z12) {
                                                String str4 = dVar.f28209h;
                                                str4.getClass();
                                                bArrF = i.f(str4);
                                            } else {
                                                bArrF = null;
                                            }
                                            if (bArr != null) {
                                                bArrF.getClass();
                                                aVar = new l6.a(iVar, bArr, bArrF);
                                            } else {
                                                aVar = iVar;
                                            }
                                            cVar2 = dVar.f28203b;
                                            if (cVar2 != null) {
                                                if (bArr2 != null) {
                                                    z16 = true;
                                                } else {
                                                    z16 = false;
                                                }
                                                if (z16) {
                                                    String str5 = cVar2.f28209h;
                                                    str5.getClass();
                                                    bArrF2 = i.f(str5);
                                                } else {
                                                    bArrF2 = null;
                                                }
                                                c7.l lVar4 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                                if (bArr2 != null) {
                                                    bArrF2.getClass();
                                                    aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                                } else {
                                                    aVar3 = iVar;
                                                }
                                                iVar2 = aVar3;
                                                z13 = z16;
                                                lVar = lVar4;
                                            } else {
                                                lVar = null;
                                                iVar2 = null;
                                                z13 = false;
                                            }
                                            long j24 = j19 + j13;
                                            long j25 = j24 + dVar.f28204c;
                                            i14 = eVarG.j + dVar.f28205d;
                                            if (iVar5 != null) {
                                                lVar2 = iVar5.f27430q;
                                                if (lVar != lVar2 || (lVar != null && lVar2 != null && lVar.f5414a.equals(lVar2.f5414a) && lVar.f5418e == lVar2.f5418e)) {
                                                    z14 = true;
                                                } else {
                                                    z14 = false;
                                                }
                                                if (uri.equals(iVar5.f27426m) || !iVar5.H) {
                                                    z15 = false;
                                                } else {
                                                    z15 = true;
                                                }
                                                aVar2 = iVar5.f27437y;
                                                xVar2 = iVar5.f27438z;
                                                if (z14 || !z15 || iVar5.J || iVar5.f27425l != i14) {
                                                    bVar = null;
                                                } else {
                                                    bVar = iVar5.C;
                                                }
                                            } else {
                                                bVar = null;
                                                aVar2 = new c6.a(null);
                                                xVar2 = new d7.x(10);
                                            }
                                            l6.b bVar4 = bVar;
                                            c6.a aVar4 = aVar2;
                                            d7.x xVar4 = xVar2;
                                            long j26 = eVar.f27420b;
                                            int i19 = eVar.f27421c;
                                            boolean z22 = !z10;
                                            boolean z23 = dVar.f28211k;
                                            sparseArray = (SparseArray) hVar2.f11011a;
                                            g0Var = (g0) sparseArray.get(i14);
                                            if (g0Var == null) {
                                                g0Var = new g0(9223372036854775806L);
                                                sparseArray.put(i14, g0Var);
                                            }
                                            bVar3.f27413a = new i(hVar, aVar, lVar3, format, z12, iVar2, lVar, z13, uri, list3, iP, objG, j24, j25, j26, i19, z22, i14, z23, z21, g0Var, dVar.f28207f, bVar4, aVar4, xVar4, z11);
                                        }
                                    } else {
                                        j13 = j11;
                                    }
                                    z11 = true;
                                    if (z11) {
                                        h hVar3 = fVar.f27395a;
                                        iVar = fVar.f27396b;
                                        Format format2 = fVar.f27400f[i12];
                                        List<Format> list4 = fVar.f27403i;
                                        int iP2 = fVar.f27409p.p();
                                        Object objG2 = fVar.f27409p.g();
                                        boolean z24 = fVar.f27404k;
                                        com.google.android.gms.internal.cast.h hVar4 = fVar.f27398d;
                                        if (uriD2 == null) {
                                            gVar3.getClass();
                                            bArr = null;
                                        } else {
                                            bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                        }
                                        if (uriD == null) {
                                            bArr2 = null;
                                        } else {
                                            bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                        }
                                        AtomicInteger atomicInteger3 = i.L;
                                        Map map2 = Collections.EMPTY_MAP;
                                        Uri uriD4 = h0.d(str3, dVar.f28202a);
                                        long j27 = dVar.f28210i;
                                        long j28 = dVar.j;
                                        if (z10) {
                                            i13 = 8;
                                        } else {
                                            i13 = 0;
                                        }
                                        d7.a.f(uriD4, "The uri must be set.");
                                        c7.l lVar5 = new c7.l(uriD4, 1, null, map2, j27, j28, null, i13);
                                        if (bArr != null) {
                                            z12 = true;
                                        } else {
                                            z12 = false;
                                        }
                                        if (z12) {
                                            String str6 = dVar.f28209h;
                                            str6.getClass();
                                            bArrF = i.f(str6);
                                        } else {
                                            bArrF = null;
                                        }
                                        if (bArr != null) {
                                            bArrF.getClass();
                                            aVar = new l6.a(iVar, bArr, bArrF);
                                        } else {
                                            aVar = iVar;
                                        }
                                        cVar2 = dVar.f28203b;
                                        if (cVar2 != null) {
                                            if (bArr2 != null) {
                                                z16 = true;
                                            } else {
                                                z16 = false;
                                            }
                                            if (z16) {
                                                String str7 = cVar2.f28209h;
                                                str7.getClass();
                                                bArrF2 = i.f(str7);
                                            } else {
                                                bArrF2 = null;
                                            }
                                            c7.l lVar6 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                            if (bArr2 != null) {
                                                bArrF2.getClass();
                                                aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                            } else {
                                                aVar3 = iVar;
                                            }
                                            iVar2 = aVar3;
                                            z13 = z16;
                                            lVar = lVar6;
                                        } else {
                                            lVar = null;
                                            iVar2 = null;
                                            z13 = false;
                                        }
                                        long j29 = j19 + j13;
                                        long j210 = j29 + dVar.f28204c;
                                        i14 = eVarG.j + dVar.f28205d;
                                        if (iVar5 != null) {
                                            lVar2 = iVar5.f27430q;
                                            if (lVar != lVar2) {
                                                z14 = true;
                                            } else {
                                                z14 = true;
                                            }
                                            if (uri.equals(iVar5.f27426m)) {
                                                z15 = false;
                                            } else {
                                                z15 = false;
                                            }
                                            aVar2 = iVar5.f27437y;
                                            xVar2 = iVar5.f27438z;
                                            if (z14) {
                                                bVar = null;
                                            } else {
                                                bVar = null;
                                            }
                                        } else {
                                            bVar = null;
                                            aVar2 = new c6.a(null);
                                            xVar2 = new d7.x(10);
                                        }
                                        l6.b bVar5 = bVar;
                                        c6.a aVar5 = aVar2;
                                        d7.x xVar5 = xVar2;
                                        long j211 = eVar.f27420b;
                                        int i110 = eVar.f27421c;
                                        boolean z25 = !z10;
                                        boolean z26 = dVar.f28211k;
                                        sparseArray = (SparseArray) hVar4.f11011a;
                                        g0Var = (g0) sparseArray.get(i14);
                                        if (g0Var == null) {
                                            g0Var = new g0(9223372036854775806L);
                                            sparseArray.put(i14, g0Var);
                                        }
                                        bVar3.f27413a = new i(hVar3, aVar, lVar5, format2, z12, iVar2, lVar, z13, uri, list4, iP2, objG2, j29, j210, j211, i110, z25, i14, z26, z24, g0Var, dVar.f28207f, bVar5, aVar5, xVar5, z11);
                                    } else {
                                        h hVar5 = fVar.f27395a;
                                        iVar = fVar.f27396b;
                                        Format format3 = fVar.f27400f[i12];
                                        List<Format> list5 = fVar.f27403i;
                                        int iP3 = fVar.f27409p.p();
                                        Object objG3 = fVar.f27409p.g();
                                        boolean z27 = fVar.f27404k;
                                        com.google.android.gms.internal.cast.h hVar6 = fVar.f27398d;
                                        if (uriD2 == null) {
                                            gVar3.getClass();
                                            bArr = null;
                                        } else {
                                            bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                        }
                                        if (uriD == null) {
                                            bArr2 = null;
                                        } else {
                                            bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                        }
                                        AtomicInteger atomicInteger4 = i.L;
                                        Map map3 = Collections.EMPTY_MAP;
                                        Uri uriD5 = h0.d(str3, dVar.f28202a);
                                        long j212 = dVar.f28210i;
                                        long j213 = dVar.j;
                                        if (z10) {
                                            i13 = 8;
                                        } else {
                                            i13 = 0;
                                        }
                                        d7.a.f(uriD5, "The uri must be set.");
                                        c7.l lVar7 = new c7.l(uriD5, 1, null, map3, j212, j213, null, i13);
                                        if (bArr != null) {
                                            z12 = true;
                                        } else {
                                            z12 = false;
                                        }
                                        if (z12) {
                                            String str8 = dVar.f28209h;
                                            str8.getClass();
                                            bArrF = i.f(str8);
                                        } else {
                                            bArrF = null;
                                        }
                                        if (bArr != null) {
                                            bArrF.getClass();
                                            aVar = new l6.a(iVar, bArr, bArrF);
                                        } else {
                                            aVar = iVar;
                                        }
                                        cVar2 = dVar.f28203b;
                                        if (cVar2 != null) {
                                            if (bArr2 != null) {
                                                z16 = true;
                                            } else {
                                                z16 = false;
                                            }
                                            if (z16) {
                                                String str9 = cVar2.f28209h;
                                                str9.getClass();
                                                bArrF2 = i.f(str9);
                                            } else {
                                                bArrF2 = null;
                                            }
                                            c7.l lVar8 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                            if (bArr2 != null) {
                                                bArrF2.getClass();
                                                aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                            } else {
                                                aVar3 = iVar;
                                            }
                                            iVar2 = aVar3;
                                            z13 = z16;
                                            lVar = lVar8;
                                        } else {
                                            lVar = null;
                                            iVar2 = null;
                                            z13 = false;
                                        }
                                        long j214 = j19 + j13;
                                        long j215 = j214 + dVar.f28204c;
                                        i14 = eVarG.j + dVar.f28205d;
                                        if (iVar5 != null) {
                                            lVar2 = iVar5.f27430q;
                                            if (lVar != lVar2) {
                                                z14 = true;
                                            } else {
                                                z14 = true;
                                            }
                                            if (uri.equals(iVar5.f27426m)) {
                                                z15 = false;
                                            } else {
                                                z15 = false;
                                            }
                                            aVar2 = iVar5.f27437y;
                                            xVar2 = iVar5.f27438z;
                                            if (z14) {
                                                bVar = null;
                                            } else {
                                                bVar = null;
                                            }
                                        } else {
                                            bVar = null;
                                            aVar2 = new c6.a(null);
                                            xVar2 = new d7.x(10);
                                        }
                                        l6.b bVar6 = bVar;
                                        c6.a aVar6 = aVar2;
                                        d7.x xVar6 = xVar2;
                                        long j216 = eVar.f27420b;
                                        int i111 = eVar.f27421c;
                                        boolean z28 = !z10;
                                        boolean z29 = dVar.f28211k;
                                        sparseArray = (SparseArray) hVar6.f11011a;
                                        g0Var = (g0) sparseArray.get(i14);
                                        if (g0Var == null) {
                                            g0Var = new g0(9223372036854775806L);
                                            sparseArray.put(i14, g0Var);
                                        }
                                        bVar3.f27413a = new i(hVar5, aVar, lVar7, format3, z12, iVar2, lVar, z13, uri, list5, iP3, objG3, j214, j215, j216, i111, z28, i14, z29, z27, g0Var, dVar.f28207f, bVar6, aVar6, xVar6, z11);
                                    }
                                }
                                z11 = false;
                                if (z11) {
                                    h hVar7 = fVar.f27395a;
                                    iVar = fVar.f27396b;
                                    Format format4 = fVar.f27400f[i12];
                                    List<Format> list6 = fVar.f27403i;
                                    int iP4 = fVar.f27409p.p();
                                    Object objG4 = fVar.f27409p.g();
                                    boolean z210 = fVar.f27404k;
                                    com.google.android.gms.internal.cast.h hVar8 = fVar.f27398d;
                                    if (uriD2 == null) {
                                        gVar3.getClass();
                                        bArr = null;
                                    } else {
                                        bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                    }
                                    if (uriD == null) {
                                        bArr2 = null;
                                    } else {
                                        bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                    }
                                    AtomicInteger atomicInteger5 = i.L;
                                    Map map4 = Collections.EMPTY_MAP;
                                    Uri uriD6 = h0.d(str3, dVar.f28202a);
                                    long j217 = dVar.f28210i;
                                    long j218 = dVar.j;
                                    if (z10) {
                                        i13 = 8;
                                    } else {
                                        i13 = 0;
                                    }
                                    d7.a.f(uriD6, "The uri must be set.");
                                    c7.l lVar9 = new c7.l(uriD6, 1, null, map4, j217, j218, null, i13);
                                    if (bArr != null) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    if (z12) {
                                        String str10 = dVar.f28209h;
                                        str10.getClass();
                                        bArrF = i.f(str10);
                                    } else {
                                        bArrF = null;
                                    }
                                    if (bArr != null) {
                                        bArrF.getClass();
                                        aVar = new l6.a(iVar, bArr, bArrF);
                                    } else {
                                        aVar = iVar;
                                    }
                                    cVar2 = dVar.f28203b;
                                    if (cVar2 != null) {
                                        if (bArr2 != null) {
                                            z16 = true;
                                        } else {
                                            z16 = false;
                                        }
                                        if (z16) {
                                            String str11 = cVar2.f28209h;
                                            str11.getClass();
                                            bArrF2 = i.f(str11);
                                        } else {
                                            bArrF2 = null;
                                        }
                                        c7.l lVar10 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                        if (bArr2 != null) {
                                            bArrF2.getClass();
                                            aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                        } else {
                                            aVar3 = iVar;
                                        }
                                        iVar2 = aVar3;
                                        z13 = z16;
                                        lVar = lVar10;
                                    } else {
                                        lVar = null;
                                        iVar2 = null;
                                        z13 = false;
                                    }
                                    long j219 = j19 + j13;
                                    long j2110 = j219 + dVar.f28204c;
                                    i14 = eVarG.j + dVar.f28205d;
                                    if (iVar5 != null) {
                                        lVar2 = iVar5.f27430q;
                                        if (lVar != lVar2) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        if (uri.equals(iVar5.f27426m)) {
                                            z15 = false;
                                        } else {
                                            z15 = false;
                                        }
                                        aVar2 = iVar5.f27437y;
                                        xVar2 = iVar5.f27438z;
                                        if (z14) {
                                            bVar = null;
                                        } else {
                                            bVar = null;
                                        }
                                    } else {
                                        bVar = null;
                                        aVar2 = new c6.a(null);
                                        xVar2 = new d7.x(10);
                                    }
                                    l6.b bVar7 = bVar;
                                    c6.a aVar7 = aVar2;
                                    d7.x xVar7 = xVar2;
                                    long j2111 = eVar.f27420b;
                                    int i112 = eVar.f27421c;
                                    boolean z211 = !z10;
                                    boolean z212 = dVar.f28211k;
                                    sparseArray = (SparseArray) hVar8.f11011a;
                                    g0Var = (g0) sparseArray.get(i14);
                                    if (g0Var == null) {
                                        g0Var = new g0(9223372036854775806L);
                                        sparseArray.put(i14, g0Var);
                                    }
                                    bVar3.f27413a = new i(hVar7, aVar, lVar9, format4, z12, iVar2, lVar, z13, uri, list6, iP4, objG4, j219, j2110, j2111, i112, z211, i14, z212, z210, g0Var, dVar.f28207f, bVar7, aVar7, xVar7, z11);
                                } else {
                                    h hVar9 = fVar.f27395a;
                                    iVar = fVar.f27396b;
                                    Format format5 = fVar.f27400f[i12];
                                    List<Format> list7 = fVar.f27403i;
                                    int iP5 = fVar.f27409p.p();
                                    Object objG5 = fVar.f27409p.g();
                                    boolean z213 = fVar.f27404k;
                                    com.google.android.gms.internal.cast.h hVar10 = fVar.f27398d;
                                    if (uriD2 == null) {
                                        gVar3.getClass();
                                        bArr = null;
                                    } else {
                                        bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                    }
                                    if (uriD == null) {
                                        bArr2 = null;
                                    } else {
                                        bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                    }
                                    AtomicInteger atomicInteger6 = i.L;
                                    Map map5 = Collections.EMPTY_MAP;
                                    Uri uriD7 = h0.d(str3, dVar.f28202a);
                                    long j2112 = dVar.f28210i;
                                    long j2113 = dVar.j;
                                    if (z10) {
                                        i13 = 8;
                                    } else {
                                        i13 = 0;
                                    }
                                    d7.a.f(uriD7, "The uri must be set.");
                                    c7.l lVar11 = new c7.l(uriD7, 1, null, map5, j2112, j2113, null, i13);
                                    if (bArr != null) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    if (z12) {
                                        String str12 = dVar.f28209h;
                                        str12.getClass();
                                        bArrF = i.f(str12);
                                    } else {
                                        bArrF = null;
                                    }
                                    if (bArr != null) {
                                        bArrF.getClass();
                                        aVar = new l6.a(iVar, bArr, bArrF);
                                    } else {
                                        aVar = iVar;
                                    }
                                    cVar2 = dVar.f28203b;
                                    if (cVar2 != null) {
                                        if (bArr2 != null) {
                                            z16 = true;
                                        } else {
                                            z16 = false;
                                        }
                                        if (z16) {
                                            String str13 = cVar2.f28209h;
                                            str13.getClass();
                                            bArrF2 = i.f(str13);
                                        } else {
                                            bArrF2 = null;
                                        }
                                        c7.l lVar12 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                        if (bArr2 != null) {
                                            bArrF2.getClass();
                                            aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                        } else {
                                            aVar3 = iVar;
                                        }
                                        iVar2 = aVar3;
                                        z13 = z16;
                                        lVar = lVar12;
                                    } else {
                                        lVar = null;
                                        iVar2 = null;
                                        z13 = false;
                                    }
                                    long j2114 = j19 + j13;
                                    long j2115 = j2114 + dVar.f28204c;
                                    i14 = eVarG.j + dVar.f28205d;
                                    if (iVar5 != null) {
                                        lVar2 = iVar5.f27430q;
                                        if (lVar != lVar2) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        if (uri.equals(iVar5.f27426m)) {
                                            z15 = false;
                                        } else {
                                            z15 = false;
                                        }
                                        aVar2 = iVar5.f27437y;
                                        xVar2 = iVar5.f27438z;
                                        if (z14) {
                                            bVar = null;
                                        } else {
                                            bVar = null;
                                        }
                                    } else {
                                        bVar = null;
                                        aVar2 = new c6.a(null);
                                        xVar2 = new d7.x(10);
                                    }
                                    l6.b bVar8 = bVar;
                                    c6.a aVar8 = aVar2;
                                    d7.x xVar8 = xVar2;
                                    long j2116 = eVar.f27420b;
                                    int i113 = eVar.f27421c;
                                    boolean z214 = !z10;
                                    boolean z215 = dVar.f28211k;
                                    sparseArray = (SparseArray) hVar10.f11011a;
                                    g0Var = (g0) sparseArray.get(i14);
                                    if (g0Var == null) {
                                        g0Var = new g0(9223372036854775806L);
                                        sparseArray.put(i14, g0Var);
                                    }
                                    bVar3.f27413a = new i(hVar9, aVar, lVar11, format5, z12, iVar2, lVar, z13, uri, list7, iP5, objG5, j2114, j2115, j2116, i113, z214, i14, z215, z213, g0Var, dVar.f28207f, bVar8, aVar8, xVar8, z11);
                                }
                            }
                            j13 = j11;
                            z11 = false;
                            if (z11) {
                                h hVar11 = fVar.f27395a;
                                iVar = fVar.f27396b;
                                Format format6 = fVar.f27400f[i12];
                                List<Format> list8 = fVar.f27403i;
                                int iP6 = fVar.f27409p.p();
                                Object objG6 = fVar.f27409p.g();
                                boolean z216 = fVar.f27404k;
                                com.google.android.gms.internal.cast.h hVar12 = fVar.f27398d;
                                if (uriD2 == null) {
                                    gVar3.getClass();
                                    bArr = null;
                                } else {
                                    bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                }
                                if (uriD == null) {
                                    bArr2 = null;
                                } else {
                                    bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                }
                                AtomicInteger atomicInteger7 = i.L;
                                Map map6 = Collections.EMPTY_MAP;
                                Uri uriD8 = h0.d(str3, dVar.f28202a);
                                long j2117 = dVar.f28210i;
                                long j2118 = dVar.j;
                                if (z10) {
                                    i13 = 8;
                                } else {
                                    i13 = 0;
                                }
                                d7.a.f(uriD8, "The uri must be set.");
                                c7.l lVar13 = new c7.l(uriD8, 1, null, map6, j2117, j2118, null, i13);
                                if (bArr != null) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                if (z12) {
                                    String str14 = dVar.f28209h;
                                    str14.getClass();
                                    bArrF = i.f(str14);
                                } else {
                                    bArrF = null;
                                }
                                if (bArr != null) {
                                    bArrF.getClass();
                                    aVar = new l6.a(iVar, bArr, bArrF);
                                } else {
                                    aVar = iVar;
                                }
                                cVar2 = dVar.f28203b;
                                if (cVar2 != null) {
                                    if (bArr2 != null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    if (z16) {
                                        String str15 = cVar2.f28209h;
                                        str15.getClass();
                                        bArrF2 = i.f(str15);
                                    } else {
                                        bArrF2 = null;
                                    }
                                    c7.l lVar14 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                    if (bArr2 != null) {
                                        bArrF2.getClass();
                                        aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                    } else {
                                        aVar3 = iVar;
                                    }
                                    iVar2 = aVar3;
                                    z13 = z16;
                                    lVar = lVar14;
                                } else {
                                    lVar = null;
                                    iVar2 = null;
                                    z13 = false;
                                }
                                long j2119 = j19 + j13;
                                long j21110 = j2119 + dVar.f28204c;
                                i14 = eVarG.j + dVar.f28205d;
                                if (iVar5 != null) {
                                    lVar2 = iVar5.f27430q;
                                    if (lVar != lVar2) {
                                        z14 = true;
                                    } else {
                                        z14 = true;
                                    }
                                    if (uri.equals(iVar5.f27426m)) {
                                        z15 = false;
                                    } else {
                                        z15 = false;
                                    }
                                    aVar2 = iVar5.f27437y;
                                    xVar2 = iVar5.f27438z;
                                    if (z14) {
                                        bVar = null;
                                    } else {
                                        bVar = null;
                                    }
                                } else {
                                    bVar = null;
                                    aVar2 = new c6.a(null);
                                    xVar2 = new d7.x(10);
                                }
                                l6.b bVar9 = bVar;
                                c6.a aVar9 = aVar2;
                                d7.x xVar9 = xVar2;
                                long j21111 = eVar.f27420b;
                                int i114 = eVar.f27421c;
                                boolean z217 = !z10;
                                boolean z218 = dVar.f28211k;
                                sparseArray = (SparseArray) hVar12.f11011a;
                                g0Var = (g0) sparseArray.get(i14);
                                if (g0Var == null) {
                                    g0Var = new g0(9223372036854775806L);
                                    sparseArray.put(i14, g0Var);
                                }
                                bVar3.f27413a = new i(hVar11, aVar, lVar13, format6, z12, iVar2, lVar, z13, uri, list8, iP6, objG6, j2119, j21110, j21111, i114, z217, i14, z218, z216, g0Var, dVar.f28207f, bVar9, aVar9, xVar9, z11);
                            } else {
                                h hVar13 = fVar.f27395a;
                                iVar = fVar.f27396b;
                                Format format7 = fVar.f27400f[i12];
                                List<Format> list9 = fVar.f27403i;
                                int iP7 = fVar.f27409p.p();
                                Object objG7 = fVar.f27409p.g();
                                boolean z219 = fVar.f27404k;
                                com.google.android.gms.internal.cast.h hVar14 = fVar.f27398d;
                                if (uriD2 == null) {
                                    gVar3.getClass();
                                    bArr = null;
                                } else {
                                    bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                }
                                if (uriD == null) {
                                    bArr2 = null;
                                } else {
                                    bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                }
                                AtomicInteger atomicInteger8 = i.L;
                                Map map7 = Collections.EMPTY_MAP;
                                Uri uriD9 = h0.d(str3, dVar.f28202a);
                                long j21112 = dVar.f28210i;
                                long j21113 = dVar.j;
                                if (z10) {
                                    i13 = 8;
                                } else {
                                    i13 = 0;
                                }
                                d7.a.f(uriD9, "The uri must be set.");
                                c7.l lVar15 = new c7.l(uriD9, 1, null, map7, j21112, j21113, null, i13);
                                if (bArr != null) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                if (z12) {
                                    String str16 = dVar.f28209h;
                                    str16.getClass();
                                    bArrF = i.f(str16);
                                } else {
                                    bArrF = null;
                                }
                                if (bArr != null) {
                                    bArrF.getClass();
                                    aVar = new l6.a(iVar, bArr, bArrF);
                                } else {
                                    aVar = iVar;
                                }
                                cVar2 = dVar.f28203b;
                                if (cVar2 != null) {
                                    if (bArr2 != null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    if (z16) {
                                        String str17 = cVar2.f28209h;
                                        str17.getClass();
                                        bArrF2 = i.f(str17);
                                    } else {
                                        bArrF2 = null;
                                    }
                                    c7.l lVar16 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                    if (bArr2 != null) {
                                        bArrF2.getClass();
                                        aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                    } else {
                                        aVar3 = iVar;
                                    }
                                    iVar2 = aVar3;
                                    z13 = z16;
                                    lVar = lVar16;
                                } else {
                                    lVar = null;
                                    iVar2 = null;
                                    z13 = false;
                                }
                                long j21114 = j19 + j13;
                                long j21115 = j21114 + dVar.f28204c;
                                i14 = eVarG.j + dVar.f28205d;
                                if (iVar5 != null) {
                                    lVar2 = iVar5.f27430q;
                                    if (lVar != lVar2) {
                                        z14 = true;
                                    } else {
                                        z14 = true;
                                    }
                                    if (uri.equals(iVar5.f27426m)) {
                                        z15 = false;
                                    } else {
                                        z15 = false;
                                    }
                                    aVar2 = iVar5.f27437y;
                                    xVar2 = iVar5.f27438z;
                                    if (z14) {
                                        bVar = null;
                                    } else {
                                        bVar = null;
                                    }
                                } else {
                                    bVar = null;
                                    aVar2 = new c6.a(null);
                                    xVar2 = new d7.x(10);
                                }
                                l6.b bVar10 = bVar;
                                c6.a aVar10 = aVar2;
                                d7.x xVar10 = xVar2;
                                long j21116 = eVar.f27420b;
                                int i115 = eVar.f27421c;
                                boolean z2110 = !z10;
                                boolean z2111 = dVar.f28211k;
                                sparseArray = (SparseArray) hVar14.f11011a;
                                g0Var = (g0) sparseArray.get(i14);
                                if (g0Var == null) {
                                    g0Var = new g0(9223372036854775806L);
                                    sparseArray.put(i14, g0Var);
                                }
                                bVar3.f27413a = new i(hVar13, aVar, lVar15, format7, z12, iVar2, lVar, z13, uri, list9, iP7, objG7, j21114, j21115, j21116, i115, z2110, i14, z2111, z219, g0Var, dVar.f28207f, bVar10, aVar10, xVar10, z11);
                            }
                        }
                    }
                } else if (!eVarG.f28189o) {
                    bVar3.f27415c = uri;
                    fVar.f27411r &= uri.equals(fVar.f27407n);
                    fVar.f27407n = uri;
                } else if (z17 || rVar.isEmpty()) {
                    bVar3.f27414b = true;
                } else {
                    eVar = new f.e((m6.e.d) q9.w.b(rVar), (j21 + ((long) rVar.size())) - 1, -1);
                    z10 = eVar.f27422d;
                    dVar = eVar.f27419a;
                    fVar.f27411r = false;
                    fVar.f27407n = null;
                    cVar = dVar.f28203b;
                    j11 = dVar.f28206e;
                    if (cVar != null) {
                        uriD = null;
                    } else {
                        uriD = null;
                    }
                    i12 = i11;
                    aVarD = fVar.d(uriD, i12);
                    bVar3.f27413a = aVarD;
                    if (aVarD == null) {
                        str = dVar.f28208g;
                        if (str == null) {
                            uriD2 = null;
                        } else {
                            uriD2 = h0.d(str3, str);
                        }
                        aVarD2 = fVar.d(uriD2, i12);
                        bVar3.f27413a = aVarD2;
                        if (aVarD2 == null) {
                            if (iVar5 == null) {
                                AtomicInteger atomicInteger9 = i.L;
                            } else {
                                if (uri.equals(iVar5.f27426m)) {
                                }
                                j12 = j19 + j11;
                                if (dVar instanceof m6.e.a) {
                                    if (((m6.e.a) dVar).f28196l) {
                                        z20 = true;
                                    } else {
                                        z20 = true;
                                    }
                                }
                                if (z20) {
                                    j13 = j11;
                                    if (j12 >= iVar5.f24371h) {
                                        z11 = false;
                                    }
                                    if (z11) {
                                        h hVar15 = fVar.f27395a;
                                        iVar = fVar.f27396b;
                                        Format format8 = fVar.f27400f[i12];
                                        List<Format> list10 = fVar.f27403i;
                                        int iP8 = fVar.f27409p.p();
                                        Object objG8 = fVar.f27409p.g();
                                        boolean z2112 = fVar.f27404k;
                                        com.google.android.gms.internal.cast.h hVar16 = fVar.f27398d;
                                        if (uriD2 == null) {
                                            gVar3.getClass();
                                            bArr = null;
                                        } else {
                                            bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                        }
                                        if (uriD == null) {
                                            bArr2 = null;
                                        } else {
                                            bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                        }
                                        AtomicInteger atomicInteger10 = i.L;
                                        Map map8 = Collections.EMPTY_MAP;
                                        Uri uriD10 = h0.d(str3, dVar.f28202a);
                                        long j21117 = dVar.f28210i;
                                        long j21118 = dVar.j;
                                        if (z10) {
                                            i13 = 8;
                                        } else {
                                            i13 = 0;
                                        }
                                        d7.a.f(uriD10, "The uri must be set.");
                                        c7.l lVar17 = new c7.l(uriD10, 1, null, map8, j21117, j21118, null, i13);
                                        if (bArr != null) {
                                            z12 = true;
                                        } else {
                                            z12 = false;
                                        }
                                        if (z12) {
                                            String str18 = dVar.f28209h;
                                            str18.getClass();
                                            bArrF = i.f(str18);
                                        } else {
                                            bArrF = null;
                                        }
                                        if (bArr != null) {
                                            bArrF.getClass();
                                            aVar = new l6.a(iVar, bArr, bArrF);
                                        } else {
                                            aVar = iVar;
                                        }
                                        cVar2 = dVar.f28203b;
                                        if (cVar2 != null) {
                                            if (bArr2 != null) {
                                                z16 = true;
                                            } else {
                                                z16 = false;
                                            }
                                            if (z16) {
                                                String str19 = cVar2.f28209h;
                                                str19.getClass();
                                                bArrF2 = i.f(str19);
                                            } else {
                                                bArrF2 = null;
                                            }
                                            c7.l lVar18 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                            if (bArr2 != null) {
                                                bArrF2.getClass();
                                                aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                            } else {
                                                aVar3 = iVar;
                                            }
                                            iVar2 = aVar3;
                                            z13 = z16;
                                            lVar = lVar18;
                                        } else {
                                            lVar = null;
                                            iVar2 = null;
                                            z13 = false;
                                        }
                                        long j21119 = j19 + j13;
                                        long j211110 = j21119 + dVar.f28204c;
                                        i14 = eVarG.j + dVar.f28205d;
                                        if (iVar5 != null) {
                                            lVar2 = iVar5.f27430q;
                                            if (lVar != lVar2) {
                                                z14 = true;
                                            } else {
                                                z14 = true;
                                            }
                                            if (uri.equals(iVar5.f27426m)) {
                                                z15 = false;
                                            } else {
                                                z15 = false;
                                            }
                                            aVar2 = iVar5.f27437y;
                                            xVar2 = iVar5.f27438z;
                                            if (z14) {
                                                bVar = null;
                                            } else {
                                                bVar = null;
                                            }
                                        } else {
                                            bVar = null;
                                            aVar2 = new c6.a(null);
                                            xVar2 = new d7.x(10);
                                        }
                                        l6.b bVar11 = bVar;
                                        c6.a aVar11 = aVar2;
                                        d7.x xVar11 = xVar2;
                                        long j211111 = eVar.f27420b;
                                        int i116 = eVar.f27421c;
                                        boolean z2113 = !z10;
                                        boolean z2114 = dVar.f28211k;
                                        sparseArray = (SparseArray) hVar16.f11011a;
                                        g0Var = (g0) sparseArray.get(i14);
                                        if (g0Var == null) {
                                            g0Var = new g0(9223372036854775806L);
                                            sparseArray.put(i14, g0Var);
                                        }
                                        bVar3.f27413a = new i(hVar15, aVar, lVar17, format8, z12, iVar2, lVar, z13, uri, list10, iP8, objG8, j21119, j211110, j211111, i116, z2113, i14, z2114, z2112, g0Var, dVar.f28207f, bVar11, aVar11, xVar11, z11);
                                    } else {
                                        h hVar17 = fVar.f27395a;
                                        iVar = fVar.f27396b;
                                        Format format9 = fVar.f27400f[i12];
                                        List<Format> list11 = fVar.f27403i;
                                        int iP9 = fVar.f27409p.p();
                                        Object objG9 = fVar.f27409p.g();
                                        boolean z2115 = fVar.f27404k;
                                        com.google.android.gms.internal.cast.h hVar18 = fVar.f27398d;
                                        if (uriD2 == null) {
                                            gVar3.getClass();
                                            bArr = null;
                                        } else {
                                            bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                        }
                                        if (uriD == null) {
                                            bArr2 = null;
                                        } else {
                                            bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                        }
                                        AtomicInteger atomicInteger11 = i.L;
                                        Map map9 = Collections.EMPTY_MAP;
                                        Uri uriD11 = h0.d(str3, dVar.f28202a);
                                        long j211112 = dVar.f28210i;
                                        long j211113 = dVar.j;
                                        if (z10) {
                                            i13 = 8;
                                        } else {
                                            i13 = 0;
                                        }
                                        d7.a.f(uriD11, "The uri must be set.");
                                        c7.l lVar19 = new c7.l(uriD11, 1, null, map9, j211112, j211113, null, i13);
                                        if (bArr != null) {
                                            z12 = true;
                                        } else {
                                            z12 = false;
                                        }
                                        if (z12) {
                                            String str110 = dVar.f28209h;
                                            str110.getClass();
                                            bArrF = i.f(str110);
                                        } else {
                                            bArrF = null;
                                        }
                                        if (bArr != null) {
                                            bArrF.getClass();
                                            aVar = new l6.a(iVar, bArr, bArrF);
                                        } else {
                                            aVar = iVar;
                                        }
                                        cVar2 = dVar.f28203b;
                                        if (cVar2 != null) {
                                            if (bArr2 != null) {
                                                z16 = true;
                                            } else {
                                                z16 = false;
                                            }
                                            if (z16) {
                                                String str111 = cVar2.f28209h;
                                                str111.getClass();
                                                bArrF2 = i.f(str111);
                                            } else {
                                                bArrF2 = null;
                                            }
                                            c7.l lVar110 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                            if (bArr2 != null) {
                                                bArrF2.getClass();
                                                aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                            } else {
                                                aVar3 = iVar;
                                            }
                                            iVar2 = aVar3;
                                            z13 = z16;
                                            lVar = lVar110;
                                        } else {
                                            lVar = null;
                                            iVar2 = null;
                                            z13 = false;
                                        }
                                        long j211114 = j19 + j13;
                                        long j211115 = j211114 + dVar.f28204c;
                                        i14 = eVarG.j + dVar.f28205d;
                                        if (iVar5 != null) {
                                            lVar2 = iVar5.f27430q;
                                            if (lVar != lVar2) {
                                                z14 = true;
                                            } else {
                                                z14 = true;
                                            }
                                            if (uri.equals(iVar5.f27426m)) {
                                                z15 = false;
                                            } else {
                                                z15 = false;
                                            }
                                            aVar2 = iVar5.f27437y;
                                            xVar2 = iVar5.f27438z;
                                            if (z14) {
                                                bVar = null;
                                            } else {
                                                bVar = null;
                                            }
                                        } else {
                                            bVar = null;
                                            aVar2 = new c6.a(null);
                                            xVar2 = new d7.x(10);
                                        }
                                        l6.b bVar12 = bVar;
                                        c6.a aVar12 = aVar2;
                                        d7.x xVar12 = xVar2;
                                        long j211116 = eVar.f27420b;
                                        int i117 = eVar.f27421c;
                                        boolean z2116 = !z10;
                                        boolean z2117 = dVar.f28211k;
                                        sparseArray = (SparseArray) hVar18.f11011a;
                                        g0Var = (g0) sparseArray.get(i14);
                                        if (g0Var == null) {
                                            g0Var = new g0(9223372036854775806L);
                                            sparseArray.put(i14, g0Var);
                                        }
                                        bVar3.f27413a = new i(hVar17, aVar, lVar19, format9, z12, iVar2, lVar, z13, uri, list11, iP9, objG9, j211114, j211115, j211116, i117, z2116, i14, z2117, z2115, g0Var, dVar.f28207f, bVar12, aVar12, xVar12, z11);
                                    }
                                } else {
                                    j13 = j11;
                                }
                                z11 = true;
                                if (z11) {
                                    h hVar19 = fVar.f27395a;
                                    iVar = fVar.f27396b;
                                    Format format10 = fVar.f27400f[i12];
                                    List<Format> list12 = fVar.f27403i;
                                    int iP10 = fVar.f27409p.p();
                                    Object objG10 = fVar.f27409p.g();
                                    boolean z2118 = fVar.f27404k;
                                    com.google.android.gms.internal.cast.h hVar110 = fVar.f27398d;
                                    if (uriD2 == null) {
                                        gVar3.getClass();
                                        bArr = null;
                                    } else {
                                        bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                    }
                                    if (uriD == null) {
                                        bArr2 = null;
                                    } else {
                                        bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                    }
                                    AtomicInteger atomicInteger12 = i.L;
                                    Map map10 = Collections.EMPTY_MAP;
                                    Uri uriD12 = h0.d(str3, dVar.f28202a);
                                    long j211117 = dVar.f28210i;
                                    long j211118 = dVar.j;
                                    if (z10) {
                                        i13 = 8;
                                    } else {
                                        i13 = 0;
                                    }
                                    d7.a.f(uriD12, "The uri must be set.");
                                    c7.l lVar111 = new c7.l(uriD12, 1, null, map10, j211117, j211118, null, i13);
                                    if (bArr != null) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    if (z12) {
                                        String str112 = dVar.f28209h;
                                        str112.getClass();
                                        bArrF = i.f(str112);
                                    } else {
                                        bArrF = null;
                                    }
                                    if (bArr != null) {
                                        bArrF.getClass();
                                        aVar = new l6.a(iVar, bArr, bArrF);
                                    } else {
                                        aVar = iVar;
                                    }
                                    cVar2 = dVar.f28203b;
                                    if (cVar2 != null) {
                                        if (bArr2 != null) {
                                            z16 = true;
                                        } else {
                                            z16 = false;
                                        }
                                        if (z16) {
                                            String str113 = cVar2.f28209h;
                                            str113.getClass();
                                            bArrF2 = i.f(str113);
                                        } else {
                                            bArrF2 = null;
                                        }
                                        c7.l lVar112 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                        if (bArr2 != null) {
                                            bArrF2.getClass();
                                            aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                        } else {
                                            aVar3 = iVar;
                                        }
                                        iVar2 = aVar3;
                                        z13 = z16;
                                        lVar = lVar112;
                                    } else {
                                        lVar = null;
                                        iVar2 = null;
                                        z13 = false;
                                    }
                                    long j211119 = j19 + j13;
                                    long j2111110 = j211119 + dVar.f28204c;
                                    i14 = eVarG.j + dVar.f28205d;
                                    if (iVar5 != null) {
                                        lVar2 = iVar5.f27430q;
                                        if (lVar != lVar2) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        if (uri.equals(iVar5.f27426m)) {
                                            z15 = false;
                                        } else {
                                            z15 = false;
                                        }
                                        aVar2 = iVar5.f27437y;
                                        xVar2 = iVar5.f27438z;
                                        if (z14) {
                                            bVar = null;
                                        } else {
                                            bVar = null;
                                        }
                                    } else {
                                        bVar = null;
                                        aVar2 = new c6.a(null);
                                        xVar2 = new d7.x(10);
                                    }
                                    l6.b bVar13 = bVar;
                                    c6.a aVar13 = aVar2;
                                    d7.x xVar13 = xVar2;
                                    long j2111111 = eVar.f27420b;
                                    int i118 = eVar.f27421c;
                                    boolean z2119 = !z10;
                                    boolean z21110 = dVar.f28211k;
                                    sparseArray = (SparseArray) hVar110.f11011a;
                                    g0Var = (g0) sparseArray.get(i14);
                                    if (g0Var == null) {
                                        g0Var = new g0(9223372036854775806L);
                                        sparseArray.put(i14, g0Var);
                                    }
                                    bVar3.f27413a = new i(hVar19, aVar, lVar111, format10, z12, iVar2, lVar, z13, uri, list12, iP10, objG10, j211119, j2111110, j2111111, i118, z2119, i14, z21110, z2118, g0Var, dVar.f28207f, bVar13, aVar13, xVar13, z11);
                                } else {
                                    h hVar111 = fVar.f27395a;
                                    iVar = fVar.f27396b;
                                    Format format11 = fVar.f27400f[i12];
                                    List<Format> list13 = fVar.f27403i;
                                    int iP11 = fVar.f27409p.p();
                                    Object objG11 = fVar.f27409p.g();
                                    boolean z21111 = fVar.f27404k;
                                    com.google.android.gms.internal.cast.h hVar112 = fVar.f27398d;
                                    if (uriD2 == null) {
                                        gVar3.getClass();
                                        bArr = null;
                                    } else {
                                        bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                    }
                                    if (uriD == null) {
                                        bArr2 = null;
                                    } else {
                                        bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                    }
                                    AtomicInteger atomicInteger13 = i.L;
                                    Map map11 = Collections.EMPTY_MAP;
                                    Uri uriD13 = h0.d(str3, dVar.f28202a);
                                    long j2111112 = dVar.f28210i;
                                    long j2111113 = dVar.j;
                                    if (z10) {
                                        i13 = 8;
                                    } else {
                                        i13 = 0;
                                    }
                                    d7.a.f(uriD13, "The uri must be set.");
                                    c7.l lVar113 = new c7.l(uriD13, 1, null, map11, j2111112, j2111113, null, i13);
                                    if (bArr != null) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    if (z12) {
                                        String str114 = dVar.f28209h;
                                        str114.getClass();
                                        bArrF = i.f(str114);
                                    } else {
                                        bArrF = null;
                                    }
                                    if (bArr != null) {
                                        bArrF.getClass();
                                        aVar = new l6.a(iVar, bArr, bArrF);
                                    } else {
                                        aVar = iVar;
                                    }
                                    cVar2 = dVar.f28203b;
                                    if (cVar2 != null) {
                                        if (bArr2 != null) {
                                            z16 = true;
                                        } else {
                                            z16 = false;
                                        }
                                        if (z16) {
                                            String str115 = cVar2.f28209h;
                                            str115.getClass();
                                            bArrF2 = i.f(str115);
                                        } else {
                                            bArrF2 = null;
                                        }
                                        c7.l lVar114 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                        if (bArr2 != null) {
                                            bArrF2.getClass();
                                            aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                        } else {
                                            aVar3 = iVar;
                                        }
                                        iVar2 = aVar3;
                                        z13 = z16;
                                        lVar = lVar114;
                                    } else {
                                        lVar = null;
                                        iVar2 = null;
                                        z13 = false;
                                    }
                                    long j2111114 = j19 + j13;
                                    long j2111115 = j2111114 + dVar.f28204c;
                                    i14 = eVarG.j + dVar.f28205d;
                                    if (iVar5 != null) {
                                        lVar2 = iVar5.f27430q;
                                        if (lVar != lVar2) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        if (uri.equals(iVar5.f27426m)) {
                                            z15 = false;
                                        } else {
                                            z15 = false;
                                        }
                                        aVar2 = iVar5.f27437y;
                                        xVar2 = iVar5.f27438z;
                                        if (z14) {
                                            bVar = null;
                                        } else {
                                            bVar = null;
                                        }
                                    } else {
                                        bVar = null;
                                        aVar2 = new c6.a(null);
                                        xVar2 = new d7.x(10);
                                    }
                                    l6.b bVar14 = bVar;
                                    c6.a aVar14 = aVar2;
                                    d7.x xVar14 = xVar2;
                                    long j2111116 = eVar.f27420b;
                                    int i119 = eVar.f27421c;
                                    boolean z21112 = !z10;
                                    boolean z21113 = dVar.f28211k;
                                    sparseArray = (SparseArray) hVar112.f11011a;
                                    g0Var = (g0) sparseArray.get(i14);
                                    if (g0Var == null) {
                                        g0Var = new g0(9223372036854775806L);
                                        sparseArray.put(i14, g0Var);
                                    }
                                    bVar3.f27413a = new i(hVar111, aVar, lVar113, format11, z12, iVar2, lVar, z13, uri, list13, iP11, objG11, j2111114, j2111115, j2111116, i119, z21112, i14, z21113, z21111, g0Var, dVar.f28207f, bVar14, aVar14, xVar14, z11);
                                }
                            }
                            j13 = j11;
                            z11 = false;
                            if (z11) {
                                h hVar113 = fVar.f27395a;
                                iVar = fVar.f27396b;
                                Format format12 = fVar.f27400f[i12];
                                List<Format> list14 = fVar.f27403i;
                                int iP12 = fVar.f27409p.p();
                                Object objG12 = fVar.f27409p.g();
                                boolean z21114 = fVar.f27404k;
                                com.google.android.gms.internal.cast.h hVar114 = fVar.f27398d;
                                if (uriD2 == null) {
                                    gVar3.getClass();
                                    bArr = null;
                                } else {
                                    bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                }
                                if (uriD == null) {
                                    bArr2 = null;
                                } else {
                                    bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                }
                                AtomicInteger atomicInteger14 = i.L;
                                Map map12 = Collections.EMPTY_MAP;
                                Uri uriD14 = h0.d(str3, dVar.f28202a);
                                long j2111117 = dVar.f28210i;
                                long j2111118 = dVar.j;
                                if (z10) {
                                    i13 = 8;
                                } else {
                                    i13 = 0;
                                }
                                d7.a.f(uriD14, "The uri must be set.");
                                c7.l lVar115 = new c7.l(uriD14, 1, null, map12, j2111117, j2111118, null, i13);
                                if (bArr != null) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                if (z12) {
                                    String str116 = dVar.f28209h;
                                    str116.getClass();
                                    bArrF = i.f(str116);
                                } else {
                                    bArrF = null;
                                }
                                if (bArr != null) {
                                    bArrF.getClass();
                                    aVar = new l6.a(iVar, bArr, bArrF);
                                } else {
                                    aVar = iVar;
                                }
                                cVar2 = dVar.f28203b;
                                if (cVar2 != null) {
                                    if (bArr2 != null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    if (z16) {
                                        String str117 = cVar2.f28209h;
                                        str117.getClass();
                                        bArrF2 = i.f(str117);
                                    } else {
                                        bArrF2 = null;
                                    }
                                    c7.l lVar116 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                    if (bArr2 != null) {
                                        bArrF2.getClass();
                                        aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                    } else {
                                        aVar3 = iVar;
                                    }
                                    iVar2 = aVar3;
                                    z13 = z16;
                                    lVar = lVar116;
                                } else {
                                    lVar = null;
                                    iVar2 = null;
                                    z13 = false;
                                }
                                long j2111119 = j19 + j13;
                                long j21111110 = j2111119 + dVar.f28204c;
                                i14 = eVarG.j + dVar.f28205d;
                                if (iVar5 != null) {
                                    lVar2 = iVar5.f27430q;
                                    if (lVar != lVar2) {
                                        z14 = true;
                                    } else {
                                        z14 = true;
                                    }
                                    if (uri.equals(iVar5.f27426m)) {
                                        z15 = false;
                                    } else {
                                        z15 = false;
                                    }
                                    aVar2 = iVar5.f27437y;
                                    xVar2 = iVar5.f27438z;
                                    if (z14) {
                                        bVar = null;
                                    } else {
                                        bVar = null;
                                    }
                                } else {
                                    bVar = null;
                                    aVar2 = new c6.a(null);
                                    xVar2 = new d7.x(10);
                                }
                                l6.b bVar15 = bVar;
                                c6.a aVar15 = aVar2;
                                d7.x xVar15 = xVar2;
                                long j21111111 = eVar.f27420b;
                                int i1110 = eVar.f27421c;
                                boolean z21115 = !z10;
                                boolean z21116 = dVar.f28211k;
                                sparseArray = (SparseArray) hVar114.f11011a;
                                g0Var = (g0) sparseArray.get(i14);
                                if (g0Var == null) {
                                    g0Var = new g0(9223372036854775806L);
                                    sparseArray.put(i14, g0Var);
                                }
                                bVar3.f27413a = new i(hVar113, aVar, lVar115, format12, z12, iVar2, lVar, z13, uri, list14, iP12, objG12, j2111119, j21111110, j21111111, i1110, z21115, i14, z21116, z21114, g0Var, dVar.f28207f, bVar15, aVar15, xVar15, z11);
                            } else {
                                h hVar115 = fVar.f27395a;
                                iVar = fVar.f27396b;
                                Format format13 = fVar.f27400f[i12];
                                List<Format> list15 = fVar.f27403i;
                                int iP13 = fVar.f27409p.p();
                                Object objG13 = fVar.f27409p.g();
                                boolean z21117 = fVar.f27404k;
                                com.google.android.gms.internal.cast.h hVar116 = fVar.f27398d;
                                if (uriD2 == null) {
                                    gVar3.getClass();
                                    bArr = null;
                                } else {
                                    bArr = (byte[]) ((e) gVar3.f4694a).get(uriD2);
                                }
                                if (uriD == null) {
                                    bArr2 = null;
                                } else {
                                    bArr2 = (byte[]) ((e) gVar3.f4694a).get(uriD);
                                }
                                AtomicInteger atomicInteger15 = i.L;
                                Map map13 = Collections.EMPTY_MAP;
                                Uri uriD15 = h0.d(str3, dVar.f28202a);
                                long j21111112 = dVar.f28210i;
                                long j21111113 = dVar.j;
                                if (z10) {
                                    i13 = 8;
                                } else {
                                    i13 = 0;
                                }
                                d7.a.f(uriD15, "The uri must be set.");
                                c7.l lVar117 = new c7.l(uriD15, 1, null, map13, j21111112, j21111113, null, i13);
                                if (bArr != null) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                if (z12) {
                                    String str118 = dVar.f28209h;
                                    str118.getClass();
                                    bArrF = i.f(str118);
                                } else {
                                    bArrF = null;
                                }
                                if (bArr != null) {
                                    bArrF.getClass();
                                    aVar = new l6.a(iVar, bArr, bArrF);
                                } else {
                                    aVar = iVar;
                                }
                                cVar2 = dVar.f28203b;
                                if (cVar2 != null) {
                                    if (bArr2 != null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    if (z16) {
                                        String str119 = cVar2.f28209h;
                                        str119.getClass();
                                        bArrF2 = i.f(str119);
                                    } else {
                                        bArrF2 = null;
                                    }
                                    c7.l lVar118 = new c7.l(h0.d(str3, cVar2.f28202a), cVar2.f28210i, cVar2.j);
                                    if (bArr2 != null) {
                                        bArrF2.getClass();
                                        aVar3 = new l6.a(iVar, bArr2, bArrF2);
                                    } else {
                                        aVar3 = iVar;
                                    }
                                    iVar2 = aVar3;
                                    z13 = z16;
                                    lVar = lVar118;
                                } else {
                                    lVar = null;
                                    iVar2 = null;
                                    z13 = false;
                                }
                                long j21111114 = j19 + j13;
                                long j21111115 = j21111114 + dVar.f28204c;
                                i14 = eVarG.j + dVar.f28205d;
                                if (iVar5 != null) {
                                    lVar2 = iVar5.f27430q;
                                    if (lVar != lVar2) {
                                        z14 = true;
                                    } else {
                                        z14 = true;
                                    }
                                    if (uri.equals(iVar5.f27426m)) {
                                        z15 = false;
                                    } else {
                                        z15 = false;
                                    }
                                    aVar2 = iVar5.f27437y;
                                    xVar2 = iVar5.f27438z;
                                    if (z14) {
                                        bVar = null;
                                    } else {
                                        bVar = null;
                                    }
                                } else {
                                    bVar = null;
                                    aVar2 = new c6.a(null);
                                    xVar2 = new d7.x(10);
                                }
                                l6.b bVar16 = bVar;
                                c6.a aVar16 = aVar2;
                                d7.x xVar16 = xVar2;
                                long j21111116 = eVar.f27420b;
                                int i1111 = eVar.f27421c;
                                boolean z21118 = !z10;
                                boolean z21119 = dVar.f28211k;
                                sparseArray = (SparseArray) hVar116.f11011a;
                                g0Var = (g0) sparseArray.get(i14);
                                if (g0Var == null) {
                                    g0Var = new g0(9223372036854775806L);
                                    sparseArray.put(i14, g0Var);
                                }
                                bVar3.f27413a = new i(hVar115, aVar, lVar117, format13, z12, iVar2, lVar, z13, uri, list15, iP13, objG13, j21111114, j21111115, j21111116, i1111, z21118, i14, z21119, z21117, g0Var, dVar.f28207f, bVar16, aVar16, xVar16, z11);
                            }
                        }
                    }
                }
            }
        } else {
            bVar3.f27415c = uri2;
            fVar2.f27411r &= uri2.equals(fVar2.f27407n);
            fVar2.f27407n = uri2;
            xVar = xVar3;
        }
        boolean z30 = bVar3.f27414b;
        i6.e eVar2 = bVar3.f27413a;
        Uri uri4 = bVar3.f27415c;
        if (z30) {
            this.P = -9223372036854775807L;
            this.S = true;
            return true;
        }
        if (eVar2 == null) {
            if (uri4 == null) {
                return false;
            }
            this.f27462b.f27440b.f(uri4);
            return false;
        }
        if (eVar2 instanceof i) {
            i iVar6 = (i) eVar2;
            this.W = iVar6;
            this.E = iVar6.f24367d;
            this.P = -9223372036854775807L;
            this.f27472m.add(iVar6);
            q9.r.b bVar17 = q9.r.f31581b;
            q9.r.a aVar17 = new q9.r.a();
            for (b bVar18 : this.u) {
                aVar17.b(Integer.valueOf(bVar18.f23362r + bVar18.f23361q));
            }
            l0 l0VarC = aVar17.c();
            iVar6.D = this;
            iVar6.I = l0VarC;
            for (b bVar19 : this.u) {
                bVar19.getClass();
                bVar19.D = iVar6.f27424k;
                if (iVar6.f27427n) {
                    bVar19.H = true;
                }
            }
        }
        this.f27479t = eVar2;
        xVar.f(eVar2, this, ((c7.s) this.f27468h).b(eVar2.f24366c));
        this.j.l(new g6.k(eVar2.f24365b), eVar2.f24366c, this.f27461a, eVar2.f24367d, eVar2.f24368e, eVar2.f24369f, eVar2.f24370g, eVar2.f24371h);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c7.x.a
    public final void p(x.d dVar, long j, long j10) {
        i6.e eVar = (i6.e) dVar;
        this.f27479t = null;
        if (eVar instanceof f.a) {
            f.a aVar = (f.a) eVar;
            byte[] bArr = aVar.j;
            f fVar = this.f27463c;
            fVar.f27405l = bArr;
            bg.g gVar = fVar.j;
            Uri uri = aVar.f24365b.f5414a;
            byte[] bArr2 = aVar.f27412l;
            bArr2.getClass();
            e eVar2 = (e) gVar.f4694a;
            uri.getClass();
        }
        long j11 = eVar.f24364a;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri2 = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        this.f27468h.getClass();
        this.j.g(kVar, eVar.f24366c, this.f27461a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h);
        if (this.C) {
            this.f27462b.a(this);
        } else {
            o(this.O);
        }
    }

    @Override // g6.z.c
    public final void r() {
        this.f27476q.post(this.f27474o);
    }

    @Override // g6.b0
    public final void t(long j) {
        x xVar = this.f27469i;
        if (xVar.c() || A()) {
            return;
        }
        boolean zD = xVar.d();
        f fVar = this.f27463c;
        if (zD) {
            this.f27479t.getClass();
            if (fVar.f27406m != null) {
                return;
            }
            fVar.f27409p.getClass();
            return;
        }
        List<i> list = this.f27473n;
        int size = list.size();
        while (size > 0 && fVar.b(list.get(size - 1)) == 2) {
            size--;
        }
        if (size < list.size()) {
            x(size);
        }
        int size2 = (fVar.f27406m != null || fVar.f27409p.length() < 2) ? list.size() : fVar.f27409p.l(j, list);
        if (size2 < this.f27472m.size()) {
            x(size2);
        }
    }

    @EnsuresNonNull({"trackGroups", "optionalTrackGroups"})
    public final void u() {
        d7.a.d(this.C);
        this.H.getClass();
        this.I.getClass();
    }

    public final TrackGroupArray v(TrackGroup[] trackGroupArr) {
        for (int i10 = 0; i10 < trackGroupArr.length; i10++) {
            TrackGroup trackGroup = trackGroupArr[i10];
            Format[] formatArr = new Format[trackGroup.f9688a];
            for (int i11 = 0; i11 < trackGroup.f9688a; i11++) {
                Format format = trackGroup.f9689b[i11];
                Class<? extends h5.i> clsC = this.f27466f.c(format);
                Format.b bVarA = format.a();
                bVarA.D = clsC;
                formatArr[i11] = new Format(bVarA);
            }
            trackGroupArr[i10] = new TrackGroup(formatArr);
        }
        return new TrackGroupArray(trackGroupArr);
    }

    public final void x(int i10) {
        ArrayList<i> arrayList;
        d7.a.d(!this.f27469i.d());
        int i11 = i10;
        loop0: while (true) {
            arrayList = this.f27472m;
            if (i11 >= arrayList.size()) {
                i11 = -1;
                break;
            }
            int i12 = i11;
            while (true) {
                if (i12 >= arrayList.size()) {
                    i iVar = arrayList.get(i11);
                    int i13 = 0;
                    while (true) {
                        if (i13 >= this.u.length) {
                            break loop0;
                        }
                        if (this.u[i13].q() > iVar.g(i13)) {
                            break;
                        } else {
                            i13++;
                        }
                    }
                } else if (arrayList.get(i12).f27427n) {
                    break;
                } else {
                    i12++;
                }
            }
            i11++;
        }
        if (i11 == -1) {
            return;
        }
        long j = y().f24371h;
        i iVar2 = arrayList.get(i11);
        j0.J(arrayList, i11, arrayList.size());
        for (int i14 = 0; i14 < this.u.length; i14++) {
            this.u[i14].k(iVar2.g(i14));
        }
        if (arrayList.isEmpty()) {
            this.P = this.O;
        } else {
            ((i) q9.w.b(arrayList)).J = true;
        }
        this.S = false;
        int i15 = this.f27484z;
        long j10 = iVar2.f24370g;
        u.a aVar = this.j;
        aVar.n(new g6.n(1, i15, null, 3, null, aVar.a(j10), aVar.a(j)));
    }

    public final i y() {
        return (i) a9.b.b(1, this.f27472m);
    }
}
