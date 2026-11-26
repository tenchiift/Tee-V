package com.huawei.openalliance.ad.views;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.SparseBooleanArray;
import android.view.Surface;
import android.view.TextureView;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.RelativeLayout;
import androidx.appcompat.view.menu.r;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fi;
import com.huawei.hms.ads.fj;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.fn;
import com.huawei.hms.ads.km;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.media.IMultiMediaPlayingManager;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.bf;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseVideoView extends AutoScaleSizeRelativeLayout implements TextureView.SurfaceTextureListener, km {
    private static final String V = "BaseVideoView";
    private boolean A;
    private IMultiMediaPlayingManager B;
    private final Set<com.huawei.openalliance.ad.views.e> C;
    private fm Code;
    private final Set<fl> D;
    private boolean E;
    private final Set<fg> F;
    private boolean G;
    private boolean H;
    private int I;
    private f J;
    private String K;
    private final Set<fh> L;
    private fk M;
    private fg N;
    private fh O;
    private fl P;
    private fi Q;
    private d R;
    private final Set<fk> S;
    private a T;
    private b U;
    private e W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Set<fi> f20403a;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private c f20404aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private BroadcastReceiver f20405ab;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected TextureView f20406b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected boolean f20407c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f20408d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected com.huawei.openalliance.ad.media.b f20409e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected com.huawei.openalliance.ad.media.b f20410f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected Surface f20411g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected SurfaceTexture f20412h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected boolean f20413i;
    protected int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected boolean f20414k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected MediaPlayer.OnVideoSizeChangedListener f20415l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected int f20416m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected int f20417n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected i f20418o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final Set<fn> f20419p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final Set<fn> f20420q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final Set<fm> f20421r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20422s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f20423t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f20424v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String[] f20425w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f20426x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private SparseBooleanArray f20427y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private g f20428z;

    public static class a implements fg {
        private WeakReference<fg> Code;

        public a(fg fgVar) {
            this.Code = new WeakReference<>(fgVar);
        }

        @Override // com.huawei.hms.ads.fg
        public void Code() {
            fg fgVar = this.Code.get();
            if (fgVar != null) {
                fgVar.Code();
            }
        }

        @Override // com.huawei.hms.ads.fg
        public void Code(int i10) {
            fg fgVar = this.Code.get();
            if (fgVar != null) {
                fgVar.Code(i10);
            }
        }

        @Override // com.huawei.hms.ads.fg
        public void V() {
            fg fgVar = this.Code.get();
            if (fgVar != null) {
                fgVar.V();
            }
        }
    }

    public static class b implements fh {
        private WeakReference<fh> Code;

        public b(fh fhVar) {
            this.Code = new WeakReference<>(fhVar);
        }

        @Override // com.huawei.hms.ads.fh
        public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
            fh fhVar = this.Code.get();
            if (fhVar != null) {
                fhVar.Code(bVar, i10, i11, i12);
            }
        }
    }

    public static class c implements fi {
        private WeakReference<fi> Code;

        public c(fi fiVar) {
            this.Code = new WeakReference<>(fiVar);
        }

        @Override // com.huawei.hms.ads.fi
        public void Code(int i10) {
            fi fiVar = this.Code.get();
            if (fiVar != null) {
                fiVar.Code(i10);
            }
        }

        @Override // com.huawei.hms.ads.fi
        public void V(int i10) {
            fi fiVar = this.Code.get();
            if (fiVar != null) {
                fiVar.V(i10);
            }
        }
    }

    public static class d implements fk {
        private WeakReference<fk> Code;

        public d(fk fkVar) {
            this.Code = new WeakReference<>(fkVar);
        }

        @Override // com.huawei.hms.ads.fk
        public void Code(int i10, int i11) {
            fk fkVar = this.Code.get();
            if (fkVar != null) {
                fkVar.Code(i10, i11);
            }
        }

        @Override // com.huawei.hms.ads.fk
        public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
            ex.Code(BaseVideoView.V, "onMediaStart %s", Integer.valueOf(i10));
            fk fkVar = this.Code.get();
            if (fkVar != null) {
                fkVar.Code(bVar, i10);
            }
        }

        @Override // com.huawei.hms.ads.fk
        public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
            ex.Code(BaseVideoView.V, "onMediaStop %s", Integer.valueOf(i10));
            fk fkVar = this.Code.get();
            if (fkVar != null) {
                fkVar.I(bVar, i10);
            }
        }

        @Override // com.huawei.hms.ads.fk
        public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
            ex.Code(BaseVideoView.V, "onMediaPause %s", Integer.valueOf(i10));
            fk fkVar = this.Code.get();
            if (fkVar != null) {
                fkVar.V(bVar, i10);
            }
        }

        @Override // com.huawei.hms.ads.fk
        public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
            ex.Code(BaseVideoView.V, "onMediaCompletion %s", Integer.valueOf(i10));
            fk fkVar = this.Code.get();
            if (fkVar != null) {
                fkVar.Z(bVar, i10);
            }
        }
    }

    public static class e implements fl {
        private WeakReference<fl> Code;

        public e(fl flVar) {
            this.Code = new WeakReference<>(flVar);
        }

        @Override // com.huawei.hms.ads.fl
        public void Code() {
            fl flVar = this.Code.get();
            if (flVar != null) {
                flVar.Code();
            }
        }

        @Override // com.huawei.hms.ads.fl
        public void V() {
            fl flVar = this.Code.get();
            if (flVar != null) {
                flVar.V();
            }
        }
    }

    public static class f implements fm {
        WeakReference<fm> Code;

        public f(fm fmVar) {
            this.Code = new WeakReference<>(fmVar);
        }

        @Override // com.huawei.hms.ads.fm
        public void Code() {
            fm fmVar = this.Code.get();
            if (fmVar != null) {
                fmVar.Code();
            }
        }
    }

    public interface g {
        void I();
    }

    public static class h implements MediaPlayer.OnVideoSizeChangedListener {
        private WeakReference<MediaPlayer.OnVideoSizeChangedListener> Code;

        public h(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
            this.Code = new WeakReference<>(onVideoSizeChangedListener);
        }

        @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
        public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i10, int i11) {
            MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener = this.Code.get();
            if (onVideoSizeChangedListener != null) {
                onVideoSizeChangedListener.onVideoSizeChanged(mediaPlayer, i10, i11);
            }
        }
    }

    public class i implements MediaPlayer.OnVideoSizeChangedListener {
        float Code = 0.0f;
        float V = 0.0f;

        public i() {
        }

        public void Code(int i10, int i11) {
            ex.V(BaseVideoView.V, "video size changed - w: %d h: %d", Integer.valueOf(i10), Integer.valueOf(i11));
            if (i10 == 0 || i11 == 0) {
                return;
            }
            BaseVideoView baseVideoView = BaseVideoView.this;
            baseVideoView.f20416m = i10;
            baseVideoView.f20417n = i11;
            float f10 = (i10 * 1.0f) / i11;
            float fAbs = Math.abs(f10 - this.Code);
            if (ex.Code()) {
                ex.Code(BaseVideoView.V, "video ratio: %f oldRatio: %f diff: %f", Float.valueOf(f10), Float.valueOf(this.Code), Float.valueOf(fAbs));
            }
            this.Code = f10;
            if (BaseVideoView.this.E) {
                if (fAbs > 0.01f) {
                    BaseVideoView.this.setRatio(Float.valueOf(f10));
                    BaseVideoView.this.requestLayout();
                    return;
                }
                return;
            }
            int width = BaseVideoView.this.getWidth();
            int height = BaseVideoView.this.getHeight();
            ex.V(BaseVideoView.V, "resizeVideo view width: %d height: %d", Integer.valueOf(width), Integer.valueOf(height));
            if (height == 0 || width == 0) {
                return;
            }
            float f11 = (width * 1.0f) / height;
            float fAbs2 = Math.abs(f11 - this.V);
            if (ex.Code()) {
                ex.Code(BaseVideoView.V, "view ratio: %f oldRatio: %f diff: %f", Float.valueOf(f11), Float.valueOf(this.V), Float.valueOf(fAbs2));
            }
            this.V = f11;
            if (fAbs2 > 0.01f) {
                BaseVideoView.this.Code(f10, f11, width, height);
            }
        }

        @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
        public void onVideoSizeChanged(MediaPlayer mediaPlayer, final int i10, final int i11) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.i.1
                @Override // java.lang.Runnable
                public void run() {
                    i.this.Code(i10, i11);
                }
            });
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public BaseVideoView(Context context) {
        super(context);
        this.Code = new fm() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                BaseVideoView.this.j();
            }
        };
        this.I = 0;
        this.C = new CopyOnWriteArraySet();
        this.S = new CopyOnWriteArraySet();
        this.F = new CopyOnWriteArraySet();
        this.D = new CopyOnWriteArraySet();
        this.L = new CopyOnWriteArraySet();
        this.f20403a = new CopyOnWriteArraySet();
        this.f20419p = new CopyOnWriteArraySet();
        this.f20420q = new CopyOnWriteArraySet();
        this.f20421r = new CopyOnWriteArraySet();
        this.f20422s = true;
        this.f20423t = false;
        this.u = false;
        this.f20427y = new SparseBooleanArray(3);
        this.A = false;
        this.j = 1;
        this.E = true;
        this.f20414k = true;
        this.G = false;
        this.J = new f(this.Code);
        this.f20418o = new i();
        this.M = new fk() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                BaseVideoView.this.V(i10, i11);
                BaseVideoView.this.Code(i10, i11);
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (BaseVideoView.this.u) {
                    BaseVideoView.this.setKeepScreenOn(true);
                }
                BaseVideoView.this.Code();
                BaseVideoView.this.I(i10);
                BaseVideoView.this.Code(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.n();
                BaseVideoView.this.B(i10);
                BaseVideoView.this.I(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.n();
                BaseVideoView.this.Z(i10);
                BaseVideoView.this.V(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.C(i10);
                if (BaseVideoView.this.C()) {
                    return;
                }
                BaseVideoView.this.n();
                BaseVideoView.this.Z(bVar, i10);
            }
        };
        this.N = new fg() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.3
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                BaseVideoView.this.h();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
                BaseVideoView.this.V(i10);
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                BaseVideoView.this.i();
            }
        };
        this.O = new fh() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                BaseVideoView.this.n();
                BaseVideoView.this.Code(i10, i11, i12);
                BaseVideoView.this.Code(bVar, i10, i11, i12);
            }
        };
        this.P = new fl() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                BaseVideoView.this.G = true;
                BaseVideoView.this.l();
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                BaseVideoView.this.G = false;
                BaseVideoView.this.m();
            }
        };
        this.Q = new fi() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.6
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                BaseVideoView.this.S(i10);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
                BaseVideoView.this.F(i10);
            }
        };
        this.R = new d(this.M);
        this.T = new a(this.N);
        this.U = new b(this.O);
        this.W = new e(this.P);
        this.f20404aa = new c(this.Q);
        this.f20405ab = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    BaseVideoView.this.k();
                } else {
                    BaseVideoView.this.V(al.I(context2));
                }
            }
        };
        V(context);
    }

    @com.huawei.openalliance.ad.annotations.b
    public BaseVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.Code = new fm() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                BaseVideoView.this.j();
            }
        };
        this.I = 0;
        this.C = new CopyOnWriteArraySet();
        this.S = new CopyOnWriteArraySet();
        this.F = new CopyOnWriteArraySet();
        this.D = new CopyOnWriteArraySet();
        this.L = new CopyOnWriteArraySet();
        this.f20403a = new CopyOnWriteArraySet();
        this.f20419p = new CopyOnWriteArraySet();
        this.f20420q = new CopyOnWriteArraySet();
        this.f20421r = new CopyOnWriteArraySet();
        this.f20422s = true;
        this.f20423t = false;
        this.u = false;
        this.f20427y = new SparseBooleanArray(3);
        this.A = false;
        this.j = 1;
        this.E = true;
        this.f20414k = true;
        this.G = false;
        this.J = new f(this.Code);
        this.f20418o = new i();
        this.M = new fk() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                BaseVideoView.this.V(i10, i11);
                BaseVideoView.this.Code(i10, i11);
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (BaseVideoView.this.u) {
                    BaseVideoView.this.setKeepScreenOn(true);
                }
                BaseVideoView.this.Code();
                BaseVideoView.this.I(i10);
                BaseVideoView.this.Code(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.n();
                BaseVideoView.this.B(i10);
                BaseVideoView.this.I(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.n();
                BaseVideoView.this.Z(i10);
                BaseVideoView.this.V(bVar, i10);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                BaseVideoView.this.C(i10);
                if (BaseVideoView.this.C()) {
                    return;
                }
                BaseVideoView.this.n();
                BaseVideoView.this.Z(bVar, i10);
            }
        };
        this.N = new fg() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.3
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                BaseVideoView.this.h();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
                BaseVideoView.this.V(i10);
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                BaseVideoView.this.i();
            }
        };
        this.O = new fh() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                BaseVideoView.this.n();
                BaseVideoView.this.Code(i10, i11, i12);
                BaseVideoView.this.Code(bVar, i10, i11, i12);
            }
        };
        this.P = new fl() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                BaseVideoView.this.G = true;
                BaseVideoView.this.l();
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                BaseVideoView.this.G = false;
                BaseVideoView.this.m();
            }
        };
        this.Q = new fi() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.6
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                BaseVideoView.this.S(i10);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
                BaseVideoView.this.F(i10);
            }
        };
        this.R = new d(this.M);
        this.T = new a(this.N);
        this.U = new b(this.O);
        this.W = new e(this.P);
        this.f20404aa = new c(this.Q);
        this.f20405ab = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    BaseVideoView.this.k();
                } else {
                    BaseVideoView.this.V(al.I(context2));
                }
            }
        };
        V(context);
    }

    public BaseVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.Code = new fm() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                BaseVideoView.this.j();
            }
        };
        this.I = 0;
        this.C = new CopyOnWriteArraySet();
        this.S = new CopyOnWriteArraySet();
        this.F = new CopyOnWriteArraySet();
        this.D = new CopyOnWriteArraySet();
        this.L = new CopyOnWriteArraySet();
        this.f20403a = new CopyOnWriteArraySet();
        this.f20419p = new CopyOnWriteArraySet();
        this.f20420q = new CopyOnWriteArraySet();
        this.f20421r = new CopyOnWriteArraySet();
        this.f20422s = true;
        this.f20423t = false;
        this.u = false;
        this.f20427y = new SparseBooleanArray(3);
        this.A = false;
        this.j = 1;
        this.E = true;
        this.f20414k = true;
        this.G = false;
        this.J = new f(this.Code);
        this.f20418o = new i();
        this.M = new fk() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i11, int i12) {
                BaseVideoView.this.V(i11, i12);
                BaseVideoView.this.Code(i11, i12);
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11) {
                if (BaseVideoView.this.u) {
                    BaseVideoView.this.setKeepScreenOn(true);
                }
                BaseVideoView.this.Code();
                BaseVideoView.this.I(i11);
                BaseVideoView.this.Code(bVar, i11);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i11) {
                BaseVideoView.this.n();
                BaseVideoView.this.B(i11);
                BaseVideoView.this.I(bVar, i11);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i11) {
                BaseVideoView.this.n();
                BaseVideoView.this.Z(i11);
                BaseVideoView.this.V(bVar, i11);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i11) {
                BaseVideoView.this.C(i11);
                if (BaseVideoView.this.C()) {
                    return;
                }
                BaseVideoView.this.n();
                BaseVideoView.this.Z(bVar, i11);
            }
        };
        this.N = new fg() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.3
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                BaseVideoView.this.h();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i11) {
                BaseVideoView.this.V(i11);
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                BaseVideoView.this.i();
            }
        };
        this.O = new fh() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11, int i12, int i13) {
                BaseVideoView.this.n();
                BaseVideoView.this.Code(i11, i12, i13);
                BaseVideoView.this.Code(bVar, i11, i12, i13);
            }
        };
        this.P = new fl() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                BaseVideoView.this.G = true;
                BaseVideoView.this.l();
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                BaseVideoView.this.G = false;
                BaseVideoView.this.m();
            }
        };
        this.Q = new fi() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.6
            @Override // com.huawei.hms.ads.fi
            public void Code(int i11) {
                BaseVideoView.this.S(i11);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i11) {
                BaseVideoView.this.F(i11);
            }
        };
        this.R = new d(this.M);
        this.T = new a(this.N);
        this.U = new b(this.O);
        this.W = new e(this.P);
        this.f20404aa = new c(this.Q);
        this.f20405ab = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                ConnectivityManager connectivityManager;
                if (!TextUtils.equals("android.net.conn.CONNECTIVITY_CHANGE", intent.getAction()) || (connectivityManager = (ConnectivityManager) context2.getSystemService("connectivity")) == null) {
                    return;
                }
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    BaseVideoView.this.k();
                } else {
                    BaseVideoView.this.V(al.I(context2));
                }
            }
        };
        V(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B(int i10) {
        Iterator<fn> it = this.f20420q.iterator();
        while (it.hasNext()) {
            it.next().I(getContentId(), getCurrentVideoUrl(), i10);
        }
        Iterator<fn> it2 = this.f20419p.iterator();
        while (it2.hasNext()) {
            it2.next().I(getContentId(), getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C(int i10) {
        Iterator<fn> it = this.f20420q.iterator();
        while (it.hasNext()) {
            it.next().Z(getContentId(), getCurrentVideoUrl(), i10);
        }
        Iterator<fn> it2 = this.f20419p.iterator();
        while (it2.hasNext()) {
            it2.next().Z(getContentId(), getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean C() {
        String nextVideoUrl;
        int i10 = this.f20426x + 1;
        if (!this.f20427y.get(i10) || (nextVideoUrl = getNextVideoUrl()) == null) {
            ex.V(V, "no next player to switch, current: %d", Integer.valueOf(this.f20426x));
            return false;
        }
        this.f20424v = nextVideoUrl;
        this.f20410f = Code(getNextPlayerAgent());
        if (!TextUtils.equals(nextVideoUrl, this.f20409e.F())) {
            this.f20409e.Z(nextVideoUrl);
        }
        if (this.G) {
            this.f20409e.D();
        } else {
            this.f20409e.L();
        }
        this.f20409e.V();
        this.f20426x = i10;
        ex.V(V, "switch to next player [%d] and play", Integer.valueOf(i10));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code() {
        String nextVideoUrl = getNextVideoUrl();
        if (nextVideoUrl == null) {
            ex.V(V, "no next video url need to prepare, current: %d", Integer.valueOf(this.f20426x));
            return;
        }
        int i10 = this.f20426x + 1;
        if (this.f20427y.get(i10)) {
            ex.V(V, "player for url %d is already set", Integer.valueOf(i10));
            return;
        }
        ex.V(V, "prepare to set next player[%d]", Integer.valueOf(i10));
        com.huawei.openalliance.ad.media.b nextPlayerAgent = getNextPlayerAgent();
        nextPlayerAgent.Z(nextVideoUrl);
        nextPlayerAgent.I();
        this.f20427y.put(i10, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, int i11) {
        Iterator<fk> it = this.S.iterator();
        while (it.hasNext()) {
            it.next().Code(i10, i11);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, int i11, int i12) {
        Iterator<fn> it = this.f20419p.iterator();
        while (it.hasNext()) {
            it.next().Code(getContentId(), getCurrentVideoUrl(), i10, i11, i12);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Iterator<fk> it = this.S.iterator();
        while (it.hasNext()) {
            it.next().Code(bVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
        Iterator<fh> it = this.L.iterator();
        while (it.hasNext()) {
            it.next().Code(bVar, i10, i11, i12);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void F(int i10) {
        Iterator<fi> it = this.f20403a.iterator();
        while (it.hasNext()) {
            it.next().V(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I(int i10) {
        Iterator<fn> it = this.f20420q.iterator();
        while (it.hasNext()) {
            it.next().Code(getContentId(), getCurrentVideoUrl(), i10);
        }
        Iterator<fn> it2 = this.f20419p.iterator();
        while (it2.hasNext()) {
            it2.next().Code(getContentId(), getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Iterator<fk> it = this.S.iterator();
        while (it.hasNext()) {
            it.next().I(bVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S(int i10) {
        Iterator<fi> it = this.f20403a.iterator();
        while (it.hasNext()) {
            it.next().Code(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(int i10) {
        Iterator<fg> it = this.F.iterator();
        while (it.hasNext()) {
            it.next().Code(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(int i10, int i11) {
        Iterator<fn> it = this.f20420q.iterator();
        while (it.hasNext()) {
            it.next().Code(getContentId(), getCurrentVideoUrl(), i10, i11);
        }
        Iterator<fn> it2 = this.f20419p.iterator();
        while (it2.hasNext()) {
            it2.next().Code(getContentId(), getCurrentVideoUrl(), i10, i11);
        }
    }

    private void V(Context context) {
        setBackgroundColor(-16777216);
        Code(context);
        this.B = HiAd.Code(context).V();
        setMediaPlayerAgent(new com.huawei.openalliance.ad.media.b(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Iterator<fk> it = this.S.iterator();
        while (it.hasNext()) {
            it.next().V(bVar, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(boolean z10) {
        if (ex.Code()) {
            ex.Code(V, "notifyNetworkConnectedOrChanged wifi: %s", Boolean.valueOf(z10));
        }
        Iterator<com.huawei.openalliance.ad.views.e> it = this.C.iterator();
        while (it.hasNext()) {
            it.next().Code(z10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z(int i10) {
        Iterator<fn> it = this.f20420q.iterator();
        while (it.hasNext()) {
            it.next().V(getContentId(), getCurrentVideoUrl(), i10);
        }
        Iterator<fn> it2 = this.f20419p.iterator();
        while (it2.hasNext()) {
            it2.next().V(getContentId(), getCurrentVideoUrl(), i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Iterator<fk> it = this.S.iterator();
        while (it.hasNext()) {
            it.next().Z(bVar, i10);
        }
    }

    private String getCurrentVideoUrl() {
        if (this.f20426x < getVideoFileUrlArrayLength()) {
            return this.f20425w[this.f20426x];
        }
        return null;
    }

    private com.huawei.openalliance.ad.media.b getNextPlayerAgent() {
        if (this.f20410f == null) {
            com.huawei.openalliance.ad.media.b bVar = new com.huawei.openalliance.ad.media.b(getContext());
            this.f20410f = bVar;
            bVar.c();
        }
        return this.f20410f;
    }

    private String getNextVideoUrl() {
        int i10 = this.f20426x + 1;
        if (i10 < getVideoFileUrlArrayLength()) {
            return this.f20425w[i10];
        }
        return null;
    }

    private int getVideoFileUrlArrayLength() {
        String[] strArr = this.f20425w;
        if (strArr != null) {
            return strArr.length;
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        Iterator<fg> it = this.F.iterator();
        while (it.hasNext()) {
            it.next().Code();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        Iterator<fg> it = this.F.iterator();
        while (it.hasNext()) {
            it.next().V();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        Iterator<fm> it = this.f20421r.iterator();
        while (it.hasNext()) {
            it.next().Code();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        if (ex.Code()) {
            ex.Code(V, "notifyNetworkDisconnected");
        }
        Iterator<com.huawei.openalliance.ad.views.e> it = this.C.iterator();
        while (it.hasNext()) {
            it.next().Z();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        Iterator<fl> it = this.D.iterator();
        while (it.hasNext()) {
            it.next().Code();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m() {
        Iterator<fl> it = this.D.iterator();
        while (it.hasNext()) {
            it.next().V();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n() {
        if (this.u) {
            setKeepScreenOn(false);
        }
    }

    public void B() {
        TextureView textureView = this.f20406b;
        if (textureView != null) {
            textureView.setSurfaceTextureListener(null);
            ViewParent parent = this.f20406b.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(this.f20406b);
            }
            TextureView textureView2 = new TextureView(getContext());
            this.f20406b = textureView2;
            textureView2.setSurfaceTextureListener(this);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(13);
            addView(this.f20406b, layoutParams);
        }
    }

    public com.huawei.openalliance.ad.media.b Code(com.huawei.openalliance.ad.media.b bVar) {
        if (bVar == null) {
            ex.I(V, "no agent to switch");
            return null;
        }
        com.huawei.openalliance.ad.media.b bVar2 = this.f20409e;
        if (bVar2 != null) {
            bVar2.V(this.R);
            bVar2.V(this.T);
            bVar2.V(this.U);
            bVar2.V(this.W);
            bVar2.I(this.J);
            bVar2.V(this.f20404aa);
            bVar2.Code((Surface) null);
        }
        bVar.Code(this.R);
        bVar.Code(this.T);
        bVar.Code(this.U);
        bVar.Code(this.W);
        bVar.V(this.J);
        bVar.Code(this.f20404aa);
        bVar.Code(this.H);
        bVar.Z(this.I);
        Surface surface = this.f20411g;
        if (surface != null) {
            bVar.Code(surface);
        }
        this.f20409e = bVar;
        return bVar2;
    }

    public void Code(float f10) {
        ex.V(V, "unmute, volume: %s", Float.valueOf(f10));
        this.f20409e.V(f10);
    }

    public void Code(float f10, float f11, int i10, int i11) {
        Matrix matrix;
        float f12;
        float f13 = 1.0f;
        float f14 = (i10 * 1.0f) / 2.0f;
        float f15 = (i11 * 1.0f) / 2.0f;
        int i12 = this.j;
        if (i12 == 1) {
            ex.V(V, "set video scale mode as fit");
            matrix = new Matrix();
            matrix.setScale(1.0f, 1.0f, f14, f15);
        } else {
            if (i12 != 2) {
                return;
            }
            String str = V;
            ex.V(str, "set video scale mode as fit with cropping");
            if (f11 < f10) {
                f13 = f10 / f11;
                f12 = 1.0f;
            } else {
                f12 = f11 / f10;
            }
            ex.Code(str, "calculateScaleMatrix scaleX: %s scaleY: %s pivotPointX: %s pivotPointY: %s", Float.valueOf(f13), Float.valueOf(f12), Float.valueOf(f14), Float.valueOf(f15));
            matrix = new Matrix();
            matrix.setScale(f13, f12, f14, f15);
        }
        this.f20406b.setTransform(matrix);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(int i10) {
        this.f20409e.Code(i10);
    }

    public void Code(Context context) {
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fg fgVar) {
        if (fgVar == null) {
            return;
        }
        this.F.add(fgVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fh fhVar) {
        if (fhVar == null) {
            return;
        }
        this.L.add(fhVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fi fiVar) {
        if (fiVar == null) {
            return;
        }
        this.f20403a.add(fiVar);
    }

    public void Code(fj fjVar) {
        com.huawei.openalliance.ad.media.b bVar = this.f20409e;
        if (bVar != null) {
            bVar.I(fjVar);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fk fkVar) {
        if (fkVar == null) {
            return;
        }
        this.S.add(fkVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fl flVar) {
        if (flVar == null) {
            return;
        }
        this.D.add(flVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fm fmVar) {
        if (fmVar == null) {
            return;
        }
        this.f20421r.add(fmVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fn fnVar) {
        if (fnVar != null) {
            this.f20419p.add(fnVar);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(com.huawei.openalliance.ad.views.e eVar) {
        if (eVar == null) {
            return;
        }
        this.C.add(eVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(boolean z10) {
        if (this.f20423t) {
            ex.I(V, "play action is not performed - view paused");
            return;
        }
        ex.V(V, "play auto: %s surfaceAvailable: %s standalone: %s url: %s", Boolean.valueOf(z10), Boolean.valueOf(this.f20408d), Boolean.valueOf(this.f20422s), bf.Code(this.f20424v));
        if (!this.f20408d) {
            this.f20407c = true;
            this.f20413i = z10;
            return;
        }
        Surface surface = this.f20411g;
        if (surface != null) {
            this.f20409e.Code(surface);
        }
        if (this.f20422s) {
            this.f20409e.V();
        } else if (z10) {
            this.B.Code(this.f20424v, this.f20409e);
        } else {
            this.B.V(this.f20424v, this.f20409e);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void D() {
        ex.V(V, "stop standalone " + this.f20422s);
        this.f20407c = false;
        if (this.f20422s) {
            this.f20409e.Code();
        } else {
            this.B.I(this.f20424v, this.f20409e);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void F() {
        Code(false);
    }

    public void I(int i10, int i11) {
        this.f20409e.V(i10, i11);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(fn fnVar) {
        if (fnVar != null) {
            this.f20420q.add(fnVar);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void L() {
        ex.V(V, "pause standalone " + this.f20422s);
        this.f20407c = false;
        if (this.f20422s) {
            this.f20409e.Z();
        } else {
            this.B.Z(this.f20424v, this.f20409e);
        }
    }

    public void S() {
        ex.V(V, "resetVideoView");
        if (this.f20409e.d() <= 1) {
            this.f20409e.Code((Surface) null);
            this.f20409e.b();
        }
        com.huawei.openalliance.ad.media.b bVar = this.f20410f;
        if (bVar != null) {
            bVar.Code((Surface) null);
            this.f20410f.b();
        }
        Surface surface = this.f20411g;
        if (surface != null) {
            surface.release();
            this.f20411g = null;
        }
        SurfaceTexture surfaceTexture = this.f20412h;
        if (surfaceTexture != null) {
            surfaceTexture.release();
        }
        this.f20412h = null;
        this.f20407c = false;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fg fgVar) {
        if (fgVar == null) {
            return;
        }
        this.F.remove(fgVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fh fhVar) {
        if (fhVar == null) {
            return;
        }
        this.L.remove(fhVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fi fiVar) {
        if (fiVar == null) {
            return;
        }
        this.f20403a.remove(fiVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fk fkVar) {
        if (fkVar == null) {
            return;
        }
        this.S.remove(fkVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fl flVar) {
        if (flVar == null) {
            return;
        }
        this.D.remove(flVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fm fmVar) {
        if (fmVar == null) {
            return;
        }
        this.f20421r.remove(fmVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fn fnVar) {
        if (fnVar != null) {
            this.f20419p.remove(fnVar);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(com.huawei.openalliance.ad.views.e eVar) {
        if (eVar == null) {
            return;
        }
        this.C.remove(eVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Z(fn fnVar) {
        if (fnVar != null) {
            this.f20420q.remove(fnVar);
        }
    }

    @Override // com.huawei.openalliance.ad.views.AutoScaleSizeRelativeLayout
    public boolean Z() {
        return this.A;
    }

    @com.huawei.openalliance.ad.annotations.b
    public boolean a() {
        return this.f20409e.S();
    }

    @com.huawei.openalliance.ad.annotations.b
    public void b() {
        ex.V(V, "mute");
        this.f20409e.D();
    }

    @com.huawei.openalliance.ad.annotations.b
    public void c() {
        ex.V(V, "unmute");
        this.f20409e.L();
    }

    public void d() {
        g gVar = this.f20428z;
        if (gVar != null) {
            gVar.I();
        }
    }

    public void destroyView() {
        this.f20409e.I(this.f20415l);
        if (!this.f20422s) {
            this.B.Code(this.f20409e);
        }
        this.f20409e.a();
        com.huawei.openalliance.ad.media.b bVar = this.f20410f;
        if (bVar != null) {
            bVar.a();
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void e() {
        this.f20409e.I();
    }

    public void f() {
        com.huawei.openalliance.ad.media.b bVar = this.f20409e;
        if (bVar != null) {
            bVar.a();
        }
    }

    public String getContentId() {
        return this.K;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int getCurrentPosition() {
        return this.f20409e.B();
    }

    @com.huawei.openalliance.ad.annotations.b
    public com.huawei.openalliance.ad.media.c getCurrentState() {
        return this.f20409e.C();
    }

    public com.huawei.openalliance.ad.media.b getMediaPlayerAgent() {
        return this.f20409e;
    }

    public com.huawei.openalliance.ad.media.c getMediaState() {
        com.huawei.openalliance.ad.media.b bVar = this.f20409e;
        if (bVar == null) {
            return null;
        }
        return bVar.C();
    }

    public int getVideoHeight() {
        return this.f20417n;
    }

    public int getVideoWidth() {
        return this.f20416m;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (!isHardwareAccelerated()) {
            ex.Z(V, "hardware acceleration is off");
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
        HiAd.Code(getContext()).Code(this.f20405ab, intentFilter);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        String str;
        String str2;
        super.onDetachedFromWindow();
        try {
            HiAd.Code(getContext()).Code(this.f20405ab);
        } catch (IllegalStateException unused) {
            str = V;
            str2 = "unregisterReceiver IllegalArgumentException";
            ex.I(str, str2);
        } catch (Exception unused2) {
            str = V;
            str2 = "unregisterReceiver Exception";
            ex.I(str, str2);
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i10, int i11) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        return false;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i10, int i11) {
        if (ex.Code()) {
            ex.Code(V, "onSurfaceTextureSizeChanged width: %d height: %d", Integer.valueOf(i10), Integer.valueOf(i11));
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseVideoView.7
            @Override // java.lang.Runnable
            public void run() {
                BaseVideoView baseVideoView = BaseVideoView.this;
                baseVideoView.f20418o.Code(baseVideoView.f20416m, baseVideoView.f20417n);
            }
        });
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
        this.f20423t = true;
        this.f20409e.e();
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
        this.f20423t = false;
    }

    public void setAudioFocusType(int i10) {
        this.I = i10;
        this.f20409e.Z(i10);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setAutoScaleResizeLayoutOnVideoSizeChange(boolean z10) {
        this.E = z10;
    }

    public void setContentId(String str) {
        this.K = str;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setDefaultDuration(int i10) {
        this.f20409e.V(i10);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setMediaPlayerAgent(com.huawei.openalliance.ad.media.b bVar) {
        if (bVar == null) {
            return;
        }
        bVar.c();
        com.huawei.openalliance.ad.media.b bVarCode = Code(bVar);
        if (bVarCode != null) {
            bVarCode.a();
        }
    }

    public void setMediaPlayerReleaseListener(fj fjVar) {
        com.huawei.openalliance.ad.media.b bVar = this.f20409e;
        if (bVar != null) {
            bVar.Code(fjVar);
        }
    }

    public void setMuteOnlyOnLostAudioFocus(boolean z10) {
        this.H = z10;
        this.f20409e.Code(z10);
    }

    public void setNeedPauseOnSurfaceDestory(boolean z10) {
        this.f20414k = z10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setPreferStartPlayTime(int i10) {
        this.f20409e.I(i10);
    }

    public void setRemediate(boolean z10) {
        this.A = z10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setScreenOnWhilePlaying(boolean z10) {
        this.u = z10;
        setKeepScreenOn(z10 && getCurrentState().Code(com.huawei.openalliance.ad.media.e.PLAYING));
    }

    public void setSoundVolume(float f10) {
        this.f20409e.Code(f10);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setStandalone(boolean z10) {
        this.f20422s = z10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setSurfaceListener(g gVar) {
        this.f20428z = gVar;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setVideoFileUrl(String str) {
        setVideoFileUrls(new String[]{str});
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setVideoFileUrls(String[] strArr) {
        String[] strArr2 = strArr != null ? (String[]) Arrays.copyOf(strArr, strArr.length) : null;
        this.f20425w = strArr2;
        this.f20426x = 0;
        this.f20427y.clear();
        if (strArr2 == null || strArr2.length <= 0) {
            this.f20424v = null;
            ex.I(V, "setVideoFileUrls - url array is empty");
        } else {
            ex.V(V, "setVideoFileUrls - size: %d", Integer.valueOf(strArr2.length));
            String str = strArr2[this.f20426x];
            this.f20424v = str;
            this.f20409e.Z(str);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void setVideoScaleMode(int i10) {
        if (i10 != 1 && i10 != 2) {
            throw new IllegalArgumentException(r.f(i10, "Not supported video scale mode: "));
        }
        this.j = i10;
    }
}
