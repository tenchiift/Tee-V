package com.applovin.impl.adview;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.widget.RelativeLayout;
import com.applovin.impl.o1;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinSdkUtils;

/* JADX INFO: loaded from: classes.dex */
class f extends Dialog implements o1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Activity f6191a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6192b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6193c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final b f6194d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.a f6195e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private RelativeLayout f6196f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private e f6197g;

    public class a implements Animation.AnimationListener {
        public a() {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            f.this.f6197g.setClickable(true);
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
        }
    }

    public f(com.applovin.impl.sdk.ad.a aVar, b bVar, Activity activity, com.applovin.impl.sdk.l lVar) {
        super(activity, R.style.Theme.Translucent.NoTitleBar);
        if (aVar == null) {
            throw new IllegalArgumentException("No ad specified");
        }
        if (bVar == null) {
            throw new IllegalArgumentException("No main view specified");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (activity == null) {
            throw new IllegalArgumentException("No activity specified");
        }
        this.f6192b = lVar;
        this.f6193c = lVar.Q();
        this.f6191a = activity;
        this.f6194d = bVar;
        this.f6195e = aVar;
        requestWindowFeature(1);
        setCancelable(false);
    }

    private int a(int i10) {
        return AppLovinSdkUtils.dpToPx(this.f6191a, i10);
    }

    private void a() {
        this.f6194d.a("javascript:al_onCloseTapped();");
        dismiss("expanded_ad_dialog_close_button");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view) {
        a();
    }

    private void a(e.a aVar) {
        if (this.f6197g != null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6193c.k("ExpandedAdDialog", "Attempting to create duplicate close button");
                return;
            }
            return;
        }
        e eVarA = e.a(aVar, this.f6191a);
        this.f6197g = eVarA;
        eVarA.setVisibility(8);
        this.f6197g.setOnClickListener(new View.OnClickListener() { // from class: com.applovin.impl.adview.x
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f6232a.a(view);
            }
        });
        this.f6197g.setClickable(false);
        int iA = a(((Integer) this.f6192b.a(z4.D1)).intValue());
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(iA, iA);
        layoutParams.addRule(10);
        com.applovin.impl.sdk.l lVar = this.f6192b;
        z4 z4Var = z4.G1;
        layoutParams.addRule(((Boolean) lVar.a(z4Var)).booleanValue() ? 9 : 11);
        this.f6197g.a(iA);
        int iA2 = a(((Integer) this.f6192b.a(z4.F1)).intValue());
        int iA3 = a(((Integer) this.f6192b.a(z4.E1)).intValue());
        layoutParams.setMargins(iA3, iA2, iA3, 0);
        this.f6196f.addView(this.f6197g, layoutParams);
        this.f6197g.bringToFront();
        int iA4 = a(((Integer) this.f6192b.a(z4.H1)).intValue());
        View view = new View(this.f6191a);
        view.setBackgroundColor(0);
        int i10 = iA + iA4;
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(i10, i10);
        layoutParams2.addRule(10);
        layoutParams2.addRule(((Boolean) this.f6192b.a(z4Var)).booleanValue() ? 9 : 11);
        layoutParams2.setMargins(iA3 - a(5), iA2 - a(5), iA3 - a(5), 0);
        view.setOnClickListener(new View.OnClickListener() { // from class: com.applovin.impl.adview.y
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f6233a.b(view2);
            }
        });
        this.f6196f.addView(view, layoutParams2);
        view.bringToFront();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(View view) {
        if (this.f6197g.isClickable()) {
            this.f6197g.performClick();
        }
    }

    private void d() {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        this.f6194d.setLayoutParams(layoutParams);
        RelativeLayout relativeLayout = new RelativeLayout(this.f6191a);
        this.f6196f = relativeLayout;
        relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.f6196f.setBackgroundColor(-1157627904);
        this.f6196f.addView(this.f6194d);
        if (!this.f6195e.m1()) {
            a(this.f6195e.g1());
            g();
        }
        setContentView(this.f6196f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e() {
        this.f6196f.removeView(this.f6194d);
        super.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f() {
        try {
            if (this.f6197g == null) {
                a();
            }
            this.f6197g.setVisibility(0);
            this.f6197g.bringToFront();
            AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
            alphaAnimation.setDuration(300L);
            alphaAnimation.setAnimationListener(new a());
            this.f6197g.startAnimation(alphaAnimation);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6193c.a("ExpandedAdDialog", "Unable to fade in close button", th2);
            }
            a();
        }
    }

    private void g() {
        this.f6191a.runOnUiThread(new Runnable() { // from class: com.applovin.impl.adview.a0
            @Override // java.lang.Runnable
            public final void run() {
                this.f6146a.f();
            }
        });
    }

    public com.applovin.impl.sdk.ad.a b() {
        return this.f6195e;
    }

    public b c() {
        return this.f6194d;
    }

    @Override // com.applovin.impl.o1
    public void dismiss(String str) {
        this.f6191a.runOnUiThread(new Runnable() { // from class: com.applovin.impl.adview.z
            @Override // java.lang.Runnable
            public final void run() {
                this.f6234a.e();
            }
        });
    }

    @Override // android.app.Dialog
    public void onBackPressed() {
        this.f6194d.a("javascript:al_onBackPressed();");
        dismiss("expanded_ad_dialog_back_button");
    }

    @Override // android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        d();
    }

    @Override // android.app.Dialog
    public void onStart() {
        super.onStart();
        try {
            Window window = getWindow();
            if (window != null) {
                window.setFlags(this.f6191a.getWindow().getAttributes().flags, this.f6191a.getWindow().getAttributes().flags);
                window.addFlags(16777216);
            } else if (com.applovin.impl.sdk.p.a()) {
                this.f6193c.b("ExpandedAdDialog", "Unable to turn on hardware acceleration - window is null");
            }
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6193c.a("ExpandedAdDialog", "Setting window flags failed.", th2);
            }
        }
    }
}
