package com.huawei.openalliance.ad.ppskit.views;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.ax;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sc;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.ys;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSFullScreenNotifyOptimizeView extends RelativeLayout {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19079c = "PPSFullScreenNotifyOptimizeView";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f19080a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f19081b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AppInfo f19082d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private TextView f19083e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private TextView f19084f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ImageView f19085g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ImageView f19086h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Button f19087i;
    private RelativeLayout j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private RelativeLayout f19088k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Handler f19089l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Animator f19090m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ContentRecord f19091n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private sc f19092o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private View.OnClickListener f19093p;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView$2, reason: invalid class name */
    public class AnonymousClass2 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f19095a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f19096b;

        public AnonymousClass2(String str, ImageView imageView) {
            this.f19095a = str;
            this.f19096b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            SourceParam sourceParam = new SourceParam();
            sourceParam.b(false);
            sourceParam.c(true);
            sourceParam.a("icon");
            sourceParam.c(this.f19095a);
            com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(PPSFullScreenNotifyOptimizeView.this.f19080a, sourceParam).a();
            if (dVarA != null) {
                String strA = dVarA.a();
                if (TextUtils.isEmpty(strA)) {
                    return;
                }
                String strC = im.a(PPSFullScreenNotifyOptimizeView.this.f19080a, aw.hr).c(PPSFullScreenNotifyOptimizeView.this.f19080a, strA);
                if (TextUtils.isEmpty(strC)) {
                    return;
                }
                SourceParam sourceParam2 = new SourceParam();
                sourceParam2.c(strC);
                bk.a(PPSFullScreenNotifyOptimizeView.this.f19080a, sourceParam2, new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.2.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a() {
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a(String str, final Drawable drawable) {
                        if (drawable != null) {
                            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.2.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass2.this.f19096b.setBackground(null);
                                    AnonymousClass2.this.f19096b.setImageDrawable(drawable);
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    public PPSFullScreenNotifyOptimizeView(Context context) {
        super(context);
        this.f19089l = new Handler();
        this.f19093p = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSFullScreenNotifyOptimizeView.f19079c, "onClick, insActvNotifyCfg: %s", Integer.valueOf(PPSFullScreenNotifyOptimizeView.this.f19081b));
                if (view.getId() == R.id.app_close_optimize) {
                    ax axVar = new ax();
                    axVar.d(de.a((Object) 2));
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a("0", axVar);
                } else if (view.getId() == R.id.app_valid_click_optimize || view.getId() == R.id.app_open_btn_optimize) {
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                } else if (view.getId() == R.id.app_view_optimize) {
                    PPSFullScreenNotifyOptimizeView pPSFullScreenNotifyOptimizeView = PPSFullScreenNotifyOptimizeView.this;
                    if (pPSFullScreenNotifyOptimizeView.f19081b == 2) {
                        pPSFullScreenNotifyOptimizeView.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                        PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                    }
                }
            }
        };
        a(context, (AttributeSet) null);
    }

    public PPSFullScreenNotifyOptimizeView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19089l = new Handler();
        this.f19093p = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSFullScreenNotifyOptimizeView.f19079c, "onClick, insActvNotifyCfg: %s", Integer.valueOf(PPSFullScreenNotifyOptimizeView.this.f19081b));
                if (view.getId() == R.id.app_close_optimize) {
                    ax axVar = new ax();
                    axVar.d(de.a((Object) 2));
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a("0", axVar);
                } else if (view.getId() == R.id.app_valid_click_optimize || view.getId() == R.id.app_open_btn_optimize) {
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                } else if (view.getId() == R.id.app_view_optimize) {
                    PPSFullScreenNotifyOptimizeView pPSFullScreenNotifyOptimizeView = PPSFullScreenNotifyOptimizeView.this;
                    if (pPSFullScreenNotifyOptimizeView.f19081b == 2) {
                        pPSFullScreenNotifyOptimizeView.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                        PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                    }
                }
            }
        };
        a(context, attributeSet);
    }

    public PPSFullScreenNotifyOptimizeView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19089l = new Handler();
        this.f19093p = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSFullScreenNotifyOptimizeView.f19079c, "onClick, insActvNotifyCfg: %s", Integer.valueOf(PPSFullScreenNotifyOptimizeView.this.f19081b));
                if (view.getId() == R.id.app_close_optimize) {
                    ax axVar = new ax();
                    axVar.d(de.a((Object) 2));
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a("0", axVar);
                } else if (view.getId() == R.id.app_valid_click_optimize || view.getId() == R.id.app_open_btn_optimize) {
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                    PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                } else if (view.getId() == R.id.app_view_optimize) {
                    PPSFullScreenNotifyOptimizeView pPSFullScreenNotifyOptimizeView = PPSFullScreenNotifyOptimizeView.this;
                    if (pPSFullScreenNotifyOptimizeView.f19081b == 2) {
                        pPSFullScreenNotifyOptimizeView.f19092o.a(PPSFullScreenNotifyOptimizeView.this.f19081b);
                        PPSFullScreenNotifyOptimizeView.this.f19092o.a();
                    }
                }
            }
        };
        a(context, attributeSet);
    }

    private void a(Context context, AttributeSet attributeSet) {
        lw.b(f19079c, "init");
        View.inflate(context, R.layout.hiad_full_screen_notity_optimize_layout, this);
        setVisibility(4);
        this.f19080a = context;
        this.f19085g = (ImageView) findViewById(R.id.app_icon_optimize);
        this.f19083e = (TextView) findViewById(R.id.app_name_tv_optimize);
        this.f19084f = (TextView) findViewById(R.id.notify_tv_optimize);
        this.f19086h = (ImageView) findViewById(R.id.app_close_optimize);
        this.j = (RelativeLayout) findViewById(R.id.app_view_optimize);
        this.f19088k = (RelativeLayout) findViewById(R.id.app_valid_click_optimize);
        this.f19087i = (Button) findViewById(R.id.app_open_btn_optimize);
        this.j.setOnClickListener(this.f19093p);
        this.f19088k.setOnClickListener(this.f19093p);
        this.f19087i.setOnClickListener(this.f19093p);
        this.f19086h.setOnClickListener(this.f19093p);
        b();
        if (ay.h(context)) {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f19085g.getLayoutParams();
            layoutParams.removeRule(15);
            this.f19085g.setLayoutParams(layoutParams);
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f19086h.getLayoutParams();
            layoutParams2.removeRule(15);
            this.f19086h.setLayoutParams(layoutParams2);
        }
    }

    private void a(ImageView imageView, String str) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f19079c, "load app icon:" + de.b(str));
        r.c(new AnonymousClass2(str, imageView));
    }

    private void b() {
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat("scaleX", 0.8f, 1.05f, 1.0f), PropertyValuesHolder.ofFloat("scaleY", 0.8f, 1.05f, 1.0f), PropertyValuesHolder.ofFloat("alpha", 0.0f, 1.0f, 1.0f));
        this.f19090m = objectAnimatorOfPropertyValuesHolder;
        objectAnimatorOfPropertyValuesHolder.setDuration(200L);
        this.f19090m.setInterpolator(new LinearInterpolator());
    }

    public void a() {
        this.f19089l.post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView.3
            @Override // java.lang.Runnable
            public void run() {
                if (PPSFullScreenNotifyOptimizeView.this.f19090m != null) {
                    PPSFullScreenNotifyOptimizeView.this.f19090m.start();
                    PPSFullScreenNotifyOptimizeView.this.setVisibility(0);
                }
            }
        });
    }

    public void a(ContentRecord contentRecord, String str) {
        this.f19091n = contentRecord;
        this.f19092o = new sc(this.f19080a, contentRecord, 2);
        ContentRecord contentRecord2 = this.f19091n;
        if (contentRecord2 == null || contentRecord2.P() == null) {
            lw.b(f19079c, "contentRecord or appInfo is null");
            return;
        }
        this.f19082d = this.f19091n.P();
        if (!TextUtils.isEmpty(str)) {
            this.f19082d.s(str);
        }
        String appName = this.f19082d.getAppName();
        if (TextUtils.isEmpty(appName)) {
            this.f19083e.setVisibility(8);
        } else {
            this.f19083e.setText(appName);
        }
        String strR = this.f19082d.r();
        if (!TextUtils.isEmpty(strR)) {
            this.f19084f.setText(strR);
        }
        String strS = this.f19082d.s();
        if (!TextUtils.isEmpty(strS)) {
            this.f19087i.setText(strS);
        }
        this.f19081b = this.f19082d.t();
        a(this.f19085g, this.f19082d.getIconUrl());
    }

    @Override // android.widget.RelativeLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
    }

    public void setOnCloseListener(ys ysVar) {
        this.f19092o.a(ysVar);
    }
}
