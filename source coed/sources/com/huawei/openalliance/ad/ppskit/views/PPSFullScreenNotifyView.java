package com.huawei.openalliance.ad.ppskit.views;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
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
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.ys;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSFullScreenNotifyView extends RelativeLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19102b = "PPSFullScreenNotifyView";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f19103a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private AppInfo f19104c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private View f19105d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private View f19106e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private View f19107f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private TextView f19108g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private TextView f19109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ImageView f19110i;
    private ImageView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f19111k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f19112l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19113m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Handler f19114n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Animator f19115o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private ContentRecord f19116p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private sc f19117q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private View.OnTouchListener f19118r;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView$5, reason: invalid class name */
    public class AnonymousClass5 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f19126a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f19127b;

        public AnonymousClass5(String str, ImageView imageView) {
            this.f19126a = str;
            this.f19127b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            SourceParam sourceParam = new SourceParam();
            sourceParam.b(false);
            sourceParam.c(true);
            sourceParam.a("icon");
            sourceParam.c(this.f19126a);
            com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(PPSFullScreenNotifyView.this.f19103a, sourceParam).a();
            if (dVarA != null) {
                String strA = dVarA.a();
                if (TextUtils.isEmpty(strA)) {
                    return;
                }
                String strC = im.a(PPSFullScreenNotifyView.this.f19103a, aw.hr).c(PPSFullScreenNotifyView.this.f19103a, strA);
                if (TextUtils.isEmpty(strC)) {
                    return;
                }
                SourceParam sourceParam2 = new SourceParam();
                sourceParam2.c(strC);
                bk.a(PPSFullScreenNotifyView.this.f19103a, sourceParam2, new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.5.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a() {
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a(String str, final Drawable drawable) {
                        if (drawable != null) {
                            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.5.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass5.this.f19127b.setBackground(null);
                                    AnonymousClass5.this.f19127b.setImageDrawable(drawable);
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    public PPSFullScreenNotifyView(Context context) {
        super(context);
        this.f19114n = new Handler();
        this.f19118r = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return PPSFullScreenNotifyView.this.a(view, motionEvent);
            }
        };
        a(context, (AttributeSet) null);
    }

    public PPSFullScreenNotifyView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19114n = new Handler();
        this.f19118r = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return PPSFullScreenNotifyView.this.a(view, motionEvent);
            }
        };
        a(context, attributeSet);
    }

    public PPSFullScreenNotifyView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19114n = new Handler();
        this.f19118r = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return PPSFullScreenNotifyView.this.a(view, motionEvent);
            }
        };
        a(context, attributeSet);
    }

    private void a(Context context, AttributeSet attributeSet) {
        lw.b(f19102b, "init");
        View.inflate(context, R.layout.hiad_full_screen_notity_layout, this);
        setVisibility(4);
        this.f19103a = context;
        final ax axVar = new ax();
        axVar.d(de.a((Object) 1));
        this.f19105d = findViewById(R.id.app_layout);
        this.f19106e = findViewById(R.id.layout_start);
        this.f19107f = findViewById(R.id.layout_end);
        this.f19110i = (ImageView) findViewById(R.id.app_icon);
        this.f19108g = (TextView) findViewById(R.id.app_name_tv);
        this.f19109h = (TextView) findViewById(R.id.notify_tv);
        ImageView imageView = (ImageView) findViewById(R.id.app_close);
        this.j = imageView;
        imageView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSFullScreenNotifyView.this.f19117q.a("0", axVar);
            }
        });
        this.f19106e.setOnTouchListener(new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() != 0) {
                    return true;
                }
                PPSFullScreenNotifyView.this.f19117q.a("2", axVar);
                return true;
            }
        });
        this.f19107f.setOnTouchListener(new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.4
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() != 0) {
                    return true;
                }
                PPSFullScreenNotifyView.this.f19117q.a("2", axVar);
                return true;
            }
        });
        setOnTouchListener(this.f19118r);
        b();
        if (ay.h(context)) {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f19110i.getLayoutParams();
            layoutParams.removeRule(15);
            this.f19110i.setLayoutParams(layoutParams);
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.j.getLayoutParams();
            layoutParams2.removeRule(15);
            this.j.setLayoutParams(layoutParams2);
        }
    }

    private void a(ImageView imageView, String str) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f19102b, "load app icon:" + de.b(str));
        r.c(new AnonymousClass5(str, imageView));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(View view, MotionEvent motionEvent) {
        String str;
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action != 1) {
                str = action == 3 ? "ACTION_CANCEL" : "ACTION_DOWN";
            } else {
                lw.b(f19102b, "ACTION_UP");
                this.f19117q.a(-1);
                this.f19117q.a();
            }
            return true;
        }
        lw.b(f19102b, str);
        return true;
    }

    private void b() {
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat("scaleX", 0.8f, 1.05f, 1.0f), PropertyValuesHolder.ofFloat("scaleY", 0.8f, 1.05f, 1.0f), PropertyValuesHolder.ofFloat("alpha", 0.0f, 1.0f, 1.0f));
        this.f19115o = objectAnimatorOfPropertyValuesHolder;
        objectAnimatorOfPropertyValuesHolder.setDuration(200L);
        this.f19115o.setInterpolator(new LinearInterpolator());
    }

    private void c() {
        if (this.f19111k != this.f19112l) {
            View viewFindViewById = findViewById(R.id.app_view);
            ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
            layoutParams.width = (int) (this.f19111k - Cdo.a(this.f19103a, 24));
            viewFindViewById.setLayoutParams(layoutParams);
            int i10 = (this.f19113m - this.f19111k) / 2;
            View viewFindViewById2 = findViewById(R.id.layout_start);
            ViewGroup.LayoutParams layoutParams2 = viewFindViewById2.getLayoutParams();
            layoutParams2.width = i10;
            viewFindViewById2.setLayoutParams(layoutParams2);
            View viewFindViewById3 = findViewById(R.id.layout_end);
            ViewGroup.LayoutParams layoutParams3 = viewFindViewById3.getLayoutParams();
            layoutParams3.width = i10;
            viewFindViewById3.setLayoutParams(layoutParams3);
        }
    }

    public void a() {
        this.f19114n.post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView.6
            @Override // java.lang.Runnable
            public void run() {
                if (PPSFullScreenNotifyView.this.f19115o != null) {
                    PPSFullScreenNotifyView.this.f19115o.start();
                    PPSFullScreenNotifyView.this.setVisibility(0);
                }
            }
        });
    }

    public void a(int i10, int i11) {
        this.f19111k = i10;
        this.f19112l = i11;
    }

    public void a(ContentRecord contentRecord, String str) {
        this.f19116p = contentRecord;
        this.f19117q = new sc(this.f19103a, contentRecord, 1);
        ContentRecord contentRecord2 = this.f19116p;
        if (contentRecord2 == null || contentRecord2.P() == null) {
            lw.b(f19102b, "contentRecord or appInfo is null");
            return;
        }
        this.f19104c = this.f19116p.P();
        if (!TextUtils.isEmpty(str)) {
            this.f19104c.s(str);
        }
        String appName = this.f19104c.getAppName();
        if (!TextUtils.isEmpty(appName)) {
            this.f19108g.setText(appName);
        }
        String strR = this.f19104c.r();
        if (!TextUtils.isEmpty(strR)) {
            this.f19109h.setText(strR);
        }
        a(this.f19110i, this.f19104c.getIconUrl());
    }

    @Override // android.widget.RelativeLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        this.f19113m = this.f19105d.getMeasuredWidth();
        c();
    }

    public void setOnCloseListener(ys ysVar) {
        this.f19117q.a(ysVar);
    }
}
