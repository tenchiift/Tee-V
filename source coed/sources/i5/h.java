package i5;

import android.os.Looper;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import androidx.appcompat.widget.p;
import androidx.mediarouter.media.x;
import c5.d0;
import c5.d1;
import c5.e0;
import c5.f0;
import c5.f1;
import c5.g1;
import c5.j0;
import c5.n0;
import c5.q1;
import c5.t0;
import c5.u0;
import c5.v;
import com.applovin.impl.wa;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.api.internal.BasePendingResult;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.di.ServiceProvider;
import d7.o;
import e7.q;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import k7.n;
import k7.r;
import k7.s;
import k7.w;
import nh.u;
import og.b0;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class h extends c5.e {
    public static final b7.g A;
    public static final long[] B;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final g1.a f24298z;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f24299b = new m();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f24300c = ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f24301d = 15000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f24302e = new j();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final q1.b f24303f = new q1.b();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final f f24304g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f24305h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final o<g1.b> f24306i;
    public og.j.b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final e<Boolean> f24307k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e<Integer> f24308l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final e<f1> f24309m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public k7.d f24310n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public i f24311o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public TrackGroupArray f24312p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public b7.g f24313q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public g1.a f24314r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f24315s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f24316t;
    public long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f24317v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f24318w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f24319x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public g1.e f24320y;

    public class a implements r7.i<k7.d.c> {
        public a() {
        }

        @Override // r7.i
        public final void a(r7.h hVar) {
            h hVar2 = h.this;
            if (hVar2.f24310n != null) {
                hVar2.d0(this);
                hVar2.f24306i.a();
            }
        }
    }

    public class b implements r7.i<k7.d.c> {
        public b() {
        }

        @Override // r7.i
        public final void a(r7.h hVar) {
            h hVar2 = h.this;
            if (hVar2.f24310n != null) {
                hVar2.c0(this);
                hVar2.f24306i.a();
            }
        }
    }

    public class c implements r7.i<k7.d.c> {
        public c() {
        }

        @Override // r7.i
        public final void a(r7.h hVar) {
            h hVar2 = h.this;
            if (hVar2.f24310n != null) {
                hVar2.e0(this);
                hVar2.f24306i.a();
            }
        }
    }

    public final class d implements r7.i<k7.d.c> {
        public d() {
        }

        @Override // r7.i
        public final void a(r7.h hVar) {
            int i10 = ((k7.d.c) hVar).getStatus().f10663b;
            if (i10 != 0 && i10 != 2103) {
                StringBuilder sbB = p.b(i10, "Seek failed. Error code ", ": ");
                sbB.append(l.a(i10));
                d7.p.b("CastPlayer", sbB.toString());
            }
            h hVar2 = h.this;
            int i11 = hVar2.f24317v - 1;
            hVar2.f24317v = i11;
            if (i11 == 0) {
                hVar2.f24316t = hVar2.f24318w;
                hVar2.f24318w = -1;
                hVar2.f24319x = -9223372036854775807L;
                o<g1.b> oVar = hVar2.f24306i;
                oVar.b(-1, new x(2));
                oVar.a();
            }
        }
    }

    public static final class e<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public T f24325a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public r7.i<k7.d.c> f24326b;

        public e(T t10) {
            this.f24325a = t10;
        }
    }

    public final class f extends k7.d.a implements j7.h<j7.c>, k7.d.InterfaceC0260d {
        public f() {
        }

        @Override // k7.d.InterfaceC0260d
        public final void a(long j) {
            h.this.u = j;
        }

        @Override // k7.d.a
        public final void b() {
            h hVar = h.this;
            hVar.f0();
            hVar.f24306i.a();
        }

        @Override // j7.h
        public final /* bridge */ /* synthetic */ void c(j7.f fVar) {
        }

        @Override // k7.d.a
        public final void d() {
            h.this.b0();
        }

        @Override // j7.h
        public final void f(j7.f fVar, int i10) {
            h.this.Y(null);
        }

        @Override // j7.h
        public final void g(j7.f fVar, int i10) {
            h.this.Y(null);
        }

        @Override // j7.h
        public final void h(j7.f fVar, String str) {
            h.this.Y(((j7.c) fVar).i());
        }

        @Override // j7.h
        public final void i(j7.f fVar, int i10) {
            StringBuilder sbB = p.b(i10, "Session resume failed. Error code ", ": ");
            sbB.append(l.a(i10));
            d7.p.b("CastPlayer", sbB.toString());
        }

        @Override // j7.h
        public final void j(j7.f fVar, boolean z10) {
            h.this.Y(((j7.c) fVar).i());
        }

        @Override // j7.h
        public final /* bridge */ /* synthetic */ void k(j7.f fVar) {
        }

        @Override // j7.h
        public final void m(j7.f fVar, int i10) {
            StringBuilder sbB = p.b(i10, "Session start failed. Error code ", ": ");
            sbB.append(l.a(i10));
            d7.p.b("CastPlayer", sbB.toString());
        }

        @Override // j7.h
        public final /* bridge */ /* synthetic */ void o(j7.f fVar, String str) {
        }
    }

    static {
        n0.a("goog.exo.cast");
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        int[] iArr = {1, 2, 3, 9, 14, 12, 15, 16, 17, 18, 19};
        for (int i10 = 0; i10 < 11; i10++) {
            int i11 = iArr[i10];
            d7.a.d(!false);
            sparseBooleanArray.append(i11, true);
        }
        d7.a.d(!false);
        f24298z = new g1.a(new d7.i(sparseBooleanArray));
        A = new b7.g(null, null, null);
        B = new long[0];
    }

    public h(j7.b bVar) {
        f fVar = new f();
        this.f24304g = fVar;
        this.f24305h = new d();
        this.f24306i = new o<>(Looper.getMainLooper(), d7.b.f21465a, new com.applovin.impl.sdk.ad.e(this));
        this.f24307k = new e<>(Boolean.FALSE);
        this.f24308l = new e<>(0);
        this.f24309m = new e<>(f1.f4992d);
        this.f24315s = 1;
        this.f24311o = i.f24328g;
        this.f24312p = TrackGroupArray.f9691d;
        this.f24313q = A;
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        d7.i iVar = f24298z.f4999a;
        for (int i10 = 0; i10 < iVar.f21505a.size(); i10++) {
            sparseBooleanArray.append(iVar.a(i10), true);
        }
        this.f24314r = new g1.a(new d7.i(sparseBooleanArray));
        this.f24318w = -1;
        this.f24319x = -9223372036854775807L;
        j7.g gVarB = bVar.b();
        gVarB.a(fVar);
        j7.c cVarC = gVarB.c();
        Y(cVarC != null ? cVarC.i() : null);
        b0();
    }

    public static int T(k7.d dVar, q1 q1Var) {
        if (dVar == null) {
            return 0;
        }
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = dVar.g();
        MediaQueueItem mediaQueueItemG = mediaStatusG == null ? null : mediaStatusG.g(mediaStatusG.f10465c);
        int iB = mediaQueueItemG != null ? q1Var.b(Integer.valueOf(mediaQueueItemG.f10454b)) : -1;
        if (iB == -1) {
            return 0;
        }
        return iB;
    }

    @Override // c5.g1
    public final g1.a A() {
        return this.f24314r;
    }

    @Override // c5.g1
    public final boolean B() {
        return this.f24307k.f24325a.booleanValue();
    }

    @Override // c5.g1
    public final void C(boolean z10) {
    }

    @Override // c5.g1
    public final void D(boolean z10) {
        this.f24315s = 1;
        k7.d dVar = this.f24310n;
        if (dVar != null) {
            t7.g.b("Must be called from the main thread.");
            if (dVar.A()) {
                k7.d.B(new s(dVar));
            } else {
                k7.d.u();
            }
        }
    }

    @Override // c5.g1
    public final void E() {
    }

    @Override // c5.g1
    public final q G() {
        return q.f22432e;
    }

    @Override // c5.g1
    public final int H() {
        return -1;
    }

    @Override // c5.g1
    public final long I() {
        return this.f24301d;
    }

    @Override // c5.g1
    public final boolean L() {
        return false;
    }

    @Override // c5.g1
    public final u0 P() {
        return u0.f5273s;
    }

    @Override // c5.g1
    public final long Q() {
        return this.f24300c;
    }

    public final g1.e U() {
        Object obj;
        i iVar = this.f24311o;
        boolean zP = iVar.p();
        Object obj2 = null;
        q1.b bVar = this.f24303f;
        if (zP) {
            obj = null;
        } else {
            iVar.f(h(), bVar, true);
            obj = bVar.f5215b;
        }
        if (obj != null) {
            int i10 = bVar.f5216c;
            q1.c cVar = this.f4963a;
            iVar.m(i10, cVar, 0L);
            obj2 = cVar.f5223a;
        }
        return new g1.e(obj2, h(), obj, h(), getCurrentPosition(), getCurrentPosition(), -1, -1);
    }

    public final void V(List list) {
        int size = list.size();
        MediaQueueItem[] mediaQueueItemArr = new MediaQueueItem[size];
        int i10 = 0;
        while (true) {
            int i11 = 1;
            if (i10 >= list.size()) {
                int iIntValue = this.f24308l.f24325a.intValue();
                if (this.f24310n == null || size == 0) {
                    return;
                }
                if (!this.f24311o.p()) {
                    this.f24320y = U();
                }
                k7.d dVar = this.f24310n;
                int iMin = Math.min(0, size - 1);
                if (iIntValue == 0) {
                    i11 = 0;
                } else if (iIntValue == 1) {
                    i11 = 2;
                } else if (iIntValue != 2) {
                    throw new IllegalArgumentException();
                }
                dVar.getClass();
                t7.g.b("Must be called from the main thread.");
                if (dVar.A()) {
                    k7.d.B(new k7.k(dVar, mediaQueueItemArr, iMin, i11, 0L));
                    return;
                } else {
                    k7.d.u();
                    return;
                }
            }
            t0 t0Var = (t0) list.get(i10);
            this.f24299b.getClass();
            t0Var.f5244b.getClass();
            t0.f fVar = t0Var.f5244b;
            if (fVar.f5268b == null) {
                throw new IllegalArgumentException("The item must specify its mimeType");
            }
            MediaMetadata mediaMetadata = new MediaMetadata(1);
            CharSequence charSequence = t0Var.f5246d.f5274a;
            if (charSequence != null) {
                String string = charSequence.toString();
                MediaMetadata.g(1, "com.google.android.gms.cast.metadata.TITLE");
                mediaMetadata.f10436b.putString("com.google.android.gms.cast.metadata.TITLE", string);
            }
            String string2 = fVar.f5267a.toString();
            MediaInfo mediaInfo = new MediaInfo(string2, -1, null, null, -1L, null, null, null, null, null, null, null, -1L, null, null, null, null);
            if (string2 == null) {
                throw new IllegalArgumentException("contentID cannot be null");
            }
            MediaInfo.a aVar = mediaInfo.f10414s;
            aVar.getClass();
            MediaInfo mediaInfo2 = MediaInfo.this;
            mediaInfo2.f10398b = 1;
            mediaInfo2.f10399c = fVar.f5268b;
            mediaInfo2.f10400d = mediaMetadata;
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("mediaItem", m.a(t0Var));
                t0.f fVar2 = t0Var.f5244b;
                mediaInfo2.f10413r = jSONObject;
                mediaQueueItemArr[i10] = new MediaQueueItem.a(mediaInfo).a();
                i10++;
            } catch (JSONException e10) {
                throw new RuntimeException(e10);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void W(f1 f1Var) {
        e<f1> eVar = this.f24309m;
        if (eVar.f24325a.equals(f1Var)) {
            return;
        }
        eVar.f24325a = f1Var;
        this.f24306i.b(13, new d0(f1Var, 5));
        a0();
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [T, java.lang.Boolean] */
    public final void X(final int i10, final int i11, final boolean z10) {
        e<Boolean> eVar = this.f24307k;
        boolean z11 = eVar.f24325a.booleanValue() != z10;
        boolean z12 = this.f24315s != i11;
        if (z11 || z12) {
            this.f24315s = i11;
            eVar.f24325a = Boolean.valueOf(z10);
            o.a<g1.b> aVar = new o.a() { // from class: i5.a
                @Override // d7.o.a
                public final void invoke(Object obj) {
                    ((g1.b) obj).S(i11, z10);
                }
            };
            o<g1.b> oVar = this.f24306i;
            oVar.b(-1, aVar);
            if (z12) {
                oVar.b(5, new o.a() { // from class: i5.b
                    @Override // d7.o.a
                    public final void invoke(Object obj) {
                        ((g1.b) obj).n(i11);
                    }
                });
            }
            if (z11) {
                oVar.b(6, new o.a() { // from class: i5.c
                    @Override // d7.o.a
                    public final void invoke(Object obj) {
                        ((g1.b) obj).L(i10, z10);
                    }
                });
            }
        }
    }

    public final void Y(k7.d dVar) {
        studio.scillarium.ottnavigator.f.a aVar;
        jh.j jVar;
        u uVar;
        k7.d dVar2 = this.f24310n;
        if (dVar2 == dVar) {
            return;
        }
        f fVar = this.f24304g;
        if (dVar2 != null) {
            t7.g.b("Must be called from the main thread.");
            if (fVar != null) {
                dVar2.f26339h.remove(fVar);
            }
            this.f24310n.q(fVar);
        }
        this.f24310n = dVar;
        if (dVar == null) {
            f0();
            if (this.j != null) {
                b0.a("chromecast", fv.j, "unavail");
                return;
            }
            return;
        }
        if (this.j != null) {
            b0.a("chromecast", fv.j, "avail");
            WeakReference<u> weakReference = og.j.f30034c;
            if (weakReference != null && (uVar = weakReference.get()) != null) {
                og.j.d(uVar, false);
            }
            WeakReference<studio.scillarium.ottnavigator.f.a> weakReference2 = og.j.f30035d;
            if (weakReference2 != null && (aVar = weakReference2.get()) != null && (jVar = aVar.f33567f) != null) {
                og.j.c(jVar, aVar.f33563b, false);
            }
        }
        t7.g.b("Must be called from the main thread.");
        if (fVar != null) {
            dVar.f26339h.add(fVar);
        }
        dVar.b(fVar, 1000L);
        b0();
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [T, java.lang.Integer] */
    public final void Z(final int i10) {
        e<Integer> eVar = this.f24308l;
        if (eVar.f24325a.intValue() != i10) {
            eVar.f24325a = Integer.valueOf(i10);
            this.f24306i.b(9, new o.a() { // from class: i5.d
                @Override // d7.o.a
                public final void invoke(Object obj) {
                    ((g1.b) obj).t(i10);
                }
            });
            a0();
        }
    }

    @Override // c5.g1
    public final boolean a() {
        return false;
    }

    public final void a0() {
        g1.a aVar = this.f24314r;
        g1.a aVarR = R(f24298z);
        this.f24314r = aVarR;
        if (aVarR.equals(aVar)) {
            return;
        }
        this.f24306i.b(14, new j0(this));
    }

    @Override // c5.g1
    public final long b() {
        long currentPosition = getCurrentPosition();
        long currentPosition2 = getCurrentPosition();
        if (currentPosition == -9223372036854775807L || currentPosition2 == -9223372036854775807L) {
            return 0L;
        }
        return currentPosition - currentPosition2;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00e8  */
    public final void b0() {
        Object obj;
        Object obj2;
        boolean z10;
        byte b10;
        if (this.f24310n == null) {
            return;
        }
        int i10 = this.f24316t;
        boolean zP = this.f24311o.p();
        q1.b bVar = this.f24303f;
        int i11 = 1;
        if (zP) {
            obj = null;
        } else {
            this.f24311o.f(i10, bVar, true);
            obj = bVar.f5215b;
        }
        int i12 = this.f24315s;
        e<Boolean> eVar = this.f24307k;
        boolean z11 = i12 == 3 && eVar.f24325a.booleanValue();
        d0(null);
        final boolean z12 = this.f24315s == 3 && eVar.f24325a.booleanValue();
        o<g1.b> oVar = this.f24306i;
        if (z11 != z12) {
            oVar.b(8, new o.a() { // from class: i5.f
                @Override // d7.o.a
                public final void invoke(Object obj3) {
                    ((g1.b) obj3).Z(z12);
                }
            });
        }
        e0(null);
        c0(null);
        boolean zF0 = f0();
        i iVar = this.f24311o;
        this.f24316t = T(this.f24310n, iVar);
        if (iVar.p()) {
            obj2 = null;
        } else {
            iVar.f(this.f24316t, bVar, true);
            obj2 = bVar.f5215b;
        }
        if (!zF0 && !d7.j0.a(obj, obj2) && this.f24317v == 0) {
            iVar.f(i10, bVar, true);
            q1.c cVar = this.f4963a;
            iVar.n(i10, cVar);
            long jC = c5.f.c(cVar.f5235n);
            Object obj3 = cVar.f5223a;
            int i13 = bVar.f5216c;
            final g1.e eVar2 = new g1.e(obj3, i13, bVar.f5215b, i13, jC, jC, -1, -1);
            iVar.f(this.f24316t, bVar, true);
            iVar.n(this.f24316t, cVar);
            Object obj4 = cVar.f5223a;
            int i14 = bVar.f5216c;
            final g1.e eVar3 = new g1.e(obj4, i14, bVar.f5215b, i14, c5.f.c(cVar.f5234m), c5.f.c(cVar.f5234m), -1, -1);
            oVar.b(12, new o.a() { // from class: i5.g
                @Override // d7.o.a
                public final void invoke(Object obj5) {
                    g1.b bVar2 = (g1.b) obj5;
                    bVar2.E(0);
                    bVar2.P(0, eVar2, eVar3);
                }
            });
            oVar.b(1, new e0(this, 4));
        }
        k7.d dVar = this.f24310n;
        if (dVar != null) {
            MediaStatus mediaStatusG = dVar != null ? dVar.g() : null;
            MediaInfo mediaInfo = mediaStatusG != null ? mediaStatusG.f10463a : null;
            List<MediaTrack> list = mediaInfo != null ? mediaInfo.f10402f : null;
            if (list == null || list.isEmpty()) {
                z10 = !(this.f24312p.f9692a == 0);
                this.f24312p = TrackGroupArray.f9691d;
                this.f24313q = A;
            } else {
                long[] jArr = mediaStatusG.f10472k;
                if (jArr == null) {
                    jArr = B;
                }
                TrackGroup[] trackGroupArr = new TrackGroup[list.size()];
                b7.f[] fVarArr = new b7.f[3];
                int i15 = 0;
                while (i15 < list.size()) {
                    MediaTrack mediaTrack = list.get(i15);
                    Format.b bVar2 = new Format.b();
                    String str = mediaTrack.f10486c;
                    String str2 = mediaTrack.f10487d;
                    bVar2.f9439a = str;
                    bVar2.j = str2;
                    bVar2.f9441c = mediaTrack.f10489f;
                    Format format = new Format(bVar2);
                    Format[] formatArr = new Format[i11];
                    formatArr[0] = format;
                    trackGroupArr[i15] = new TrackGroup(formatArr);
                    long j = mediaTrack.f10484a;
                    int iH = d7.s.h(str2);
                    if (iH == 2) {
                        b10 = 0;
                    } else if (iH == i11) {
                        b10 = 1;
                    } else {
                        b10 = iH == 3 ? (byte) 2 : (byte) -1;
                    }
                    for (long j10 : jArr) {
                        if (j10 == j) {
                            if (b10 != -1 && fVarArr[b10] == null) {
                                fVarArr[b10] = new k(trackGroupArr[i15]);
                                break;
                            }
                            break;
                        }
                    }
                    i15++;
                    i11 = 1;
                }
                TrackGroupArray trackGroupArray = new TrackGroupArray(trackGroupArr);
                b7.g gVar = new b7.g(fVarArr);
                if (trackGroupArray.equals(this.f24312p) && gVar.equals(this.f24313q)) {
                    z10 = false;
                } else {
                    this.f24313q = new b7.g(fVarArr);
                    this.f24312p = new TrackGroupArray(trackGroupArr);
                    z10 = true;
                }
            }
        } else {
            z10 = false;
        }
        if (z10) {
            oVar.b(2, new f0(this, 3));
        }
        a0();
        oVar.a();
    }

    @RequiresNonNull({"remoteMediaClient"})
    public final void c0(b bVar) {
        e<f1> eVar = this.f24309m;
        if (eVar.f24326b == bVar) {
            MediaStatus mediaStatusG = this.f24310n.g();
            float f10 = mediaStatusG != null ? (float) mediaStatusG.f10466d : f1.f4992d.f4993a;
            if (f10 > 0.0f) {
                W(new f1(f10));
            }
            eVar.f24326b = null;
        }
    }

    @Override // c5.g1
    public final void d(g1.d dVar) {
        o<g1.b> oVar = this.f24306i;
        if (oVar.f21539g) {
            return;
        }
        dVar.getClass();
        oVar.f21536d.add(new o.c<>(dVar));
    }

    @RequiresNonNull({"remoteMediaClient"})
    public final void d0(a aVar) {
        e<Boolean> eVar = this.f24307k;
        boolean zBooleanValue = eVar.f24325a.booleanValue();
        int i10 = 1;
        if (eVar.f24326b == aVar) {
            zBooleanValue = !this.f24310n.n();
            eVar.f24326b = null;
        }
        int i11 = zBooleanValue != eVar.f24325a.booleanValue() ? 4 : 1;
        int iH = this.f24310n.h();
        if (iH == 2 || iH == 3) {
            i10 = 3;
        } else if (iH == 4) {
            i10 = 2;
        }
        X(i11, i10, zBooleanValue);
    }

    @RequiresNonNull({"remoteMediaClient"})
    public final void e0(c cVar) {
        int i10;
        e<Integer> eVar = this.f24308l;
        if (eVar.f24326b == cVar) {
            MediaStatus mediaStatusG = this.f24310n.g();
            int i11 = 0;
            if (mediaStatusG != null && (i10 = mediaStatusG.f10477p) != 0) {
                i11 = 2;
                if (i10 != 1) {
                    if (i10 == 2) {
                        i11 = 1;
                    } else if (i10 != 3) {
                        throw new IllegalStateException();
                    }
                }
            }
            Z(i11);
            eVar.f24326b = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00ee  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final boolean f0() {
        i iVar;
        boolean z10;
        k7.b bVar;
        i iVar2 = this.f24311o;
        int i10 = this.f24316t;
        k7.d dVar = this.f24310n;
        boolean z11 = false;
        if ((dVar != null ? dVar.g() : null) != null) {
            j jVar = this.f24302e;
            k7.d dVar2 = this.f24310n;
            jVar.getClass();
            synchronized (dVar2.f26332a) {
                t7.g.b("Must be called from the main thread.");
                bVar = dVar2.f26336e;
            }
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            int[] iArrE = o7.a.e(bVar.f26320d);
            if (iArrE.length > 0) {
                SparseArray<i.a> sparseArray = jVar.f24338a;
                HashSet hashSet = new HashSet(iArrE.length * 2);
                for (int i11 : iArrE) {
                    hashSet.add(Integer.valueOf(i11));
                }
                int i12 = 0;
                while (i12 < sparseArray.size()) {
                    if (hashSet.contains(Integer.valueOf(sparseArray.keyAt(i12)))) {
                        i12++;
                    } else {
                        sparseArray.removeAt(i12);
                    }
                }
            }
            MediaStatus mediaStatusG = dVar2.g();
            if (mediaStatusG == null) {
                iVar = i.f24328g;
            } else {
                jVar.a(mediaStatusG.f10465c, mediaStatusG.f10463a, -9223372036854775807L);
                ArrayList arrayList = mediaStatusG.f10478q;
                int size = arrayList.size();
                int i13 = 0;
                while (i13 < size) {
                    Object obj = arrayList.get(i13);
                    i13++;
                    MediaQueueItem mediaQueueItem = (MediaQueueItem) obj;
                    jVar.a(mediaQueueItem.f10454b, mediaQueueItem.f10453a, (long) (mediaQueueItem.f10456d * 1000000.0d));
                }
                iVar = new i(iArrE, jVar.f24338a);
            }
        } else {
            iVar = i.f24328g;
        }
        this.f24311o = iVar;
        boolean zEquals = iVar2.equals(iVar);
        if (!zEquals) {
            this.f24316t = T(this.f24310n, this.f24311o);
        }
        if (!zEquals) {
            this.f24306i.b(0, new com.applovin.impl.sdk.nativeAd.d(this.f24311o));
            i iVar3 = this.f24311o;
            if (iVar2.p()) {
                z10 = false;
            } else {
                q1.b bVar2 = this.f24303f;
                iVar2.f(i10, bVar2, true);
                Object obj2 = bVar2.f5215b;
                int i14 = d7.j0.f21513a;
                if (iVar3.b(obj2) == -1) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            }
            if (z10) {
                g1.e eVar = this.f24320y;
                if (eVar != null) {
                    this.f24320y = null;
                } else {
                    iVar2.f(i10, this.f24303f, true);
                    iVar2.n(this.f24303f.f5216c, this.f4963a);
                    Object obj3 = this.f4963a.f5223a;
                    q1.b bVar3 = this.f24303f;
                    int i15 = bVar3.f5216c;
                    eVar = new g1.e(obj3, i15, bVar3.f5215b, i15, getCurrentPosition(), getCurrentPosition(), -1, -1);
                }
                this.f24306i.b(12, new wa(eVar, U()));
            }
            z11 = iVar3.p() != iVar2.p() || z10;
            if (z11) {
                this.f24306i.b(1, new c5.p(this, 1));
            }
            a0();
        }
        return z11;
    }

    @Override // c5.g1
    public final long getCurrentPosition() {
        long j = this.f24319x;
        if (j != -9223372036854775807L) {
            return j;
        }
        k7.d dVar = this.f24310n;
        return dVar != null ? dVar.d() : this.u;
    }

    @Override // c5.g1
    public final long getDuration() {
        q1 q1VarT = t();
        if (q1VarT.p()) {
            return -9223372036854775807L;
        }
        int iH = h();
        q1.c cVar = this.f4963a;
        q1VarT.m(iH, cVar, 0L);
        return c5.f.c(cVar.f5235n);
    }

    @Override // c5.g1
    public final f1 getPlaybackParameters() {
        return this.f24309m.f24325a;
    }

    @Override // c5.g1
    public final int h() {
        int i10 = this.f24318w;
        return i10 != -1 ? i10 : this.f24316t;
    }

    @Override // c5.g1
    public final void j() {
    }

    @Override // c5.g1
    public final int k() {
        return this.f24315s;
    }

    @Override // c5.g1
    public final d1 l() {
        return null;
    }

    @Override // c5.g1
    public final void m(boolean z10) {
        k7.d0 rVar;
        BasePendingResult basePendingResultU;
        if (this.f24310n == null) {
            return;
        }
        X(1, this.f24315s, z10);
        this.f24306i.a();
        if (z10) {
            k7.d dVar = this.f24310n;
            dVar.getClass();
            t7.g.b("Must be called from the main thread.");
            if (dVar.A()) {
                rVar = new k7.u(dVar);
                k7.d.B(rVar);
                basePendingResultU = rVar;
            } else {
                basePendingResultU = k7.d.u();
            }
        } else {
            k7.d dVar2 = this.f24310n;
            dVar2.getClass();
            t7.g.b("Must be called from the main thread.");
            if (dVar2.A()) {
                rVar = new r(dVar2);
                k7.d.B(rVar);
                basePendingResultU = rVar;
            } else {
                basePendingResultU = k7.d.u();
            }
        }
        a aVar = new a();
        this.f24307k.f24326b = aVar;
        basePendingResultU.g(aVar);
    }

    @Override // c5.g1
    public final void n(g1.d dVar) {
        this.f24306i.c(dVar);
    }

    @Override // c5.g1
    public final int o() {
        return -1;
    }

    @Override // c5.g1
    public final int q() {
        return 0;
    }

    @Override // c5.g1
    public final TrackGroupArray r() {
        return this.f24312p;
    }

    @Override // c5.g1
    public final void setPlaybackParameters(f1 f1Var) {
        BasePendingResult basePendingResultU;
        if (this.f24310n == null) {
            return;
        }
        f1 f1Var2 = new f1(d7.j0.j(f1Var.f4993a, 0.5f, 2.0f));
        W(f1Var2);
        this.f24306i.a();
        k7.d dVar = this.f24310n;
        double d10 = f1Var2.f4993a;
        dVar.getClass();
        t7.g.b("Must be called from the main thread.");
        if (dVar.A()) {
            w wVar = new w(dVar, d10);
            k7.d.B(wVar);
            basePendingResultU = wVar;
        } else {
            basePendingResultU = k7.d.u();
        }
        b bVar = new b();
        this.f24309m.f24326b = bVar;
        basePendingResultU.g(bVar);
    }

    @Override // c5.g1
    public final q1 t() {
        return this.f24311o;
    }

    @Override // c5.g1
    public final void u(int i10) {
        int i11;
        BasePendingResult basePendingResultU;
        if (this.f24310n == null) {
            return;
        }
        Z(i10);
        this.f24306i.a();
        k7.d dVar = this.f24310n;
        if (i10 != 0) {
            i11 = 2;
            if (i10 != 1) {
                if (i10 != 2) {
                    throw new IllegalArgumentException();
                }
                i11 = 1;
            }
        } else {
            i11 = 0;
        }
        dVar.getClass();
        t7.g.b("Must be called from the main thread.");
        if (dVar.A()) {
            n nVar = new n(dVar, i11);
            k7.d.B(nVar);
            basePendingResultU = nVar;
        } else {
            basePendingResultU = k7.d.u();
        }
        c cVar = new c();
        this.f24308l.f24326b = cVar;
        basePendingResultU.g(cVar);
    }

    @Override // c5.g1
    public final Looper v() {
        return Looper.getMainLooper();
    }

    @Override // c5.g1
    public final int w() {
        return this.f24308l.f24325a.intValue();
    }

    @Override // c5.g1
    public final b7.g y() {
        return this.f24313q;
    }

    @Override // c5.g1
    public final void z(int i10, long j) {
        BasePendingResult basePendingResultU;
        k7.d dVar = this.f24310n;
        MediaStatus mediaStatusG = dVar != null ? dVar.g() : null;
        if (j == -9223372036854775807L) {
            j = 0;
        }
        o<g1.b> oVar = this.f24306i;
        if (mediaStatusG != null) {
            int iH = h();
            d dVar2 = this.f24305h;
            if (iH != i10) {
                k7.d dVar3 = this.f24310n;
                i iVar = this.f24311o;
                q1.b bVar = this.f24303f;
                iVar.f(i10, bVar, false);
                int iIntValue = ((Integer) bVar.f5215b).intValue();
                dVar3.getClass();
                t7.g.b("Must be called from the main thread.");
                if (dVar3.A()) {
                    k7.o oVar2 = new k7.o(dVar3, iIntValue, j);
                    k7.d.B(oVar2);
                    basePendingResultU = oVar2;
                } else {
                    basePendingResultU = k7.d.u();
                }
                basePendingResultU.g(dVar2);
            } else {
                this.f24310n.r(j).g(dVar2);
            }
            final g1.e eVarU = U();
            this.f24317v++;
            this.f24318w = i10;
            this.f24319x = j;
            final g1.e eVarU2 = U();
            oVar.b(12, new o.a() { // from class: i5.e
                @Override // d7.o.a
                public final void invoke(Object obj) {
                    g1.b bVar2 = (g1.b) obj;
                    bVar2.E(1);
                    bVar2.P(1, eVarU, eVarU2);
                }
            });
            if (eVarU.f5003b != eVarU2.f5003b) {
                i iVar2 = this.f24311o;
                q1.c cVar = this.f4963a;
                iVar2.m(i10, cVar, 0L);
                oVar.b(1, new v(cVar.f5225c));
            }
            a0();
        } else if (this.f24317v == 0) {
            oVar.b(-1, new x(2));
        }
        oVar.a();
    }
}
