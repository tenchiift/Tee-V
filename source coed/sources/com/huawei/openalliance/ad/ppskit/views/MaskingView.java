package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class MaskingView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18976a = "MaskingView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final long f18977b = 400;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Animation f18978c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Animation f18979d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Animation f18980e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Animation f18981f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ImageView f18982g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ImageView f18983h;

    public MaskingView(Context context) {
        super(context);
        a(context);
    }

    private void a(Context context) {
        lw.b(f18976a, "init");
        View.inflate(context, R.layout.pps_masking_view, this);
        ImageView imageView = (ImageView) findViewById(R.id.hiad_click_hand);
        this.f18982g = imageView;
        imageView.setImageDrawable(getResources().getDrawable(R.drawable.hiad_click_hint_hand));
        ImageView imageView2 = (ImageView) findViewById(R.id.hiad_click_arc);
        this.f18983h = imageView2;
        imageView2.setImageDrawable(getResources().getDrawable(R.drawable.hiad_click_hint_arc));
        b(context);
        this.f18982g.startAnimation(this.f18979d);
    }

    private void a(Animation animation) {
        if (animation != null) {
            animation.cancel();
        }
    }

    private void b(Context context) {
        this.f18978c = AnimationUtils.loadAnimation(context, R.anim.hiad_masking_hand_zoom_in);
        this.f18979d = AnimationUtils.loadAnimation(context, R.anim.hiad_masking_hand_zoom_out);
        this.f18978c.setDuration(f18977b);
        this.f18979d.setDuration(f18977b);
        this.f18978c.setAnimationListener(new Animation.AnimationListener() { // from class: com.huawei.openalliance.ad.ppskit.views.MaskingView.1
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                if (MaskingView.this.f18982g != null) {
                    MaskingView.this.f18982g.startAnimation(MaskingView.this.f18979d);
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }
        });
        this.f18979d.setAnimationListener(new Animation.AnimationListener() { // from class: com.huawei.openalliance.ad.ppskit.views.MaskingView.2
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                if (MaskingView.this.f18983h != null) {
                    MaskingView.this.f18983h.startAnimation(MaskingView.this.f18980e);
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }
        });
        this.f18980e = AnimationUtils.loadAnimation(context, R.anim.haid_masking_arc_zoom_in);
        Animation animationLoadAnimation = AnimationUtils.loadAnimation(context, R.anim.haid_masking_fade_out);
        this.f18981f = animationLoadAnimation;
        animationLoadAnimation.setDuration(f18977b);
        this.f18980e.setDuration(f18977b);
        this.f18980e.setAnimationListener(new Animation.AnimationListener() { // from class: com.huawei.openalliance.ad.ppskit.views.MaskingView.3
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                if (MaskingView.this.f18983h != null) {
                    MaskingView.this.f18983h.startAnimation(MaskingView.this.f18981f);
                }
                if (MaskingView.this.f18982g != null) {
                    MaskingView.this.f18982g.startAnimation(MaskingView.this.f18978c);
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
                if (MaskingView.this.f18983h != null) {
                    MaskingView.this.f18983h.setVisibility(0);
                }
            }
        });
        this.f18981f.setAnimationListener(new Animation.AnimationListener() { // from class: com.huawei.openalliance.ad.ppskit.views.MaskingView.4
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                if (MaskingView.this.f18983h != null) {
                    MaskingView.this.f18983h.setVisibility(4);
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }
        });
    }

    public void a() {
        a(this.f18979d);
        a(this.f18978c);
        a(this.f18981f);
        a(this.f18980e);
        setVisibility(8);
    }
}
