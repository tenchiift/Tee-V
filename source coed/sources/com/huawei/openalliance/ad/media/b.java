package com.huawei.openalliance.ad.media;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.view.Surface;
import androidx.transition.j;
import com.huawei.hms.ads.dr;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fi;
import com.huawei.hms.ads.fj;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.huawei.openalliance.ad.utils.aw;
import com.huawei.openalliance.ad.utils.az;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.t;
import com.unity3d.services.core.device.MimeTypes;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.concurrent.Callable;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final int B = 20;
    private static final int C = 805;
    private static final int F = 2;
    private static final String I = "MediaPlayerAgent";
    private static final int L = 100;
    private static final int S = 300;
    private static final int Z = -10000;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f13521a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13522b = "progress_task";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f13523c = 100;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13524d = 200;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f13525e = 0;
    private Object A;
    private MediaPlayer D;
    private WeakReference<Surface> E;
    private int G;
    private Context J;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private volatile String f13533h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f13534i;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f13538n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f13539o;
    private AudioManager u;
    private static final String Code = "thread_media_player_ctrl";
    private static final t V = new t(Code);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13531f = 0;
    private boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f13535k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f13536l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f13537m = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final c f13540p = new c();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final byte[] f13541q = new byte[0];

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final byte[] f13542r = new byte[0];

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final byte[] f13543s = new byte[0];

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f13544t = 0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f13545v = false;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f13546w = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f13547x = 0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private boolean f13548y = false;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private volatile int f13549z = 0;
    private boolean H = false;
    private final CopyOnWriteArraySet<fk> K = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fg> M = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fh> N = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fl> O = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fi> P = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<MediaPlayer.OnVideoSizeChangedListener> Q = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fm> R = new CopyOnWriteArraySet<>();
    private final CopyOnWriteArraySet<fj> T = new CopyOnWriteArraySet<>();
    private final MediaPlayer.OnVideoSizeChangedListener U = new MediaPlayer.OnVideoSizeChangedListener() { // from class: com.huawei.openalliance.ad.media.b.1
        @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
        public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i10, int i11) {
            b.this.Code(mediaPlayer, i10, i11);
        }
    };
    private MediaPlayer.OnCompletionListener W = new MediaPlayer.OnCompletionListener() { // from class: com.huawei.openalliance.ad.media.b.12
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            if (b.this.f13540p.Code(e.ERROR)) {
                return;
            }
            c cVar = b.this.f13540p;
            e eVar = e.PLAYBACK_COMPLETED;
            if (cVar.Code(eVar)) {
                return;
            }
            b.this.f13540p.I(eVar);
            int currentPosition = mediaPlayer.getCurrentPosition();
            int iL = b.this.l();
            ex.V(b.I, "onCompletion " + currentPosition + " duration: " + iL);
            int iMax = Math.max(currentPosition, iL);
            b.this.Code(100, iMax);
            b.this.B(iMax);
            b.this.u();
            b.F(b.this.f13532g);
            b.this.f13537m = 0;
            b.this.f13544t = 0;
        }
    };
    private MediaPlayer.OnInfoListener X = new MediaPlayer.OnInfoListener() { // from class: com.huawei.openalliance.ad.media.b.23
        @Override // android.media.MediaPlayer.OnInfoListener
        public boolean onInfo(MediaPlayer mediaPlayer, int i10, int i11) {
            ex.V(b.I, "onInfo what: %d extra: %d", Integer.valueOf(i10), Integer.valueOf(i11));
            if (i10 != 3) {
                if (i10 == b.C) {
                    b.this.a(i11);
                } else if (i10 == 701) {
                    b.this.r();
                } else if (i10 == 702) {
                }
                return true;
            }
            b.this.s();
            b.this.u();
            return true;
        }
    };
    private MediaPlayer.OnPreparedListener Y = new MediaPlayer.OnPreparedListener() { // from class: com.huawei.openalliance.ad.media.b.34
        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            ex.V(b.I, "onPrepared");
            b.this.f13535k = false;
            mediaPlayer.setOnInfoListener(b.this.X);
            if (b.this.f13536l || b.this.f13540p.V(e.PREPARING)) {
                b.this.f13540p.I(e.PREPARED);
                b bVar = b.this;
                bVar.L(bVar.l());
                return;
            }
            try {
                b.this.f13540p.I(e.PREPARED);
                mediaPlayer.start();
                b.V(mediaPlayer, b.this.f13539o, 3);
                b.this.f13540p.I(e.PLAYING);
                if (ex.Code()) {
                    ex.Code(b.I, "seek to prefer pos: %d", Integer.valueOf(b.this.f13539o));
                }
                b.this.S(mediaPlayer.getCurrentPosition());
                b bVar2 = b.this;
                bVar2.L(bVar2.l());
                b.this.x();
            } catch (IllegalStateException unused) {
                ex.I(b.I, "onPrepared - IllegalStateException");
                b.this.f13540p.I(e.ERROR);
                b.this.Code(0, -1, -1);
            }
        }
    };

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private MediaPlayer.OnErrorListener f13526aa = new MediaPlayer.OnErrorListener() { // from class: com.huawei.openalliance.ad.media.b.38
        @Override // android.media.MediaPlayer.OnErrorListener
        public boolean onError(MediaPlayer mediaPlayer, int i10, int i11) {
            ex.I(b.I, "onError - what: %d extra: %d currentState: %s - agent: %s", Integer.valueOf(i10), Integer.valueOf(i11), b.this.f13540p, b.this);
            b.this.u();
            c cVar = b.this.f13540p;
            e eVar = e.ERROR;
            if (cVar.Code(eVar)) {
                return true;
            }
            b.this.f13540p.I(eVar);
            b.this.Code(mediaPlayer.getCurrentPosition(), i10, i11);
            return true;
        }
    };

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private MediaPlayer.OnBufferingUpdateListener f13527ab = new MediaPlayer.OnBufferingUpdateListener() { // from class: com.huawei.openalliance.ad.media.b.39
        @Override // android.media.MediaPlayer.OnBufferingUpdateListener
        public void onBufferingUpdate(MediaPlayer mediaPlayer, int i10) {
            if (b.this.f13540p.Code()) {
                if (i10 < 0) {
                    i10 = 0;
                }
                if (i10 > 100) {
                    i10 = 100;
                }
                b.this.C(i10);
            }
        }
    };

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private Callable<Boolean> f13528ac = new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.media.b.7
        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Boolean call() {
            return Boolean.valueOf(b.this.n());
        }
    };

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private Runnable f13529ad = new Runnable() { // from class: com.huawei.openalliance.ad.media.b.30
        @Override // java.lang.Runnable
        public void run() {
            int iL;
            b.F(b.this.f13532g);
            if (b.this.f13540p.V(e.PREPARING) && b.this.f13540p.V(e.PLAYING) && b.this.f13540p.V(e.PREPARED)) {
                return;
            }
            int iB = b.this.B();
            if (b.this.K.size() > 0 && (iL = b.this.l()) > 0) {
                int iCeil = (int) Math.ceil((iB * 100.0f) / iL);
                if (iCeil > 100) {
                    iCeil = 100;
                }
                b.this.Code(iCeil, iB);
                if (iB >= iL) {
                    b.p(b.this);
                    if (b.this.f13544t > 2) {
                        ex.V(b.I, "reach end count exceeds");
                        b.this.W.onCompletion(b.this.f());
                        return;
                    }
                }
            }
            if (b.this.f13534i && b.this.M.size() > 0 && b.this.f13544t == 0) {
                if (Math.abs(iB - b.this.f13537m) < 100) {
                    b.this.r();
                } else {
                    b.this.u();
                    b.this.f13537m = iB;
                }
            }
            b.V(b.this.f13529ad, b.this.f13532g, 200L);
        }
    };

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private AudioManager.OnAudioFocusChangeListener f13530ae = new AudioManager.OnAudioFocusChangeListener() { // from class: com.huawei.openalliance.ad.media.b.36
        /* JADX INFO: Access modifiers changed from: private */
        public void Code() {
            if (b.this.H) {
                ex.V(b.I, "handleAudioFocusLoss muteOnlyOnLostAudioFocus: " + b.this.H);
                V();
                return;
            }
            boolean zN = b.this.n();
            ex.V(b.I, "handleAudioFocusLoss isPlaying: %s", Boolean.valueOf(zN));
            if (zN) {
                b.this.Z();
                b.this.f13545v = true;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void I() {
            ex.V(b.I, "handleAudioFocusGain - muteOnlyOnLostAudioFocus: " + b.this.H);
            if (b.this.H) {
                if (b.this.f13546w) {
                    b.this.q();
                }
            } else {
                if (b.this.f13547x == -2 || b.this.f13547x == -1) {
                    if (b.this.f13545v) {
                        b.this.g();
                        b.this.f13545v = false;
                        return;
                    }
                    return;
                }
                if (b.this.f13547x == -3 && b.this.f13546w) {
                    b.this.q();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void V() {
            ex.V(b.I, "handleAudioFocusLossTransientCanDuck soundMuted: " + b.this.f13548y);
            if (b.this.f13548y) {
                return;
            }
            b.this.p();
            b.this.f13546w = true;
        }

        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public void onAudioFocusChange(final int i10) {
            b.V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.36.1
                @Override // java.lang.Runnable
                public void run() {
                    ex.V(b.I, "onAudioFocusChange %d previous: %d", Integer.valueOf(i10), Integer.valueOf(b.this.f13547x));
                    int i11 = i10;
                    if (i11 == -3) {
                        V();
                    } else if (i11 == -2 || i11 == -1) {
                        Code();
                    } else if (i11 == 1 || i11 == 2) {
                        I();
                    }
                    b.this.f13547x = i10;
                }
            });
        }
    };

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f13532g = f13522b + hashCode();

    @com.huawei.openalliance.ad.annotations.b
    public b(Context context) {
        this.J = context.getApplicationContext();
        this.u = (AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        V.Code();
    }

    private void A() {
        String strConcat;
        if (!G()) {
            ex.I(I, "audio focus is not needed");
            return;
        }
        try {
            ex.V(I, "requestAudioFocus");
            if (Build.VERSION.SDK_INT < 26) {
                this.u.requestAudioFocus(this.f13530ae, 3, 2);
                return;
            }
            AudioFocusRequest audioFocusRequestBuild = new AudioFocusRequest.Builder(2).setOnAudioFocusChangeListener(this.f13530ae).build();
            this.A = audioFocusRequestBuild;
            this.u.requestAudioFocus(audioFocusRequestBuild);
        } catch (IllegalStateException unused) {
            strConcat = "requestAudioFocus IllegalStateException";
            ex.I(I, strConcat);
        } catch (Exception e10) {
            strConcat = "requestAudioFocus ".concat(e10.getClass().getSimpleName());
            ex.I(I, strConcat);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B(final int i10) {
        ex.V(I, "notifyMediaCompletion playTime: %d", Integer.valueOf(i10));
        e();
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.15
            @Override // java.lang.Runnable
            public void run() {
                for (fk fkVar : b.this.K) {
                    if (fkVar != null) {
                        fkVar.Z(b.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C(final int i10) {
        if (this.f13534i) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.16
                @Override // java.lang.Runnable
                public void run() {
                    for (fg fgVar : b.this.M) {
                        if (fgVar != null) {
                            fgVar.Code(i10);
                        }
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C(String str) throws dr {
        if (this.f13540p.Code(e.END)) {
            return;
        }
        ex.Code(I, "setMediaFileUrl: %s", bf.Code(str));
        MediaPlayer mediaPlayerF = f();
        try {
            if (this.f13540p.Code()) {
                mediaPlayerF.stop();
            }
        } catch (IllegalStateException unused) {
            ex.I(I, "setMediaFileUrl stop IllegalStateException");
        } catch (Throwable th2) {
            ex.I(I, "setMediaFileUrl exception: %s", th2.getClass().getSimpleName());
        }
        try {
            mediaPlayerF.reset();
            this.f13540p.I(e.IDLE);
        } catch (Throwable th3) {
            ex.I(I, "mediaPlayer reset exception: %s", th3.getClass().getSimpleName());
        }
        this.G = 0;
        this.f13533h = str;
        if (TextUtils.isEmpty(str)) {
            ex.I(I, "media file url is empty");
            this.f13540p.I(e.ERROR);
            throw new dr("media file url is empty");
        }
        try {
            S(str);
        } catch (Exception unused2) {
            ex.I(I, "setMediaFileUrl Exception");
            this.f13540p.I(e.ERROR);
            throw new dr("setMediaFileUrl Exception");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final int i10, final int i11) {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.14
            @Override // java.lang.Runnable
            public void run() {
                for (fk fkVar : b.this.K) {
                    if (fkVar != null) {
                        fkVar.Code(i10, i11);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final int i10, final int i11, final int i12) {
        ex.V(I, "notifyError playTime: %d", Integer.valueOf(i10));
        e();
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.25
            @Override // java.lang.Runnable
            public void run() {
                for (fh fhVar : b.this.N) {
                    if (fhVar != null) {
                        fhVar.Code(b.this, i10, i11, i12);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(MediaPlayer mediaPlayer, int i10, int i11) {
        Iterator<MediaPlayer.OnVideoSizeChangedListener> it = this.Q.iterator();
        while (it.hasNext()) {
            it.next().onVideoSizeChanged(mediaPlayer, i10, i11);
        }
    }

    private void D(final int i10) {
        ex.V(I, "notifyMediaPause playTime: %d", Integer.valueOf(i10));
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.24
            @Override // java.lang.Runnable
            public void run() {
                for (fk fkVar : b.this.K) {
                    if (fkVar != null) {
                        fkVar.V(b.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void E() {
        String strConcat;
        try {
            try {
                ex.V(I, "abandonAudioFocus");
                if (Build.VERSION.SDK_INT < 26) {
                    this.u.abandonAudioFocus(this.f13530ae);
                } else {
                    Object obj = this.A;
                    if (j.h(obj)) {
                        this.u.abandonAudioFocusRequest(a9.a.c(obj));
                    }
                    this.A = null;
                }
                this.f13546w = false;
                this.f13545v = false;
                this.f13547x = 0;
            } catch (IllegalStateException unused) {
                strConcat = "abandonAudioFocus IllegalStateException";
                ex.I(I, strConcat);
                this.f13546w = false;
                this.f13545v = false;
                this.f13547x = 0;
            } catch (Exception e10) {
                strConcat = "abandonAudioFocus ".concat(e10.getClass().getSimpleName());
                ex.I(I, strConcat);
                this.f13546w = false;
                this.f13545v = false;
                this.f13547x = 0;
            }
        } catch (Throwable th2) {
            this.f13546w = false;
            this.f13545v = false;
            this.f13547x = 0;
            throw th2;
        }
    }

    private void F(final int i10) {
        ex.V(I, "notifyMediaStop playTime: %d", Integer.valueOf(i10));
        e();
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.22
            @Override // java.lang.Runnable
            public void run() {
                for (fk fkVar : b.this.K) {
                    if (fkVar != null) {
                        fkVar.I(b.this, i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void F(String str) {
        V.Code(str);
    }

    private boolean G() {
        ex.V(I, "isNeedAudioFocus type: %s soundMute: %s", Integer.valueOf(this.f13549z), Boolean.valueOf(this.f13548y));
        if (this.f13549z == 0) {
            return true;
        }
        if (this.f13549z == 2) {
            return false;
        }
        return (this.f13549z == 1 && this.f13548y) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean I(float f10) {
        if (this.f13540p.Code(e.END)) {
            return false;
        }
        try {
            f().setVolume(f10, f10);
            return true;
        } catch (IllegalStateException unused) {
            ex.I(I, "mute IllegalStateException");
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L(final int i10) {
        ex.V(I, "notifyDurationReady: %d", Integer.valueOf(i10));
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.28
            @Override // java.lang.Runnable
            public void run() {
                for (fi fiVar : b.this.P) {
                    if (fiVar != null) {
                        fiVar.Code(i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S(final int i10) {
        ex.V(I, "notifyMediaStart playTime: %d", Integer.valueOf(i10));
        A();
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.21
            @Override // java.lang.Runnable
            public void run() {
                for (fk fkVar : b.this.K) {
                    if (fkVar != null) {
                        fkVar.Code(b.this, i10);
                    }
                }
            }
        });
    }

    private void S(String str) throws dr, IOException {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        MediaPlayer mediaPlayerF = f();
        if (Uri.parse(str).getScheme() == null) {
            mediaPlayerF.setDataSource(str);
        } else {
            bx bxVar = bx.FILE;
            if (str.startsWith(bxVar.toString())) {
                str = str.substring(bxVar.toString().length());
            } else if (str.startsWith(bx.CONTENT.toString())) {
                if (!Code(str, mediaPlayerF)) {
                    ex.I(I, "set remote media fail");
                    throw new dr();
                }
            } else if (str.startsWith(bx.HTTP.toString()) || str.startsWith(bx.HTTPS.toString())) {
                this.f13534i = true;
            }
            mediaPlayerF.setDataSource(str);
        }
        mediaPlayerF.setVideoScalingMode(1);
        this.f13540p.I(e.INITIALIZED);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(long j, int i10) {
        MediaPlayer mediaPlayer;
        try {
            ex.V(I, "seekToMillis " + j);
            if (this.f13540p.Code()) {
                synchronized (this.f13541q) {
                    mediaPlayer = this.D;
                }
                V(mediaPlayer, j, i10);
                long jL = l();
                if (jL > 0) {
                    Code((int) ((100 * j) / jL), (int) j);
                }
            }
        } catch (IllegalStateException unused) {
            ex.I(I, "seekTo IllegalStateException");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(MediaPlayer mediaPlayer, long j, int i10) {
        if (mediaPlayer != null) {
            if (Build.VERSION.SDK_INT >= 26) {
                mediaPlayer.seekTo(j, i10);
            } else {
                mediaPlayer.seekTo((int) j);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(Surface surface) {
        String str;
        if (this.f13540p.Code(e.END)) {
            return;
        }
        if (surface != null && !surface.isValid()) {
            ex.I(I, "setSurfaceInternal - surface is invalid");
            return;
        }
        if (surface == o()) {
            ex.V(I, "setSurfaceInternal - pass-in surface is the same as currentSurface");
            return;
        }
        this.E = new WeakReference<>(surface);
        try {
            ex.V(I, "setSurfaceInternal");
            f().setSurface(surface);
        } catch (IllegalArgumentException unused) {
            str = "setSurface IllegalArgumentException";
            ex.I(I, str);
        } catch (IllegalStateException unused2) {
            str = "setSurface IllegalStateException";
            ex.I(I, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Runnable runnable) {
        V.Code(runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Runnable runnable, String str, long j) {
        V.Code(runnable, str, j);
    }

    private void V(boolean z10) {
        if (this.f13540p.Code(e.END)) {
            return;
        }
        try {
            ex.V(I, "prepareMediaPlayer");
            this.f13540p.I(e.PREPARING);
            this.f13535k = true;
            f().prepareAsync();
            if (z10) {
                r();
            }
        } catch (IllegalStateException unused) {
            ex.I(I, "prepareMediaPlayer IllegalStateException");
            this.f13540p.I(e.ERROR);
            Code(0, -1, -1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z(float f10) {
        this.f13546w = false;
        if (I(f10)) {
            w();
        }
        if (this.f13549z == 1 && n()) {
            A();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"InlinedApi"})
    public void a(final int i10) {
        ex.V(I, "notifyVideoPictureNotPlaying");
        if (i10 < Z) {
            int i11 = this.G;
            if (i11 < 20) {
                this.G = i11 + 1;
                Code();
                V();
            } else {
                Code();
                this.f13526aa.onError(f(), C, i10);
            }
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.29
            @Override // java.lang.Runnable
            public void run() {
                for (fi fiVar : b.this.P) {
                    if (fiVar != null) {
                        fiVar.V(i10);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public MediaPlayer f() {
        MediaPlayer mediaPlayer;
        synchronized (this.f13541q) {
            try {
                if (this.D == null) {
                    MediaPlayer mediaPlayer2 = new MediaPlayer();
                    mediaPlayer2.setOnCompletionListener(this.W);
                    mediaPlayer2.setOnPreparedListener(this.Y);
                    mediaPlayer2.setOnErrorListener(this.f13526aa);
                    mediaPlayer2.setOnBufferingUpdateListener(this.f13527ab);
                    mediaPlayer2.setOnVideoSizeChangedListener(this.U);
                    mediaPlayer2.setLooping(false);
                    mediaPlayer2.setAudioStreamType(3);
                    this.D = mediaPlayer2;
                }
                mediaPlayer = this.D;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return mediaPlayer;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        if (this.f13540p.Code(e.END)) {
            ex.V(I, "play - current state: %s - agent: %s", this.f13540p, this);
            return;
        }
        ex.Code(I, "play file: %s", bf.Code(this.f13533h));
        this.f13536l = false;
        if (!this.f13540p.Code(e.ERROR) && !this.f13540p.Code(e.IDLE)) {
            c cVar = this.f13540p;
            e eVar = e.PLAYING;
            if (!cVar.Code(eVar)) {
                MediaPlayer mediaPlayerF = f();
                ex.V(I, "play - state before play: %s - agent: %s", this.f13540p, this);
                if (this.f13535k || !(this.f13540p.Code(e.PAUSED) || this.f13540p.Code(e.PLAYBACK_COMPLETED) || this.f13540p.Code(e.PREPARED))) {
                    try {
                        C(this.f13533h);
                        if (this.f13540p.Code(e.INITIALIZED)) {
                            V(true);
                        }
                    } catch (dr e10) {
                        ex.Code(I, "set media file error:%s", e10.getMessage());
                        ex.I(I, "set media file error:".concat(e10.getClass().getSimpleName()));
                        this.f13540p.I(e.ERROR);
                        Code(0, -1, -1);
                    }
                } else {
                    try {
                        mediaPlayerF.start();
                        if (this.f13540p.Code(e.PREPARED)) {
                            if (Build.VERSION.SDK_INT >= 26) {
                                mediaPlayerF.seekTo(this.f13539o, 3);
                            } else {
                                mediaPlayerF.seekTo(this.f13539o);
                            }
                        }
                        int currentPosition = this.f13540p.Code(e.PLAYBACK_COMPLETED) ? 0 : mediaPlayerF.getCurrentPosition();
                        this.f13540p.I(eVar);
                        S(currentPosition);
                        x();
                    } catch (IllegalStateException unused) {
                        ex.I(I, "play - start IllegalStateException");
                        this.f13540p.I(e.ERROR);
                        Code(mediaPlayerF.getCurrentPosition(), -100, 0);
                        u();
                    }
                }
                ex.V(I, "play - current state: %s", this.f13540p);
                return;
            }
        }
        ex.V(I, "play - current state: %s - agent: %s", this.f13540p, this);
        if (this.f13540p.Code(e.PLAYING)) {
            S(f().getCurrentPosition());
            x();
            return;
        }
        try {
            C(this.f13533h);
            ex.V(I, "play - current state after set file: %s", this.f13540p);
            if (this.f13540p.Code(e.INITIALIZED)) {
                V(true);
            }
        } catch (dr e11) {
            ex.Code(I, "set media file error:%s", e11.getMessage());
            ex.I(I, "set media file error:".concat(e11.getClass().getSimpleName()));
            this.f13540p.I(e.ERROR);
            Code(0, -1, -1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        ex.V(I, "prepareInternal - current state: %s - agent: %s", this.f13540p, this);
        if (this.f13540p.Code(e.END)) {
            return;
        }
        ex.V(I, "prepareInternal - current state after set file: %s", this.f13540p);
        if (this.f13540p.Code(e.INITIALIZED)) {
            this.f13536l = true;
            V(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        if (this.f13540p.Code(e.END) || this.f13540p.Code(e.ERROR) || this.f13540p.Code(e.IDLE)) {
            return;
        }
        if (this.f13540p.Code() || this.f13540p.Code(e.PREPARING)) {
            try {
                MediaPlayer mediaPlayerF = f();
                int currentPosition = mediaPlayerF.getCurrentPosition();
                if (this.f13540p.Code() && !this.f13535k) {
                    mediaPlayerF.stop();
                }
                if (this.f13540p.Code(e.PLAYBACK_COMPLETED)) {
                    currentPosition = 0;
                }
                F(currentPosition);
                Code(0, 0);
                this.f13540p.I(e.INITIALIZED);
            } catch (IllegalStateException unused) {
                ex.I(I, "stop IllegalStateException");
                this.f13540p.I(e.ERROR);
            }
        }
        this.f13537m = 0;
        this.f13544t = 0;
        u();
        F(this.f13532g);
        ex.V(I, "stop - agent: %s", this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        ex.V(I, "pauseInternal before State: %s - agent: %s", this.f13540p, this);
        this.f13545v = false;
        if (k()) {
            return;
        }
        try {
            MediaPlayer mediaPlayerF = f();
            if (mediaPlayerF.isPlaying()) {
                mediaPlayerF.pause();
            }
            this.f13540p.I(e.PAUSED);
            D(mediaPlayerF.getCurrentPosition());
        } catch (IllegalStateException unused) {
            ex.I(I, "pause IllegalStateException");
            this.f13540p.I(e.ERROR);
        }
        u();
        F(this.f13532g);
        ex.V(I, fv.f15055z);
    }

    private boolean k() {
        return this.f13540p.Code(e.END) || this.f13540p.Code(e.ERROR) || this.f13540p.Code(e.PAUSED) || this.f13540p.Code(e.INITIALIZED) || this.f13540p.Code(e.IDLE) || this.f13540p.Code(e.PLAYBACK_COMPLETED);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int l() {
        MediaPlayer mediaPlayer;
        int duration;
        if (this.f13540p.Code(e.END)) {
            return 0;
        }
        int iM = m();
        if (this.f13540p.Code() && !this.f13535k) {
            try {
                synchronized (this.f13541q) {
                    mediaPlayer = this.D;
                }
                if (mediaPlayer != null && (duration = mediaPlayer.getDuration()) > 0) {
                    return duration;
                }
            } catch (IllegalStateException unused) {
                ex.I(I, "getDuration IllegalStateException");
            }
        }
        return iM;
    }

    private int m() {
        int i10;
        synchronized (this.f13542r) {
            i10 = this.f13538n;
        }
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean n() {
        MediaPlayer mediaPlayer;
        if (!this.f13540p.Code()) {
            return false;
        }
        try {
            synchronized (this.f13541q) {
                mediaPlayer = this.D;
            }
            if (mediaPlayer != null) {
                return mediaPlayer.isPlaying();
            }
            return false;
        } catch (IllegalStateException unused) {
            ex.I(I, "isPlaying IllegalStateException");
            return false;
        }
    }

    private Surface o() {
        WeakReference<Surface> weakReference = this.E;
        if (weakReference == null) {
            return null;
        }
        return weakReference.get();
    }

    public static /* synthetic */ int p(b bVar) {
        int i10 = bVar.f13544t;
        bVar.f13544t = i10 + 1;
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        this.f13546w = false;
        if (I(0.0f)) {
            v();
        }
        if (this.f13549z == 1 && n()) {
            e();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        this.f13546w = false;
        if (I(1.0f)) {
            w();
        }
        if (this.f13549z == 1 && n()) {
            A();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void r() {
        if (!this.j && this.f13534i && this.M.size() > 0) {
            if (this.f13540p.Code(e.PLAYING) || this.f13540p.Code(e.PREPARING)) {
                ex.V(I, "notifyBufferingStart currentState: %s", this.f13540p);
                this.j = true;
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.17
                    @Override // java.lang.Runnable
                    public void run() {
                        for (fg fgVar : b.this.M) {
                            if (fgVar != null) {
                                fgVar.Code();
                            }
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void s() {
        CopyOnWriteArraySet<fm> copyOnWriteArraySet = this.R;
        if (copyOnWriteArraySet == null || copyOnWriteArraySet.size() == 0) {
            return;
        }
        ex.V(I, "notifyRenderStart");
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.18
            @Override // java.lang.Runnable
            public void run() {
                for (fm fmVar : b.this.R) {
                    if (fmVar != null) {
                        fmVar.Code();
                    }
                }
            }
        });
    }

    private void t() {
        CopyOnWriteArraySet<fj> copyOnWriteArraySet = this.T;
        if (copyOnWriteArraySet == null || copyOnWriteArraySet.size() == 0) {
            return;
        }
        ex.V(I, "notify player release");
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.19
            @Override // java.lang.Runnable
            public void run() {
                for (fj fjVar : b.this.T) {
                    if (fjVar != null) {
                        fjVar.Code();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void u() {
        if (this.j && this.f13534i) {
            this.j = false;
            ex.V(I, "notifyBufferingEnd currentState: %s", this.f13540p);
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.20
                @Override // java.lang.Runnable
                public void run() {
                    for (fg fgVar : b.this.M) {
                        if (fgVar != null) {
                            fgVar.V();
                        }
                    }
                }
            });
        }
    }

    private void v() {
        if (this.f13548y) {
            ex.V(I, "already muted, don't notify");
            return;
        }
        ex.V(I, "notifyMute");
        this.f13548y = true;
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.26
            @Override // java.lang.Runnable
            public void run() {
                for (fl flVar : b.this.O) {
                    if (flVar != null) {
                        flVar.Code();
                    }
                }
            }
        });
    }

    private void w() {
        if (!this.f13548y) {
            ex.V(I, "already unmuted, don't notify");
            return;
        }
        ex.V(I, "notifyUnmute");
        this.f13548y = false;
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.27
            @Override // java.lang.Runnable
            public void run() {
                for (fl flVar : b.this.O) {
                    if (flVar != null) {
                        flVar.V();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void x() {
        F(this.f13532g);
        if (this.K.size() > 0) {
            V(this.f13529ad);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v4, types: [android.media.MediaPlayer, android.media.MediaPlayer$OnVideoSizeChangedListener] */
    /* JADX WARN: Type inference failed for: r2v6, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9 */
    public void y() {
        String str;
        synchronized (this.f13541q) {
            try {
                c cVar = this.f13540p;
                e eVar = e.END;
                if (cVar.Code(eVar)) {
                    return;
                }
                this.f13540p.I(eVar);
                ex.V(I, "release - agent: %s", this);
                V.V();
                z();
                MediaPlayer mediaPlayer = this.D;
                if (mediaPlayer != null) {
                    ?? r10 = 0;
                    r10 = 0;
                    try {
                        try {
                            mediaPlayer.setSurface(null);
                            this.D.setOnVideoSizeChangedListener(null);
                            this.D.release();
                            this.D = null;
                            str = I;
                            r10 = "release media player";
                        } catch (IllegalStateException unused) {
                            ex.I(I, "media player reset surface IllegalStateException");
                            this.D.setOnVideoSizeChangedListener(null);
                            this.D.release();
                            this.D = null;
                            str = I;
                            r10 = "release media player";
                        }
                        ex.V(str, r10);
                        t();
                    } catch (Throwable th2) {
                        this.D.setOnVideoSizeChangedListener(r10);
                        this.D.release();
                        this.D = r10;
                        ex.V(I, "release media player");
                        t();
                        throw th2;
                    }
                }
                this.K.clear();
                this.M.clear();
                this.N.clear();
                this.O.clear();
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z() {
        synchronized (this.f13541q) {
            try {
                ex.V(I, "resetInternal - agent: %s", this);
                try {
                    try {
                        if (this.D != null) {
                            if (this.f13540p.Code()) {
                                int currentPosition = this.D.getCurrentPosition();
                                this.D.stop();
                                if (this.f13540p.Code(e.PLAYBACK_COMPLETED)) {
                                    currentPosition = 0;
                                }
                                F(currentPosition);
                                Code(0, 0);
                                C(0);
                            }
                            this.D.reset();
                        }
                    } catch (IllegalStateException unused) {
                        ex.I(I, "media player reset IllegalStateException");
                    }
                } catch (Throwable th2) {
                    ex.I(I, "media player reset exception: %s", th2.getClass().getSimpleName());
                }
                this.f13537m = 0;
                this.f13544t = 0;
                this.f13535k = false;
                this.f13546w = false;
                this.f13545v = false;
                this.f13547x = 0;
                this.G = 0;
                this.f13540p.I(e.IDLE);
                u();
                F(this.f13532g);
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public int B() {
        MediaPlayer mediaPlayer;
        if (!this.f13540p.Code(e.END) && !this.f13540p.Code(e.ERROR) && !this.f13540p.Code(e.IDLE)) {
            try {
                synchronized (this.f13541q) {
                    mediaPlayer = this.D;
                }
                if (mediaPlayer != null) {
                    return mediaPlayer.getCurrentPosition();
                }
            } catch (IllegalStateException unused) {
                ex.I(I, "getCurrentPlayPosition IllegalStateException");
            }
        }
        return 0;
    }

    @com.huawei.openalliance.ad.annotations.b
    public c C() {
        return this.f13540p;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.2
            @Override // java.lang.Runnable
            public void run() {
                b.this.i();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(final float f10) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.13
            @Override // java.lang.Runnable
            public void run() {
                ex.Code(b.I, "setSoundVolume %f result: %s", Float.valueOf(f10), Boolean.valueOf(b.this.I(f10)));
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(int i10) {
        V(i10, 0);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(final long j, final int i10) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.6
            @Override // java.lang.Runnable
            public void run() {
                b.this.V(j, i10);
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        V(onVideoSizeChangedListener);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(final Surface surface) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.9
            @Override // java.lang.Runnable
            public void run() {
                b.this.V(surface);
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fg fgVar) {
        if (fgVar == null) {
            return;
        }
        this.M.add(fgVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fh fhVar) {
        if (fhVar == null) {
            return;
        }
        this.N.add(fhVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fi fiVar) {
        if (fiVar == null) {
            return;
        }
        this.P.add(fiVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fj fjVar) {
        V(fjVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fk fkVar) {
        if (fkVar == null) {
            return;
        }
        this.K.add(fkVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fl flVar) {
        if (flVar == null) {
            return;
        }
        this.O.add(flVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(fm fmVar) {
        V(fmVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(final String str) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.41
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, b.this.f13533h)) {
                    ex.V(b.I, "playWhenUrlMatchs - url not match");
                } else {
                    b.this.g();
                }
            }
        });
    }

    public void Code(boolean z10) {
        this.H = z10;
    }

    public boolean Code(String str, MediaPlayer mediaPlayer) throws FileNotFoundException {
        AssetFileDescriptor assetFileDescriptorOpenTypedAssetFileDescriptor = this.J.getContentResolver().openTypedAssetFileDescriptor(Uri.parse(str), "*/*", null);
        if (assetFileDescriptorOpenTypedAssetFileDescriptor == null) {
            aw.Code(assetFileDescriptorOpenTypedAssetFileDescriptor);
            return false;
        }
        try {
            if (assetFileDescriptorOpenTypedAssetFileDescriptor.getDeclaredLength() < 0) {
                mediaPlayer.setDataSource(assetFileDescriptorOpenTypedAssetFileDescriptor.getFileDescriptor());
            } else {
                mediaPlayer.setDataSource(assetFileDescriptorOpenTypedAssetFileDescriptor.getFileDescriptor(), assetFileDescriptorOpenTypedAssetFileDescriptor.getStartOffset(), assetFileDescriptorOpenTypedAssetFileDescriptor.getDeclaredLength());
            }
            return true;
        } finally {
            aw.Code(assetFileDescriptorOpenTypedAssetFileDescriptor);
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void D() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.10
            @Override // java.lang.Runnable
            public void run() {
                b.this.p();
            }
        });
    }

    public String F() {
        return this.f13533h;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.42
            @Override // java.lang.Runnable
            public void run() {
                b.this.h();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(int i10) {
        ex.Code(I, "setPreferStartPlayTime %s", Integer.valueOf(i10));
        this.f13539o = i10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        if (onVideoSizeChangedListener == null) {
            return;
        }
        this.Q.remove(onVideoSizeChangedListener);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(fj fjVar) {
        if (fjVar == null) {
            return;
        }
        this.T.remove(fjVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(fm fmVar) {
        if (fmVar == null) {
            return;
        }
        this.R.remove(fmVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void I(final String str) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.5
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, b.this.f13533h)) {
                    return;
                }
                b.this.j();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void L() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.11
            @Override // java.lang.Runnable
            public void run() {
                b.this.q();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public boolean S() {
        if (this.f13540p.Code(e.END)) {
            return false;
        }
        return ((Boolean) az.Code(this.f13528ac, 300L, Boolean.valueOf(this.f13540p.Code(e.PLAYING)))).booleanValue();
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.40
            @Override // java.lang.Runnable
            public void run() {
                b.this.g();
            }
        });
    }

    public void V(final float f10) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.37
            @Override // java.lang.Runnable
            public void run() {
                b.this.Z(f10);
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(int i10) {
        synchronized (this.f13542r) {
            this.f13538n = i10;
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(int i10, int i11) {
        MediaPlayer mediaPlayer;
        try {
            if (!this.f13540p.Code() || this.f13535k) {
                return;
            }
            synchronized (this.f13541q) {
                mediaPlayer = this.D;
            }
            int iL = (l() * i10) / 100;
            V(mediaPlayer, iL, i11);
            Code(i10, iL);
        } catch (IllegalStateException unused) {
            ex.I(I, "seekTo IllegalStateException");
        }
    }

    public void V(MediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        if (onVideoSizeChangedListener == null) {
            return;
        }
        this.Q.add(onVideoSizeChangedListener);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fg fgVar) {
        if (fgVar == null) {
            return;
        }
        this.M.remove(fgVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fh fhVar) {
        if (fhVar == null) {
            return;
        }
        this.N.remove(fhVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fi fiVar) {
        if (fiVar == null) {
            return;
        }
        this.P.remove(fiVar);
    }

    public void V(fj fjVar) {
        if (fjVar == null) {
            return;
        }
        this.T.add(fjVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fk fkVar) {
        if (fkVar == null) {
            return;
        }
        this.K.remove(fkVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(fl flVar) {
        if (flVar == null) {
            return;
        }
        this.O.remove(flVar);
    }

    public void V(fm fmVar) {
        if (fmVar == null) {
            return;
        }
        this.R.add(fmVar);
    }

    @com.huawei.openalliance.ad.annotations.b
    public void V(final String str) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.3
            @Override // java.lang.Runnable
            public void run() {
                String str2 = str;
                if (str2 == null || !TextUtils.equals(str2, b.this.f13533h)) {
                    return;
                }
                b.this.i();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Z() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.4
            @Override // java.lang.Runnable
            public void run() {
                b.this.j();
            }
        });
    }

    public void Z(int i10) {
        this.f13549z = i10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Z(final String str) {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.8
            @Override // java.lang.Runnable
            public void run() {
                try {
                    b.this.C(str);
                } catch (dr e10) {
                    ex.Code(b.I, "set media file error:%s", e10.getMessage());
                    ex.I(b.I, "set media file error:".concat(e10.getClass().getSimpleName()));
                }
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void a() {
        synchronized (this.f13543s) {
            try {
                int i10 = this.f13531f - 1;
                this.f13531f = i10;
                if (i10 < 0) {
                    this.f13531f = 0;
                }
                if (ex.Code()) {
                    ex.Code(I, "release - instanceRefCount: %d - agent: %s", Integer.valueOf(this.f13531f), this);
                }
                if (this.f13531f == 0) {
                    V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.31
                        @Override // java.lang.Runnable
                        public void run() {
                            b.this.y();
                        }
                    });
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public void b() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.33
            @Override // java.lang.Runnable
            public void run() {
                b.this.z();
            }
        });
    }

    @com.huawei.openalliance.ad.annotations.b
    public void c() {
        synchronized (this.f13543s) {
            try {
                this.f13531f++;
                if (ex.Code()) {
                    ex.Code(I, "acquire - instanceRefCount: %d - agent: %s", Integer.valueOf(this.f13531f), this);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public int d() {
        int i10;
        synchronized (this.f13543s) {
            i10 = this.f13531f;
        }
        return i10;
    }

    public void e() {
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.35
            @Override // java.lang.Runnable
            public void run() {
                b.this.E();
            }
        });
    }

    public void finalize() throws Throwable {
        super.finalize();
        V(new Runnable() { // from class: com.huawei.openalliance.ad.media.b.32
            @Override // java.lang.Runnable
            public void run() {
                b.this.y();
            }
        });
    }

    public String toString() {
        return "MediaPlayerAgent@" + Integer.toHexString(hashCode()) + " [" + bf.Code(this.f13533h) + "]";
    }
}
