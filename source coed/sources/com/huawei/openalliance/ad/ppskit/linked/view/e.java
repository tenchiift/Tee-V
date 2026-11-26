package com.huawei.openalliance.ad.ppskit.linked.view;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.animation.Animation;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.activity.PPSActivity;
import com.huawei.openalliance.ad.ppskit.lm;
import com.huawei.openalliance.ad.ppskit.lq;
import com.huawei.openalliance.ad.ppskit.ls;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.mi;
import com.huawei.openalliance.ad.ppskit.nh;
import com.huawei.openalliance.ad.ppskit.ni;
import com.huawei.openalliance.ad.ppskit.nk;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.ds;
import com.huawei.openalliance.ad.ppskit.views.VideoView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class e implements nh, ni, nk, VideoView.f, VideoView.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f16647a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f16648b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16649c = 2;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f16650d = 200;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f16651e = 3000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f16652f = "hPlT";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16653g = "hBPlT";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f16654h = "aPT";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f16655i = 1000;
    private static final String j = "e";
    private View A;
    private View B;
    private LinkedWifiAlertPlayButton C;
    private lq D;
    private boolean E;
    private int G;
    private boolean H;
    private int I;
    private int J;
    private int L;
    private int N;
    private int P;
    private lm Q;
    private View.OnClickListener U;
    private a V;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private PPSActivity.c f16656aa;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private boolean f16661af;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private VideoView f16665n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private SeekBar f16666o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private LinkedNativeViewControlPanel f16667p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private ImageView f16668q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private ImageView f16669r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private ImageView f16670s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private ImageView f16671t;
    private TextView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private TextView f16672v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Context f16673w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f16674x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private View f16675y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private ImageView f16676z;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final String f16662k = f16652f + hashCode();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final String f16663l = f16653g + hashCode();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final String f16664m = f16654h + hashCode();
    private boolean F = true;
    private boolean K = true;
    private int M = 0;
    private int O = 0;
    private String R = "n";
    private boolean S = false;
    private final Runnable T = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.1
        @Override // java.lang.Runnable
        public void run() {
            if (e.this.f16665n == null || !e.this.E) {
                return;
            }
            e eVar = e.this;
            eVar.k(eVar.D.a(2, e.this.K));
        }
    };
    private d W = new d();
    private final Runnable X = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.4
        @Override // java.lang.Runnable
        public void run() {
            e.this.A();
        }
    };
    private final Runnable Y = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.5
        @Override // java.lang.Runnable
        public void run() {
            e.this.r();
            e.this.A();
        }
    };
    private final View.OnClickListener Z = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.6
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            e.this.k(!view.isSelected());
        }
    };

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private boolean f16657ab = false;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private final View.OnClickListener f16658ac = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.7
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            e eVar = e.this;
            eVar.f16657ab = !eVar.f16657ab;
            if (e.this.f16656aa != null) {
                e.this.f16656aa.a(e.this.f16657ab);
            }
        }
    };

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private final View.OnClickListener f16659ad = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.8
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (e.this.W != null && e.this.W.d()) {
                e.this.W.c();
            }
            e.this.e();
            e.this.s();
            e.this.R();
            int i10 = e.this.f16674x;
            if (i10 == 0) {
                e.this.V.b();
            } else if (i10 != 1) {
                e.this.V.d();
            } else {
                e.this.V.c();
            }
            e.this.L();
        }
    };

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private SeekBar.OnSeekBarChangeListener f16660ae = new SeekBar.OnSeekBarChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.3
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i10, boolean z10) {
            if (z10) {
                lw.a(e.j, "onProgressChanged %s", Integer.valueOf(i10));
                e.this.f16665n.a(i10);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            e.this.f16661af = true;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            e.this.f16661af = false;
        }
    };

    public interface a {
        void a();

        void a(boolean z10);

        void a(boolean z10, int i10);

        void b();

        void b(boolean z10, int i10);

        void c();

        void d();
    }

    public e(Context context, VideoView videoView, LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        this.f16673w = context;
        a(videoView);
        a(linkedNativeViewControlPanel);
    }

    private void E() {
        if (this.f16667p == null) {
            return;
        }
        B();
        this.f16675y = this.f16667p.l();
        this.A = this.f16667p.p();
        View viewN = this.f16667p.n();
        this.B = viewN;
        if (viewN != null) {
            viewN.setClickable(true);
        }
        ImageView imageViewM = this.f16667p.m();
        this.f16676z = imageViewM;
        if (imageViewM != null) {
            imageViewM.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.9
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    e.this.M();
                }
            });
        }
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.10
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    e.this.N();
                }
            });
        }
        e(this.f16667p);
        c(this.f16667p);
        K();
        d(this.f16667p);
        J();
        I();
        b(this.f16667p);
        i();
        l(false);
        z();
    }

    private void F() {
        dn.a(this.f16664m);
        i();
        VideoView videoView = this.f16665n;
        if (videoView != null && !videoView.getCurrentState().a()) {
            G();
        }
        a(false);
    }

    private void G() {
        if (this.f16676z == null) {
            return;
        }
        lw.a(j, "showPreviewView");
        Animation animation = this.f16676z.getAnimation();
        if (animation != null) {
            animation.cancel();
        }
        ds.a(this.f16676z, true);
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.setAlpha(0.0f);
        }
    }

    private String H() {
        int i10 = this.N;
        if (i10 == 0) {
            return null;
        }
        long j10 = ((100 - this.I) * i10) / 100;
        lw.a(j, " left data is %s", Long.valueOf(j10));
        if (j10 == 0) {
            return null;
        }
        return de.a(this.f16673w, j10);
    }

    private void I() {
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.a((nk) this);
            this.f16665n.a((nh) this);
            this.f16665n.a((ni) this);
            this.f16665n.a((VideoView.f) this);
            this.f16665n.setSurfaceListener(this);
        }
    }

    private void J() {
        ImageView imageViewI = this.f16667p.i();
        this.f16671t = imageViewI;
        if (imageViewI != null) {
            imageViewI.setOnClickListener(this.f16659ad);
        }
    }

    private void K() {
        LinkedNativeViewControlPanel linkedNativeViewControlPanel = this.f16667p;
        if (linkedNativeViewControlPanel == null) {
            return;
        }
        ImageView imageViewG = linkedNativeViewControlPanel.g();
        this.f16670s = imageViewG;
        if (imageViewG != null) {
            imageViewG.setOnClickListener(this.f16658ac);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L() {
        if (this.f16665n == null) {
            return;
        }
        i(true);
        dn.a(this.f16664m);
        if (this.f16665n.d()) {
            dn.a(this.f16662k);
            this.f16665n.c();
            h(0);
        } else {
            lq lqVar = this.D;
            if (lqVar != null) {
                k(lqVar.a(1, this.K));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void M() {
        View.OnClickListener onClickListener = this.U;
        if (onClickListener != null) {
            onClickListener.onClick(this.f16676z);
        }
        C();
        R();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void N() {
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            this.U.onClick(videoView);
            C();
            R();
        }
    }

    private void O() {
        dn.a(this.f16662k);
        dn.a(this.X, this.f16662k, 200L);
    }

    private void P() {
        if (this.f16665n == null) {
            return;
        }
        i();
        if (!this.f16665n.getCurrentState().a()) {
            G();
        }
        if (this.E && !this.H) {
            a(true);
        } else {
            if (this.f16665n.d()) {
                return;
            }
            z();
        }
    }

    private void Q() {
        VideoView videoView = this.f16665n;
        if (videoView == null) {
            return;
        }
        if (videoView.getCurrentState().a()) {
            this.f16665n.c();
        }
        i();
        k();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void R() {
        dn.a(this.f16663l);
        dn.a(this.Y, this.f16663l, 3000L);
    }

    private void S() {
        Q();
    }

    private void a(int i10, String str, boolean z10) {
        int i11 = this.O;
        if (i11 >= 1000 || i11 == 0 || z10) {
            lw.b(j, "set progress from linked view " + i10);
            this.O = 0;
            Intent intent = new Intent("com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED");
            intent.putExtra("linked_ad_played_in_linked", true);
            intent.putExtra("linked_ad_play_progress", i10);
            intent.putExtra("linked_ad_sound_switch", str);
            intent.putExtra(ls.f16762c, this.Q.u());
            if (!ay.b(this.f16673w)) {
                com.huawei.openalliance.ad.ppskit.msgnotify.c.a(this.f16673w, this.Q.u(), "linked_landing_status_receive", intent);
            } else {
                intent.setPackage(this.Q.u());
                this.f16673w.sendBroadcast(intent);
            }
        }
    }

    private void a(int i10, boolean z10, boolean z11) {
        if (z11 || this.W.d()) {
            h(2);
        } else {
            h(0);
        }
        j(i10);
        f();
        if (z11) {
            i10 = 0;
        }
        this.G = i10;
        dn.a(this.f16662k);
        if (this.f16668q != null && LinkedNativeViewControlPanel.a() != 0) {
            this.f16668q.setImageResource(LinkedNativeViewControlPanel.a());
            dh.a(this.f16668q);
        }
        if (!z10) {
            G();
            l(false);
        }
        if (!z11) {
            z();
        }
        s();
    }

    private void a(LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        this.f16667p = linkedNativeViewControlPanel;
        E();
    }

    private void a(VideoView videoView) {
        this.f16665n = videoView;
    }

    private void a(boolean z10, boolean z11) {
        VideoView videoView = this.f16665n;
        if (videoView == null || videoView.d()) {
            return;
        }
        i();
        mi currentState = this.f16665n.getCurrentState();
        String str = j;
        lw.a(str, "currentState %s", currentState.toString());
        if (z11 || !currentState.a(mi.a.PLAYBACK_COMPLETED)) {
            if (!currentState.a()) {
                G();
            }
            if (!z10) {
                dn.a(this.f16664m);
            }
            lw.a(str, "playVideo, viewPaused is %s", Boolean.valueOf(this.H));
            if ((this.E || z11) && !this.H) {
                a(z10);
                h(1);
            } else if (this.f16665n.d()) {
                return;
            } else {
                z();
            }
            s();
            R();
        }
    }

    private void b(LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        LinkedWifiAlertPlayButton linkedWifiAlertPlayButtonO = linkedNativeViewControlPanel.o();
        this.C = linkedWifiAlertPlayButtonO;
        if (linkedWifiAlertPlayButtonO != null) {
            linkedWifiAlertPlayButtonO.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.11
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    CharSequence text = e.this.C.getText();
                    String string = e.this.f16673w != null ? e.this.f16673w.getResources().getString(R.string.hiad_continue_to_play) : null;
                    if (string != null && string.equals(text)) {
                        e.this.K = false;
                        if (e.this.V != null) {
                            e.this.V.a();
                        }
                    }
                    if (e.this.D != null) {
                        e eVar = e.this;
                        eVar.k(eVar.D.a(1, e.this.K));
                    }
                }
            });
        }
    }

    private void c(LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        ImageView imageViewF = linkedNativeViewControlPanel.f();
        this.f16669r = imageViewF;
        if (imageViewF != null) {
            x();
            this.f16669r.setOnClickListener(this.Z);
        }
    }

    private void d(LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        SeekBar seekBarH = linkedNativeViewControlPanel.h();
        this.f16666o = seekBarH;
        if (seekBarH != null) {
            u();
            this.f16666o.setOnSeekBarChangeListener(this.f16660ae);
        }
        this.u = linkedNativeViewControlPanel.j();
        this.f16672v = linkedNativeViewControlPanel.k();
    }

    private void e(LinkedNativeViewControlPanel linkedNativeViewControlPanel) {
        ImageView imageViewE = linkedNativeViewControlPanel.e();
        this.f16668q = imageViewE;
        if (imageViewE != null) {
            imageViewE.setClickable(true);
            this.f16668q.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.e.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    lw.a(e.j, "onClick, currentState %s", e.this.f16665n.getCurrentState().toString());
                    if (e.this.f16665n.d()) {
                        e.this.V.c();
                    } else {
                        e.this.V.b();
                    }
                    e.this.L();
                }
            });
            if (LinkedNativeViewControlPanel.a() > 0) {
                this.f16668q.setImageResource(LinkedNativeViewControlPanel.a());
                dh.a(this.f16668q);
            }
            z();
        }
    }

    private void j(int i10) {
        int i11 = this.L;
        if (i11 != 0) {
            int i12 = (i10 * 100) / i11;
            this.I = i12;
            lw.a(j, " currentProgress is %s", Integer.valueOf(i12));
        } else {
            int i13 = this.M;
            if (i13 != 0) {
                String str = j;
                lw.a(str, "calculateCurrentProgress defaultVideoDuration %s", Integer.valueOf(i13));
                int i14 = (i10 * 100) / this.M;
                this.I = i14;
                lw.a(str, " currentProgress is %s", Integer.valueOf(i14));
            }
        }
        if (this.I >= 100) {
            lw.b(j, "progress bigger than 100, play from start.");
            this.I = 0;
        }
    }

    private void j(boolean z10) {
        a aVar = this.V;
        if (aVar != null) {
            aVar.a(z10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(int i10) {
        lw.a(j, "strategyMode is %s", Integer.valueOf(i10));
        if (i10 == 1) {
            S();
            return;
        }
        if (i10 == 101) {
            a(false, true);
            return;
        }
        if (i10 == 102) {
            a(true, false);
        } else if (i10 == 201) {
            o(true);
        } else {
            if (i10 != 202) {
                return;
            }
            o(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(boolean z10) {
        String str;
        lw.b(j, "switchSound: " + z10);
        VideoView videoView = this.f16665n;
        if (videoView == null) {
            return;
        }
        if (z10) {
            videoView.f();
            str = "y";
        } else {
            videoView.e();
            str = "n";
        }
        this.R = str;
        dn.a(this.f16662k);
        if (this.f16665n.d()) {
            O();
        }
    }

    private void l(boolean z10) {
        this.F = !z10;
    }

    private void m(boolean z10) {
        VideoView videoView;
        a aVar = this.V;
        if (aVar == null || (videoView = this.f16665n) == null) {
            return;
        }
        aVar.a(z10, videoView.getCurrentState().b());
    }

    private void n(boolean z10) {
        VideoView videoView;
        a aVar = this.V;
        if (aVar == null || (videoView = this.f16665n) == null) {
            return;
        }
        aVar.b(z10, videoView.getCurrentState().b());
    }

    private void o(boolean z10) {
        VideoView videoView = this.f16665n;
        if (videoView == null) {
            return;
        }
        mi currentState = videoView.getCurrentState();
        lw.a(j, "currentState %s", currentState.toString());
        if (currentState.a(mi.a.PLAYING)) {
            this.f16665n.c();
        } else if (currentState.a(mi.a.PREPARING)) {
            this.f16665n.b();
            G();
        }
        i();
        j();
    }

    public void A() {
        lw.a(j, "hidePlayButton");
        a(this.f16668q);
    }

    public void B() {
        lw.a(j, "hideAllControlPanelDirectly");
        A();
        dn.a(this.f16663l);
        r();
    }

    public void C() {
        z();
        s();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nh
    public void a() {
        View view = this.f16675y;
        if (view == null || view.getVisibility() == 0) {
            return;
        }
        this.f16675y.setVisibility(0);
        A();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nh
    public void a(int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void a(int i10, int i11) {
        SeekBar seekBar;
        if (!this.f16661af && (seekBar = this.f16666o) != null && i11 > 0) {
            seekBar.setProgress(i10);
            a(this.u, i11);
        }
        if (i11 > 0) {
            this.I = i10;
            this.O += 200;
            a(i11, this.R, false);
        }
    }

    public void a(long j10) {
        VideoView videoView;
        String str = j;
        lw.b(str, "autoPlay - delayMs: %d", Long.valueOf(j10));
        dn.a(this.f16664m);
        if (!this.E || (videoView = this.f16665n) == null) {
            return;
        }
        if (!videoView.d()) {
            lw.a(str, "autoPlay - start delay runnable");
            dn.a(this.T, this.f16664m, j10);
            return;
        }
        lw.a(str, "autoPlay - video is playing");
        lq lqVar = this.D;
        if (lqVar != null) {
            k(lqVar.a(2, this.K));
        }
    }

    public void a(Bitmap bitmap) {
        ImageView imageView = this.f16676z;
        if (imageView != null) {
            imageView.setImageBitmap(bitmap);
        }
    }

    public void a(Drawable drawable) {
        ImageView imageView = this.f16676z;
        if (imageView != null) {
            imageView.setImageDrawable(drawable);
        }
    }

    public void a(View.OnClickListener onClickListener) {
        this.U = onClickListener;
    }

    public void a(View view) {
        if (view != null) {
            view.setVisibility(8);
        }
    }

    @SuppressLint({"DefaultLocale"})
    public void a(TextView textView, int i10) {
        if (textView == null) {
            return;
        }
        int i11 = i10 / 1000;
        textView.setText(String.format("%02d:%02d", Integer.valueOf((i11 % 3600) / 60), Integer.valueOf(i11 % 60)));
    }

    public void a(PPSActivity.c cVar) {
        this.f16656aa = cVar;
    }

    public void a(d dVar) {
        this.W = dVar;
    }

    public void a(a aVar) {
        this.V = aVar;
    }

    public void a(lm lmVar) {
        this.Q = lmVar;
    }

    public void a(lq lqVar) {
        this.D = lqVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void a(mh mhVar, int i10) {
        if (this.f16668q != null && this.f16667p != null && LinkedNativeViewControlPanel.b() != 0) {
            this.f16668q.setImageResource(LinkedNativeViewControlPanel.b());
        }
        this.S = false;
        A();
        h();
        h(1);
        if (this.F) {
            A();
        } else {
            O();
        }
        l(true);
        s();
        R();
        a(i10, this.R, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ni
    public void a(mh mhVar, int i10, int i11, int i12) {
        a(i10, false, false);
    }

    public void a(String str) {
        VideoView videoView;
        if (this.f16667p == null || (videoView = this.f16665n) == null) {
            return;
        }
        videoView.setVideoFileUrl(str);
    }

    public void a(boolean z10) {
        if (this.f16665n != null) {
            j(z10);
            if (this.f16674x == 2 || this.I == 0) {
                this.G = 0;
                this.I = 0;
                SeekBar seekBar = this.f16666o;
                if (seekBar != null) {
                    seekBar.setProgress(0);
                    this.f16665n.a(this.I);
                }
            }
            this.W.c();
            this.f16665n.setPreferStartPlayTime(this.G);
            this.f16665n.a(z10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nh
    public void b() {
        View view = this.f16675y;
        if (view == null || view.getVisibility() != 0) {
            return;
        }
        this.f16675y.setVisibility(8);
    }

    public void b(int i10) {
        lw.a(j, "setPreferStartPlayTime %s", Integer.valueOf(i10));
        this.G = i10;
        j(i10);
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.setPreferStartPlayTime(i10);
        }
    }

    public void b(View view) {
        if (view != null) {
            view.setVisibility(0);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void b(mh mhVar, int i10) {
        a(i10, true, false);
    }

    public void b(String str) {
        h(0);
        if (this.B != null) {
            this.f16667p.setNonWifiAlertMsg(str);
            this.C.setText(R.string.hiad_continue_to_play);
            b(this.B);
            A();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void b(boolean z10) {
        d dVar;
        if (this.D == null || this.f16665n == null || this.S || (dVar = this.W) == null || dVar.d()) {
            return;
        }
        k(this.D.a(z10, this.K));
    }

    public void c() {
        lw.a(j, "setForImageOnly");
        a((VideoView) null);
        i(false);
        A();
        l(false);
    }

    public void c(int i10) {
        this.L = i10;
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.setDefaultDuration(i10);
            a(this.f16672v, i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void c(mh mhVar, int i10) {
        lw.a(j, "onMediaStop playtime is %s", Integer.valueOf(i10));
        a(i10, false, false);
    }

    public void c(boolean z10) {
        lw.a(j, "setCanAutoPlay %s", Boolean.valueOf(z10));
        this.E = z10;
    }

    public void d() {
        l(false);
        A();
    }

    public void d(int i10) {
        this.M = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void d(mh mhVar, int i10) {
        lw.a(j, "onMediaCompletion");
        this.S = true;
        a(i10, false, true);
        if (this.W.b()) {
            d();
            this.W.a();
            h(2);
            s();
        } else {
            e();
            h(2);
        }
        a(i10, this.R, true);
        this.I = 0;
        i(false);
        lq lqVar = this.D;
        if (lqVar != null) {
            lqVar.b();
        }
    }

    public void d(boolean z10) {
        String str;
        lw.b(j, "toggleMute: " + z10);
        if (this.f16665n == null || this.f16667p == null) {
            return;
        }
        e(z10);
        if (z10) {
            this.f16665n.e();
            str = "n";
        } else {
            this.f16665n.f();
            str = "y";
        }
        this.R = str;
    }

    public void e() {
        View view = this.B;
        if (view == null || view.getVisibility() != 0) {
            z();
        }
        A();
        if (this.f16666o != null) {
            i(true);
        }
    }

    public void e(int i10) {
        this.N = i10;
    }

    public void e(boolean z10) {
        lw.b(j, "setMuteBtn: " + z10);
        ImageView imageViewF = this.f16667p.f();
        if (imageViewF != null) {
            imageViewF.setImageResource(dh.a(true, z10));
            imageViewF.setSelected(!z10);
            dh.a(imageViewF);
        }
    }

    public void f() {
        dn.a(this.f16664m);
    }

    public void f(int i10) {
        LinkedNativeViewControlPanel linkedNativeViewControlPanel = this.f16667p;
        if (linkedNativeViewControlPanel != null) {
            linkedNativeViewControlPanel.f().setVisibility(i10);
        }
    }

    public void f(boolean z10) {
        if (lw.a()) {
            lw.a(j, "setPlayBtn: %s", Boolean.valueOf(z10));
        }
        if (this.f16668q == null) {
            return;
        }
        lw.a(j, "isDetailViewVisible %s", Boolean.valueOf(this.W.d()));
        if (this.W.d()) {
            A();
        } else {
            this.f16668q.setEnabled(z10);
        }
    }

    public void g() {
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.b();
        }
        i();
        z();
        G();
    }

    public void g(int i10) {
        this.J = i10;
    }

    public void g(boolean z10) {
        if (z10) {
            a((String) null);
            b(0);
            c(0);
            d(0);
            a((Bitmap) null);
        }
        G();
        z();
    }

    public void h() {
        VideoView videoView;
        ds.a(this.f16676z, 8, 300, 300);
        if (this.f16676z == null || (videoView = this.f16665n) == null) {
            return;
        }
        videoView.setAlpha(1.0f);
    }

    public void h(int i10) {
        lw.a(j, "updateButtonState: %s", Integer.valueOf(i10));
        this.f16674x = i10;
        ImageView imageView = this.f16671t;
        if (imageView == null) {
            return;
        }
        if (i10 == 0) {
            imageView.setImageResource(LinkedNativeViewControlPanel.a());
            dh.a(this.f16671t);
        } else if (i10 == 1) {
            imageView.setImageResource(LinkedNativeViewControlPanel.b());
        } else {
            if (i10 != 2) {
                return;
            }
            imageView.setImageResource(LinkedNativeViewControlPanel.c());
            dh.a(this.f16671t);
        }
    }

    public void h(boolean z10) {
        this.K = z10;
    }

    public void i() {
        a(this.B);
    }

    public void i(int i10) {
        this.P = i10;
    }

    public void i(boolean z10) {
        SeekBar seekBar = this.f16666o;
        if (seekBar != null) {
            if (z10 && seekBar.getVisibility() != 0) {
                u();
            } else {
                if (z10 || this.f16666o.getVisibility() == 8) {
                    return;
                }
                t();
            }
        }
    }

    public void j() {
        h(0);
        if (this.B != null) {
            String strH = H();
            this.f16667p.setNonWifiAlertMsg(strH != null ? this.f16673w.getResources().getString(R.string.hiad_consuming_data_to_play_video, strH) : this.f16673w.getResources().getString(R.string.hiad_consume_data_to_play_video_no_data_size));
            this.C.setText(R.string.hiad_continue_to_play);
            B();
            this.W.c();
            b(this.B);
            this.f16665n.g();
        }
    }

    public void k() {
        if (this.W.d()) {
            this.W.a();
        }
        if (this.f16674x == 1) {
            h(0);
        }
        this.f16667p.setNonWifiAlertMsg(R.string.hiad_network_disconnect_to_try);
        this.C.setText(R.string.hiad_click_to_try_again);
        B();
        b(this.B);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void l() {
        d dVar;
        lq lqVar;
        if (this.f16665n == null || this.S || (dVar = this.W) == null || dVar.d() || (lqVar = this.D) == null) {
            return;
        }
        k(lqVar.a());
    }

    public ImageView m() {
        return this.f16676z;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.h
    public void n() {
        G();
        l(false);
    }

    public void o() {
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.c();
        }
    }

    public void p() {
        this.H = true;
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.p();
        }
    }

    public void q() {
        this.H = false;
        VideoView videoView = this.f16665n;
        if (videoView != null) {
            videoView.q();
        }
    }

    public void r() {
        t();
        v();
        y();
        A();
    }

    public void s() {
        View view = this.B;
        if (view != null && view.getVisibility() == 0) {
            r();
            return;
        }
        if (this.f16674x != 2) {
            u();
        }
        w();
        x();
    }

    public void t() {
        a(this.f16666o);
        a(this.u);
        a(this.f16672v);
    }

    public void u() {
        lw.a(j, "showProgressControlPanel: ");
        b(this.f16666o);
        b(this.u);
        b(this.f16672v);
    }

    public void v() {
        a(this.f16671t);
    }

    public void w() {
        b(this.f16671t);
    }

    public void x() {
        b(this.f16669r);
    }

    public void y() {
        a(this.f16669r);
    }

    public void z() {
        View view = this.B;
        if (view != null && view.getVisibility() == 0) {
            A();
            return;
        }
        View view2 = this.f16675y;
        if (view2 != null && view2.getVisibility() == 0) {
            A();
        } else if (this.W.d()) {
            A();
        } else {
            b(this.f16668q);
        }
    }
}
