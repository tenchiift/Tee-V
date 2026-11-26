package com.google.android.exoplayer2.source.dash;

import ah.c2;
import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.SparseArray;
import c5.c1;
import c5.n0;
import c5.q1;
import c5.t0;
import c7.c0;
import c7.i;
import c7.k;
import c7.m;
import c7.s;
import c7.w;
import c7.x;
import c7.y;
import c7.z;
import com.google.android.exoplayer2.offline.StreamKey;
import com.unity3d.services.core.di.ServiceProvider;
import d7.b0;
import d7.j0;
import d7.p;
import g6.o;
import g6.q;
import g6.u;
import g6.v;
import j$.util.DesugarTimeZone;
import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStreamReader;
import java.math.RoundingMode;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k6.j;
import k6.l;

/* JADX INFO: loaded from: classes.dex */
public final class DashMediaSource extends g6.a {
    public c0 A;
    public j6.b B;
    public Handler C;
    public t0.e D;
    public Uri E;
    public final Uri F;
    public k6.c G;
    public boolean H;
    public long I;
    public long J;
    public long K;
    public int L;
    public long M;
    public int N;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final t0 f9695g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f9696h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i.a f9697i;
    public final com.google.android.exoplayer2.source.dash.c.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a1.h f9698k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f9699l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final w f9700m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j6.a f9701n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final long f9702o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final u.a f9703p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final z.a<? extends k6.c> f9704q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final e f9705r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Object f9706s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final SparseArray<com.google.android.exoplayer2.source.dash.b> f9707t;
    public final androidx.mediarouter.media.c0 u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final c2 f9708v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final c f9709w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final y f9710x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public i f9711y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public x f9712z;

    public static final class Factory implements v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final com.google.android.exoplayer2.source.dash.c.a f9713a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final i.a f9714b;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public pg.b f9720h;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public h5.e f9715c = new h5.c();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final s f9717e = new s();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f9718f = -9223372036854775807L;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final long f9719g = 30000;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final a1.h f9716d = new a1.h();

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final List<StreamKey> f9721i = Collections.EMPTY_LIST;

