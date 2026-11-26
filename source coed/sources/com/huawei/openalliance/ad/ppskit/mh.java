package com.huawei.openalliance.ad.ppskit;

import a9.a;
import android.annotation.SuppressLint;
import android.content.Context;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.view.Surface;
import androidx.transition.j;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.unity3d.services.core.device.MimeTypes;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.concurrent.Callable;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public class mh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f16817a = 200;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16818b = "PPS-thread_media_player_ctrl";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final com.huawei.openalliance.ad.ppskit.utils.av f16819c = new com.huawei.openalliance.ad.ppskit.utils.av(f16818b);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16820d = "MediaPlayerAgent";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f16821e = -10000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f16822f = -1004;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f16823g = 20;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f16824h = 805;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f16825i = 804;
    private static final int j = 300;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f16826k = 2;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final int f16827m = 100;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final int f16828n = 0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f16829o = "progress_task";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final int f16830p = 100;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final int f16831q = 0;
    private int B;
    private AudioManager H;
    private Object N;
    private WeakReference<Surface> O;
    private int P;
    private Context R;
    private MediaPlayer.OnVideoSizeChangedListener Y;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private MediaPlayer f16839l;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private volatile String f16842t;
    private boolean u;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int f16847z;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f16840r = 0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f16843v = false;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f16844w = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f16845x = false;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f16846y = 0;
    private String A = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
    private final mi C = new mi();
    private final byte[] D = new byte[0];
    private final byte[] E = new byte[0];
    private final byte[] F = new byte[0];
    private int G = 0;
    private boolean I = false;
    private boolean J = false;
    private int K = 0;
    private boolean L = false;
    private volatile int M = 0;
    private boolean Q = false;
    private final CopyOnWriteArraySet<nk> S = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<nh> T = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<ni> U = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<nl> V = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<nj> W = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<nm> X = new CopyOnWriteArraySet<>();
    private MediaPlayer.OnCompletionListener Z = new MediaPlayer.OnCompletionListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.1
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            if (mh.this.C.a(mi.a.ERROR)) {
                return;
            }
            mi miVar = mh.this.C;
            mi.a aVar = mi.a.PLAYBACK_COMPLETED;
            if (miVar.a(aVar)) {
                return;
            }
            mh.this.C.c(aVar);
            int currentPosition = mediaPlayer.getCurrentPosition();
            int iV = mh.this.v();
            lw.b(mh.f16820d, "onCompletion " + currentPosition + " duration: " + iV);
            int iMax = Math.max(currentPosition, iV);
            mh.this.b(100, iMax);
            mh.this.e(iMax);
            mh.this.D();
            mh.i(mh.this.f16841s);
            mh.this.f16846y = 0;
            mh.this.G = 0;
        }
    };

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private MediaPlayer.OnInfoListener f16832aa = new MediaPlayer.OnInfoListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.12
        @Override // android.media.MediaPlayer.OnInfoListener
        public boolean onInfo(MediaPlayer mediaPlayer, int i10, int i11) {
            lw.b(mh.f16820d, "onInfo what: %d extra: %d", Integer.valueOf(i10), Integer.valueOf(i11));
            if (i10 != 3) {
                if (i10 == 701) {
                    mh.this.B();
                } else if (i10 != 702) {
                    if (i10 == 804 || i10 == mh.f16824h) {
                        mh.this.c(i10, i11);
                    }
                }
                return true;
            }
            mh.this.C();
            mh.this.D();
            return true;
        }
    };

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private MediaPlayer.OnPreparedListener f16833ab = new MediaPlayer.OnPreparedListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.23
        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            lw.b(mh.f16820d, "onPrepared");
            mh.this.f16844w = false;
            if (mh.this.f16845x || mh.this.C.b(mi.a.PREPARING)) {
                mh.this.C.c(mi.a.PREPARED);
                mh mhVar = mh.this;
                mhVar.j(mhVar.v());
                return;
            }
            try {
                mediaPlayer.setOnInfoListener(mh.this.f16832aa);
                mh.this.C.c(mi.a.PREPARED);
                mediaPlayer.start();
                if (Build.VERSION.SDK_INT >= 26) {
                    mediaPlayer.seekTo(mh.this.B, 3);
                } else {
                    mediaPlayer.seekTo(mh.this.B);
                }
                mh.this.C.c(mi.a.PLAYING);
                if (lw.a()) {
                    lw.a(mh.f16820d, "seek to prefer pos: %d", Integer.valueOf(mh.this.B));
                }
                mh.this.g(mediaPlayer.getCurrentPosition());
                mh mhVar2 = mh.this;
                mhVar2.j(mhVar2.v());
                mh.this.G();
            } catch (IllegalStateException unused) {
                lw.c(mh.f16820d, "onPrepared - IllegalStateException");
                mh.this.C.c(mi.a.ERROR);
                mh.this.a(0, -1, -1);
            }
        }
    };

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private MediaPlayer.OnErrorListener f16834ac = new MediaPlayer.OnErrorListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.34
        @Override // android.media.MediaPlayer.OnErrorListener
        public boolean onError(MediaPlayer mediaPlayer, int i10, int i11) {
            lw.c(mh.f16820d, "onError - what: %d extra: %d currentState: %s - agent: %s", Integer.valueOf(i10), Integer.valueOf(i11), mh.this.C, mh.this);
            mh.this.D();
            mi miVar = mh.this.C;
            mi.a aVar = mi.a.ERROR;
            if (miVar.a(aVar)) {
                return true;
            }
            mh.this.C.c(aVar);
            mh.this.a(mediaPlayer.getCurrentPosition(), i10, i11);
            return true;
        }
    };

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private MediaPlayer.OnBufferingUpdateListener f16835ad = new MediaPlayer.OnBufferingUpdateListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.36
        @Override // android.media.MediaPlayer.OnBufferingUpdateListener
        public void onBufferingUpdate(MediaPlayer mediaPlayer, int i10) {
            if (mh.this.C.a()) {
                if (i10 < 0) {
                    i10 = 0;
                }
                if (i10 > 100) {
                    i10 = 100;
                }
                mh.this.f(i10);
            }
        }
    };

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private Callable<Boolean> f16836ae = new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.mh.5
        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Boolean call() {
            return Boolean.valueOf(mh.this.x());
        }
    };

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private Runnable f16837af = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.29
        @Override // java.lang.Runnable
        public void run() {
            int iV;
            mh.i(mh.this.f16841s);
            if (mh.this.C.b(mi.a.PREPARING) && mh.this.C.b(mi.a.PLAYING) && mh.this.C.b(mi.a.PREPARED)) {
                return;
            }
            int iE = mh.this.e();
            if (mh.this.S.size() > 0 && (iV = mh.this.v()) > 0) {
                int iCeil = (int) Math.ceil((iE * 100.0f) / iV);
                if (iCeil > 100) {
                    iCeil = 100;
                }
                mh.this.b(iCeil, iE);
                if (iE >= iV) {
                    mh.y(mh.this);
                    if (mh.this.G > 2) {
                        lw.b(mh.f16820d, "reach end count exceeds");
                        mh.this.Z.onCompletion(mh.this.p());
                        return;
                    }
                }
            }
            if (mh.this.u && mh.this.T.size() > 0 && mh.this.G == 0) {
                if (Math.abs(iE - mh.this.f16846y) < 100) {
                    mh.this.B();
                } else {
                    mh.this.D();
                    mh.this.f16846y = iE;
                }
            }
            mh.b(mh.this.f16837af, mh.this.f16841s, 200L);
        }
    };

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private AudioManager.OnAudioFocusChangeListener f16838ag = new AudioManager.OnAudioFocusChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.mh.35
        /* JADX INFO: Access modifiers changed from: private */
        public void a() {
            if (mh.this.Q) {
                lw.b(mh.f16820d, "handleAudioFocusLoss muteOnlyOnLostAudioFocus: " + mh.this.Q);
                b();
                return;
            }
            boolean zX = mh.this.x();
            lw.b(mh.f16820d, "handleAudioFocusLoss isPlaying: %s", Boolean.valueOf(zX));
            if (zX) {
                mh.this.d();
                mh.this.I = true;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void b() {
            lw.b(mh.f16820d, "handleAudioFocusLossTransientCanDuck soundMuted: " + mh.this.L);
            if (mh.this.L) {
                return;
            }
            mh.this.z();
            mh.this.J = true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void c() {
            lw.b(mh.f16820d, "handleAudioFocusGain - muteOnlyOnLostAudioFocus: " + mh.this.Q);
            if (mh.this.Q) {
                if (mh.this.J) {
                    mh.this.A();
                }
            } else {
                if (mh.this.K == -2 || mh.this.K == -1) {
                    if (mh.this.I) {
                        mh.this.q();
                        mh.this.I = false;
                        return;
                    }
                    return;
                }
                if (mh.this.K == -3 && mh.this.J) {
                    mh.this.A();
                }
            }
        }

        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public void onAudioFocusChange(final int i10) {
            mh.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.35.1
                @Override // java.lang.Runnable
                public void run() {
                    lw.b(mh.f16820d, "onAudioFocusChange %d previous: %d", Integer.valueOf(i10), Integer.valueOf(mh.this.K));
                    int i11 = i10;
                    if (i11 == -3) {
                        b();
                    } else if (i11 == -2 || i11 == -1) {
                        a();
                    } else if (i11 == 1 || i11 == 2) {
                        c();
                    }
                    mh.this.K = i10;
                }
            });
        }
    };

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f16841s = f16829o + hashCode();

    public mh(Context context) {
        this.R = context.getApplicationContext();
        this.H = (AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        f16819c.a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A() {
        d(1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B() {
        if (!this.f16843v && this.u && this.T.size() > 0) {
            if (this.C.a(mi.a.PLAYING) || this.C.a(mi.a.PREPARING)) {
                lw.b(f16820d, "notifyBufferingStart currentState: %s", this.C);
                this.f16843v = true;
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.17
                    @Override // java.lang.Runnable
                    public void run() {
                        for (nh nhVar : mh.this.T) {
                            if (nhVar != null) {
                                nhVar.a();
                            }
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C() {
        lw.b(f16820d, "notifyRenderStart");
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.18
            @Override // java.lang.Runnable
            public void run() {
                for (nm nmVar : mh.this.X) {
                    if (nmVar != null) {
                        nmVar.a();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void D() {
        if (this.f16843v && this.u) {
            this.f16843v = false;
            lw.b(f16820d, "notifyBufferingEnd currentState: %s", this.C);
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.19
                @Override // java.lang.Runnable
                public void run() {
                    for (nh nhVar : mh.this.T) {
                        if (nhVar != null) {
                            nhVar.b();
                        }
                    }
                }
            });
        }
    }

    private void E() {
        if (this.L) {
            lw.b(f16820d, "already muted, don't notify");
            return;
        }
        lw.b(f16820d, "notifyMute");
        this.L = true;
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.25
            @Override // java.lang.Runnable
            public void run() {
                for (nl nlVar : mh.this.V) {
                    if (nlVar != null) {
                        nlVar.a();
                    }
                }
            }
        });
    }

    private void F() {
        if (!this.L) {
            lw.b(f16820d, "already unmuted, don't notify");
            return;
        }
        lw.b(f16820d, "notifyUnmute");
        this.L = false;
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.26
            @Override // java.lang.Runnable
            public void run() {
                for (nl nlVar : mh.this.V) {
                    if (nlVar != null) {
                        nlVar.b();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void G() {
        i(this.f16841s);
        if (this.S.size() > 0) {
            b(this.f16837af);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void H() {
        String str;
        synchronized (this.D) {
            try {
                mi miVar = this.C;
                mi.a aVar = mi.a.END;
                if (miVar.a(aVar)) {
                    return;
                }
                this.C.c(aVar);
                lw.b(f16820d, "release - agent: %s", this);
                f16819c.b();
                I();
                MediaPlayer mediaPlayer = this.f16839l;
                try {
                    if (mediaPlayer != null) {
                        try {
                            mediaPlayer.setSurface(null);
                            this.f16839l.setOnVideoSizeChangedListener(null);
                            this.f16839l.release();
                            this.f16839l = null;
                            str = f16820d;
                        } catch (IllegalStateException unused) {
                            lw.c(f16820d, "media player reset surface IllegalStateException");
                            this.f16839l.setOnVideoSizeChangedListener(null);
                            this.f16839l.release();
                            this.f16839l = null;
                            str = f16820d;
                        }
                        lw.b(str, "release media player");
                    }
                    this.S.clear();
                    this.T.clear();
                    this.U.clear();
                    this.V.clear();
                    this.Y = null;
                } catch (Throwable th2) {
                    this.f16839l.setOnVideoSizeChangedListener(null);
                    this.f16839l.release();
                    this.f16839l = null;
                    lw.b(f16820d, "release media player");
                    throw th2;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I() {
        synchronized (this.D) {
            try {
                lw.b(f16820d, "resetInternal - agent: %s", this);
                try {
                    try {
                        if (this.f16839l != null) {
                            if (this.C.a()) {
                                int currentPosition = this.f16839l.getCurrentPosition();
                                this.f16839l.stop();
                                if (this.C.a(mi.a.PLAYBACK_COMPLETED)) {
                                    currentPosition = 0;
                                }
                                h(currentPosition);
                                b(0, 0);
                                f(0);
                            }
                            this.f16839l.reset();
                        }
                    } catch (IllegalStateException unused) {
                        lw.c(f16820d, "media player reset IllegalStateException");
                    }
                } catch (Throwable th2) {
                    lw.c(f16820d, "media player reset exception: %s", th2.getClass().getSimpleName());
                }
                this.f16846y = 0;
                this.G = 0;
                this.f16844w = false;
                this.J = false;
                this.I = false;
                this.K = 0;
                this.P = 0;
                this.C.c(mi.a.IDLE);
                D();
                i(this.f16841s);
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    private void J() {
        if (!L()) {
            lw.c(f16820d, "audio focus is not needed");
            return;
        }
        try {
            lw.b(f16820d, "requestAudioFocus");
            if (Build.VERSION.SDK_INT < 26) {
                this.H.requestAudioFocus(this.f16838ag, 3, 2);
                return;
            }
            AudioFocusRequest audioFocusRequestBuild = new AudioFocusRequest.Builder(2).setOnAudioFocusChangeListener(this.f16838ag).build();
            this.N = audioFocusRequestBuild;
            this.H.requestAudioFocus(audioFocusRequestBuild);
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "requestAudioFocus IllegalStateException");
        } catch (Exception e10) {
            d.e(e10, "requestAudioFocus ", f16820d);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void K() {
        String strConcat;
        try {
            try {
                lw.b(f16820d, "abandonAudioFocus");
                if (Build.VERSION.SDK_INT < 26) {
                    this.H.abandonAudioFocus(this.f16838ag);
                } else {
                    Object obj = this.N;
                    if (j.h(obj)) {
                        this.H.abandonAudioFocusRequest(a.c(obj));
                    }
                    this.N = null;
                }
                this.J = false;
                this.I = false;
                this.K = 0;
            } catch (IllegalStateException unused) {
                strConcat = "abandonAudioFocus IllegalStateException";
                lw.c(f16820d, strConcat);
                this.J = false;
                this.I = false;
                this.K = 0;
            } catch (Exception e10) {
                strConcat = "abandonAudioFocus ".concat(e10.getClass().getSimpleName());
                lw.c(f16820d, strConcat);
                this.J = false;
                this.I = false;
                this.K = 0;
            }
        } catch (Throwable th2) {
            this.J = false;
            this.I = false;
            this.K = 0;
            throw th2;
        }
    }

    private boolean L() {
        lw.b(f16820d, "isNeedAudioFocus type: %s soundMute: %s", Integer.valueOf(this.M), Boolean.valueOf(this.L));
        if (this.M == 0) {
            return true;
        }
        if (this.M == 2) {
            return false;
        }
        return (this.M == 1 && this.L) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int i10, final int i11, final int i12) {
        lw.b(f16820d, "notifyError playTime: %d", Integer.valueOf(i10));
        o();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.24
            @Override // java.lang.Runnable
            public void run() {
                for (ni niVar : mh.this.U) {
                    if (niVar != null) {
                        niVar.a(mh.this, i10, i11, i12);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(final int i10, final int i11) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.14
            @Override // java.lang.Runnable
            public void run() {
                for (nk nkVar : mh.this.S) {
                    if (nkVar != null) {
                        nkVar.a(i10, i11);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        if (this.C.a(mi.a.END)) {
            return;
        }
        synchronized (this.D) {
            try {
                this.Y = onVideoSizeChangedListener;
                MediaPlayer mediaPlayer = this.f16839l;
                if (mediaPlayer != null) {
                    mediaPlayer.setOnVideoSizeChangedListener(onVideoSizeChangedListener);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(Surface surface) {
        String str;
        if (this.C.a(mi.a.END)) {
            return;
        }
        if (surface != null && !surface.isValid()) {
            lw.c(f16820d, "setSurfaceInternal - surface is invalid");
            return;
        }
        if (surface == y()) {
            lw.b(f16820d, "setSurfaceInternal - pass-in surface is the same as currentSurface");
            return;
        }
        this.O = new WeakReference<>(surface);
        try {
            lw.b(f16820d, "setSurfaceInternal");
            p().setSurface(surface);
        } catch (IllegalArgumentException unused) {
            str = "setSurface IllegalArgumentException";
            lw.c(f16820d, str);
        } catch (IllegalStateException unused2) {
            str = "setSurface IllegalStateException";
            lw.c(f16820d, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Runnable runnable) {
        f16819c.a(runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Runnable runnable, String str, long j10) {
        f16819c.a(runnable, str, j10);
    }

    private void b(boolean z10) {
        if (this.C.a(mi.a.END)) {
            return;
        }
        try {
            lw.b(f16820d, "prepareMediaPlayer");
            this.C.c(mi.a.PREPARING);
            this.f16844w = true;
            p().prepareAsync();
            if (z10) {
                B();
            }
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "prepareMediaPlayer IllegalStateException");
            this.C.c(mi.a.ERROR);
            a(0, -1, -1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"InlinedApi"})
    public void c(int i10, final int i11) {
        lw.b(f16820d, "notifyVideoPictureNotPlaying");
        if (i11 < f16821e || i11 == -1004) {
            int i12 = this.P;
            if (i12 < 20) {
                this.P = i12 + 1;
                c(false);
                a();
            } else {
                c();
                this.f16834ac.onError(p(), i10, i11);
            }
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.28
            @Override // java.lang.Runnable
            public void run() {
                for (nj njVar : mh.this.W) {
                    if (njVar != null) {
                        njVar.b(i11);
                    }
                }
            }
        });
    }

    private void c(final boolean z10) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.40
            @Override // java.lang.Runnable
            public void run() {
                mh.this.d(z10);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c(float f10) {
        if (this.C.a(mi.a.END)) {
            return false;
        }
        try {
            p().setVolume(f10, f10);
            return true;
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "mute IllegalStateException");
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(float f10) {
        this.J = false;
        if (c(f10)) {
            F();
        }
        if (this.M == 1 && x()) {
            J();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(boolean z10) {
        if (this.C.a(mi.a.END) || this.C.a(mi.a.ERROR) || this.C.a(mi.a.IDLE)) {
            return;
        }
        if (this.C.a() || this.C.a(mi.a.PREPARING)) {
            try {
                MediaPlayer mediaPlayerP = p();
                int currentPosition = mediaPlayerP.getCurrentPosition();
                if (this.C.a() && !this.f16844w) {
                    mediaPlayerP.stop();
                }
                if (this.C.a(mi.a.PLAYBACK_COMPLETED)) {
                    currentPosition = 0;
                }
                h(currentPosition);
                if (z10) {
                    b(0, 0);
                }
                this.C.c(mi.a.INITIALIZED);
            } catch (IllegalStateException unused) {
                lw.c(f16820d, "stop IllegalStateException");
                this.C.c(mi.a.ERROR);
            }
        }
        this.f16846y = 0;
        this.G = 0;
        D();
        i(this.f16841s);
        lw.b(f16820d, "stop - agent: %s", this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(final int i10) {
        lw.b(f16820d, "notifyMediaCompletion playTime: %d", Integer.valueOf(i10));
        o();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.15
            @Override // java.lang.Runnable
            public void run() {
                for (nk nkVar : mh.this.S) {
                    if (nkVar != null) {
                        nkVar.d(mh.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(final int i10) {
        if (this.u) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.16
                @Override // java.lang.Runnable
                public void run() {
                    for (nh nhVar : mh.this.T) {
                        if (nhVar != null) {
                            nhVar.a(i10);
                        }
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g(final int i10) {
        lw.b(f16820d, "notifyMediaStart playTime: %d", Integer.valueOf(i10));
        J();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.20
            @Override // java.lang.Runnable
            public void run() {
                for (nk nkVar : mh.this.S) {
                    if (nkVar != null) {
                        nkVar.a(mh.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g(String str) throws jd {
        if (this.C.a(mi.a.END)) {
            return;
        }
        lw.a(f16820d, "setMediaFileUrl: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str));
        MediaPlayer mediaPlayerP = p();
        try {
            if (this.C.a()) {
                mediaPlayerP.stop();
            }
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "setMediaFileUrl stop IllegalStateException");
        } catch (Throwable th2) {
            lw.c(f16820d, "setMediaFileUrl exception: %s", th2.getClass().getSimpleName());
        }
        try {
            mediaPlayerP.reset();
            this.C.c(mi.a.IDLE);
        } catch (Throwable th3) {
            lw.c(f16820d, "mediaPlayer reset exception: %s", th3.getClass().getSimpleName());
        }
        this.f16842t = str;
        if (TextUtils.isEmpty(str)) {
            lw.c(f16820d, "media file url is empty");
            this.C.c(mi.a.ERROR);
            throw new jd("media file url is empty");
        }
        try {
            h(str);
        } catch (Exception unused2) {
            lw.c(f16820d, "setMediaFileUrl Exception");
            this.C.c(mi.a.ERROR);
            throw new jd("setMediaFileUrl Exception");
        }
    }

    private void h(final int i10) {
        lw.b(f16820d, "notifyMediaStop playTime: %d", Integer.valueOf(i10));
        o();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.21
            @Override // java.lang.Runnable
            public void run() {
                for (nk nkVar : mh.this.S) {
                    if (nkVar != null) {
                        nkVar.c(mh.this, i10);
                    }
                }
            }
        });
    }

    private void h(String str) throws IOException {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        MediaPlayer mediaPlayerP = p();
        if (Uri.parse(str).getScheme() != null) {
            if (str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14873c)) {
                str = str.substring(7);
            } else if (str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14877g)) {
                if (TextUtils.isEmpty(this.A)) {
                    this.A = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
                }
                str = im.a(this.R, this.A).c(this.R, str);
            } else if (str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14871a) || str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14872b)) {
                this.u = true;
            }
        }
        mediaPlayerP.setDataSource(str);
        mediaPlayerP.setVideoScalingMode(1);
        this.C.c(mi.a.INITIALIZED);
    }

    private void i(final int i10) {
        lw.b(f16820d, "notifyMediaPause playTime: %d", Integer.valueOf(i10));
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.22
            @Override // java.lang.Runnable
            public void run() {
                for (nk nkVar : mh.this.S) {
                    if (nkVar != null) {
                        nkVar.b(mh.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void i(String str) {
        f16819c.a(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j(final int i10) {
        lw.b(f16820d, "notifyDurationReady: %d", Integer.valueOf(i10));
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.27
            @Override // java.lang.Runnable
            public void run() {
                for (nj njVar : mh.this.W) {
                    if (njVar != null) {
                        njVar.a(i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public MediaPlayer p() {
        MediaPlayer mediaPlayer;
        synchronized (this.D) {
            try {
                if (this.f16839l == null) {
                    MediaPlayer mediaPlayer2 = new MediaPlayer();
                    mediaPlayer2.setOnCompletionListener(this.Z);
                    mediaPlayer2.setOnPreparedListener(this.f16833ab);
                    mediaPlayer2.setOnErrorListener(this.f16834ac);
                    mediaPlayer2.setOnBufferingUpdateListener(this.f16835ad);
                    mediaPlayer2.setOnVideoSizeChangedListener(this.Y);
                    mediaPlayer2.setLooping(false);
                    mediaPlayer2.setAudioStreamType(3);
                    this.f16839l = mediaPlayer2;
                }
                mediaPlayer = this.f16839l;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return mediaPlayer;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        if (this.C.a(mi.a.END)) {
            lw.b(f16820d, "play - current state: %s - agent: %s", this.C, this);
            return;
        }
        if (lw.a()) {
            lw.a(f16820d, "play file: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16842t));
        }
        this.f16845x = false;
        if (!this.C.a(mi.a.ERROR) && !this.C.a(mi.a.IDLE)) {
            mi miVar = this.C;
            mi.a aVar = mi.a.PLAYING;
            if (!miVar.a(aVar)) {
                MediaPlayer mediaPlayerP = p();
                lw.b(f16820d, "play - state before play: %s - agent: %s", this.C, this);
                if (this.f16844w || !(this.C.a(mi.a.PAUSED) || this.C.a(mi.a.PLAYBACK_COMPLETED) || this.C.a(mi.a.PREPARED))) {
                    try {
                        g(this.f16842t);
                        if (this.C.a(mi.a.INITIALIZED)) {
                            b(true);
                        }
                    } catch (jd e10) {
                        lw.a(f16820d, "set media file error:%s", e10.getMessage());
                        lw.c(f16820d, "set media file error:".concat(e10.getClass().getSimpleName()));
                        this.C.c(mi.a.ERROR);
                        a(0, -1, -1);
                    }
                } else {
                    try {
                        mediaPlayerP.start();
                        int currentPosition = this.C.a(mi.a.PLAYBACK_COMPLETED) ? 0 : mediaPlayerP.getCurrentPosition();
                        this.C.c(aVar);
                        g(currentPosition);
                        G();
                    } catch (IllegalStateException unused) {
                        lw.c(f16820d, "play - start IllegalStateException");
                        this.C.c(mi.a.ERROR);
                        a(mediaPlayerP.getCurrentPosition(), -100, 0);
                        D();
                    }
                }
                lw.b(f16820d, "play - current state: %s", this.C);
                return;
            }
        }
        lw.b(f16820d, "play - current state: %s - agent: %s", this.C, this);
        if (this.C.a(mi.a.PLAYING)) {
            g(p().getCurrentPosition());
            G();
            return;
        }
        try {
            g(this.f16842t);
            lw.b(f16820d, "play - current state after set file: %s", this.C);
            if (this.C.a(mi.a.INITIALIZED)) {
                b(true);
            }
        } catch (jd e11) {
            lw.a(f16820d, "set media file error:%s", e11.getMessage());
            lw.c(f16820d, "set media file error:".concat(e11.getClass().getSimpleName()));
            lw.a(6, e11);
            this.C.c(mi.a.ERROR);
            a(0, -1, -1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void r() {
        lw.b(f16820d, "prepareInternal - current state: %s - agent: %s", this.C, this);
        if (!this.C.a(mi.a.END) && this.C.a(mi.a.INITIALIZED)) {
            this.f16845x = true;
            b(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void s() {
        d(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void t() {
        lw.b(f16820d, "pauseInternal before State: %s - agent: %s", this.C, this);
        this.I = false;
        if (u()) {
            return;
        }
        try {
            MediaPlayer mediaPlayerP = p();
            if (mediaPlayerP.isPlaying()) {
                mediaPlayerP.pause();
            }
            this.C.c(mi.a.PAUSED);
            i(mediaPlayerP.getCurrentPosition());
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "pause IllegalStateException");
            this.C.c(mi.a.ERROR);
        }
        D();
        i(this.f16841s);
        lw.b(f16820d, com.huawei.openalliance.ad.ppskit.constant.fv.f15055z);
    }

    private boolean u() {
        return this.C.a(mi.a.END) || this.C.a(mi.a.ERROR) || this.C.a(mi.a.PAUSED) || this.C.a(mi.a.INITIALIZED) || this.C.a(mi.a.IDLE) || this.C.a(mi.a.PLAYBACK_COMPLETED);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int v() {
        MediaPlayer mediaPlayer;
        int duration;
        if (this.C.a(mi.a.END)) {
            return 0;
        }
        int iW = w();
        if (this.C.a() && !this.f16844w) {
            try {
                synchronized (this.D) {
                    mediaPlayer = this.f16839l;
                }
                if (mediaPlayer != null && (duration = mediaPlayer.getDuration()) > 0) {
                    return duration;
                }
            } catch (IllegalStateException unused) {
                lw.c(f16820d, "getDuration IllegalStateException");
            }
        }
        return iW;
    }

    private int w() {
        int i10;
        synchronized (this.E) {
            i10 = this.f16847z;
        }
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean x() {
        MediaPlayer mediaPlayer;
        if (!this.C.a()) {
            return false;
        }
        try {
            synchronized (this.D) {
                mediaPlayer = this.f16839l;
            }
            if (mediaPlayer != null) {
                return mediaPlayer.isPlaying();
            }
            return false;
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "isPlaying IllegalStateException");
            return false;
        }
    }

    public static /* synthetic */ int y(mh mhVar) {
        int i10 = mhVar.G;
        mhVar.G = i10 + 1;
        return i10;
    }

    private Surface y() {
        WeakReference<Surface> weakReference = this.O;
        if (weakReference == null) {
            return null;
        }
        return weakReference.get();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z() {
        this.J = false;
        if (c(0.0f)) {
            E();
        }
        if (this.M == 1 && x()) {
            o();
        }
    }

    public void a() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.37
            @Override // java.lang.Runnable
            public void run() {
                mh.this.q();
            }
        });
    }

    public void a(final float f10) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.10
            @Override // java.lang.Runnable
            public void run() {
                mh.this.d(f10);
            }
        });
    }

    public void a(int i10) {
        a(i10, 0);
    }

    public void a(int i10, int i11) {
        MediaPlayer mediaPlayer;
        try {
            if (!this.C.a() || this.f16844w) {
                return;
            }
            synchronized (this.D) {
                mediaPlayer = this.f16839l;
            }
            int iV = (v() * i10) / 100;
            if (mediaPlayer != null) {
                if (Build.VERSION.SDK_INT >= 26) {
                    mediaPlayer.seekTo(iV, i11);
                } else {
                    mediaPlayer.seekTo(iV);
                }
            }
            b(i10, iV);
        } catch (IllegalStateException unused) {
            lw.c(f16820d, "seekTo IllegalStateException");
        }
    }

    public void a(final MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.13
            @Override // java.lang.Runnable
            public void run() {
                mh.this.b(onVideoSizeChangedListener);
            }
        });
    }

    public void a(final Surface surface) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.7
            @Override // java.lang.Runnable
            public void run() {
                mh.this.b(surface);
            }
        });
    }

    public void a(nh nhVar) {
        if (nhVar == null) {
            return;
        }
        this.T.add(nhVar);
    }

    public void a(ni niVar) {
        if (niVar == null) {
            return;
        }
        this.U.add(niVar);
    }

    public void a(nj njVar) {
        if (njVar == null) {
            return;
        }
        this.W.add(njVar);
    }

    public void a(nk nkVar) {
        if (nkVar == null) {
            return;
        }
        this.S.add(nkVar);
    }

    public void a(nl nlVar) {
        if (nlVar == null) {
            return;
        }
        this.V.add(nlVar);
    }

    public void a(nm nmVar) {
        if (nmVar == null) {
            return;
        }
        this.X.add(nmVar);
    }

    public void a(final String str) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.38
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, mh.this.f16842t)) {
                    lw.b(mh.f16820d, "playWhenUrlMatchs - url not match");
                } else {
                    mh.this.q();
                }
            }
        });
    }

    public void a(boolean z10) {
        this.Q = z10;
    }

    public void b() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.39
            @Override // java.lang.Runnable
            public void run() {
                mh.this.r();
            }
        });
    }

    public void b(final float f10) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.11
            @Override // java.lang.Runnable
            public void run() {
                lw.a(mh.f16820d, "setSoundVolume %f result: %s", Float.valueOf(f10), Boolean.valueOf(mh.this.c(f10)));
            }
        });
    }

    public void b(int i10) {
        synchronized (this.E) {
            this.f16847z = i10;
        }
    }

    public void b(nh nhVar) {
        if (nhVar == null) {
            return;
        }
        this.T.remove(nhVar);
    }

    public void b(ni niVar) {
        if (niVar == null) {
            return;
        }
        this.U.remove(niVar);
    }

    public void b(nj njVar) {
        if (njVar == null) {
            return;
        }
        this.W.remove(njVar);
    }

    public void b(nk nkVar) {
        if (nkVar == null) {
            return;
        }
        this.S.remove(nkVar);
    }

    public void b(nl nlVar) {
        if (nlVar == null) {
            return;
        }
        this.V.remove(nlVar);
    }

    public void b(nm nmVar) {
        if (nmVar == null) {
            return;
        }
        this.X.remove(nmVar);
    }

    public void b(final String str) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.2
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, mh.this.f16842t)) {
                    return;
                }
                mh.this.s();
            }
        });
    }

    public void c() {
        c(true);
    }

    public void c(int i10) {
        this.B = i10;
    }

    public void c(final String str) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.4
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, mh.this.f16842t)) {
                    return;
                }
                mh.this.t();
            }
        });
    }

    public void d() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.3
            @Override // java.lang.Runnable
            public void run() {
                mh.this.t();
            }
        });
    }

    public void d(int i10) {
        this.M = i10;
    }

    public void d(final String str) {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.6
            @Override // java.lang.Runnable
            public void run() {
                try {
                    mh.this.g(str);
                } catch (jd e10) {
                    lw.a(mh.f16820d, "set media file error:%s", e10.getMessage());
                    lw.c(mh.f16820d, "set media file error:".concat(e10.getClass().getSimpleName()));
                }
            }
        });
    }

    public int e() {
        MediaPlayer mediaPlayer;
        if (!this.C.a(mi.a.END) && !this.C.a(mi.a.ERROR) && !this.C.a(mi.a.IDLE)) {
            try {
                synchronized (this.D) {
                    mediaPlayer = this.f16839l;
                }
                if (mediaPlayer != null) {
                    return mediaPlayer.getCurrentPosition();
                }
            } catch (IllegalStateException unused) {
                lw.c(f16820d, "getCurrentPlayPosition IllegalStateException");
            }
        }
        return 0;
    }

    public void e(String str) {
        this.A = str;
    }

    public mi f() {
        return this.C;
    }

    public void finalize() throws Throwable {
        super.finalize();
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.31
            @Override // java.lang.Runnable
            public void run() {
                mh.this.H();
            }
        });
    }

    public boolean g() {
        if (this.C.a(mi.a.END)) {
            return false;
        }
        return ((Boolean) com.huawei.openalliance.ad.ppskit.utils.dg.a(this.f16836ae, 300L, Boolean.valueOf(this.C.a(mi.a.PLAYING)))).booleanValue();
    }

    public String h() {
        return this.f16842t;
    }

    public void i() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.8
            @Override // java.lang.Runnable
            public void run() {
                mh.this.z();
            }
        });
    }

    public void j() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.9
            @Override // java.lang.Runnable
            public void run() {
                mh.this.A();
            }
        });
    }

    public void k() {
        synchronized (this.F) {
            try {
                int i10 = this.f16840r - 1;
                this.f16840r = i10;
                if (i10 < 0) {
                    this.f16840r = 0;
                }
                if (lw.a()) {
                    lw.a(f16820d, "release - instanceRefCount: %d - agent: %s", Integer.valueOf(this.f16840r), this);
                }
                if (this.f16840r == 0) {
                    b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.30
                        @Override // java.lang.Runnable
                        public void run() {
                            mh.this.H();
                        }
                    });
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void l() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.32
            @Override // java.lang.Runnable
            public void run() {
                mh.this.I();
            }
        });
    }

    public void m() {
        synchronized (this.F) {
            try {
                this.f16840r++;
                if (lw.a()) {
                    lw.a(f16820d, "acquire - instanceRefCount: %d - agent: %s", Integer.valueOf(this.f16840r), this);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public int n() {
        int i10;
        synchronized (this.F) {
            i10 = this.f16840r;
        }
        return i10;
    }

    public void o() {
        b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mh.33
            @Override // java.lang.Runnable
            public void run() {
                mh.this.K();
            }
        });
    }

    public String toString() {
        return "MediaPlayerAgent@" + Integer.toHexString(hashCode()) + " [" + com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16842t) + "]";
    }
}
