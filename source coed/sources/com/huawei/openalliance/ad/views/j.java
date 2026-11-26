package com.huawei.openalliance.ad.views;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.animation.Animation;
import android.widget.ImageView;
import android.widget.Toast;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.inter.data.u;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.bg;

/* JADX INFO: loaded from: classes3.dex */
public class j implements fg, fh, fk, BaseVideoView.g, e {
    private static final String Z = "j";
    private VideoView B;
    private NativeVideoControlPanel C;
    private View D;
    private ImageView F;
    private ImageView L;
    private ImageView S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private View f20813a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private View f20814b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private View f20815c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20818f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f20820h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f20821i;
    private View.OnClickListener j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private a f20822k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f20823l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private u f20825n;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f20816d = "hPlT" + hashCode();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f20817e = "aPT" + hashCode();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20819g = true;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f20824m = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f20826o = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Runnable f20827p = new Runnable() { // from class: com.huawei.openalliance.ad.views.j.1
        @Override // java.lang.Runnable
        public void run() {
            if (j.this.B == null || !j.this.f20818f) {
                return;
            }
            j.this.V(true);
        }
    };

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private View.OnClickListener f20828q = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.6
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            j.this.L(!view.isSelected());
        }
    };

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Runnable f20829r = new Runnable() { // from class: com.huawei.openalliance.ad.views.j.8
        @Override // java.lang.Runnable
        public void run() {
            j.this.Code(false, true);
        }
    };

    public interface a {
        void Code();

        void Code(boolean z10);

        void Code(boolean z10, int i10);

        void V(boolean z10, int i10);
    }

    public j(VideoView videoView, NativeVideoControlPanel nativeVideoControlPanel) {
        Code(videoView);
        Code(nativeVideoControlPanel);
    }

    private void Code(int i10, boolean z10, boolean z11) {
        NativeVideoControlPanel nativeVideoControlPanel;
        C();
        if (z11) {
            i10 = 0;
        }
        this.f20820h = i10;
        bd.Code(this.f20816d);
        if (this.S != null && (nativeVideoControlPanel = this.C) != null && nativeVideoControlPanel.V() != 0) {
            this.S.setImageResource(this.C.V());
            bb.Code(this.S);
        }
        if (!z10) {
            f();
            a(false);
        }
        View view = this.f20814b;
        if (view == null || view.getVisibility() != 0) {
            Code(true, true);
        }
        ImageView imageView = this.S;
        if (imageView != null) {
            imageView.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10, boolean z11) {
        boolean zCode;
        View view = this.f20813a;
        if (z11) {
            zCode = bg.Code(view, z10 ? 0 : 8);
        } else {
            zCode = bg.Code(view, z10);
        }
        if (zCode) {
            if (z10) {
                c(z11);
            } else {
                d(z11);
            }
        }
    }

    private void D(boolean z10) {
        a aVar = this.f20822k;
        if (aVar != null) {
            aVar.Code(z10);
        }
    }

    private void I(NativeVideoControlPanel nativeVideoControlPanel) {
        ImageView imageViewB = nativeVideoControlPanel.B();
        this.F = imageViewB;
        if (imageViewB != null) {
            imageViewB.setOnClickListener(this.f20828q);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L(boolean z10) {
        ex.V(Z, "switchSound: " + z10);
        VideoView videoView = this.B;
        if (videoView == null) {
            return;
        }
        if (z10) {
            videoView.c();
        } else {
            videoView.b();
        }
        bd.Code(this.f20816d);
        if (this.B.a()) {
            r();
        }
    }

    private void V(NativeVideoControlPanel nativeVideoControlPanel) {
        View viewD = nativeVideoControlPanel.D();
        this.f20815c = viewD;
        if (viewD != null) {
            viewD.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    j.this.e();
                }
            });
        }
    }

    private void Z(NativeVideoControlPanel nativeVideoControlPanel) {
        ImageView imageViewCode = nativeVideoControlPanel.Code();
        this.S = imageViewCode;
        if (imageViewCode != null) {
            imageViewCode.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (j.this.f20822k != null) {
                        j.this.f20822k.Code();
                    }
                    if (j.this.f20826o != 10) {
                        j.this.m();
                        return;
                    }
                    ex.Code(j.Z, "linkedVideoMode is " + j.this.f20826o);
                    j.this.p();
                }
            });
            if (nativeVideoControlPanel.V() > 0) {
                this.S.setImageResource(nativeVideoControlPanel.V());
                bb.Code(this.S);
            }
        }
    }

    private void a(boolean z10) {
        this.f20819g = !z10;
        NativeVideoControlPanel nativeVideoControlPanel = this.C;
        if (nativeVideoControlPanel != null) {
            nativeVideoControlPanel.Code(z10);
        }
    }

    private void b(boolean z10) {
        if (this.B == null) {
            return;
        }
        if (z10 || this.f20823l == 1 || this.f20824m) {
            s();
        } else {
            t();
        }
    }

    private void c(boolean z10) {
        VideoView videoView;
        a aVar = this.f20822k;
        if (aVar == null || (videoView = this.B) == null) {
            return;
        }
        aVar.Code(z10, videoView.getCurrentState().V());
    }

    private void d() {
        NativeVideoControlPanel nativeVideoControlPanel = this.C;
        if (nativeVideoControlPanel == null) {
            return;
        }
        this.D = nativeVideoControlPanel.C();
        this.f20813a = this.C.L();
        View viewF = this.C.F();
        this.f20814b = viewF;
        if (viewF != null) {
            viewF.setClickable(true);
        }
        ImageView imageViewS = this.C.S();
        this.L = imageViewS;
        if (imageViewS != null) {
            imageViewS.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    j.this.n();
                }
            });
        }
        I(this.C);
        j();
        h();
        a(false);
        F();
    }

    private void d(boolean z10) {
        VideoView videoView;
        a aVar = this.f20822k;
        if (aVar == null || (videoView = this.B) == null) {
            return;
        }
        aVar.V(z10, videoView.getCurrentState().V());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        bd.Code(this.f20817e);
        h();
        if (this.f20826o == 10) {
            p();
        }
        VideoView videoView = this.B;
        if (videoView != null && !videoView.getCurrentState().Code()) {
            f();
        }
        V(false);
    }

    private void f() {
        if (this.L == null) {
            return;
        }
        ex.Code(Z, "showPreviewView");
        Animation animation = this.L.getAnimation();
        if (animation != null) {
            animation.cancel();
        }
        bg.Code((View) this.L, true);
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.setAlpha(0.0f);
        }
    }

    private void g() {
        VideoView videoView;
        ex.Code(Z, "hidePreviewView");
        bg.Code(this.L, 8, 300, 300);
        if (this.L == null || (videoView = this.B) == null) {
            return;
        }
        videoView.setAlpha(1.0f);
    }

    private void h() {
        View view = this.f20814b;
        if (view != null) {
            view.setVisibility(8);
        }
    }

    private void i() {
        View view = this.f20814b;
        if (view != null) {
            view.setVisibility(0);
        }
    }

    private void j() {
        k();
        Z(this.C);
        V(this.C);
        if (this.f20826o == 10) {
            l();
        }
    }

    private void k() {
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.Code((fk) this);
            this.B.Code((fg) this);
            this.B.Code((fh) this);
            this.B.Code((e) this);
            this.B.setSurfaceListener(this);
            this.B.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    j.this.o();
                }
            });
        }
    }

    private void l() {
        NativeVideoControlPanel nativeVideoControlPanel = this.C;
        if (nativeVideoControlPanel != null) {
            nativeVideoControlPanel.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.j.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    j.this.p();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m() {
        if (this.B == null) {
            return;
        }
        bd.Code(this.f20817e);
        if (this.B.a()) {
            bd.Code(this.f20816d);
            this.B.L();
            return;
        }
        if (!al.Z(this.B.getContext())) {
            Toast.makeText(this.B.getContext(), R.string.hiad_network_no_available, 0).show();
            return;
        }
        if (this.f20824m || this.f20823l == 1 || al.I(this.B.getContext())) {
            V(false);
            r();
        } else {
            ex.V(Z, "non wifi, show alert");
            this.B.L();
            i();
            q();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n() {
        View.OnClickListener onClickListener = this.j;
        if (onClickListener != null) {
            onClickListener.onClick(this.L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        View.OnClickListener onClickListener;
        VideoView videoView = this.B;
        if (videoView == null || (onClickListener = this.j) == null) {
            return;
        }
        onClickListener.onClick(videoView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        View.OnClickListener onClickListener;
        if (this.B == null || (onClickListener = this.j) == null) {
            return;
        }
        onClickListener.onClick(this.C);
    }

    private void q() {
        Code(false, false);
    }

    private void r() {
        bd.Code(this.f20816d);
        bd.Code(this.f20829r, this.f20816d, 3000L);
    }

    private void s() {
        if (this.B == null) {
            return;
        }
        h();
        if (!this.B.getCurrentState().Code()) {
            f();
        }
        if (this.f20818f && !this.f20821i) {
            V(true);
        } else {
            if (this.B.a()) {
                return;
            }
            F();
        }
    }

    private void t() {
        VideoView videoView = this.B;
        if (videoView != null) {
            if ((!videoView.getCurrentState().Code(com.huawei.openalliance.ad.media.e.PREPARING) && !this.B.a()) || this.f20824m || this.f20823l == 1) {
                return;
            }
            this.B.D();
            if (this.f20814b != null) {
                i();
                q();
            }
        }
    }

    private void u() {
        VideoView videoView = this.B;
        if (videoView != null) {
            if (videoView.getCurrentState().Code(com.huawei.openalliance.ad.media.e.PREPARING) || this.B.a()) {
                this.B.L();
            }
        }
    }

    public void B() {
        ex.Code(Z, "setForImageOnly");
        Code((VideoView) null);
        Code(false, false);
        a(false);
    }

    public void B(int i10) {
        ex.Code(Z, "linkedVideoMode is " + i10);
        this.f20826o = i10;
    }

    public void B(boolean z10) {
        ex.V(Z, "setMuteBtn: " + z10);
        ImageView imageViewB = this.C.B();
        if (imageViewB != null) {
            imageViewB.setSelected(!z10);
        }
    }

    public void C() {
        bd.Code(this.f20817e);
    }

    public void C(boolean z10) {
        if (ex.Code()) {
            ex.Code(Z, "setPlayBtn: %s", Boolean.valueOf(z10));
        }
        ImageView imageView = this.S;
        if (imageView != null) {
            imageView.setEnabled(z10);
        }
    }

    @Override // com.huawei.hms.ads.fg
    public void Code() {
        View view = this.D;
        if (view == null || view.getVisibility() == 0) {
            return;
        }
        this.D.setVisibility(0);
        ImageView imageView = this.S;
        if (imageView != null) {
            imageView.setVisibility(4);
        }
    }

    @Override // com.huawei.hms.ads.fg
    public void Code(int i10) {
    }

    @Override // com.huawei.hms.ads.fk
    public void Code(int i10, int i11) {
        u uVar;
        if (i11 <= 0 || (uVar = this.f20825n) == null) {
            return;
        }
        uVar.Code(i11);
    }

    public void Code(long j) {
        VideoView videoView;
        String str = Z;
        ex.V(str, "autoPlay - delayMs: %d", Long.valueOf(j));
        bd.Code(this.f20817e);
        if (!this.f20818f || (videoView = this.B) == null) {
            return;
        }
        if (videoView.a()) {
            ex.Code(str, "autoPlay - video is playing");
            V(true);
        } else {
            ex.Code(str, "autoPlay - start delay runnable");
            this.B.e();
            bd.Code(this.f20827p, this.f20817e, j);
        }
    }

    public void Code(Bitmap bitmap) {
        ImageView imageView = this.L;
        if (imageView != null) {
            imageView.setImageBitmap(bitmap);
        }
    }

    public void Code(Drawable drawable) {
        ImageView imageView = this.L;
        if (imageView != null) {
            imageView.setImageDrawable(drawable);
        }
    }

    public void Code(View.OnClickListener onClickListener) {
        this.j = onClickListener;
    }

    public void Code(u uVar) {
        this.f20825n = uVar;
    }

    @Override // com.huawei.hms.ads.fk
    public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
        NativeVideoControlPanel nativeVideoControlPanel;
        if (this.S != null && (nativeVideoControlPanel = this.C) != null && nativeVideoControlPanel.I() != 0) {
            this.S.setImageResource(this.C.I());
        }
        g();
        if (this.f20819g) {
            Code(false, false);
        } else {
            r();
        }
        a(true);
    }

    @Override // com.huawei.hms.ads.fh
    public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
        Code(i10, false, false);
    }

    public void Code(NativeVideoControlPanel nativeVideoControlPanel) {
        this.C = nativeVideoControlPanel;
        d();
    }

    public void Code(VideoView videoView) {
        this.B = videoView;
    }

    public void Code(a aVar) {
        this.f20822k = aVar;
    }

    public void Code(String str) {
        VideoView videoView;
        if (this.C == null || (videoView = this.B) == null) {
            return;
        }
        videoView.setVideoFileUrl(str);
    }

    @Override // com.huawei.openalliance.ad.views.e
    public void Code(boolean z10) {
        b(z10);
    }

    public void D() {
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.L();
        }
    }

    public void F() {
        Code(true, false);
    }

    public void F(boolean z10) {
        this.f20824m = z10;
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView.g
    public void I() {
        f();
        a(false);
    }

    public void I(int i10) {
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.setDefaultDuration(i10);
        }
    }

    @Override // com.huawei.hms.ads.fk
    public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Code(i10, false, false);
    }

    public void I(boolean z10) {
        this.f20818f = z10;
    }

    public void L() {
        this.f20821i = true;
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.pauseView();
        }
    }

    public void S() {
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.D();
        }
        h();
        a(false);
        F();
        f();
    }

    public void S(boolean z10) {
        if (z10) {
            Code((String) null);
            V(0);
            I(0);
            Code((Bitmap) null);
        }
        f();
        F();
    }

    @Override // com.huawei.hms.ads.fg
    public void V() {
        View view = this.D;
        if (view == null || view.getVisibility() != 0) {
            return;
        }
        this.D.setVisibility(8);
    }

    public void V(int i10) {
        ex.Code(Z, "setPreferStartPlayTime " + i10);
        this.f20820h = i10;
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.setPreferStartPlayTime(i10);
        }
    }

    @Override // com.huawei.hms.ads.fk
    public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Code(i10, true, false);
    }

    public void V(boolean z10) {
        if (this.B != null) {
            D(z10);
            this.B.setPreferStartPlayTime(this.f20820h);
            this.B.Code(z10);
        }
    }

    @Override // com.huawei.openalliance.ad.views.e
    public void Z() {
        u();
    }

    public void Z(int i10) {
        this.f20823l = i10;
    }

    @Override // com.huawei.hms.ads.fk
    public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
        Code(i10, false, true);
    }

    public void Z(boolean z10) {
        ex.V(Z, "toggleMute: " + z10);
        if (this.B == null || this.C == null) {
            return;
        }
        B(z10);
        if (z10) {
            this.B.b();
        } else {
            this.B.c();
        }
    }

    public void a() {
        this.f20821i = false;
        VideoView videoView = this.B;
        if (videoView != null) {
            videoView.resumeView();
        }
    }
}
