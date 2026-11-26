package com.huawei.openalliance.ad.views;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ed;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;

/* JADX INFO: loaded from: classes3.dex */
public class PPSSplashProView extends RelativeLayout {
    private View B;
    private ScanningRelativeLayout C;
    private ImageView D;
    private TextView F;
    private boolean L;
    private int S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f20635a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private RoundLinearLayout f20636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private AnimatorSet f20637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AnimatorSet f20638d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AnimatorSet f20639e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AnimatorSet f20640f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private AnimatorSet f20641g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private AnimatorSet f20642h;

    public PPSSplashProView(Context context) {
        super(context);
        this.S = 1;
        this.f20635a = 1;
        Code(context);
    }

    public PPSSplashProView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.S = 1;
        this.f20635a = 1;
        Code(context);
    }

    public PPSSplashProView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.S = 1;
        this.f20635a = 1;
        Code(context);
    }

    private void B() {
        this.f20639e = new AnimatorSet();
        this.f20640f = new AnimatorSet();
        this.f20641g = new AnimatorSet();
        this.f20642h = new AnimatorSet();
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.D, "scaleX", 1.0f, 1.225f);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this.D, "scaleY", 1.0f, 1.225f);
        objectAnimatorOfFloat.setDuration(350L);
        objectAnimatorOfFloat2.setDuration(350L);
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(this.D, "scaleX", 1.225f, 1.0f);
        ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(this.D, "scaleY", 1.225f, 1.0f);
        objectAnimatorOfFloat3.setDuration(500L);
        objectAnimatorOfFloat4.setDuration(500L);
        this.f20641g.playSequentially(objectAnimatorOfFloat, objectAnimatorOfFloat3);
        this.f20642h.playSequentially(objectAnimatorOfFloat2, objectAnimatorOfFloat4);
        this.f20641g.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
        this.f20642h.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
        ObjectAnimator objectAnimatorOfFloat5 = ObjectAnimator.ofFloat(this.D, "scaleX", 1.0f, 0.0f);
        ObjectAnimator objectAnimatorOfFloat6 = ObjectAnimator.ofFloat(this.D, "scaleY", 1.0f, 0.0f);
        objectAnimatorOfFloat5.setDuration(0L);
        objectAnimatorOfFloat6.setDuration(0L);
        objectAnimatorOfFloat5.addListener(new Animator.AnimatorListener() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.5
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                try {
                    PPSSplashProView.this.D.setVisibility(0);
                } catch (Throwable th2) {
                    ex.I("PPSSplashProView", "arrowImage set visible err: %s", th2.getClass().getSimpleName());
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }
        });
        ObjectAnimator objectAnimatorOfFloat7 = ObjectAnimator.ofFloat(this.D, "scaleX", 0.0f, 1.225f);
        ObjectAnimator objectAnimatorOfFloat8 = ObjectAnimator.ofFloat(this.D, "scaleY", 0.0f, 1.225f);
        objectAnimatorOfFloat7.setDuration(400L);
        objectAnimatorOfFloat8.setDuration(400L);
        ObjectAnimator objectAnimatorOfFloat9 = ObjectAnimator.ofFloat(this.D, "scaleX", 1.225f, 0.989f);
        ObjectAnimator objectAnimatorOfFloat10 = ObjectAnimator.ofFloat(this.D, "scaleY", 1.225f, 0.989f);
        objectAnimatorOfFloat9.setDuration(500L);
        objectAnimatorOfFloat10.setDuration(500L);
        ObjectAnimator objectAnimatorOfFloat11 = ObjectAnimator.ofFloat(this.D, "scaleX", 0.989f, 1.0f);
        ObjectAnimator objectAnimatorOfFloat12 = ObjectAnimator.ofFloat(this.D, "scaleY", 0.989f, 1.0f);
        objectAnimatorOfFloat11.setDuration(350L);
        objectAnimatorOfFloat12.setDuration(350L);
        this.f20639e.playSequentially(objectAnimatorOfFloat5, objectAnimatorOfFloat7, objectAnimatorOfFloat9, objectAnimatorOfFloat11);
        this.f20640f.playSequentially(objectAnimatorOfFloat6, objectAnimatorOfFloat8, objectAnimatorOfFloat10, objectAnimatorOfFloat12);
        this.f20639e.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
        this.f20640f.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
        this.f20639e.addListener(new Animator.AnimatorListener() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.6
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.6.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (PPSSplashProView.this.f20641g == null || PPSSplashProView.this.f20642h == null) {
                            return;
                        }
                        PPSSplashProView.this.f20641g.start();
                        PPSSplashProView.this.f20642h.start();
                    }
                }, 450L);
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }
        });
    }

    private void Code(Context context) {
        String str;
        try {
            View viewInflate = View.inflate(context, R.layout.hiad_layout_splash_pro, this);
            this.B = viewInflate;
            this.C = (ScanningRelativeLayout) viewInflate.findViewById(R.id.hiad_pro_layout);
            this.f20636b = (RoundLinearLayout) this.B.findViewById(R.id.hiad_pro_desc_layout);
            this.C.setBackground(getResources().getDrawable(R.drawable.hiad_splash_pro_bg));
            this.F = (TextView) this.B.findViewById(R.id.hiad_pro_desc);
            this.D = (ImageView) this.B.findViewById(R.id.hiad_pro_arrow);
            V();
        } catch (RuntimeException unused) {
            str = "init RuntimeException";
            ex.I("PPSSplashProView", str);
        } catch (Exception unused2) {
            str = "init error";
            ex.I("PPSSplashProView", str);
        }
    }

    private void I() {
        ex.V("PPSSplashProView", "showLogo:" + this.L + ",orientation:" + this.f20635a);
        if (this.L || this.f20635a != 1) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            layoutParams2.bottomMargin = bb.I(getContext()) + layoutParams2.bottomMargin;
            setLayoutParams(layoutParams2);
        }
    }

    private void V() {
        TextView textView;
        float fK;
        Context applicationContext = getContext().getApplicationContext();
        ec ecVarCode = ec.Code(applicationContext);
        int iV = w.V(applicationContext, ecVarCode.J());
        int iM = ecVarCode.M();
        int iV2 = w.V(applicationContext, ecVarCode.K());
        final int iV3 = w.V(applicationContext, ecVarCode.V(applicationContext));
        this.C.setRadius(iM);
        this.f20636b.setRectCornerRadius(w.V(applicationContext, iM));
        this.C.setMinimumHeight(iV);
        int i10 = 2;
        if (w.d(getContext())) {
            textView = this.F;
            fK = ecVarCode.K() * 2;
            i10 = 1;
        } else {
            textView = this.F;
            fK = ecVarCode.K();
        }
        textView.setTextSize(i10, fK);
        this.F.setMinimumHeight(iV);
        ViewGroup.LayoutParams layoutParams = this.D.getLayoutParams();
        layoutParams.height = iV2;
        layoutParams.width = iV2;
        this.D.setLayoutParams(layoutParams);
        this.B.post(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.1
            @Override // java.lang.Runnable
            public void run() {
                ViewGroup.LayoutParams layoutParams2 = PPSSplashProView.this.getLayoutParams();
                if (layoutParams2 instanceof RelativeLayout.LayoutParams) {
                    RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) layoutParams2;
                    layoutParams3.bottomMargin = iV3;
                    PPSSplashProView.this.setLayoutParams(layoutParams3);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z() {
        ex.V("PPSSplashProView", "startAnimators");
        try {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.f20636b, "alpha", 0.0f, 1.0f);
            objectAnimatorOfFloat.setDuration(300L);
            ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this.C, "scaleX", 0.85f, 1.0f);
            ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(this.C, "scaleY", 0.85f, 1.0f);
            objectAnimatorOfFloat2.setDuration(300L);
            objectAnimatorOfFloat3.setDuration(300L);
            AnimatorSet animatorSet = new AnimatorSet();
            this.f20637c = animatorSet;
            animatorSet.playTogether(objectAnimatorOfFloat2, objectAnimatorOfFloat3, objectAnimatorOfFloat);
            this.f20637c.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
            this.f20637c.addListener(new Animator.AnimatorListener() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.3
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    ex.V("PPSSplashProView", "upAndAlphaSet onAnimationEnd");
                    try {
                        PPSSplashProView.this.C.V();
                        if (PPSSplashProView.this.f20639e == null || PPSSplashProView.this.f20640f == null) {
                            return;
                        }
                        PPSSplashProView.this.f20639e.start();
                        PPSSplashProView.this.f20640f.start();
                    } catch (Throwable th2) {
                        ex.I("PPSSplashProView", "scale err: %s", th2.getClass().getSimpleName());
                    }
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    try {
                        PPSSplashProView.this.C.Code();
                    } catch (Throwable th2) {
                        ex.I("PPSSplashProView", "prepare err: %s", th2.getClass().getSimpleName());
                    }
                }
            });
            ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(this.C, "scaleX", 1.0f, 0.85f);
            ObjectAnimator objectAnimatorOfFloat5 = ObjectAnimator.ofFloat(this.C, "scaleY", 1.0f, 0.85f);
            AnimatorSet animatorSet2 = new AnimatorSet();
            this.f20638d = animatorSet2;
            animatorSet2.setDuration(0L);
            this.f20638d.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
            this.f20638d.playTogether(objectAnimatorOfFloat4, objectAnimatorOfFloat5);
            this.f20638d.addListener(new Animator.AnimatorListener() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.4
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    ex.V("PPSSplashProView", "scaleAnimationDown onAnimationEnd");
                    try {
                        PPSSplashProView.this.setVisibility(0);
                        if (PPSSplashProView.this.f20637c != null) {
                            PPSSplashProView.this.f20637c.start();
                        }
                    } catch (Throwable th2) {
                        ex.I("PPSSplashProView", "up and alpha err: %s", th2.getClass().getSimpleName());
                    }
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                }
            });
            this.D.setVisibility(4);
            B();
            this.f20638d.start();
        } catch (Throwable th2) {
            ex.I("PPSSplashProView", "anim error: %s", th2.getClass().getSimpleName());
            RoundLinearLayout roundLinearLayout = this.f20636b;
            if (roundLinearLayout != null) {
                roundLinearLayout.setBackground(getResources().getDrawable(R.drawable.hiad_splash_pro_bg_scan));
            }
            setVisibility(0);
        }
    }

    public void Code() {
        ScanningRelativeLayout scanningRelativeLayout = this.C;
        if (scanningRelativeLayout != null) {
            scanningRelativeLayout.I();
        }
        AnimatorSet animatorSet = this.f20638d;
        if (animatorSet != null) {
            animatorSet.cancel();
            this.f20638d = null;
        }
        AnimatorSet animatorSet2 = this.f20637c;
        if (animatorSet2 != null) {
            animatorSet2.cancel();
            this.f20637c = null;
        }
        AnimatorSet animatorSet3 = this.f20639e;
        if (animatorSet3 != null) {
            animatorSet3.cancel();
            this.f20639e = null;
        }
        AnimatorSet animatorSet4 = this.f20640f;
        if (animatorSet4 != null) {
            animatorSet4.cancel();
            this.f20640f = null;
        }
        AnimatorSet animatorSet5 = this.f20641g;
        if (animatorSet5 != null) {
            animatorSet5.cancel();
            this.f20641g = null;
        }
        AnimatorSet animatorSet6 = this.f20642h;
        if (animatorSet6 != null) {
            animatorSet6.cancel();
            this.f20642h = null;
        }
    }

    public void Code(boolean z10, int i10) {
        this.L = z10;
        if (this.C != null && i10 == 0) {
            RoundLinearLayout roundLinearLayout = this.f20636b;
            if (roundLinearLayout != null) {
                roundLinearLayout.setBackground(getResources().getDrawable(R.drawable.hiad_splash_pro_bg_scan));
                this.f20636b.setAlpha(0.0f);
            }
            this.C.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.huawei.openalliance.ad.views.PPSSplashProView.2
                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18) {
                    if (i13 - i11 <= 0 || i14 - i12 <= 0 || i15 != 0 || i17 != 0) {
                        return;
                    }
                    PPSSplashProView.this.Z();
                }
            });
        }
        I();
    }

    public int getMode() {
        return this.S;
    }

    public void setDesc(String str) {
        if (this.F != null) {
            if (TextUtils.isEmpty(str)) {
                this.F.setText(R.string.hiad_splash_pro_desc);
            } else {
                this.F.setText(str);
            }
        }
    }

    public void setMode(int i10) {
        this.S = i10;
    }

    public void setOrientation(int i10) {
        this.f20635a = i10;
    }
}
