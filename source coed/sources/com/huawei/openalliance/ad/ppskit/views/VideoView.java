package com.huawei.openalliance.ad.ppskit.views;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.Surface;
import android.view.TextureView;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.RelativeLayout;
import androidx.appcompat.view.menu.r;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mg;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.mi;
import com.huawei.openalliance.ad.ppskit.mj;
import com.huawei.openalliance.ad.ppskit.nh;
import com.huawei.openalliance.ad.ppskit.ni;
import com.huawei.openalliance.ad.ppskit.nj;
import com.huawei.openalliance.ad.ppskit.nk;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nm;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.yp;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class VideoView extends AutoScaleSizeRelativeLayout implements TextureView.SurfaceTextureListener, yp {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f19519d = "VideoView";
    private Surface A;
    private SurfaceTexture B;
    private boolean C;
    private int D;
    private boolean E;
    private boolean F;
    private boolean G;
    private boolean H;
    private MediaPlayer.OnVideoSizeChangedListener I;
    private nk J;
    private nh K;
    private nm L;
    private ni M;
    private nl N;
    private nj O;
    private d P;
    private a Q;
    private g R;
    private b S;
    private e T;
    private c U;
    private BroadcastReceiver V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int f19520a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f19521b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected j f19522c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private TextureView f19523e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f19524f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f19525g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private mh f19526h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private mh f19527i;
    private mg j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final Set<f> f19528k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final Set<nk> f19529l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final Set<nh> f19530m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final Set<nm> f19531n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final Set<nl> f19532o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final Set<ni> f19533p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final Set<nj> f19534q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final Set<nn> f19535r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f19536s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f19537t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f19538v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String[] f19539w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f19540x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private SparseBooleanArray f19541y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private h f19542z;

    public static class a implements nh {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<nh> f19551a;

        public a(nh nhVar) {
            this.f19551a = new WeakReference<>(nhVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.nh
        public void a() {
            nh nhVar = this.f19551a.get();
            if (nhVar != null) {
                nhVar.a();
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nh
        public void a(int i10) {
            nh nhVar = this.f19551a.get();
            if (nhVar != null) {
                nhVar.a(i10);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nh
        public void b() {
            nh nhVar = this.f19551a.get();
            if (nhVar != null) {
                nhVar.b();
            }
        }
    }

    public static class b implements ni {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<ni> f19552a;

        public b(ni niVar) {
            this.f19552a = new WeakReference<>(niVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.ni
        public void a(mh mhVar, int i10, int i11, int i12) {
            ni niVar = this.f19552a.get();
            if (niVar != null) {
                niVar.a(mhVar, i10, i11, i12);
            }
        }
    }

    public static class c implements nj {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<nj> f19553a;

        public c(nj njVar) {
            this.f19553a = new WeakReference<>(njVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.nj
        public void a(int i10) {
            nj njVar = this.f19553a.get();
            if (njVar != null) {
                njVar.a(i10);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nj
        public void b(int i10) {
            nj njVar = this.f19553a.get();
            if (njVar != null) {
                njVar.b(i10);
            }
        }
    }

    public static class d implements nk {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<nk> f19554a;

        public d(nk nkVar) {
            this.f19554a = new WeakReference<>(nkVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void a(int i10, int i11) {
            nk nkVar = this.f19554a.get();
            if (nkVar != null) {
                nkVar.a(i10, i11);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void a(mh mhVar, int i10) {
            nk nkVar = this.f19554a.get();
            if (nkVar != null) {
                nkVar.a(mhVar, i10);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void b(mh mhVar, int i10) {
            nk nkVar = this.f19554a.get();
            if (nkVar != null) {
                nkVar.b(mhVar, i10);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void c(mh mhVar, int i10) {
            nk nkVar = this.f19554a.get();
            if (nkVar != null) {
                nkVar.c(mhVar, i10);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void d(mh mhVar, int i10) {
            nk nkVar = this.f19554a.get();
            if (nkVar != null) {
                nkVar.d(mhVar, i10);
            }
        }
    }

    public static class e implements nl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<nl> f19555a;

        public e(nl nlVar) {
            this.f19555a = new WeakReference<>(nlVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.nl
        public void a() {
            nl nlVar = this.f19555a.get();
            if (nlVar != null) {
                nlVar.a();
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nl
        public void b() {
            nl nlVar = this.f19555a.get();
            if (nlVar != null) {
                nlVar.b();
            }
        }
    }

    public interface f {
        void b(boolean z10);

        void l();
    }

    public static class g implements nm {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<nm> f19556a;

        public g(nm nmVar) {
            this.f19556a = new WeakReference<>(nmVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.nm
        public void a() {
            nm nmVar = this.f19556a.get();
            if (nmVar != null) {
                nmVar.a();
            }
        }
    }

    public interface h {
        void n();
    }

    public static class i implements MediaPlayer.OnVideoSizeChangedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<MediaPlayer.OnVideoSizeChangedListener> f19557a;

        public i(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
            this.f19557a = new WeakReference<>(onVideoSizeChangedListener);
        }

        @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
        public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i10, int i11) {
            MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener = this.f19557a.get();
            if (onVideoSizeChangedListener != null) {
                onVideoSizeChangedListener.onVideoSizeChanged(mediaPlayer, i10, i11);
            }
        }
    }

    public class j implements MediaPlayer.OnVideoSizeChangedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        float f19558a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        float f19559b;

        private j() {
            this.f19558a = 0.0f;
            this.f19559b = 0.0f;
        }

        public void a(int i10, int i11) {
            lw.b(VideoView.f19519d, "video size changed - w: %d h: %d", Integer.valueOf(i10), Integer.valueOf(i11));
            if (i10 == 0 || i11 == 0) {
                return;
            }
            VideoView videoView = VideoView.this;
            videoView.f19520a = i10;
            videoView.f19521b = i11;
            float f10 = (i10 * 1.0f) / i11;
            float fAbs = Math.abs(f10 - this.f19558a);
            if (lw.a()) {
                lw.a(VideoView.f19519d, "video ratio: %f oldRatio: %f diff: %f", Float.valueOf(f10), Float.valueOf(this.f19558a), Float.valueOf(fAbs));
            }
            this.f19558a = f10;
            if (VideoView.this.E) {
                if (fAbs > 0.01f) {
                    VideoView.this.setRatio(Float.valueOf(f10));
                    VideoView.this.requestLayout();
                    return;
                }
                return;
            }
            int width = VideoView.this.getWidth();
            int height = VideoView.this.getHeight();
            lw.b(VideoView.f19519d, "resizeVideo view width: %d height: %d", Integer.valueOf(width), Integer.valueOf(height));
            if (height == 0 || width == 0) {
                return;
            }
            float f11 = (width * 1.0f) / height;
            float fAbs2 = Math.abs(f11 - this.f19559b);
            if (lw.a()) {
                lw.a(VideoView.f19519d, "view ratio: %f oldRatio: %f diff: %f", Float.valueOf(f11), Float.valueOf(this.f19559b), Float.valueOf(fAbs2));
            }
            this.f19559b = f11;
            if (fAbs2 > 0.01f) {
                VideoView.this.a(f10, f11, width, height);
            }
        }

        @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
        public void onVideoSizeChanged(MediaPlayer mediaPlayer, final int i10, final int i11) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.j.1
                @Override // java.lang.Runnable
                public void run() {
                    j.this.a(i10, i11);
                }
            });
        }
    }

    public VideoView(Context context) {
        super(context);
        this.f19528k = new CopyOnWriteArraySet();
        this.f19529l = new CopyOnWriteArraySet();
        this.f19530m = new CopyOnWriteArraySet();
        this.f19531n = new CopyOnWriteArraySet();
        this.f19532o = new CopyOnWriteArraySet();
        this.f19533p = new CopyOnWriteArraySet();
        this.f19534q = new CopyOnWriteArraySet();
        this.f19535r = new CopyOnWriteArraySet();
        this.f19536s = true;
        this.f19537t = false;
        this.u = false;
        this.f19541y = new SparseBooleanArray(3);
        this.D = 1;
        this.E = true;
        this.F = true;
        this.G = false;
        this.f19522c = new j();
        this.J = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                VideoView.this.c(i10, i11);
                VideoView.this.b(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (VideoView.this.u) {
                    VideoView.this.setKeepScreenOn(true);
                }
                VideoView.this.k();
                VideoView.this.c(i10);
                VideoView.this.a(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                VideoView.this.x();
                VideoView.this.d(i10);
                VideoView.this.b(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                VideoView.this.x();
                VideoView.this.e(i10);
                VideoView.this.c(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                VideoView.this.f(i10);
                if (VideoView.this.m()) {
                    return;
                }
                VideoView.this.x();
                VideoView.this.d(mhVar, i10);
            }
        };
        this.K = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                VideoView.this.r();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
                VideoView.this.b(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                VideoView.this.s();
            }
        };
        this.L = new nm() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.nm
            public void a() {
                VideoView.this.o();
            }
        };
        this.M = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                VideoView.this.x();
                VideoView.this.a(i10, i11, i12);
                VideoView.this.a(mhVar, i10, i11, i12);
            }
        };
        this.N = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                VideoView.this.G = true;
                VideoView.this.u();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                VideoView.this.G = false;
                VideoView.this.v();
            }
        };
        this.O = new nj() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i10) {
                VideoView.this.g(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i10) {
                VideoView.this.h(i10);
            }
        };
        this.P = new d(this.J);
        this.Q = new a(this.K);
        this.R = new g(this.L);
        this.S = new b(this.M);
        this.T = new e(this.N);
        this.U = new c(this.O);
        this.V = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    VideoView.this.t();
                } else {
                    VideoView.this.b(cf.c(context2));
                }
            }
        };
        a(context);
    }

    public VideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19528k = new CopyOnWriteArraySet();
        this.f19529l = new CopyOnWriteArraySet();
        this.f19530m = new CopyOnWriteArraySet();
        this.f19531n = new CopyOnWriteArraySet();
        this.f19532o = new CopyOnWriteArraySet();
        this.f19533p = new CopyOnWriteArraySet();
        this.f19534q = new CopyOnWriteArraySet();
        this.f19535r = new CopyOnWriteArraySet();
        this.f19536s = true;
        this.f19537t = false;
        this.u = false;
        this.f19541y = new SparseBooleanArray(3);
        this.D = 1;
        this.E = true;
        this.F = true;
        this.G = false;
        this.f19522c = new j();
        this.J = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                VideoView.this.c(i10, i11);
                VideoView.this.b(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (VideoView.this.u) {
                    VideoView.this.setKeepScreenOn(true);
                }
                VideoView.this.k();
                VideoView.this.c(i10);
                VideoView.this.a(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                VideoView.this.x();
                VideoView.this.d(i10);
                VideoView.this.b(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                VideoView.this.x();
                VideoView.this.e(i10);
                VideoView.this.c(mhVar, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                VideoView.this.f(i10);
                if (VideoView.this.m()) {
                    return;
                }
                VideoView.this.x();
                VideoView.this.d(mhVar, i10);
            }
        };
        this.K = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                VideoView.this.r();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
                VideoView.this.b(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                VideoView.this.s();
            }
        };
        this.L = new nm() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.nm
            public void a() {
                VideoView.this.o();
            }
        };
        this.M = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                VideoView.this.x();
                VideoView.this.a(i10, i11, i12);
                VideoView.this.a(mhVar, i10, i11, i12);
            }
        };
        this.N = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                VideoView.this.G = true;
                VideoView.this.u();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                VideoView.this.G = false;
                VideoView.this.v();
            }
        };
        this.O = new nj() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i10) {
                VideoView.this.g(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i10) {
                VideoView.this.h(i10);
            }
        };
        this.P = new d(this.J);
        this.Q = new a(this.K);
        this.R = new g(this.L);
        this.S = new b(this.M);
        this.T = new e(this.N);
        this.U = new c(this.O);
        this.V = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    VideoView.this.t();
                } else {
                    VideoView.this.b(cf.c(context2));
                }
            }
        };
        a(context);
    }

    public VideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19528k = new CopyOnWriteArraySet();
        this.f19529l = new CopyOnWriteArraySet();
        this.f19530m = new CopyOnWriteArraySet();
        this.f19531n = new CopyOnWriteArraySet();
        this.f19532o = new CopyOnWriteArraySet();
        this.f19533p = new CopyOnWriteArraySet();
        this.f19534q = new CopyOnWriteArraySet();
        this.f19535r = new CopyOnWriteArraySet();
        this.f19536s = true;
        this.f19537t = false;
        this.u = false;
        this.f19541y = new SparseBooleanArray(3);
        this.D = 1;
        this.E = true;
        this.F = true;
        this.G = false;
        this.f19522c = new j();
        this.J = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i11, int i12) {
                VideoView.this.c(i11, i12);
                VideoView.this.b(i11, i12);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i11) {
                if (VideoView.this.u) {
                    VideoView.this.setKeepScreenOn(true);
                }
                VideoView.this.k();
                VideoView.this.c(i11);
                VideoView.this.a(mhVar, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i11) {
                VideoView.this.x();
                VideoView.this.d(i11);
                VideoView.this.b(mhVar, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i11) {
                VideoView.this.x();
                VideoView.this.e(i11);
                VideoView.this.c(mhVar, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i11) {
                VideoView.this.f(i11);
                if (VideoView.this.m()) {
                    return;
                }
                VideoView.this.x();
                VideoView.this.d(mhVar, i11);
            }
        };
        this.K = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                VideoView.this.r();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i11) {
                VideoView.this.b(i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                VideoView.this.s();
            }
        };
        this.L = new nm() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.nm
            public void a() {
                VideoView.this.o();
            }
        };
        this.M = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i11, int i12, int i13) {
                VideoView.this.x();
                VideoView.this.a(i11, i12, i13);
                VideoView.this.a(mhVar, i11, i12, i13);
            }
        };
        this.N = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                VideoView.this.G = true;
                VideoView.this.u();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                VideoView.this.G = false;
                VideoView.this.v();
            }
        };
        this.O = new nj() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i11) {
                VideoView.this.g(i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i11) {
                VideoView.this.h(i11);
            }
        };
        this.P = new d(this.J);
        this.Q = new a(this.K);
        this.R = new g(this.L);
        this.S = new b(this.M);
        this.T = new e(this.N);
        this.U = new c(this.O);
        this.V = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    VideoView.this.t();
                } else {
                    VideoView.this.b(cf.c(context2));
                }
            }
        };
        a(context);
    }

    private mh a(mh mhVar) {
        if (mhVar == null) {
            lw.c(f19519d, "no agent to switch");
            return null;
        }
        mh mhVar2 = this.f19526h;
        if (mhVar2 != null) {
            mhVar2.b(this.P);
            mhVar2.b(this.Q);
            mhVar2.b(this.R);
            mhVar2.b(this.S);
            mhVar2.b(this.T);
            mhVar2.b(this.U);
            mhVar2.a((Surface) null);
        }
        mhVar.a(this.P);
        mhVar.a(this.Q);
        mhVar.a(this.R);
        mhVar.a(this.S);
        mhVar.a(this.T);
        mhVar.a(this.U);
        mhVar.a(this.H);
        Surface surface = this.A;
        if (surface != null) {
            mhVar.a(surface);
        }
        this.f19526h = mhVar;
        return mhVar2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, int i11, int i12) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().a(getCurrentVideoUrl(), i10, i11, i12);
        }
    }

    private void a(Context context) {
        setBackgroundColor(-16777216);
        LayoutInflater.from(context).inflate(R.layout.hiad_adscore_view_video, this);
        TextureView textureView = (TextureView) findViewById(R.id.hiad_id_video_texture_view);
        this.f19523e = textureView;
        textureView.setSurfaceTextureListener(this);
        this.j = mj.a(context);
        setMediaPlayerAgent(new mh(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(mh mhVar, int i10) {
        Iterator<nk> it = this.f19529l.iterator();
        while (it.hasNext()) {
            it.next().a(mhVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(mh mhVar, int i10, int i11, int i12) {
        Iterator<ni> it = this.f19533p.iterator();
        while (it.hasNext()) {
            it.next().a(mhVar, i10, i11, i12);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(int i10) {
        Iterator<nh> it = this.f19530m.iterator();
        while (it.hasNext()) {
            it.next().a(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(int i10, int i11) {
        Iterator<nk> it = this.f19529l.iterator();
        while (it.hasNext()) {
            it.next().a(i10, i11);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(mh mhVar, int i10) {
        Iterator<nk> it = this.f19529l.iterator();
        while (it.hasNext()) {
            it.next().b(mhVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(boolean z10) {
        if (lw.a()) {
            lw.a(f19519d, "notifyNetworkConnectedOrChanged wifi: %s", Boolean.valueOf(z10));
        }
        Iterator<f> it = this.f19528k.iterator();
        while (it.hasNext()) {
            it.next().b(z10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(int i10) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().a(getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(int i10, int i11) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().a(getCurrentVideoUrl(), i10, i11);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(mh mhVar, int i10) {
        Iterator<nk> it = this.f19529l.iterator();
        while (it.hasNext()) {
            it.next().c(mhVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(int i10) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().b(getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(mh mhVar, int i10) {
        Iterator<nk> it = this.f19529l.iterator();
        while (it.hasNext()) {
            it.next().d(mhVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(int i10) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().c(getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(int i10) {
        Iterator<nn> it = this.f19535r.iterator();
        while (it.hasNext()) {
            it.next().d(getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g(int i10) {
        Iterator<nj> it = this.f19534q.iterator();
        while (it.hasNext()) {
            it.next().a(i10);
        }
    }

    private String getCurrentVideoUrl() {
        if (this.f19540x < getVideoFileUrlArrayLength()) {
            return this.f19539w[this.f19540x];
        }
        return null;
    }

    private mh getNextPlayerAgent() {
        if (this.f19527i == null) {
            mh mhVar = new mh(getContext());
            this.f19527i = mhVar;
            mhVar.m();
        }
        return this.f19527i;
    }

    private String getNextVideoUrl() {
        int i10 = this.f19540x + 1;
        if (i10 < getVideoFileUrlArrayLength()) {
            return this.f19539w[i10];
        }
        return null;
    }

    private int getVideoFileUrlArrayLength() {
        String[] strArr = this.f19539w;
        if (strArr != null) {
            return strArr.length;
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h(int i10) {
        Iterator<nj> it = this.f19534q.iterator();
        while (it.hasNext()) {
            it.next().b(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        String nextVideoUrl = getNextVideoUrl();
        if (nextVideoUrl == null) {
            lw.b(f19519d, "no next video url need to prepare, current: %d", Integer.valueOf(this.f19540x));
            return;
        }
        int i10 = this.f19540x + 1;
        if (this.f19541y.get(i10)) {
            lw.b(f19519d, "player for url %d is already set", Integer.valueOf(i10));
            return;
        }
        lw.b(f19519d, "prepare to set next player[%d]", Integer.valueOf(i10));
        mh nextPlayerAgent = getNextPlayerAgent();
        nextPlayerAgent.d(nextVideoUrl);
        nextPlayerAgent.b();
        this.f19541y.put(i10, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean m() {
        String nextVideoUrl;
        int i10 = this.f19540x + 1;
        if (!this.f19541y.get(i10) || (nextVideoUrl = getNextVideoUrl()) == null) {
            lw.b(f19519d, "no next player to switch, current: %d", Integer.valueOf(this.f19540x));
            return false;
        }
        this.f19538v = nextVideoUrl;
        this.f19527i = a(getNextPlayerAgent());
        if (!TextUtils.equals(nextVideoUrl, this.f19526h.h())) {
            this.f19526h.d(nextVideoUrl);
        }
        if (this.G) {
            this.f19526h.i();
        } else {
            this.f19526h.j();
        }
        this.f19526h.a();
        this.f19540x = i10;
        lw.b(f19519d, "switch to next player [%d] and play", Integer.valueOf(i10));
        return true;
    }

    private void n() {
        lw.b(f19519d, "resetVideoView");
        if (this.f19526h.n() <= 1) {
            this.f19526h.a((Surface) null);
            this.f19526h.l();
        }
        mh mhVar = this.f19527i;
        if (mhVar != null) {
            mhVar.a((Surface) null);
            this.f19527i.l();
        }
        Surface surface = this.A;
        if (surface != null) {
            surface.release();
            this.A = null;
        }
        SurfaceTexture surfaceTexture = this.B;
        if (surfaceTexture != null) {
            surfaceTexture.release();
        }
        this.B = null;
        this.f19524f = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        Iterator<nm> it = this.f19531n.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void r() {
        Iterator<nh> it = this.f19530m.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void s() {
        Iterator<nh> it = this.f19530m.iterator();
        while (it.hasNext()) {
            it.next().b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void t() {
        if (lw.a()) {
            lw.a(f19519d, "notifyNetworkDisconnected");
        }
        Iterator<f> it = this.f19528k.iterator();
        while (it.hasNext()) {
            it.next().l();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void u() {
        Iterator<nl> it = this.f19532o.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void v() {
        Iterator<nl> it = this.f19532o.iterator();
        while (it.hasNext()) {
            it.next().b();
        }
    }

    private void w() {
        h hVar = this.f19542z;
        if (hVar != null) {
            hVar.n();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void x() {
        if (this.u) {
            setKeepScreenOn(false);
        }
    }

    public void a() {
        a(false);
    }

    public void a(float f10) {
        lw.b(f19519d, "unmute, volume: %s", Float.valueOf(f10));
        this.f19526h.a(f10);
    }

    public void a(float f10, float f11, int i10, int i11) {
        Matrix matrix;
        float f12;
        float f13 = 1.0f;
        float f14 = (i10 * 1.0f) / 2.0f;
        float f15 = (i11 * 1.0f) / 2.0f;
        int i12 = this.D;
        if (i12 == 1) {
            lw.b(f19519d, "set video scale mode as fit");
            matrix = new Matrix();
            matrix.setScale(1.0f, 1.0f, f14, f15);
        } else {
            if (i12 != 2) {
                return;
            }
            String str = f19519d;
            lw.b(str, "set video scale mode as fit with cropping");
            if (f11 < f10) {
                f13 = f10 / f11;
                f12 = 1.0f;
            } else {
                f12 = f11 / f10;
            }
            lw.a(str, "calculateScaleMatrix scaleX: %s scaleY: %s pivotPointX: %s pivotPointY: %s", Float.valueOf(f13), Float.valueOf(f12), Float.valueOf(f14), Float.valueOf(f15));
            matrix = new Matrix();
            matrix.setScale(f13, f12, f14, f15);
        }
        this.f19523e.setTransform(matrix);
    }

    public void a(int i10) {
        this.f19526h.a(i10);
    }

    public void a(int i10, int i11) {
        this.f19526h.a(i10, i11);
    }

    public void a(nh nhVar) {
        if (nhVar == null) {
            return;
        }
        this.f19530m.add(nhVar);
    }

    public void a(ni niVar) {
        if (niVar == null) {
            return;
        }
        this.f19533p.add(niVar);
    }

    public void a(nj njVar) {
        if (njVar == null) {
            return;
        }
        this.f19534q.add(njVar);
    }

    public void a(nk nkVar) {
        if (nkVar == null) {
            return;
        }
        this.f19529l.add(nkVar);
    }

    public void a(nl nlVar) {
        if (nlVar == null) {
            return;
        }
        this.f19532o.add(nlVar);
    }

    public void a(nm nmVar) {
        if (nmVar == null) {
            return;
        }
        this.f19531n.add(nmVar);
    }

    public void a(nn nnVar) {
        if (nnVar != null) {
            this.f19535r.add(nnVar);
        }
    }

    public void a(f fVar) {
        if (fVar == null) {
            return;
        }
        this.f19528k.add(fVar);
    }

    public void a(boolean z10) {
        if (this.f19537t) {
            lw.c(f19519d, "play action is not performed - view paused");
            return;
        }
        lw.b(f19519d, "play auto: %s surfaceAvailable: %s standalone: %s url: %s", Boolean.valueOf(z10), Boolean.valueOf(this.f19525g), Boolean.valueOf(this.f19536s), dp.a(this.f19538v));
        if (!this.f19525g) {
            this.f19524f = true;
            this.C = z10;
            return;
        }
        Surface surface = this.A;
        if (surface != null) {
            this.f19526h.a(surface);
        }
        if (this.f19536s) {
            this.f19526h.a();
        } else if (z10) {
            this.j.a(this.f19538v, this.f19526h);
        } else {
            this.j.b(this.f19538v, this.f19526h);
        }
    }

    public void b() {
        lw.b(f19519d, "stop standalone " + this.f19536s);
        this.f19524f = false;
        if (this.f19536s) {
            this.f19526h.c();
        } else {
            this.j.c(this.f19538v, this.f19526h);
        }
    }

    public void b(nh nhVar) {
        if (nhVar == null) {
            return;
        }
        this.f19530m.remove(nhVar);
    }

    public void b(ni niVar) {
        if (niVar == null) {
            return;
        }
        this.f19533p.remove(niVar);
    }

    public void b(nk nkVar) {
        if (nkVar == null) {
            return;
        }
        this.f19529l.remove(nkVar);
    }

    public void b(nl nlVar) {
        if (nlVar == null) {
            return;
        }
        this.f19532o.remove(nlVar);
    }

    public void b(nn nnVar) {
        if (nnVar != null) {
            this.f19535r.remove(nnVar);
        }
    }

    public void b(f fVar) {
        if (fVar == null) {
            return;
        }
        this.f19528k.remove(fVar);
    }

    public void c() {
        lw.b(f19519d, "pause standalone " + this.f19536s);
        this.f19524f = false;
        if (this.f19536s) {
            this.f19526h.d();
        } else {
            this.j.d(this.f19538v, this.f19526h);
        }
    }

    public boolean d() {
        return this.f19526h.g();
    }

    public void e() {
        lw.b(f19519d, "mute");
        this.f19526h.i();
    }

    public void f() {
        lw.b(f19519d, "unmute");
        this.f19526h.j();
    }

    public void g() {
        this.f19526h.o();
    }

    public int getCurrentPosition() {
        return this.f19526h.e();
    }

    public mi getCurrentState() {
        return this.f19526h.f();
    }

    public mh getMediaPlayerAgent() {
        return this.f19526h;
    }

    public Bitmap getSurfaceBitmap() {
        return this.f19523e.getBitmap();
    }

    public void h() {
        TextureView textureView = this.f19523e;
        if (textureView != null) {
            textureView.setSurfaceTextureListener(null);
            ViewParent parent = this.f19523e.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(this.f19523e);
            }
            TextureView textureView2 = new TextureView(getContext());
            this.f19523e = textureView2;
            textureView2.setSurfaceTextureListener(this);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(13);
            addView(this.f19523e, layoutParams);
            Surface surface = this.A;
            if (surface != null) {
                surface.release();
            }
            this.A = null;
            this.B = null;
        }
    }

    public void i() {
        this.f19526h.b();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void l() {
        if (!this.f19536s) {
            this.j.a(this.f19526h);
        }
        this.f19526h.k();
        mh mhVar = this.f19527i;
        if (mhVar != null) {
            mhVar.k();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (!isHardwareAccelerated()) {
            lw.d(f19519d, "hardware acceleration is off");
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
        com.huawei.openalliance.ad.ppskit.i.a(getContext()).a(this.V, intentFilter);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        String str;
        String str2;
        super.onDetachedFromWindow();
        try {
            com.huawei.openalliance.ad.ppskit.i.a(getContext()).a(this.V);
        } catch (IllegalStateException unused) {
            str = f19519d;
            str2 = "unregisterReceiver IllegalArgumentException";
            lw.c(str, str2);
        } catch (Exception unused2) {
            str = f19519d;
            str2 = "unregisterReceiver Exception";
            lw.c(str, str2);
        }
        n();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i10, int i11) {
        String str = f19519d;
        lw.b(str, "onSurfaceTextureAvailable width: %d height: %d", Integer.valueOf(i10), Integer.valueOf(i11));
        this.f19525g = true;
        Surface surface = this.A;
        if (surface == null || this.B != surfaceTexture) {
            if (surface != null) {
                lw.b(str, "release old surface when onSurfaceTextureAvailable");
                this.A.release();
            }
            if (this.B != null) {
                lw.b(str, "release old SurfaceTexture when onSurfaceTextureAvailable");
                this.B.release();
            }
            Surface surface2 = new Surface(surfaceTexture);
            this.A = surface2;
            this.f19526h.a(surface2);
            this.B = surfaceTexture;
        }
        if (this.I == null) {
            i iVar = new i(this.f19522c);
            this.I = iVar;
            this.f19526h.a(iVar);
        }
        if (this.f19524f) {
            a(this.C);
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        String str = f19519d;
        lw.b(str, "onSurfaceTextureDestroyed");
        this.f19525g = false;
        if (this.F) {
            c();
        }
        w();
        if (this.A != null) {
            lw.b(str, "release old surface when onSurfaceTextureDestroyed");
            this.A.release();
            this.A = null;
        }
        if (this.B == null) {
            return true;
        }
        lw.b(str, "release old surfaceTexture when onSurfaceTextureDestroyed");
        this.B.release();
        this.B = null;
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i10, int i11) {
        if (lw.a()) {
            lw.a(f19519d, "onSurfaceTextureSizeChanged width: %d height: %d", Integer.valueOf(i10), Integer.valueOf(i11));
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.VideoView.7
            @Override // java.lang.Runnable
            public void run() {
                VideoView videoView = VideoView.this;
                videoView.f19522c.a(videoView.f19520a, videoView.f19521b);
            }
        });
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void p() {
        this.f19537t = true;
        this.f19526h.o();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void q() {
        this.f19537t = false;
    }

    public void setAudioFocusType(int i10) {
        this.f19526h.d(i10);
    }

    public void setAutoScaleResizeLayoutOnVideoSizeChange(boolean z10) {
        this.E = z10;
    }

    public void setCacheType(String str) {
        lw.b(f19519d, "setsetCacheType %s", str);
        this.f19526h.e(str);
    }

    public void setDefaultDuration(int i10) {
        this.f19526h.b(i10);
    }

    public void setMediaPlayerAgent(mh mhVar) {
        if (mhVar == null) {
            return;
        }
        mhVar.m();
        mh mhVarA = a(mhVar);
        if (mhVarA != null) {
            mhVarA.k();
        }
    }

    public void setMuteOnlyOnLostAudioFocus(boolean z10) {
        this.H = z10;
        this.f19526h.a(z10);
    }

    public void setNeedPauseOnSurfaceDestory(boolean z10) {
        this.F = z10;
    }

    public void setPreferStartPlayTime(int i10) {
        this.f19526h.c(i10);
    }

    public void setScreenOnWhilePlaying(boolean z10) {
        this.u = z10;
        setKeepScreenOn(z10 && getCurrentState().a(mi.a.PLAYING));
    }

    public void setStandalone(boolean z10) {
        this.f19536s = z10;
    }

    public void setSurfaceListener(h hVar) {
        this.f19542z = hVar;
    }

    public void setVideoFileUrl(String str) {
        setVideoFileUrls(new String[]{str});
    }

    public void setVideoFileUrls(String[] strArr) {
        String[] strArr2 = strArr != null ? (String[]) Arrays.copyOf(strArr, strArr.length) : null;
        this.f19539w = strArr2;
        this.f19540x = 0;
        this.f19541y.clear();
        if (strArr2 == null || strArr2.length <= 0) {
            this.f19538v = null;
            lw.c(f19519d, "setVideoFileUrls - url array is empty");
        } else {
            lw.b(f19519d, "setVideoFileUrls - size: %d", Integer.valueOf(strArr2.length));
            String str = strArr2[this.f19540x];
            this.f19538v = str;
            this.f19526h.d(str);
        }
    }

    public void setVideoScaleMode(int i10) {
        if (i10 != 1 && i10 != 2) {
            throw new IllegalArgumentException(r.f(i10, "Not supported video scale mode: "));
        }
        this.D = i10;
    }

    public void setVolume(float f10) {
        lw.b(f19519d, "setVolume");
        this.f19526h.b(f10);
    }
}
