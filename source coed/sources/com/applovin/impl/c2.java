package com.applovin.impl;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.StrictMode;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.applovin.communicator.AppLovinCommunicator;
import com.applovin.communicator.AppLovinCommunicatorMessage;
import com.applovin.communicator.AppLovinCommunicatorSubscriber;
import com.applovin.impl.adview.AppLovinTouchToClickListener;
import com.applovin.impl.adview.AppLovinVideoView;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinAdVideoPlaybackListener;
import com.applovin.sdk.AppLovinSdkUtils;
import com.iab.omid.library.applovin.adsession.FriendlyObstructionPurpose;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class c2 extends y1 implements AppLovinCommunicatorSubscriber {
    private final d2 N;
    private MediaPlayer O;
    private final View P;
    protected final AppLovinVideoView Q;
    protected final com.applovin.impl.a R;
    protected final com.applovin.impl.adview.g S;
    protected k0 T;
    protected final ImageView U;
    protected final ProgressBar V;
    protected ProgressBar W;
    protected ImageView X;
    private final d Y;
    private final Handler Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    private final Handler f6332a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    protected final c1 f6333b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    protected final c1 f6334c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    private final boolean f6335d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    protected boolean f6336e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    protected long f6337f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    private int f6338g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    private int f6339h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    protected boolean f6340i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    private boolean f6341j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    private final AtomicBoolean f6342k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    private final AtomicBoolean f6343l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    private long f6344m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    private long f6345n0;

    public class a implements c1.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ int f6346a;

        public a(int i10) {
            this.f6346a = i10;
        }

        @Override // com.applovin.impl.c1.b
        public void a() {
            c2 c2Var = c2.this;
            if (c2Var.T != null) {
                long seconds = ((long) this.f6346a) - TimeUnit.MILLISECONDS.toSeconds(c2Var.Q.getCurrentPosition());
                if (seconds <= 0) {
                    c2.this.f8927w = true;
                } else if (c2.this.P()) {
                    c2.this.T.setProgress((int) seconds);
                }
            }
        }

        @Override // com.applovin.impl.c1.b
        public boolean b() {
            return c2.this.P();
        }
    }

    public class b implements c1.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Integer f6348a;

        public b(Integer num) {
            this.f6348a = num;
        }

        @Override // com.applovin.impl.c1.b
        public void a() {
            c2 c2Var = c2.this;
            if (c2Var.f6340i0) {
                c2Var.V.setVisibility(8);
            } else {
                c2.this.V.setProgress((int) ((c2Var.Q.getCurrentPosition() / c2.this.f6337f0) * this.f6348a.intValue()));
            }
        }

        @Override // com.applovin.impl.c1.b
        public boolean b() {
            return !c2.this.f6340i0;
        }
    }

    public class c implements c1.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f6350a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Integer f6351b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Long f6352c;

        public c(long j, Integer num, Long l10) {
            this.f6350a = j;
            this.f6351b = num;
            this.f6352c = l10;
        }

        @Override // com.applovin.impl.c1.b
        public void a() {
            c2.this.W.setProgress((int) ((c2.this.f8924s / this.f6350a) * this.f6351b.intValue()));
            c2 c2Var = c2.this;
            c2Var.f8924s = this.f6352c.longValue() + c2Var.f8924s;
        }

        @Override // com.applovin.impl.c1.b
        public boolean b() {
            return c2.this.f8924s < this.f6350a;
        }
    }

    public class d implements MediaPlayer.OnPreparedListener, MediaPlayer.OnErrorListener, MediaPlayer.OnInfoListener, MediaPlayer.OnCompletionListener, AppLovinTouchToClickListener.OnClickListener {
        private d() {
        }

        public /* synthetic */ d(c2 c2Var, a aVar) {
            this();
        }

        @Override // com.applovin.impl.adview.AppLovinTouchToClickListener.OnClickListener
        public void onClick(View view, MotionEvent motionEvent) {
            c2.this.a(motionEvent);
        }

        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            com.applovin.impl.sdk.p pVar = c2.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                c2.this.f8909c.a("AppLovinFullscreenActivity", "Video completed");
            }
            c2.this.f6341j0 = true;
            c2 c2Var = c2.this;
            if (!c2Var.u) {
                c2Var.R();
            } else if (c2Var.h()) {
                c2.this.A();
            }
        }

        @Override // android.media.MediaPlayer.OnErrorListener
        public boolean onError(MediaPlayer mediaPlayer, int i10, int i11) {
            c2.this.g(androidx.mediarouter.media.x.c("Video view error (", i10, ",", i11, ")"));
            c2.this.Q.start();
            return true;
        }

        @Override // android.media.MediaPlayer.OnInfoListener
        public boolean onInfo(MediaPlayer mediaPlayer, int i10, int i11) {
            com.applovin.impl.sdk.p pVar = c2.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                c2.this.f8909c.a("AppLovinFullscreenActivity", androidx.mediarouter.media.x.c("MediaPlayer Info: (", i10, ", ", i11, ")"));
            }
            if (i10 == 701) {
                c2.this.Q();
                return false;
            }
            if (i10 != 3) {
                if (i10 != 702) {
                    return false;
                }
                c2.this.E();
                return false;
            }
            c2.this.f6333b0.b();
            c2 c2Var = c2.this;
            if (c2Var.S != null) {
                c2Var.O();
            }
            c2.this.E();
            return false;
        }

        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            c2.this.O = mediaPlayer;
            mediaPlayer.setOnInfoListener(c2.this.Y);
            mediaPlayer.setOnErrorListener(c2.this.Y);
            float f10 = !c2.this.f6336e0 ? 1 : 0;
            mediaPlayer.setVolume(f10, f10);
            c2.this.f8926v = (int) TimeUnit.MILLISECONDS.toSeconds(mediaPlayer.getDuration());
            c2.this.d(mediaPlayer.getDuration());
            c2.this.N();
            com.applovin.impl.sdk.p pVar = c2.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                c2.this.f8909c.a("AppLovinFullscreenActivity", "MediaPlayer prepared: " + c2.this.O);
            }
        }
    }

    public class e implements View.OnClickListener {
        private e() {
        }

        public /* synthetic */ e(c2 c2Var, a aVar) {
            this();
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            c2 c2Var = c2.this;
            if (view == c2Var.S) {
                c2Var.S();
                return;
            }
            if (view == c2Var.U) {
                c2Var.T();
            } else if (com.applovin.impl.sdk.p.a()) {
                c2.this.f8909c.b("AppLovinFullscreenActivity", "Unhandled click on widget: " + view);
            }
        }
    }

    public c2(com.applovin.impl.sdk.ad.b bVar, Activity activity, Map map, com.applovin.impl.sdk.l lVar, AppLovinAdClickListener appLovinAdClickListener, AppLovinAdDisplayListener appLovinAdDisplayListener, AppLovinAdVideoPlaybackListener appLovinAdVideoPlaybackListener) {
        super(bVar, activity, map, lVar, appLovinAdClickListener, appLovinAdDisplayListener, appLovinAdVideoPlaybackListener);
        this.N = new d2(this.f8907a, this.f8910d, this.f8908b);
        a aVar = null;
        this.X = null;
        d dVar = new d(this, aVar);
        this.Y = dVar;
        Handler handler = new Handler(Looper.getMainLooper());
        this.Z = handler;
        Handler handler2 = new Handler(Looper.getMainLooper());
        this.f6332a0 = handler2;
        c1 c1Var = new c1(handler, this.f8908b);
        this.f6333b0 = c1Var;
        this.f6334c0 = new c1(handler2, this.f8908b);
        boolean zD0 = this.f8907a.D0();
        this.f6335d0 = zD0;
        this.f6336e0 = q7.e(this.f8908b);
        this.f6339h0 = -1;
        this.f6342k0 = new AtomicBoolean();
        this.f6343l0 = new AtomicBoolean();
        this.f6344m0 = -2L;
        this.f6345n0 = 0L;
        if (!bVar.hasVideoUrl()) {
            throw new IllegalStateException("Attempting to use fullscreen video ad presenter for non-video ad");
        }
        AppLovinVideoView appLovinVideoView = new AppLovinVideoView(activity);
        this.Q = appLovinVideoView;
        appLovinVideoView.setOnPreparedListener(dVar);
        appLovinVideoView.setOnCompletionListener(dVar);
        appLovinVideoView.setOnErrorListener(dVar);
        bVar.i().putString("video_view_address", g8.a(appLovinVideoView));
        View view = new View(activity);
        this.P = view;
        boolean z10 = false;
        view.setBackgroundColor(Color.argb(254, 0, 0, 0));
        if (((Boolean) lVar.a(z4.f9127q1)).booleanValue()) {
            view.setOnTouchListener(new AppLovinTouchToClickListener(lVar, z4.f9021e0, activity, dVar));
        } else {
            appLovinVideoView.setOnTouchListener(new AppLovinTouchToClickListener(lVar, z4.f9021e0, activity, dVar));
            view.setOnTouchListener(new y8());
        }
        e eVar = new e(this, aVar);
        if (bVar.f0() >= 0) {
            com.applovin.impl.adview.g gVar = new com.applovin.impl.adview.g(bVar.X(), activity);
            this.S = gVar;
            gVar.setVisibility(8);
            gVar.setOnClickListener(eVar);
        } else {
            this.S = null;
        }
        if (a(this.f6336e0, lVar)) {
            ImageView imageView = new ImageView(activity);
            this.U = imageView;
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setClickable(true);
            imageView.setOnClickListener(eVar);
            f(this.f6336e0);
        } else {
            this.U = null;
        }
        if (zD0) {
            com.applovin.impl.a aVar2 = new com.applovin.impl.a(activity, ((Integer) lVar.a(z4.f9111o2)).intValue(), R.attr.progressBarStyleLarge);
            this.R = aVar2;
            aVar2.setColor(Color.parseColor("#75FFFFFF"));
            aVar2.setBackgroundColor(Color.parseColor("#00000000"));
            aVar2.setVisibility(8);
            AppLovinCommunicator.getInstance(activity).subscribe(this, "video_caching_failed");
        } else {
            this.R = null;
        }
        int iC = c();
        if (((Boolean) lVar.a(z4.Y1)).booleanValue() && iC > 0) {
            z10 = true;
        }
        if (this.T == null && z10) {
            this.T = new k0(activity);
            int iT = bVar.t();
            this.T.setTextColor(iT);
            this.T.setTextSize(((Integer) lVar.a(z4.X1)).intValue());
            this.T.setFinishedStrokeColor(iT);
            this.T.setFinishedStrokeWidth(((Integer) lVar.a(z4.W1)).intValue());
            this.T.setMax(iC);
            this.T.setProgress(iC);
            c1Var.a("COUNTDOWN_CLOCK", TimeUnit.SECONDS.toMillis(1L), new a(iC));
        }
        if (!bVar.m0()) {
            this.V = null;
            return;
        }
        Long l10 = (Long) lVar.a(z4.f9085l2);
        Integer num = (Integer) lVar.a(z4.f9094m2);
        ProgressBar progressBar = new ProgressBar(activity, null, R.attr.progressBarStyleHorizontal);
        this.V = progressBar;
        a(progressBar, bVar.l0(), num.intValue());
        c1Var.a("PROGRESS_BAR", l10.longValue(), new b(num));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void H() {
        com.applovin.impl.a aVar = this.R;
        if (aVar != null) {
            aVar.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void I() {
        com.applovin.impl.a aVar = this.R;
        if (aVar != null) {
            aVar.a();
            com.applovin.impl.a aVar2 = this.R;
            Objects.requireNonNull(aVar2);
            a(new na(aVar2, 1), 2000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void J() {
        this.f6344m0 = -1L;
        this.f6345n0 = SystemClock.elapsedRealtime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void K() {
        com.applovin.impl.a aVar = this.R;
        if (aVar != null) {
            aVar.a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void L() {
        this.f8923r = SystemClock.elapsedRealtime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void M() {
        if (this.f6340i0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.k("AppLovinFullscreenActivity", "Skip video resume - postitial shown");
                return;
            }
            return;
        }
        if (this.f8908b.o0().isApplicationPaused()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.k("AppLovinFullscreenActivity", "Skip video resume - app paused");
                return;
            }
            return;
        }
        if (this.f6339h0 < 0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.a("AppLovinFullscreenActivity", "Invalid last video position");
                return;
            }
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Resuming video at position " + this.f6339h0 + "ms for MediaPlayer: " + this.O);
        }
        this.Q.seekTo(this.f6339h0);
        this.Q.start();
        this.f6333b0.b();
        this.f6339h0 = -1;
        a(new com.applovin.impl.adview.r(this, 1), 250L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void O() {
        if (this.f6343l0.compareAndSet(false, true)) {
            a(this.S, this.f8907a.f0(), new androidx.appcompat.widget.x0(this, 1));
        }
    }

    private void a(ProgressBar progressBar, int i10, int i11) {
        progressBar.setMax(i11);
        progressBar.setPadding(0, 0, 0, 0);
        progressBar.setProgressTintList(ColorStateList.valueOf(i10));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(View view, MotionEvent motionEvent) {
        return true;
    }

    private static boolean a(boolean z10, com.applovin.impl.sdk.l lVar) {
        if (!((Boolean) lVar.a(z4.f9014d2)).booleanValue()) {
            return false;
        }
        if (!((Boolean) lVar.a(z4.f9023e2)).booleanValue() || z10) {
            return true;
        }
        return ((Boolean) lVar.a(z4.f9041g2)).booleanValue();
    }

    private void f(boolean z10) {
        AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) this.f8910d.getDrawable(z10 ? com.applovin.sdk.R.drawable.applovin_ic_unmute_to_mute : com.applovin.sdk.R.drawable.applovin_ic_mute_to_unmute);
        if (animatedVectorDrawable == null) {
            ImageViewUtils.setImageUri(this.U, z10 ? this.f8907a.I() : this.f8907a.d0(), this.f8908b);
            return;
        }
        this.U.setScaleType(ImageView.ScaleType.FIT_XY);
        this.U.setImageDrawable(animatedVectorDrawable);
        animatedVectorDrawable.start();
    }

    private void g(boolean z10) {
        this.f6338g0 = C();
        if (z10) {
            this.Q.pause();
        } else {
            this.Q.stopPlayback();
        }
    }

    @Override // com.applovin.impl.y1
    public void A() {
        this.N.a(this.f8917l);
        this.f8923r = SystemClock.elapsedRealtime();
    }

    public int C() {
        long currentPosition = this.Q.getCurrentPosition();
        if (this.f6341j0) {
            return 100;
        }
        return currentPosition > 0 ? (int) ((currentPosition / this.f6337f0) * 100.0f) : this.f6338g0;
    }

    public void D() {
        this.f8930z++;
        if (this.f8907a.v()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.a("AppLovinFullscreenActivity", "Dismissing ad on video skip...");
            }
            a("video_skip");
        } else {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.a("AppLovinFullscreenActivity", "Skipping video...");
            }
            R();
        }
    }

    public void E() {
        AppLovinSdkUtils.runOnUiThread(new androidx.appcompat.widget.y0(this, 2));
    }

    public boolean F() {
        if (this.K && this.f8907a.a1()) {
            return true;
        }
        return G();
    }

    public boolean G() {
        return C() >= this.f8907a.h0();
    }

    public void N() {
        long jR;
        long millis;
        if (this.f8907a.Q() >= 0 || this.f8907a.R() >= 0) {
            if (this.f8907a.Q() >= 0) {
                jR = this.f8907a.Q();
            } else {
                com.applovin.impl.sdk.ad.a aVar = (com.applovin.impl.sdk.ad.a) this.f8907a;
                long j = this.f6337f0;
                long j10 = j > 0 ? j : 0L;
                if (aVar.W0()) {
                    int iI1 = (int) ((com.applovin.impl.sdk.ad.a) this.f8907a).i1();
                    if (iI1 > 0) {
                        millis = TimeUnit.SECONDS.toMillis(iI1);
                    } else {
                        int iS = (int) aVar.s();
                        if (iS > 0) {
                            millis = TimeUnit.SECONDS.toMillis(iS);
                        }
                    }
                    j10 += millis;
                }
                jR = (long) ((((double) this.f8907a.R()) / 100.0d) * j10);
            }
            c(jR);
        }
    }

    public boolean P() {
        return (this.f8927w || this.f6340i0 || !this.Q.isPlaying()) ? false : true;
    }

    public void Q() {
        AppLovinSdkUtils.runOnUiThread(new ec(this, 1));
    }

    public void R() {
        c2 c2Var;
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Showing postitial...");
        }
        g(this.f8907a.d1());
        long jO = this.f8907a.O();
        if (jO > 0) {
            this.f8924s = 0L;
            Long l10 = (Long) this.f8908b.a(z4.f9155t2);
            Integer num = (Integer) this.f8908b.a(z4.f9180w2);
            ProgressBar progressBar = new ProgressBar(this.f8910d, null, R.attr.progressBarStyleHorizontal);
            this.W = progressBar;
            a(progressBar, this.f8907a.N(), num.intValue());
            c2Var = this;
            this.f6334c0.a("POSTITIAL_PROGRESS_BAR", l10.longValue(), c2Var.new c(jO, num, l10));
            c2Var.f6334c0.b();
        } else {
            c2Var = this;
        }
        c2Var.N.a(c2Var.f8916k, c2Var.j, b(), c2Var.W);
        StringBuilder sb2 = new StringBuilder("javascript:al_onPoststitialShow(");
        sb2.append(c2Var.f8930z);
        sb2.append(",");
        a(a0.g.c(sb2, c2Var.A, ");"), c2Var.f8907a.y());
        if (c2Var.f8916k != null) {
            if (c2Var.f8907a.s() >= 0) {
                a(c2Var.f8916k, c2Var.f8907a.s(), new ab.d(this, 1));
            } else {
                c2Var.f8916k.setVisibility(0);
            }
        }
        ArrayList arrayList = new ArrayList();
        com.applovin.impl.adview.g gVar = c2Var.f8916k;
        if (gVar != null) {
            arrayList.add(new j4(gVar, FriendlyObstructionPurpose.CLOSE_AD, "close button"));
        }
        com.applovin.impl.adview.k kVar = c2Var.j;
        if (kVar != null && kVar.a()) {
            com.applovin.impl.adview.k kVar2 = c2Var.j;
            arrayList.add(new j4(kVar2, FriendlyObstructionPurpose.NOT_VISIBLE, kVar2.getIdentifier()));
        }
        ProgressBar progressBar2 = c2Var.W;
        if (progressBar2 != null) {
            arrayList.add(new j4(progressBar2, FriendlyObstructionPurpose.OTHER, "postitial progress bar"));
        }
        c2Var.f8907a.getAdEventTracker().b(b(), arrayList);
        p();
        c2Var.f6340i0 = true;
    }

    public void S() {
        this.f6344m0 = SystemClock.elapsedRealtime() - this.f6345n0;
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", a0.g.d(new StringBuilder("Attempting to skip video with skip time: "), this.f6344m0, "ms"));
        }
        D();
    }

    public void T() {
        MediaPlayer mediaPlayer = this.O;
        if (mediaPlayer == null) {
            return;
        }
        try {
            float f10 = this.f6336e0 ? 1.0f : 0.0f;
            mediaPlayer.setVolume(f10, f10);
            boolean z10 = !this.f6336e0;
            this.f6336e0 = z10;
            f(z10);
            a(this.f6336e0, 0L);
        } catch (Throwable unused) {
        }
    }

    public void a(MotionEvent motionEvent) {
        if (this.f8907a.C0()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.a("AppLovinFullscreenActivity", "Clicking through video");
            }
            if (this.f8907a.e0() != null) {
                if (!((Boolean) this.f8908b.a(z4.f9177w)).booleanValue() || (context = this.f8910d) == null) {
                    Context context = b() != null ? b().getContext() : com.applovin.impl.sdk.l.p();
                }
                this.f8908b.l();
                com.applovin.impl.sdk.ad.b bVar = this.f8907a;
                v2.a(this.F, this.f8907a);
                this.A++;
            }
        }
    }

    @Override // com.applovin.impl.y1
    public void a(ViewGroup viewGroup) {
        String str;
        this.N.a(this.U, this.S, this.R, this.V, this.T, this.Q, this.P, b(), this.j, this.X, viewGroup);
        if (p0.e() && (str = this.f8908b.p0().getExtraParameters().get("audio_focus_request")) != null) {
            this.Q.setAudioFocusRequest(Integer.parseInt(str));
        }
        StrictMode.ThreadPolicy threadPolicyAllowThreadDiskReads = StrictMode.allowThreadDiskReads();
        if (((Boolean) this.f8908b.a(z4.f9018d6)).booleanValue() || !a(!this.f6335d0)) {
            this.Q.setVideoURI(this.f8907a.n0());
            StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
            com.applovin.impl.adview.k kVar = this.j;
            if (kVar != null) {
                kVar.b();
            }
            this.Q.start();
            if (this.f6335d0) {
                Q();
            }
            b();
            com.applovin.impl.sdk.ad.b bVar = this.f8907a;
            if (this.S != null) {
                this.f8908b.s0().a(new u6(this.f8908b, "scheduleSkipButton", new androidx.core.view.insets.b(this, 3)), f6.b.TIMEOUT, this.f8907a.g0(), true);
            }
            super.c(this.f6336e0);
        }
    }

    @Override // com.applovin.impl.y1
    public void a(String str) {
        this.f6333b0.a();
        this.f6334c0.a();
        this.Z.removeCallbacksAndMessages(null);
        this.f6332a0.removeCallbacksAndMessages(null);
        if (!((Boolean) this.f8908b.a(z4.T6)).booleanValue()) {
            com.applovin.impl.sdk.ad.b bVar = this.f8907a;
            if (bVar != null) {
                bVar.a(str);
            }
            m();
        }
        super.a(str);
    }

    @Override // com.applovin.impl.y1
    public void a(String str, long j) {
        super.a(str, j);
    }

    @Override // com.applovin.impl.y1
    public void b(long j) {
        a(new ah.a5(this, 1), j);
    }

    @Override // com.applovin.impl.y1
    public void b(boolean z10) {
        super.b(z10);
        if (z10) {
            b(0L);
            if (this.f6340i0) {
                this.f6334c0.b();
                return;
            }
            return;
        }
        if (this.f6340i0) {
            this.f6334c0.c();
        } else {
            v();
        }
    }

    public void d(long j) {
        this.f6337f0 = j;
    }

    @Override // com.applovin.impl.y1
    public void e() {
        super.e();
        A();
    }

    @Override // com.applovin.impl.y1
    public void f() {
        super.f();
        this.N.a((View) this.S);
        if (!h() || this.f6340i0) {
            A();
        }
    }

    public void g(String str) {
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVar = this.f8909c;
            StringBuilder sbB = androidx.appcompat.app.r.b("Encountered media error: ", str, " for ad: ");
            sbB.append(this.f8907a);
            pVar.b("AppLovinFullscreenActivity", sbB.toString());
        }
        if (this.f6342k0.compareAndSet(false, true)) {
            if (((Boolean) this.f8908b.a(z4.P0)).booleanValue()) {
                this.f8908b.I().d(this.f8907a, com.applovin.impl.sdk.l.p());
            }
            AppLovinAdDisplayListener appLovinAdDisplayListener = this.G;
            if (appLovinAdDisplayListener instanceof n2) {
                ((n2) appLovinAdDisplayListener).onAdDisplayFailed(str);
            }
            String str2 = this.f8907a instanceof r7 ? "handleVastVideoError" : "handleVideoError";
            this.f8908b.E().a(str2, str, this.f8907a);
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", str2);
            CollectionUtils.putStringIfValid("error_message", str, mapHashMap);
            this.f8908b.g().a(f2.G, this.f8907a, mapHashMap);
            a("media_error");
        }
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorEntity
    public String getCommunicatorId() {
        return "FullscreenVideoAdPresenter";
    }

    @Override // com.applovin.impl.y1
    public void m() {
        super.a(C(), this.f6335d0, F(), this.f6344m0);
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorSubscriber
    public void onMessageReceived(AppLovinCommunicatorMessage appLovinCommunicatorMessage) {
        if ("video_caching_failed".equals(appLovinCommunicatorMessage.getTopic())) {
            Bundle messageData = appLovinCommunicatorMessage.getMessageData();
            if (messageData.getLong("ad_id") == this.f8907a.getAdIdNumber() && this.f6335d0) {
                int i10 = messageData.getInt("load_response_code");
                String string = messageData.getString("load_exception_message");
                if ((string == null && !s0.a(i10)) || this.f6341j0 || this.Q.isPlaying()) {
                    return;
                }
                g("Video cache error during stream. ResponseCode=" + i10 + ", exception=" + string);
            }
        }
    }

    @Override // com.applovin.impl.y1
    public void r() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "Destroying video components");
        }
        try {
            if (this.f6335d0) {
                AppLovinCommunicator.getInstance(this.f8910d).unsubscribe(this, "video_caching_failed");
            }
            AppLovinVideoView appLovinVideoView = this.Q;
            if (appLovinVideoView != null) {
                appLovinVideoView.pause();
                this.Q.stopPlayback();
            }
            MediaPlayer mediaPlayer = this.O;
            if (mediaPlayer != null) {
                mediaPlayer.release();
            }
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("AppLovinFullscreenActivity", "Unable to destroy presenter", th2);
        }
        super.r();
    }

    @Override // com.applovin.impl.y1
    public void v() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Pausing video");
        }
        this.f6339h0 = this.Q.getCurrentPosition();
        this.Q.pause();
        this.f6333b0.c();
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Paused video at position " + this.f6339h0 + "ms");
        }
    }

    @Override // com.applovin.impl.y1
    public void w() {
        a((ViewGroup) null);
    }
}