        public Factory(i.a aVar) {
            this.f9713a = new com.google.android.exoplayer2.source.dash.c.a(aVar);
            this.f9714b = aVar;
        }
    }

    public class a {
        public a() {
        }

        public final void a() {
            long j;
            DashMediaSource dashMediaSource = DashMediaSource.this;
            synchronized (b0.f21467b) {
                try {
                    j = b0.f21468c ? b0.f21469d : -9223372036854775807L;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            dashMediaSource.K = j;
            dashMediaSource.y(true);
        }
    }

    public static final class b extends q1 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f9723b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f9724c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f9725d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f9726e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f9727f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final long f9728g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long f9729h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final k6.c f9730i;
        public final t0 j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final t0.e f9731k;

        public b(long j, long j10, long j11, int i10, long j12, long j13, long j14, k6.c cVar, t0 t0Var, t0.e eVar) {
            d7.a.d(cVar.f26248d == (eVar != null));
            this.f9723b = j;
            this.f9724c = j10;
            this.f9725d = j11;
            this.f9726e = i10;
            this.f9727f = j12;
            this.f9728g = j13;
            this.f9729h = j14;
            this.f9730i = cVar;
            this.j = t0Var;
            this.f9731k = eVar;
        }

        @Override // c5.q1
        public final int b(Object obj) {
            int iIntValue;
            if ((obj instanceof Integer) && (iIntValue = ((Integer) obj).intValue() - this.f9726e) >= 0 && iIntValue < h()) {
                return iIntValue;
            }
            return -1;
        }

        @Override // c5.q1
        public final q1.b f(int i10, q1.b bVar, boolean z10) {
            d7.a.c(i10, h());
            k6.c cVar = this.f9730i;
            String str = z10 ? cVar.b(i10).f26275a : null;
            Integer numValueOf = z10 ? Integer.valueOf(this.f9726e + i10) : null;
            long jD = cVar.d(i10);
            long jB = c5.f.b(cVar.b(i10).f26276b - cVar.b(0).f26276b) - this.f9727f;
            bVar.getClass();
            h6.a aVar = h6.a.f23843c;
            bVar.f5214a = str;
            bVar.f5215b = numValueOf;
            bVar.f5216c = 0;
            bVar.f5217d = jD;
            bVar.f5218e = jB;
            bVar.f5220g = aVar;
            bVar.f5219f = false;
            return bVar;
        }

        @Override // c5.q1
        public final int h() {
            return this.f9730i.f26256m.size();
        }

        @Override // c5.q1
        public final Object l(int i10) {
            d7.a.c(i10, h());
            return Integer.valueOf(this.f9726e + i10);
        }

        /* JADX WARN: Code duplicated, block: B:44:0x00c7  */
        @Override // c5.q1
        public final q1.c m(int i10, q1.c cVar, long j) {
            long j10;
            boolean z10;
            long j11;
            j6.c cVarH;
            d7.a.c(i10, 1);
            k6.c cVar2 = this.f9730i;
            boolean z11 = cVar2.f26248d;
            long jA = this.f9729h;
            if (z11 && cVar2.f26249e != -9223372036854775807L && cVar2.f26246b == -9223372036854775807L) {
                long j12 = 0;
                if (j > 0) {
                    jA += j;
                    if (jA > this.f9728g) {
                        jA = -9223372036854775807L;
                        j10 = -9223372036854775807L;
                    }
                    Object obj = q1.c.f5221r;
                    if (cVar2.f26248d || cVar2.f26249e == j10 || cVar2.f26246b != j10) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    cVar.b(obj, this.j, cVar2, this.f9723b, this.f9724c, this.f9725d, true, z10, this.f9731k, jA, this.f9728g, 0, h() - 1, this.f9727f);
                    return cVar;
                }
                long j13 = this.f9727f + jA;
                long jD = cVar2.d(0);
                int i11 = 0;
                while (i11 < cVar2.f26256m.size() - 1 && j13 >= jD) {
                    j13 -= jD;
                    i11++;
                    jD = cVar2.d(i11);
                }
                k6.g gVarB = cVar2.b(i11);
                List<k6.a> list = gVarB.f26277c;
                int size = list.size();
                j10 = -9223372036854775807L;
                int i12 = 0;
                while (true) {
                    if (i12 >= size) {
                        j11 = j12;
                        i12 = -1;
                        break;
                    }
                    j11 = j12;
                    if (list.get(i12).f26236b == 2) {
                        break;
                    }
                    i12++;
                    j12 = j11;
                }
                if (i12 != -1 && (cVarH = gVarB.f26277c.get(i12).f26237c.get(0).h()) != null && cVarH.k(jD) != j11) {
                    jA = (cVarH.a(cVarH.mo250b(j13, jD)) + jA) - j13;
                }
            } else {
                j10 = -9223372036854775807L;
            }
            Object obj2 = q1.c.f5221r;
            if (cVar2.f26248d) {
                z10 = false;
            } else {
                z10 = false;
            }
            cVar.b(obj2, this.j, cVar2, this.f9723b, this.f9724c, this.f9725d, true, z10, this.f9731k, jA, this.f9728g, 0, h() - 1, this.f9727f);
            return cVar;
        }

        @Override // c5.q1
        public final int o() {
            return 1;
        }
    }

    public final class c implements com.google.android.exoplayer2.source.dash.d.b {
        public c() {
        }
    }

    public static final class d implements z.a<Long> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Pattern f9733a = Pattern.compile("(.+?)(Z|((\\+|-|−)(\\d\\d)(:?(\\d\\d))?))");

        @Override // c7.z.a
        public final Object a(Uri uri, k kVar) throws IOException {
            String line = new BufferedReader(new InputStreamReader(kVar, p9.c.f30913c)).readLine();
            try {
                Matcher matcher = f9733a.matcher(line);
                if (!matcher.matches()) {
                    throw c1.b(null, "Couldn't parse timestamp: " + line);
                }
                String strGroup = matcher.group(1);
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
                simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                long time = simpleDateFormat.parse(strGroup).getTime();
                if (!"Z".equals(matcher.group(2))) {
                    long j = "+".equals(matcher.group(4)) ? 1L : -1L;
                    long j10 = Long.parseLong(matcher.group(5));
                    String strGroup2 = matcher.group(7);
                    time -= (((j10 * 60) + (TextUtils.isEmpty(strGroup2) ? 0L : Long.parseLong(strGroup2))) * 60000) * j;
                }
                return Long.valueOf(time);
            } catch (ParseException e10) {
                throw c1.b(e10, null);
            }
        }
    }

    public final class e implements x.a<z<k6.c>> {
        public e() {
        }

        @Override // c7.x.a
        public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
            z zVar = (z) dVar;
            long j11 = zVar.f5528a;
            c7.b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            g6.k kVar = new g6.k(b0Var.f5377d);
            int i11 = zVar.f5530c;
            DashMediaSource dashMediaSource = DashMediaSource.this;
            w wVar = dashMediaSource.f9700m;
            ((s) wVar).getClass();
            long jMin = ((iOException instanceof c1) || (iOException instanceof FileNotFoundException) || (iOException instanceof c7.u.a) || (iOException instanceof x.g)) ? -9223372036854775807L : Math.min((i10 - 1) * 1000, 5000);
            x.b bVar = jMin == -9223372036854775807L ? x.f5512f : new x.b(0, jMin);
            boolean zA = bVar.a();
            dashMediaSource.f9703p.j(kVar, i11, iOException, !zA);
            if (!zA) {
                wVar.getClass();
            }
            return bVar;
        }

        @Override // c7.x.a
        public final void m(x.d dVar, long j, long j10, boolean z10) {
            DashMediaSource.this.x((z) dVar);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // c7.x.a
        public final void p(x.d dVar, long j, long j10) {
            z zVar = (z) dVar;
            DashMediaSource dashMediaSource = DashMediaSource.this;
            long j11 = zVar.f5528a;
            c7.b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            g6.k kVar = new g6.k(b0Var.f5377d);
            dashMediaSource.f9700m.getClass();
            dashMediaSource.f9703p.f(kVar, zVar.f5530c);
            k6.c cVar = (k6.c) zVar.f5533f;
            k6.c cVar2 = dashMediaSource.G;
            int size = cVar2 == null ? 0 : cVar2.f26256m.size();
            long j12 = cVar.b(0).f26276b;
            int i10 = 0;
            while (i10 < size && dashMediaSource.G.b(i10).f26276b < j12) {
                i10++;
            }
            if (cVar.f26248d) {
                if (size - i10 > cVar.f26256m.size()) {
                    p.f("DashMediaSource", "Loaded out of sync manifest");
                } else {
                    long j13 = dashMediaSource.M;
                    if (j13 == -9223372036854775807L || cVar.f26252h * 1000 > j13) {
                        dashMediaSource.L = 0;
                    } else {
                        p.f("DashMediaSource", "Loaded stale dynamic manifest: " + cVar.f26252h + ", " + dashMediaSource.M);
                    }
                }
                int i11 = dashMediaSource.L;
                dashMediaSource.L = i11 + 1;
                if (i11 < ((s) dashMediaSource.f9700m).b(zVar.f5530c)) {
                    dashMediaSource.C.postDelayed(dashMediaSource.u, Math.min((dashMediaSource.L - 1) * 1000, 5000));
                    return;
                } else {
                    dashMediaSource.B = new j6.b();
                    return;
                }
            }
            dashMediaSource.G = cVar;
            dashMediaSource.H = cVar.f26248d & dashMediaSource.H;
            dashMediaSource.I = j - j10;
            dashMediaSource.J = j;
            synchronized (dashMediaSource.f9706s) {
                try {
                    if (zVar.f5529b.f5414a == dashMediaSource.E) {
                        Uri uri2 = dashMediaSource.G.f26254k;
                        if (uri2 == null) {
                            uri2 = zVar.f5531d.f5376c;
                        }
                        dashMediaSource.E = uri2;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (size != 0) {
                dashMediaSource.N += i10;
                dashMediaSource.y(true);
                return;
            }
            k6.c cVar3 = dashMediaSource.G;
            if (!cVar3.f26248d) {
                dashMediaSource.y(true);
                return;
            }
            g4.k kVar2 = cVar3.f26253i;
            if (kVar2 == null) {
                dashMediaSource.w();
                return;
            }
            String str = (String) kVar2.f23161b;
            if (j0.a(str, "urn:mpeg:dash:utc:direct:2014") || j0.a(str, "urn:mpeg:dash:utc:direct:2012")) {
                try {
                    dashMediaSource.K = j0.H((String) kVar2.f23162c) - dashMediaSource.J;
                    dashMediaSource.y(true);
                    return;
                } catch (c1 e10) {
                    p.c("DashMediaSource", "Failed to resolve time offset.", e10);
                    dashMediaSource.y(true);
                    return;
                }
            }
            if (j0.a(str, "urn:mpeg:dash:utc:http-iso:2014") || j0.a(str, "urn:mpeg:dash:utc:http-iso:2012")) {
                z zVar2 = new z(dashMediaSource.f9711y, Uri.parse((String) kVar2.f23162c), 5, new d());
                dashMediaSource.f9712z.f(zVar2, dashMediaSource.new g(), 1);
                dashMediaSource.f9703p.l(new g6.k(zVar2.f5529b), zVar2.f5530c, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
            } else if (j0.a(str, "urn:mpeg:dash:utc:http-xsdate:2014") || j0.a(str, "urn:mpeg:dash:utc:http-xsdate:2012")) {
                z zVar3 = new z(dashMediaSource.f9711y, Uri.parse((String) kVar2.f23162c), 5, new h());
                dashMediaSource.f9712z.f(zVar3, dashMediaSource.new g(), 1);
                dashMediaSource.f9703p.l(new g6.k(zVar3.f5529b), zVar3.f5530c, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
            } else if (j0.a(str, "urn:mpeg:dash:utc:ntp:2014") || j0.a(str, "urn:mpeg:dash:utc:ntp:2012")) {
                dashMediaSource.w();
            } else {
                p.c("DashMediaSource", "Failed to resolve time offset.", new IOException("Unsupported UTC timing scheme"));
                dashMediaSource.y(true);
            }
        }
    }

    public final class f implements y {
        public f() {
        }

        @Override // c7.y
        public final void a() throws IOException {
            DashMediaSource dashMediaSource = DashMediaSource.this;
            dashMediaSource.f9712z.a();
            j6.b bVar = dashMediaSource.B;
            if (bVar != null) {
                throw bVar;
            }
        }
    }

    public final class g implements x.a<z<Long>> {
        public g() {
        }

        @Override // c7.x.a
        public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
            z zVar = (z) dVar;
            DashMediaSource dashMediaSource = DashMediaSource.this;
            u.a aVar = dashMediaSource.f9703p;
            long j11 = zVar.f5528a;
            c7.b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            aVar.j(new g6.k(b0Var.f5377d), zVar.f5530c, iOException, true);
            dashMediaSource.f9700m.getClass();
            p.c("DashMediaSource", "Failed to resolve time offset.", iOException);
            dashMediaSource.y(true);
            return x.f5511e;
        }

        @Override // c7.x.a
        public final void m(x.d dVar, long j, long j10, boolean z10) {
            DashMediaSource.this.x((z) dVar);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // c7.x.a
        public final void p(x.d dVar, long j, long j10) {
            z zVar = (z) dVar;
            DashMediaSource dashMediaSource = DashMediaSource.this;
            long j11 = zVar.f5528a;
            c7.b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            g6.k kVar = new g6.k(b0Var.f5377d);
            dashMediaSource.f9700m.getClass();
            dashMediaSource.f9703p.f(kVar, zVar.f5530c);
            dashMediaSource.K = ((Long) zVar.f5533f).longValue() - j;
            dashMediaSource.y(true);
        }
    }

    public static final class h implements z.a<Long> {
        @Override // c7.z.a
        public final Object a(Uri uri, k kVar) throws IOException {
            return Long.valueOf(j0.H(new BufferedReader(new InputStreamReader(kVar)).readLine()));
        }
    }

    static {
        n0.a("goog.exo.dash");
    }

    public DashMediaSource(t0 t0Var, i.a aVar, z.a aVar2, com.google.android.exoplayer2.source.dash.c.a aVar3, a1.h hVar, com.google.android.exoplayer2.drm.e eVar, s sVar, long j) {
        this.f9695g = t0Var;
        this.D = t0Var.f5245c;
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        Uri uri = fVar.f5267a;
        this.E = uri;
        this.F = uri;
        this.G = null;
        this.f9697i = aVar;
        this.f9704q = aVar2;
        this.j = aVar3;
        this.f9699l = eVar;
        this.f9700m = sVar;
        this.f9702o = j;
        this.f9698k = hVar;
        this.f9701n = new j6.a();
        this.f9696h = false;
        this.f9703p = o(null);
        this.f9706s = new Object();
        this.f9707t = new SparseArray<>();
        this.f9709w = new c();
        this.M = -9223372036854775807L;
        this.K = -9223372036854775807L;
        this.f9705r = new e();
        this.f9710x = new f();
        this.u = new androidx.mediarouter.media.c0(this, 4);
        this.f9708v = new c2(this, 5);
    }

    public static boolean v(k6.g gVar) {
        List<k6.a> list = gVar.f26277c;
        for (int i10 = 0; i10 < list.size(); i10++) {
            int i11 = list.get(i10).f26236b;
            if (i11 == 1 || i11 == 2) {
                return true;
            }
        }
        return false;
    }

    @Override // g6.q
    public final t0 c() {
        return this.f9695g;
    }

    @Override // g6.q
    public final void k() throws IOException {
        this.f9710x.a();
    }

    @Override // g6.q
    public final void l(o oVar) {
        com.google.android.exoplayer2.source.dash.b bVar = (com.google.android.exoplayer2.source.dash.b) oVar;
        com.google.android.exoplayer2.source.dash.d dVar = bVar.f9750m;
        dVar.f9795i = true;
        dVar.f9790d.removeCallbacksAndMessages(null);
        for (i6.h<com.google.android.exoplayer2.source.dash.a> hVar : bVar.f9755r) {
            hVar.z(bVar);
        }
        bVar.f9754q = null;
        this.f9707t.remove(bVar.f9739a);
    }

    @Override // g6.q
    public final o n(q.a aVar, m mVar, long j) {
        int iIntValue = ((Integer) aVar.f23253a).intValue() - this.N;
        int size = this.G.f26256m.size();
        if (size > 0 && (iIntValue < 0 || iIntValue >= size)) {
            iIntValue = Math.min(Math.max(iIntValue, 0), size - 1);
        }
        int i10 = iIntValue;
        u.a aVar2 = new u.a(this.f23170c.f23274c, 0, aVar, this.G.b(i10).f26276b);
        com.google.android.exoplayer2.drm.d.a aVar3 = new com.google.android.exoplayer2.drm.d.a(this.f23171d.f9530c, 0, aVar);
        int i11 = this.N + i10;
        com.google.android.exoplayer2.source.dash.b bVar = new com.google.android.exoplayer2.source.dash.b(i11, this.G, this.f9701n, i10, this.j, this.A, this.f9699l, aVar3, this.f9700m, aVar2, this.K, this.f9710x, mVar, this.f9698k, this.f9709w);
        this.f9707t.put(i11, bVar);
        return bVar;
    }

    @Override // g6.a
    public final void s(c0 c0Var) {
        this.A = c0Var;
        this.f9699l.j();
        if (this.f9696h) {
            y(false);
            return;
        }
        this.f9711y = this.f9697i.a();
        this.f9712z = new x("DashMediaSource");
        this.C = j0.n(null);
        z();
    }

    @Override // g6.a
    public final void u() {
        this.H = false;
        this.f9711y = null;
        x xVar = this.f9712z;
        if (xVar != null) {
            xVar.e(null);
            this.f9712z = null;
        }
        this.I = 0L;
        this.J = 0L;
        this.G = this.f9696h ? this.G : null;
        this.E = this.F;
        this.B = null;
        Handler handler = this.C;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
            this.C = null;
        }
        this.K = -9223372036854775807L;
        this.L = 0;
        this.M = -9223372036854775807L;
        this.N = 0;
        this.f9707t.clear();
        j6.a aVar = this.f9701n;
        aVar.f25554a.clear();
        aVar.f25555b.clear();
        aVar.f25556c.clear();
        this.f9699l.release();
    }

    public final void w() {
        boolean z10;
        x xVar = this.f9712z;
        a aVar = new a();
        synchronized (b0.f21467b) {
            z10 = b0.f21468c;
        }
        if (z10) {
            aVar.a();
            return;
        }
        if (xVar == null) {
            xVar = new x("SntpClient");
        }
        xVar.f(new b0.b(), new b0.a(aVar), 1);
    }

    public final void x(z zVar) {
        long j = zVar.f5528a;
        c7.b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        this.f9700m.getClass();
        this.f9703p.d(kVar, zVar.f5530c, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:106:0x023a  */
    /* JADX WARN: Code duplicated, block: B:115:0x0254  */
    /* JADX WARN: Code duplicated, block: B:122:0x026c  */
    /* JADX WARN: Code duplicated, block: B:131:0x0288  */
    /* JADX WARN: Code duplicated, block: B:134:0x028f  */
    /* JADX WARN: Code duplicated, block: B:202:0x0423  */
    /* JADX WARN: Code duplicated, block: B:64:0x0177  */
    public final void y(boolean z10) {
        k6.g gVar;
        long j;
        boolean z11;
        long j10;
        long jC;
        long j11;
        j6.c cVarH;
        long j12;
        long j13;
        float f10;
        float f11;
        long j14;
        long j15;
        int i10 = 0;
        while (true) {
            SparseArray<com.google.android.exoplayer2.source.dash.b> sparseArray = this.f9707t;
            if (i10 >= sparseArray.size()) {
                break;
            }
            int iKeyAt = sparseArray.keyAt(i10);
            if (iKeyAt >= this.N) {
                com.google.android.exoplayer2.source.dash.b bVarValueAt = sparseArray.valueAt(i10);
                k6.c cVar = this.G;
                int i11 = iKeyAt - this.N;
                bVarValueAt.u = cVar;
                bVarValueAt.f9758v = i11;
                com.google.android.exoplayer2.source.dash.d dVar = bVarValueAt.f9750m;
                dVar.f9794h = false;
                dVar.f9792f = cVar;
                Iterator<Map.Entry<Long, Long>> it = dVar.f9791e.entrySet().iterator();
                while (it.hasNext()) {
                    if (it.next().getKey().longValue() < dVar.f9792f.f26252h) {
                        it.remove();
                    }
                }
                i6.h<com.google.android.exoplayer2.source.dash.a>[] hVarArr = bVarValueAt.f9755r;
                if (hVarArr != null) {
                    for (i6.h<com.google.android.exoplayer2.source.dash.a> hVar : hVarArr) {
                        ((com.google.android.exoplayer2.source.dash.a) hVar.f24379e).d(cVar, i11);
                    }
                    bVarValueAt.f9754q.a(bVarValueAt);
                }
                bVarValueAt.f9759w = cVar.b(i11).f26278d;
                for (j6.f fVar : bVarValueAt.f9756s) {
                    for (k6.f fVar2 : bVarValueAt.f9759w) {
                        if (fVar2.a().equals(fVar.f25564e.a())) {
                            fVar.c(fVar2, cVar.f26248d && i11 == cVar.f26256m.size() - 1);
                            break;
                        }
                    }
                }
            }
            i10++;
        }
        k6.g gVarB = this.G.b(0);
        int size = this.G.f26256m.size() - 1;
        k6.g gVarB2 = this.G.b(size);
        long jD = this.G.d(size);
        long jB = c5.f.b(j0.u(this.K));
        long jD2 = this.G.d(0);
        long j16 = gVarB.f26276b;
        List<k6.a> list = gVarB.f26277c;
        long jB2 = c5.f.b(j16);
        boolean zV = v(gVarB);
        long j17 = jD;
        long jMax = jB2;
        int i12 = 0;
        while (true) {
            gVar = gVarB;
            if (i12 >= list.size()) {
                j = 0;
                jB2 = jMax;
                break;
            }
            k6.a aVar = list.get(i12);
            j = 0;
            List<j> list2 = aVar.f26237c;
            if ((!zV || aVar.f26236b != 3) && !list2.isEmpty()) {
                j6.c cVarH2 = list2.get(0).h();
                if (cVarH2 == null || cVarH2.n(jD2, jB) == 0) {
                    break;
                } else {
                    jMax = Math.max(jMax, cVarH2.a(cVarH2.f(jD2, jB)) + jB2);
                }
            }
            i12++;
            list = list;
            gVarB = gVar;
        }
        long j18 = gVarB2.f26276b;
        List<k6.a> list3 = gVarB2.f26277c;
        long jB3 = c5.f.b(j18);
        boolean zV2 = v(gVarB2);
        long jMin = Long.MAX_VALUE;
        int i13 = 0;
        while (true) {
            if (i13 >= list3.size()) {
                jB3 = jMin;
                break;
            }
            k6.a aVar2 = list3.get(i13);
            List<j> list4 = aVar2.f26237c;
            if (zV2 && aVar2.f26236b == 3) {
                j15 = jB3;
                j14 = j17;
            } else if (list4.isEmpty()) {
                j15 = jB3;
                j14 = j17;
            } else {
                j6.c cVarH3 = list4.get(0).h();
                if (cVarH3 == null) {
                    jB3 += j17;
                    break;
                }
                j14 = j17;
                long jN = cVarH3.n(j14, jB);
                if (jN == j) {
                    break;
                }
                j15 = jB3;
                long jF = (cVarH3.f(j14, jB) + jN) - 1;
                jMin = Math.min(jMin, cVarH3.e(jF, j14) + cVarH3.a(jF) + j15);
            }
            i13++;
            j17 = j14;
            jB3 = j15;
        }
        if (!this.G.f26248d) {
            z11 = false;
            break;
        }
        int i14 = 0;
        while (true) {
            if (i14 >= list3.size()) {
                z11 = true;
                break;
            }
            j6.c cVarH4 = list3.get(i14).f26237c.get(0).h();
            if (cVarH4 == null || cVarH4.c()) {
                z11 = false;
                break;
            }
            i14++;
        }
        if (z11) {
            long j19 = this.G.f26250f;
            if (j19 != -9223372036854775807L) {
                jB2 = Math.max(jB2, jB3 - c5.f.b(j19));
            }
        }
        long j20 = jB3 - jB2;
        k6.c cVar2 = this.G;
        if (cVar2.f26248d) {
            d7.a.d(cVar2.f26245a != -9223372036854775807L);
            long jB4 = (jB - c5.f.b(this.G.f26245a)) - jB2;
            t0.e eVar = this.f9695g.f5245c;
            long jC2 = eVar.f5264c;
            if (jC2 == -9223372036854775807L) {
                l lVar = this.G.j;
                if (lVar != null) {
                    jC2 = lVar.f26313c;
                    if (jC2 == -9223372036854775807L) {
                        jC2 = c5.f.c(jB4);
                    }
                } else {
                    jC2 = c5.f.c(jB4);
                }
            }
            long jC3 = eVar.f5263b;
            if (jC3 == -9223372036854775807L) {
                l lVar2 = this.G.j;
                if (lVar2 != null) {
                    jC3 = lVar2.f26312b;
                    if (jC3 == -9223372036854775807L) {
                        jC3 = c5.f.c(jB4 - j20);
                        if (jC3 < j && jC2 > j) {
                            jC3 = j;
                        }
                        j12 = this.G.f26247c;
                        if (j12 != -9223372036854775807L) {
                            jC3 = Math.min(jC3 + j12, jC2);
                        }
                    }
                } else {
                    jC3 = c5.f.c(jB4 - j20);
                    if (jC3 < j) {
                        jC3 = j;
                    }
                    j12 = this.G.f26247c;
                    if (j12 != -9223372036854775807L) {
                        jC3 = Math.min(jC3 + j12, jC2);
                    }
                }
            }
            long j21 = jC3;
            long jL = this.D.f5262a;
            if (jL == -9223372036854775807L) {
                k6.c cVar3 = this.G;
                l lVar3 = cVar3.j;
                if (lVar3 != null) {
                    jL = lVar3.f26311a;
                    if (jL == -9223372036854775807L) {
                        jL = cVar3.f26251g;
                        if (jL == -9223372036854775807L) {
                            jL = this.f9702o;
                        }
                    }
                } else {
                    jL = cVar3.f26251g;
                    if (jL == -9223372036854775807L) {
                        jL = this.f9702o;
                    }
                }
            }
            if (jL < j21) {
                jL = j21;
            }
            j10 = -9223372036854775807L;
            if (jL > jC2) {
                j13 = jC2;
                jL = j0.l(c5.f.c(jB4 - Math.min(5000000L, j20 / 2)), j21, j13);
            } else {
                j13 = jC2;
            }
            float f12 = eVar.f5265d;
            if (f12 == -3.4028235E38f) {
                l lVar4 = this.G.j;
                if (lVar4 != null) {
                    f12 = lVar4.f26314d;
                    f10 = f12;
                } else {
                    f10 = -3.4028235E38f;
                }
            } else {
                f10 = f12;
            }
            float f13 = eVar.f5266e;
            if (f13 != -3.4028235E38f) {
                f11 = f13;
            } else {
                l lVar5 = this.G.j;
                f11 = lVar5 != null ? lVar5.f26315e : -3.4028235E38f;
            }
            this.D = new t0.e(jL, j21, j13, f10, f11);
            jC = c5.f.c(jB2) + this.G.f26245a;
            long jB5 = jB4 - c5.f.b(this.D.f5262a);
            long jMin2 = Math.min(5000000L, j20 / 2);
            j11 = jB5 < jMin2 ? jMin2 : jB5;
        } else {
            j10 = -9223372036854775807L;
            jC = -9223372036854775807L;
            j11 = j;
        }
        long jB6 = jB2 - c5.f.b(gVar.f26276b);
        k6.c cVar4 = this.G;
        t(new b(cVar4.f26245a, jC, this.K, this.N, jB6, j20, j11, cVar4, this.f9695g, cVar4.f26248d ? this.D : null));
        if (this.f9696h) {
            return;
        }
        Handler handler = this.C;
        c2 c2Var = this.f9708v;
        handler.removeCallbacks(c2Var);
        if (z11) {
            Handler handler2 = this.C;
            k6.c cVar5 = this.G;
            long jU = j0.u(this.K);
            int size2 = cVar5.f26256m.size() - 1;
            k6.g gVarB3 = cVar5.b(size2);
            long j22 = gVarB3.f26276b;
            List<k6.a> list5 = gVarB3.f26277c;
            long jB7 = c5.f.b(j22);
            long jD3 = cVar5.d(size2);
            long jB8 = c5.f.b(jU);
            long jB9 = c5.f.b(cVar5.f26245a);
            long jB10 = c5.f.b(ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
            for (int i15 = 0; i15 < list5.size(); i15++) {
                List<j> list6 = list5.get(i15).f26237c;
                if (!list6.isEmpty() && (cVarH = list6.get(0).h()) != null) {
                    long jI = (cVarH.i(jD3, jB8) + (jB9 + jB7)) - jB8;
                    if (jI < jB10 - 100000 || (jI > jB10 && jI < jB10 + 100000)) {
                        jB10 = jI;
                    }
                }
            }
            RoundingMode roundingMode = RoundingMode.CEILING;
            roundingMode.getClass();
            long j23 = jB10 / 1000;
            long j24 = jB10 - (1000 * j23);
            if (j24 != j) {
                int i16 = ((int) ((jB10 ^ 1000) >> 63)) | 1;
                switch (r9.c.f32130a[roundingMode.ordinal()]) {
                    case 1:
                        if (j24 != j) {
                            throw new ArithmeticException("mode was UNNECESSARY, but rounding was necessary");
                        }
                        break;
                    case 2:
                        break;
                    case 3:
                        if (i16 < 0) {
                            j23 += (long) i16;
                        }
                        break;
                    case 4:
                        j23 += (long) i16;
                        break;
                    case 5:
                        if (i16 > 0) {
                            j23 += (long) i16;
                        }
                        break;
                    case 6:
                    case 7:
                    case 8:
                        long jAbs = Math.abs(j24);
                        long jAbs2 = jAbs - (Math.abs(1000L) - jAbs);
                        if (jAbs2 == j) {
                            RoundingMode roundingMode2 = RoundingMode.HALF_UP;
                            RoundingMode roundingMode3 = RoundingMode.HALF_EVEN;
                        } else if (jAbs2 > j) {
                            j23 += (long) i16;
                        }
                        break;
                    default:
                        throw new AssertionError();
                }
            }
            handler2.postDelayed(c2Var, j23);
        }
        if (this.H) {
            z();
            return;
        }
        if (z10) {
            k6.c cVar6 = this.G;
            if (cVar6.f26248d) {
                long j25 = cVar6.f26249e;
                if (j25 != j10) {
                    this.C.postDelayed(this.u, Math.max(j, (this.I + (j25 == j ? ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT : j25)) - SystemClock.elapsedRealtime()));
                }
            }
        }
    }

    public final void z() {
        Uri uri;
        this.C.removeCallbacks(this.u);
        if (this.f9712z.c()) {
            return;
        }
        if (this.f9712z.d()) {
            this.H = true;
            return;
        }
        synchronized (this.f9706s) {
            uri = this.E;
        }
        this.H = false;
        z zVar = new z(this.f9711y, uri, 4, this.f9704q);
        e eVar = this.f9705r;
        ((s) this.f9700m).getClass();
        this.f9712z.f(zVar, eVar, 3);
        this.f9703p.l(new g6.k(zVar.f5529b), zVar.f5530c, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }
}
