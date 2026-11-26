package c5;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.SurfaceTexture;
import android.media.AudioManager;
import android.media.AudioTrack;
import android.media.MediaFormat;
import android.os.Handler;
import android.os.Looper;
import android.util.SparseBooleanArray;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.TextureView;
import com.applovin.impl.v8;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import com.google.android.exoplayer2.video.spherical.SphericalGLSurfaceView;
import com.unity3d.services.UnityAdsConstants;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final class n1 extends e implements n {
    public int A;
    public int B;
    public final int C;
    public float D;
    public boolean E;
    public List<r6.a> F;
    public final boolean G;
    public boolean H;
    public g5.a I;
    public e7.q J;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j1[] f5148b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.e f5149c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i0 f5150d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f5151e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f5152f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CopyOnWriteArraySet<e7.j> f5153g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CopyOnWriteArraySet<e5.f> f5154h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CopyOnWriteArraySet<r6.j> f5155i;
    public final CopyOnWriteArraySet<y5.c> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CopyOnWriteArraySet<g5.b> f5156k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d5.a f5157l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final c5.b f5158m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final d f5159n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final p1 f5160o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final r1 f5161p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final s1 f5162q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final long f5163r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Format f5164s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Format f5165t;
    public AudioTrack u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Object f5166v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public Surface f5167w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public SurfaceHolder f5168x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public SphericalGLSurfaceView f5169y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f5170z;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f5171a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pg.h f5172b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final d7.d0 f5173c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public DefaultTrackSelector f5174d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final g6.g f5175e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public j f5176f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public c7.o f5177g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final d5.a f5178h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final Looper f5179i;
        public final e5.d j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f5180k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final boolean f5181l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final m1 f5182m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final long f5183n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final long f5184o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final i f5185p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public final long f5186q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public final long f5187r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public boolean f5188s;

        public a(Context context, pg.h hVar) {
            c7.o oVar;
            l5.f fVar = new l5.f();
            DefaultTrackSelector defaultTrackSelector = new DefaultTrackSelector(context, new com.google.android.exoplayer2.trackselection.a.b());
            g6.g gVar = new g6.g(context, fVar);
            j jVar = new j(new c7.m(), 50000, 50000, UnityAdsConstants.RequestPolicy.RETRY_MAX_INTERVAL, 5000);
            q9.s<String, Integer> sVar = c7.o.f5439n;
            synchronized (c7.o.class) {
                try {
                    if (c7.o.u == null) {
                        c7.o.a aVar = new c7.o.a(context);
                        c7.o.u = new c7.o(aVar.f5458a, aVar.f5459b, aVar.f5460c, aVar.f5461d, aVar.f5462e);
                    }
                    oVar = c7.o.u;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            d7.d0 d0Var = d7.b.f21465a;
            d5.a aVar2 = new d5.a();
            this.f5171a = context;
            this.f5172b = hVar;
            this.f5174d = defaultTrackSelector;
            this.f5175e = gVar;
            this.f5176f = jVar;
            this.f5177g = oVar;
            this.f5178h = aVar2;
            Looper looperMyLooper = Looper.myLooper();
            this.f5179i = looperMyLooper == null ? Looper.getMainLooper() : looperMyLooper;
            this.j = e5.d.f22189b;
            this.f5180k = 1;
            this.f5181l = true;
            this.f5182m = m1.f5143c;
            this.f5183n = ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT;
            this.f5184o = 15000L;
            this.f5185p = new i(f.b(20L), f.b(500L));
            this.f5173c = d0Var;
            this.f5186q = 500L;
            this.f5187r = 2000L;
        }
    }

    public final class b implements e5.l, r6.j, y5.c, SurfaceHolder.Callback, TextureView.SurfaceTextureListener, SphericalGLSurfaceView.b, g1.b, n.a {
        public b() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        }

        @Override // e5.l
        public final void D(long j, long j10, String str) {
            n1.this.f5157l.D(j, j10, str);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void H(d1 d1Var) {
        }

        @Override // c5.g1.b
        public final void J(boolean z10) {
            n1.this.getClass();
        }

        @Override // c5.g1.b
        public final void L(int i10, boolean z10) {
            n1.T(n1.this);
        }

        @Override // e5.l
        public final void N(Format format, f5.h hVar) {
            n1 n1Var = n1.this;
            n1Var.f5165t = format;
            n1Var.f5157l.N(format, hVar);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // e5.l
        public final void T(f5.e eVar) {
            n1 n1Var = n1.this;
            n1Var.f5157l.T(eVar);
            n1Var.f5165t = null;
            n1Var.getClass();
        }

        @Override // e5.l
        public final void U(Exception exc) {
            n1.this.f5157l.U(exc);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // e5.l
        public final void W(int i10, long j, long j10) {
            n1.this.f5157l.W(i10, j, j10);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        @Override // e5.l
        public final void a(boolean z10) {
            n1 n1Var = n1.this;
            if (n1Var.E == z10) {
                return;
            }
            n1Var.E = z10;
            n1Var.f5157l.a(z10);
            Iterator<e5.f> it = n1Var.f5154h.iterator();
            while (it.hasNext()) {
                it.next().a(n1Var.E);
            }
        }

        @Override // com.google.android.exoplayer2.video.spherical.SphericalGLSurfaceView.b
        public final void b(Surface surface) {
            n1.this.d0(surface);
        }

        @Override // com.google.android.exoplayer2.video.spherical.SphericalGLSurfaceView.b
        public final void c() {
            n1.this.d0(null);
        }

        @Override // e5.l
        public final void d(Exception exc) {
            n1.this.f5157l.d(exc);
        }

        @Override // r6.j
        public final void e(List<r6.a> list) {
            n1 n1Var = n1.this;
            n1Var.F = list;
            Iterator<r6.j> it = n1Var.f5155i.iterator();
            while (it.hasNext()) {
                it.next().e(list);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // c5.n.a
        public final void l() {
            n1.T(n1.this);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final void n(int i10) {
            n1.T(n1.this);
        }

        @Override // e5.l
        public final void o(String str) {
            n1.this.f5157l.o(str);
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public final void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i10, int i11) {
            Surface surface = new Surface(surfaceTexture);
            n1 n1Var = n1.this;
            n1Var.d0(surface);
            n1Var.f5167w = surface;
            n1Var.W(i10, i11);
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public final boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
            n1 n1Var = n1.this;
            n1Var.d0(null);
            n1Var.W(0, 0);
            return true;
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public final void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i10, int i11) {
            n1.this.W(i10, i11);
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public final void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // y5.c
        public final void r(Metadata metadata) {
            n1 n1Var = n1.this;
            n1Var.f5157l.r(metadata);
            i0 i0Var = n1Var.f5150d;
            u0.a aVarA = i0Var.D.a();
            int i10 = 0;
            while (true) {
                Metadata.Entry[] entryArr = metadata.f9548a;
                if (i10 >= entryArr.length) {
                    break;
                }
                entryArr[i10].b(aVarA);
                i10++;
            }
            u0 u0Var = new u0(aVarA);
            if (!u0Var.equals(i0Var.D)) {
                i0Var.D = u0Var;
                d7.o<g1.b> oVar = i0Var.f5044i;
                oVar.b(15, new y(i0Var, 0));
                oVar.a();
            }
            Iterator<y5.c> it = n1Var.j.iterator();
            while (it.hasNext()) {
                it.next().r(metadata);
            }
        }

        @Override // android.view.SurfaceHolder.Callback
        public final void surfaceChanged(SurfaceHolder surfaceHolder, int i10, int i11, int i12) {
            n1.this.W(i11, i12);
        }

        @Override // android.view.SurfaceHolder.Callback
        public final void surfaceCreated(SurfaceHolder surfaceHolder) {
            n1 n1Var = n1.this;
            if (n1Var.f5170z) {
                n1Var.d0(surfaceHolder.getSurface());
            }
        }

        @Override // android.view.SurfaceHolder.Callback
        public final void surfaceDestroyed(SurfaceHolder surfaceHolder) {
            n1 n1Var = n1.this;
            if (n1Var.f5170z) {
                n1Var.d0(null);
            }
            n1Var.W(0, 0);
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }

        @Override // e5.l
        public final void y(long j) {
            n1.this.f5157l.y(j);
        }

        @Override // e5.l
        public final void z(f5.e eVar) {
            n1 n1Var = n1.this;
            n1Var.getClass();
            n1Var.f5157l.z(eVar);
        }
    }

    public static final class c implements e7.h, f7.a, h1.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public e7.h f5190a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public f7.a f5191b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public e7.h f5192c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public f7.a f5193d;

        @Override // e7.h
        public final void a(long j, long j10, Format format, MediaFormat mediaFormat) {
            long j11;
            long j12;
            Format format2;
            MediaFormat mediaFormat2;
            e7.h hVar = this.f5192c;
            if (hVar != null) {
                hVar.a(j, j10, format, mediaFormat);
                mediaFormat2 = mediaFormat;
                format2 = format;
                j12 = j10;
                j11 = j;
            } else {
                j11 = j;
                j12 = j10;
                format2 = format;
                mediaFormat2 = mediaFormat;
            }
            e7.h hVar2 = this.f5190a;
            if (hVar2 != null) {
                hVar2.a(j11, j12, format2, mediaFormat2);
            }
        }

        @Override // f7.a
        public final void b(long j, float[] fArr) {
            f7.a aVar = this.f5193d;
            if (aVar != null) {
                aVar.b(j, fArr);
            }
            f7.a aVar2 = this.f5191b;
            if (aVar2 != null) {
                aVar2.b(j, fArr);
            }
        }

        @Override // f7.a
        public final void c() {
            f7.a aVar = this.f5193d;
            if (aVar != null) {
                aVar.c();
            }
            f7.a aVar2 = this.f5191b;
            if (aVar2 != null) {
                aVar2.c();
            }
        }

        @Override // c5.h1.b
        public final void handleMessage(int i10, Object obj) {
            if (i10 == 6) {
                this.f5190a = (e7.h) obj;
                return;
            }
            if (i10 == 7) {
                this.f5191b = (f7.a) obj;
                return;
            }
            if (i10 != 10000) {
                return;
            }
            SphericalGLSurfaceView sphericalGLSurfaceView = (SphericalGLSurfaceView) obj;
            if (sphericalGLSurfaceView == null) {
                this.f5192c = null;
                this.f5193d = null;
            } else {
                this.f5192c = sphericalGLSurfaceView.getVideoFrameMetadataListener();
                this.f5193d = sphericalGLSurfaceView.getCameraMotionListener();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [c5.e, c5.n1] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v8, types: [c5.n1] */
    public n1(a aVar) throws Throwable {
        n1 n1Var;
        ?? eVar = new e();
        d7.e eVar2 = new d7.e();
        eVar.f5149c = eVar2;
        try {
            Context context = aVar.f5171a;
            Context applicationContext = context.getApplicationContext();
            d5.a aVar2 = aVar.f5178h;
            eVar.f5157l = aVar2;
            e5.d dVar = aVar.j;
            int i10 = aVar.f5180k;
            int i11 = 0;
            eVar.E = false;
            eVar.f5163r = aVar.f5187r;
            b bVar = new b();
            eVar.f5151e = bVar;
            c cVar = new c();
            eVar.f5152f = cVar;
            eVar.f5153g = new CopyOnWriteArraySet<>();
            eVar.f5154h = new CopyOnWriteArraySet<>();
            eVar.f5155i = new CopyOnWriteArraySet<>();
            eVar.j = new CopyOnWriteArraySet<>();
            eVar.f5156k = new CopyOnWriteArraySet<>();
            Handler handler = new Handler(aVar.f5179i);
            j1[] j1VarArrA = aVar.f5172b.a(handler, bVar, bVar, bVar, bVar);
            eVar.f5148b = j1VarArrA;
            eVar.D = 1.0f;
            if (d7.j0.f21513a < 21) {
                AudioTrack audioTrack = eVar.u;
                if (audioTrack != null && audioTrack.getAudioSessionId() != 0) {
                    eVar.u.release();
                    eVar.u = null;
                }
                if (eVar.u == null) {
                    eVar.u = new AudioTrack(3, 4000, 4, 2, 2, 0, 0);
                }
                eVar.C = eVar.u.getAudioSessionId();
            } else {
                UUID uuid = f.f4985a;
                AudioManager audioManager = (AudioManager) applicationContext.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                eVar.C = audioManager == null ? -1 : audioManager.generateAudioSessionId();
            }
            eVar.F = Collections.EMPTY_LIST;
            eVar.G = true;
            SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
            int[] iArr = {20, 21, 22, 23, 24, 25, 26, 27};
            for (int i12 = 8; i11 < i12; i12 = 8) {
                int i13 = iArr[i11];
                d7.a.d(!false);
                sparseBooleanArray.append(i13, true);
                i11++;
            }
            d7.a.d(!false);
            try {
                try {
                    i0 i0Var = new i0(j1VarArrA, aVar.f5174d, aVar.f5175e, aVar.f5176f, aVar.f5177g, aVar2, aVar.f5181l, aVar.f5182m, aVar.f5183n, aVar.f5184o, aVar.f5185p, aVar.f5186q, aVar.f5173c, aVar.f5179i, this, new g1.a(new d7.i(sparseBooleanArray)));
                    eVar = this;
                    eVar.f5150d = i0Var;
                    i0Var.T(bVar);
                    i0Var.j.add(bVar);
                    c5.b bVar2 = new c5.b(context, handler, bVar);
                    eVar.f5158m = bVar2;
                    bVar2.a();
                    eVar.f5159n = new d(context, handler, bVar);
                    int i14 = d7.j0.f21513a;
                    p1 p1Var = new p1(context, handler, bVar);
                    eVar.f5160o = p1Var;
                    dVar.getClass();
                    p1Var.c(3);
                    r1 r1Var = new r1();
                    eVar.f5161p = r1Var;
                    s1 s1Var = new s1();
                    eVar.f5162q = s1Var;
                    eVar.I = new g5.a(p1Var.a(), p1Var.f5205d.getStreamMaxVolume(p1Var.f5207f));
                    eVar.J = e7.q.f22432e;
                    eVar.Z(1, 102, Integer.valueOf(eVar.C));
                    eVar.Z(2, 102, Integer.valueOf(eVar.C));
                    eVar.Z(1, 3, dVar);
                    eVar.Z(2, 4, Integer.valueOf(i10));
                    eVar.Z(1, 101, Boolean.valueOf(eVar.E));
                    eVar.Z(2, 6, cVar);
                    eVar.Z(6, 7, cVar);
                    eVar2.b();
                } catch (Throwable th2) {
                    th = th2;
                    n1Var = this;
                    n1Var.f5149c.b();
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                n1Var = this;
            }
        } catch (Throwable th4) {
            th = th4;
            n1Var = eVar;
        }
    }

    public static void T(n1 n1Var) {
        s1 s1Var = n1Var.f5162q;
        r1 r1Var = n1Var.f5161p;
        int iK = n1Var.k();
        if (iK != 1) {
            if (iK == 2 || iK == 3) {
                n1Var.i0();
                boolean z10 = n1Var.f5150d.E.f4981p;
                n1Var.B();
                r1Var.getClass();
                n1Var.B();
                s1Var.getClass();
                return;
            }
            if (iK != 4) {
                throw new IllegalStateException();
            }
        }
        r1Var.getClass();
        s1Var.getClass();
    }

    @Override // c5.g1
    public final g1.a A() {
        i0();
        return this.f5150d.C;
    }

    @Override // c5.g1
    public final boolean B() {
        i0();
        return this.f5150d.E.f4977l;
    }

    @Override // c5.g1
    public final void C(boolean z10) {
        i0();
        this.f5150d.C(z10);
    }

    @Override // c5.g1
    @Deprecated
    public final void D(boolean z10) {
        i0();
        this.f5159n.d(1, B());
        this.f5150d.d0(z10, null);
        this.F = Collections.EMPTY_LIST;
    }

    @Override // c5.g1
    public final void E() {
        i0();
        this.f5150d.getClass();
    }

    @Override // c5.e, c5.g1
    public final int F() {
        i0();
        return this.f5150d.F();
    }

    @Override // c5.g1
    public final e7.q G() {
        return this.J;
    }

    @Override // c5.g1
    public final int H() {
        i0();
        return this.f5150d.H();
    }

    @Override // c5.g1
    public final long I() {
        i0();
        return this.f5150d.f5053s;
    }

    @Override // c5.e, c5.g1
    public final long J() {
        i0();
        return this.f5150d.J();
    }

    @Override // c5.e, c5.g1
    public final long K() {
        i0();
        return this.f5150d.K();
    }

    @Override // c5.g1
    public final boolean L() {
        i0();
        return this.f5150d.f5055v;
    }

    @Override // c5.e, c5.g1
    public final long M() {
        i0();
        return this.f5150d.M();
    }

    @Override // c5.g1
    public final u0 P() {
        return this.f5150d.D;
    }

    @Override // c5.g1
    public final long Q() {
        i0();
        return this.f5150d.f5052r;
    }

    public final void U() {
        i0();
        Y();
        d0(null);
        W(0, 0);
    }

    public final int V(int i10) {
        i0();
        return this.f5150d.f5039d[i10].getTrackType();
    }

    public final void W(int i10, int i11) {
        if (i10 == this.A && i11 == this.B) {
            return;
        }
        this.A = i10;
        this.B = i11;
        this.f5157l.A(i10, i11);
        Iterator<e7.j> it = this.f5153g.iterator();
        while (it.hasNext()) {
            it.next().A(i10, i11);
        }
    }

    public final void X() {
        String str;
        AudioTrack audioTrack;
        i0();
        if (d7.j0.f21513a < 21 && (audioTrack = this.u) != null) {
            audioTrack.release();
            this.u = null;
        }
        this.f5158m.a();
        p1 p1Var = this.f5160o;
        p1.a aVar = p1Var.f5206e;
        if (aVar != null) {
            try {
                p1Var.f5202a.unregisterReceiver(aVar);
            } catch (RuntimeException e10) {
                d7.p.e(e10, "StreamVolumeManager", "Error unregistering stream volume receiver");
            }
            p1Var.f5206e = null;
        }
        this.f5161p.getClass();
        this.f5162q.getClass();
        d dVar = this.f5159n;
        dVar.f4954c = null;
        dVar.a();
        i0 i0Var = this.f5150d;
        i0Var.getClass();
        StringBuilder sb2 = new StringBuilder("Release ");
        sb2.append(Integer.toHexString(System.identityHashCode(i0Var)));
        sb2.append(" [ExoPlayerLib/2.15.1] [");
        sb2.append(d7.j0.f21517e);
        sb2.append("] [");
        HashSet<String> hashSet = n0.f5146a;
        synchronized (n0.class) {
            str = n0.f5147b;
        }
        sb2.append(str);
        sb2.append("]");
        d7.p.d("ExoPlayerImpl", sb2.toString());
        if (!i0Var.f5043h.y()) {
            d7.o<g1.b> oVar = i0Var.f5044i;
            oVar.b(11, new androidx.mediarouter.media.x(1));
            oVar.a();
        }
        d7.o<g1.b> oVar2 = i0Var.f5044i;
        CopyOnWriteArraySet<d7.o.c<g1.b>> copyOnWriteArraySet = oVar2.f21536d;
        for (d7.o.c<g1.b> cVar : copyOnWriteArraySet) {
            d7.o.b<g1.b> bVar = oVar2.f21535c;
            cVar.f21543d = true;
            if (cVar.f21542c) {
                bVar.a(cVar.f21540a, cVar.f21541b.b());
            }
        }
        copyOnWriteArraySet.clear();
        oVar2.f21539g = true;
        i0Var.f5041f.c();
        d5.a aVar2 = i0Var.f5049o;
        if (aVar2 != null) {
            i0Var.f5051q.f(aVar2);
        }
        e1 e1VarG = i0Var.E.g(1);
        i0Var.E = e1VarG;
        e1 e1VarA = e1VarG.a(e1VarG.f4968b);
        i0Var.E = e1VarA;
        e1VarA.f4982q = e1VarA.f4984s;
        i0Var.E.f4983r = 0L;
        d5.a aVar3 = this.f5157l;
        d5.b.a aVarA0 = aVar3.a0();
        aVar3.f21430d.put(1036, aVarA0);
        aVar3.f0(aVarA0, 1036, new androidx.appcompat.widget.q(aVarA0));
        d7.k kVar = aVar3.f21433g;
        d7.a.e(kVar);
        kVar.i(new androidx.appcompat.widget.y0(aVar3, 7));
        Y();
        Surface surface = this.f5167w;
        if (surface != null) {
            surface.release();
            this.f5167w = null;
        }
        this.F = Collections.EMPTY_LIST;
    }

    public final void Y() {
        SphericalGLSurfaceView sphericalGLSurfaceView = this.f5169y;
        b bVar = this.f5151e;
        if (sphericalGLSurfaceView != null) {
            h1 h1VarU = this.f5150d.U(this.f5152f);
            d7.a.d(!h1VarU.f5021g);
            h1VarU.f5018d = 10000;
            d7.a.d(!h1VarU.f5021g);
            h1VarU.f5019e = null;
            h1VarU.c();
            this.f5169y.f10286a.remove(bVar);
            this.f5169y = null;
        }
        SurfaceHolder surfaceHolder = this.f5168x;
        if (surfaceHolder != null) {
            surfaceHolder.removeCallback(bVar);
            this.f5168x = null;
        }
    }

    public final void Z(int i10, int i11, Object obj) {
        for (j1 j1Var : this.f5148b) {
            if (j1Var.getTrackType() == i10) {
                h1 h1VarU = this.f5150d.U(j1Var);
                d7.a.d(!h1VarU.f5021g);
                h1VarU.f5018d = i11;
                d7.a.d(!h1VarU.f5021g);
                h1VarU.f5019e = obj;
                h1VarU.c();
            }
        }
    }

    @Override // c5.g1
    public final boolean a() {
        i0();
        return this.f5150d.a();
    }

    public final void a0(g6.q qVar) {
        i0();
        i0 i0Var = this.f5150d;
        i0Var.getClass();
        i0Var.b0(Collections.singletonList(qVar), -1, -9223372036854775807L, true);
    }

    @Override // c5.g1
    public final long b() {
        i0();
        return this.f5150d.b();
    }

    public final void b0(g6.q qVar) {
        i0();
        i0 i0Var = this.f5150d;
        i0Var.getClass();
        i0Var.b0(Collections.singletonList(qVar), 0, 0L, false);
    }

    public final void c0(SurfaceHolder surfaceHolder) {
        this.f5170z = false;
        this.f5168x = surfaceHolder;
        surfaceHolder.addCallback(this.f5151e);
        Surface surface = this.f5168x.getSurface();
        if (surface == null || !surface.isValid()) {
            W(0, 0);
        } else {
            Rect surfaceFrame = this.f5168x.getSurfaceFrame();
            W(surfaceFrame.width(), surfaceFrame.height());
        }
    }

    @Override // c5.g1
    public final void d(g1.d dVar) {
        dVar.getClass();
        this.f5154h.add(dVar);
        this.f5153g.add(dVar);
        this.f5155i.add(dVar);
        this.j.add(dVar);
        this.f5156k.add(dVar);
        this.f5150d.T(dVar);
    }

    public final void d0(Object obj) {
        i0 i0Var;
        boolean z10;
        ArrayList arrayList = new ArrayList();
        j1[] j1VarArr = this.f5148b;
        int length = j1VarArr.length;
        int i10 = 0;
        while (true) {
            i0Var = this.f5150d;
            z10 = true;
            if (i10 >= length) {
                break;
            }
            j1 j1Var = j1VarArr[i10];
            if (j1Var.getTrackType() == 2) {
                h1 h1VarU = i0Var.U(j1Var);
                d7.a.d(!h1VarU.f5021g);
                h1VarU.f5018d = 1;
                d7.a.d(!h1VarU.f5021g);
                h1VarU.f5019e = obj;
                h1VarU.c();
                arrayList.add(h1VarU);
            }
            i10++;
        }
        Object obj2 = this.f5166v;
        if (obj2 == null || obj2 == obj) {
            z10 = false;
        } else {
            try {
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj3 = arrayList.get(i11);
                    i11++;
                    ((h1) obj3).a(this.f5163r);
                }
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
            } catch (TimeoutException unused2) {
            }
            z10 = false;
            Object obj4 = this.f5166v;
            Surface surface = this.f5167w;
            if (obj4 == surface) {
                surface.release();
                this.f5167w = null;
            }
        }
        this.f5166v = obj;
        if (z10) {
            i0Var.d0(false, new m(2, new o0(3), 1003));
        }
    }

    @Override // c5.n
    public final b7.h e() {
        i0();
        return this.f5150d.f5040e;
    }

    public final void e0(SurfaceHolder surfaceHolder) {
        i0();
        if (surfaceHolder == null) {
            U();
            return;
        }
        Y();
        this.f5170z = true;
        this.f5168x = surfaceHolder;
        surfaceHolder.addCallback(this.f5151e);
        Surface surface = surfaceHolder.getSurface();
        if (surface == null || !surface.isValid()) {
            d0(null);
            W(0, 0);
        } else {
            d0(surface);
            Rect surfaceFrame = surfaceHolder.getSurfaceFrame();
            W(surfaceFrame.width(), surfaceFrame.height());
        }
    }

    public final void f0(SurfaceView surfaceView) {
        i0();
        if (surfaceView instanceof e7.g) {
            Y();
            d0(surfaceView);
            c0(surfaceView.getHolder());
            return;
        }
        if (!(surfaceView instanceof SphericalGLSurfaceView)) {
            e0(surfaceView == null ? null : surfaceView.getHolder());
            return;
        }
        Y();
        this.f5169y = (SphericalGLSurfaceView) surfaceView;
        h1 h1VarU = this.f5150d.U(this.f5152f);
        d7.a.d(!h1VarU.f5021g);
        h1VarU.f5018d = 10000;
        SphericalGLSurfaceView sphericalGLSurfaceView = this.f5169y;
        d7.a.d(!h1VarU.f5021g);
        h1VarU.f5019e = sphericalGLSurfaceView;
        h1VarU.c();
        this.f5169y.f10286a.add(this.f5151e);
        d0(this.f5169y.getVideoSurface());
        c0(surfaceView.getHolder());
    }

    public final void g0(float f10) {
        i0();
        float fJ = d7.j0.j(f10, 0.0f, 1.0f);
        if (this.D == fJ) {
            return;
        }
        this.D = fJ;
        Z(1, 2, Float.valueOf(this.f5159n.f4956e * fJ));
        this.f5157l.M(fJ);
        Iterator<e5.f> it = this.f5154h.iterator();
        while (it.hasNext()) {
            it.next().M(fJ);
        }
    }

    @Override // c5.g1
    public final long getCurrentPosition() {
        i0();
        return this.f5150d.getCurrentPosition();
    }

    @Override // c5.g1
    public final long getDuration() {
        i0();
        return this.f5150d.getDuration();
    }

    @Override // c5.g1
    public final f1 getPlaybackParameters() {
        i0();
        return this.f5150d.E.f4979n;
    }

    @Override // c5.g1
    public final int h() {
        i0();
        return this.f5150d.h();
    }

    public final void h0(int i10, int i11, boolean z10) {
        int i12 = 0;
        boolean z11 = z10 && i10 != -1;
        if (z11 && i10 != 1) {
            i12 = 1;
        }
        this.f5150d.c0(i12, i11, z11);
    }

    public final void i0() {
        d7.e eVar = this.f5149c;
        synchronized (eVar) {
            boolean z10 = false;
            while (!eVar.f21482a) {
                try {
                    eVar.wait();
                } catch (InterruptedException unused) {
                    z10 = true;
                }
            }
            if (z10) {
                Thread.currentThread().interrupt();
            }
        }
        if (Thread.currentThread() != this.f5150d.f5050p.getThread()) {
            String name = Thread.currentThread().getName();
            String name2 = this.f5150d.f5050p.getThread().getName();
            int i10 = d7.j0.f21513a;
            Locale locale = Locale.US;
            String strD = androidx.mediarouter.media.x.d("Player is accessed on the wrong thread.\nCurrent thread: '", name, "'\nExpected thread: '", name2, "'\nSee https://exoplayer.dev/issues/player-accessed-on-wrong-thread");
            if (this.G) {
                throw new IllegalStateException(strD);
            }
            d7.p.e(this.H ? null : new IllegalStateException(), "SimpleExoPlayer", strD);
            this.H = true;
        }
    }

    @Override // c5.g1
    public final void j() {
        i0();
        boolean zB = B();
        int iD = this.f5159n.d(2, zB);
        h0(iD, (!zB || iD == 1) ? 1 : 2, zB);
        this.f5150d.j();
    }

    @Override // c5.g1
    public final int k() {
        i0();
        return this.f5150d.E.f4971e;
    }

    @Override // c5.g1
    public final d1 l() {
        i0();
        return this.f5150d.E.f4972f;
    }

    @Override // c5.g1
    public final void m(boolean z10) {
        i0();
        int iD = this.f5159n.d(k(), z10);
        int i10 = 1;
        if (z10 && iD != 1) {
            i10 = 2;
        }
        h0(iD, i10, z10);
    }

    @Override // c5.g1
    public final void n(g1.d dVar) {
        dVar.getClass();
        this.f5154h.remove(dVar);
        this.f5153g.remove(dVar);
        this.f5155i.remove(dVar);
        this.j.remove(dVar);
        this.f5156k.remove(dVar);
        this.f5150d.f5044i.c(dVar);
    }

    @Override // c5.g1
    public final int o() {
        i0();
        return this.f5150d.o();
    }

    @Override // c5.g1
    public final int q() {
        i0();
        return this.f5150d.E.f4978m;
    }

    @Override // c5.g1
    public final TrackGroupArray r() {
        i0();
        return this.f5150d.E.f4974h;
    }

    @Override // c5.g1
    public final void setPlaybackParameters(f1 f1Var) {
        i0();
        this.f5150d.setPlaybackParameters(f1Var);
    }

    @Override // c5.g1
    public final q1 t() {
        i0();
        return this.f5150d.E.f4967a;
    }

    @Override // c5.g1
    public final void u(int i10) {
        i0();
        this.f5150d.u(i10);
    }

    @Override // c5.g1
    public final Looper v() {
        return this.f5150d.f5050p;
    }

    @Override // c5.g1
    public final int w() {
        i0();
        return this.f5150d.u;
    }

    @Override // c5.g1
    public final b7.g y() {
        i0();
        return this.f5150d.y();
    }

    @Override // c5.g1
    public final void z(int i10, long j) {
        i0();
        d5.a aVar = this.f5157l;
        if (!aVar.f21434h) {
            d5.b.a aVarA0 = aVar.a0();
            aVar.f21434h = true;
            aVar.f0(aVarA0, -1, new v8(aVarA0));
        }
        this.f5150d.z(i10, j);
    }
}
