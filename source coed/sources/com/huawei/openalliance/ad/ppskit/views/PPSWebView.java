package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.app.ActionBar;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.activity.PPSActivity;
import com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.constant.cd;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sl;
import com.huawei.openalliance.ad.ppskit.sv;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollWebView;
import com.huawei.openalliance.ad.ppskit.yc;
import com.huawei.openalliance.ad.ppskit.yq;
import com.huawei.uikit.phone.hwprogressbar.widget.HwProgressBar;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSWebView extends RelativeLayout implements yq {
    private static final int D = 1001;
    private static final int E = 100;
    private static final float H = 0.75f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f19344a = 1001;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19345b = 2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19346g = "PPSWebView";
    private ParticleRelativeLayout A;
    private RelativeLayout B;
    private yc C;
    private b F;
    private boolean G;
    private Handler I;
    private View.OnKeyListener J;
    private View.OnTouchListener K;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected sv f19347c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected ContentRecord f19348d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppDownloadButton f19349e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ScanningRelativeLayout f19350f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private CustomEmuiActionBar.a f19351h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private WebView f19352i;
    private CustomEmuiActionBar j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private View f19353k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ActionBar f19354l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private k f19355m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private View f19356n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f19357o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f19358p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f19359q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19360r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19361s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f19362t;
    private int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f19363v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f19364w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private aj f19365x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private boolean f19366y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private boolean f19367z;

    public class a extends WebChromeClient {
        private a() {
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i10) {
            if (PPSWebView.this.f19353k != null) {
                if (i10 == 100) {
                    PPSWebView.this.f19353k.setVisibility(8);
                } else {
                    if (PPSWebView.this.f19353k.getVisibility() == 8) {
                        PPSWebView.this.f19353k.setVisibility(0);
                    }
                    if (PPSWebView.this.f19367z) {
                        PPSWebView.this.f19353k.setProgress(i10, true);
                    } else {
                        ((HiProgressBar) PPSWebView.this.f19353k).setProgress(i10);
                    }
                }
            }
            super.onProgressChanged(webView, i10);
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedTitle(WebView webView, String str) {
            if (str == null) {
                str = PPSWebView.this.getResources().getString(R.string.hiad_detail);
            } else if (TextUtils.equals(str, AndroidWebViewClient.BLANK_PAGE)) {
                str = " ";
            }
            ContentRecord contentRecord = PPSWebView.this.f19348d;
            boolean z10 = false;
            if (contentRecord != null && contentRecord.L() == 1) {
                z10 = true;
            }
            if (PPSWebView.this.j != null) {
                PPSWebView.this.j.a(z10);
                PPSWebView.this.j.setTitle(str);
            } else if (PPSWebView.this.f19354l != null) {
                PPSWebView.this.f19354l.setTitle(z10 ? str : " ");
            }
            super.onReceivedTitle(webView, str);
        }
    }

    public interface b {
        void a(boolean z10);
    }

    public PPSWebView(Context context) {
        super(context);
        this.f19357o = 0;
        this.f19358p = false;
        this.f19359q = false;
        this.f19360r = false;
        this.f19361s = 0;
        this.f19362t = 0;
        this.f19366y = false;
        this.f19367z = false;
        this.G = false;
        this.I = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSWebView.this.p()) {
                    return true;
                }
                PPSWebView.this.m();
                return true;
            }
        });
        this.J = new View.OnKeyListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i10, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 0 || i10 != 4 || PPSWebView.this.f19352i == null || !PPSWebView.this.f19352i.canGoBack() || !cf.e(PPSWebView.this.f19352i.getContext())) {
                    return false;
                }
                PPSWebView.this.f19352i.goBack();
                return true;
            }
        };
        this.K = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    PPSWebView.c(PPSWebView.this);
                    PPSWebView.this.f19361s = (int) motionEvent.getRawX();
                    PPSWebView.this.f19362t = (int) motionEvent.getRawY();
                }
                if (motionEvent != null && 1 == motionEvent.getAction()) {
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    if (!dh.a(PPSWebView.this.f19361s, PPSWebView.this.f19362t, rawX, rawY, PPSWebView.this.u)) {
                        if (lw.a()) {
                            lw.a(PPSWebView.f19346g, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                        }
                        PPSWebView.this.f19347c.a(rawX, rawY);
                    }
                }
                return false;
            }
        };
        a(context);
    }

    public PPSWebView(Context context, ActionBar actionBar, ContentRecord contentRecord, CustomEmuiActionBar.a aVar, boolean z10, boolean z11) {
        super(context);
        this.f19357o = 0;
        this.f19358p = false;
        this.f19359q = false;
        this.f19360r = false;
        this.f19361s = 0;
        this.f19362t = 0;
        this.f19366y = false;
        this.f19367z = false;
        this.G = false;
        this.I = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSWebView.this.p()) {
                    return true;
                }
                PPSWebView.this.m();
                return true;
            }
        });
        this.J = new View.OnKeyListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i10, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 0 || i10 != 4 || PPSWebView.this.f19352i == null || !PPSWebView.this.f19352i.canGoBack() || !cf.e(PPSWebView.this.f19352i.getContext())) {
                    return false;
                }
                PPSWebView.this.f19352i.goBack();
                return true;
            }
        };
        this.K = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    PPSWebView.c(PPSWebView.this);
                    PPSWebView.this.f19361s = (int) motionEvent.getRawX();
                    PPSWebView.this.f19362t = (int) motionEvent.getRawY();
                }
                if (motionEvent != null && 1 == motionEvent.getAction()) {
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    if (!dh.a(PPSWebView.this.f19361s, PPSWebView.this.f19362t, rawX, rawY, PPSWebView.this.u)) {
                        if (lw.a()) {
                            lw.a(PPSWebView.f19346g, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                        }
                        PPSWebView.this.f19347c.a(rawX, rawY);
                    }
                }
                return false;
            }
        };
        this.f19360r = false;
        b(context);
        this.f19364w = z11;
        this.f19348d = contentRecord;
        this.f19351h = aVar;
        this.f19354l = actionBar;
        this.f19347c = new sl(context, contentRecord, this);
        a(context, z10, false);
    }

    public PPSWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19357o = 0;
        this.f19358p = false;
        this.f19359q = false;
        this.f19360r = false;
        this.f19361s = 0;
        this.f19362t = 0;
        this.f19366y = false;
        this.f19367z = false;
        this.G = false;
        this.I = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSWebView.this.p()) {
                    return true;
                }
                PPSWebView.this.m();
                return true;
            }
        });
        this.J = new View.OnKeyListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i10, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 0 || i10 != 4 || PPSWebView.this.f19352i == null || !PPSWebView.this.f19352i.canGoBack() || !cf.e(PPSWebView.this.f19352i.getContext())) {
                    return false;
                }
                PPSWebView.this.f19352i.goBack();
                return true;
            }
        };
        this.K = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    PPSWebView.c(PPSWebView.this);
                    PPSWebView.this.f19361s = (int) motionEvent.getRawX();
                    PPSWebView.this.f19362t = (int) motionEvent.getRawY();
                }
                if (motionEvent != null && 1 == motionEvent.getAction()) {
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    if (!dh.a(PPSWebView.this.f19361s, PPSWebView.this.f19362t, rawX, rawY, PPSWebView.this.u)) {
                        if (lw.a()) {
                            lw.a(PPSWebView.f19346g, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                        }
                        PPSWebView.this.f19347c.a(rawX, rawY);
                    }
                }
                return false;
            }
        };
        a(context);
    }

    public PPSWebView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19357o = 0;
        this.f19358p = false;
        this.f19359q = false;
        this.f19360r = false;
        this.f19361s = 0;
        this.f19362t = 0;
        this.f19366y = false;
        this.f19367z = false;
        this.G = false;
        this.I = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSWebView.this.p()) {
                    return true;
                }
                PPSWebView.this.m();
                return true;
            }
        });
        this.J = new View.OnKeyListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i11, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 0 || i11 != 4 || PPSWebView.this.f19352i == null || !PPSWebView.this.f19352i.canGoBack() || !cf.e(PPSWebView.this.f19352i.getContext())) {
                    return false;
                }
                PPSWebView.this.f19352i.goBack();
                return true;
            }
        };
        this.K = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    PPSWebView.c(PPSWebView.this);
                    PPSWebView.this.f19361s = (int) motionEvent.getRawX();
                    PPSWebView.this.f19362t = (int) motionEvent.getRawY();
                }
                if (motionEvent != null && 1 == motionEvent.getAction()) {
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    if (!dh.a(PPSWebView.this.f19361s, PPSWebView.this.f19362t, rawX, rawY, PPSWebView.this.u)) {
                        if (lw.a()) {
                            lw.a(PPSWebView.f19346g, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                        }
                        PPSWebView.this.f19347c.a(rawX, rawY);
                    }
                }
                return false;
            }
        };
        a(context);
    }

    @TargetApi(21)
    public PPSWebView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19357o = 0;
        this.f19358p = false;
        this.f19359q = false;
        this.f19360r = false;
        this.f19361s = 0;
        this.f19362t = 0;
        this.f19366y = false;
        this.f19367z = false;
        this.G = false;
        this.I = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSWebView.this.p()) {
                    return true;
                }
                PPSWebView.this.m();
                return true;
            }
        });
        this.J = new View.OnKeyListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i12, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 0 || i12 != 4 || PPSWebView.this.f19352i == null || !PPSWebView.this.f19352i.canGoBack() || !cf.e(PPSWebView.this.f19352i.getContext())) {
                    return false;
                }
                PPSWebView.this.f19352i.goBack();
                return true;
            }
        };
        this.K = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    PPSWebView.c(PPSWebView.this);
                    PPSWebView.this.f19361s = (int) motionEvent.getRawX();
                    PPSWebView.this.f19362t = (int) motionEvent.getRawY();
                }
                if (motionEvent != null && 1 == motionEvent.getAction()) {
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    if (!dh.a(PPSWebView.this.f19361s, PPSWebView.this.f19362t, rawX, rawY, PPSWebView.this.u)) {
                        if (lw.a()) {
                            lw.a(PPSWebView.f19346g, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                        }
                        PPSWebView.this.f19347c.a(rawX, rawY);
                    }
                }
                return false;
            }
        };
        a(context);
    }

    private void a() {
        ImageView imageView = (ImageView) findViewById(R.id.hiad_id_load_fail_img);
        if (imageView != null) {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_ic_load_fail);
            if (dh.c()) {
                imageView.setImageBitmap(bk.b(drawable));
            }
        }
    }

    private void a(Context context) {
        this.f19360r = true;
        this.f19347c = new sl(context, this);
        this.u = ViewConfiguration.get(context).getScaledTouchSlop();
        b(context);
        try {
            a(context, false, true);
        } catch (Throwable unused) {
            lw.c(f19346g, "init webview error");
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:38:? A[RETURN, SYNTHETIC] */
    private void a(Context context, boolean z10, boolean z11) {
        try {
            CookieManager.getInstance().setAcceptCookie(true);
        } catch (Throwable th2) {
            q.e("fail to config cookie manager ", f19346g, th2);
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-1, ay.a(context, 2.0f));
        c(context);
        if (this.f19360r || this.f19354l != null) {
            layoutParams.addRule(10, -1);
            View view = this.f19352i;
            if (view != null) {
                addView(view, layoutParams);
            }
            if (!this.f19360r) {
                if (this.f19367z) {
                    HwProgressBar hwProgressBar = new HwProgressBar(context, (AttributeSet) null, ga.c.Widget_Emui_HwProgressBar_Horizontal);
                    this.f19353k = hwProgressBar;
                    hwProgressBar.setProgressDrawable(getResources().getDrawable(ga.b.hwprogressbar_horizontal_emui));
                    this.f19353k.setFlickerEnable(true);
                } else {
                    this.f19353k = new HiProgressBar(context);
                }
            }
            a(LayoutInflater.from(context).inflate(R.layout.hiad_layout_page_load_fail, (ViewGroup) this, false));
            this.f19355m.a(this.f19353k, this.f19367z);
            this.f19355m.a(this.f19347c);
            if (z11) {
                h();
            }
        }
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams3.addRule(10, -1);
        CustomEmuiActionBar customEmuiActionBar = new CustomEmuiActionBar(context, z10);
        this.j = customEmuiActionBar;
        customEmuiActionBar.setId(1001);
        layoutParams.addRule(3, this.j.getId());
        if (!this.f19364w) {
            addView(this.j, layoutParams3);
        }
        this.j.setCallBack(this.f19351h);
        View view2 = this.f19352i;
        if (view2 != null) {
            addView(view2, layoutParams);
        }
        if (this.f19367z) {
            HwProgressBar hwProgressBar2 = new HwProgressBar(context, (AttributeSet) null, ga.c.Widget_Emui_HwProgressBar_Horizontal);
            this.f19353k = hwProgressBar2;
            hwProgressBar2.setProgressDrawable(getResources().getDrawable(ga.b.hwprogressbar_horizontal_emui));
            this.f19353k.setFlickerEnable(true);
        } else {
            this.f19353k = new HiProgressBar(context);
        }
        layoutParams2.addRule(3, this.j.getId());
        addView(this.f19353k, layoutParams2);
        a(LayoutInflater.from(context).inflate(R.layout.hiad_layout_page_load_fail, (ViewGroup) this, false));
        this.f19355m.a(this.f19353k, this.f19367z);
        this.f19355m.a(this.f19347c);
        if (z11) {
            h();
        }
    }

    private void a(View view) {
        View view2 = this.f19356n;
        if (view2 != null) {
            removeView(view2);
        }
        this.f19356n = view;
        if (view != null) {
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            CustomEmuiActionBar customEmuiActionBar = this.j;
            if (customEmuiActionBar != null) {
                layoutParams.addRule(3, customEmuiActionBar.getId());
            }
            addView(this.f19356n, layoutParams);
            this.f19356n.setVisibility(8);
        }
        c();
        a();
    }

    private void a(boolean z10) {
        b bVar = this.F;
        if (bVar != null) {
            bVar.a(z10);
        }
    }

    private void b(Context context) {
        aj ajVarA = s.a(context);
        this.f19365x = ajVarA;
        boolean zF = ajVarA.f();
        this.f19366y = zF;
        this.f19367z = zF && this.f19365x.a(cd.f14497a);
        lw.b(f19346g, "isHmOS: %s, useHmProgressBar: %s", Boolean.valueOf(this.f19366y), Boolean.valueOf(this.f19367z));
    }

    public static /* synthetic */ int c(PPSWebView pPSWebView) {
        int i10 = pPSWebView.f19357o;
        pPSWebView.f19357o = i10 + 1;
        return i10;
    }

    private void c() {
        View view = this.f19356n;
        if (view != null) {
            view.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    PPSWebView.this.d();
                    PPSWebView.this.h();
                }
            });
        }
    }

    private void c(Context context) {
        d(context);
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.setId(R.id.hiad_webview);
            this.f19352i.requestFocus();
            this.f19352i.setWebChromeClient(new a());
            WebView webView2 = this.f19352i;
            k kVar = new k(this);
            this.f19355m = kVar;
            webView2.setWebViewClient(kVar);
            this.f19352i.setOnKeyListener(this.J);
            this.f19352i.setOnTouchListener(this.K);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        View view = this.f19356n;
        if (view != null) {
            view.setVisibility(8);
        }
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.setVisibility(0);
        }
    }

    private void d(Context context) {
        String str;
        try {
            StringBuilder sb2 = new StringBuilder("createWebview android sdk: ");
            int i10 = Build.VERSION.SDK_INT;
            sb2.append(i10);
            lw.b(f19346g, sb2.toString());
            if (i10 <= 23) {
                this.f19352i = new LinkScrollWebView(context);
                return;
            }
            try {
                this.f19352i = context.isDeviceProtectedStorage() ? new LinkScrollWebView((Context) cs.a(context, "createCredentialProtectedStorageContext", (Class<?>[]) null, (Object[]) null)) : new LinkScrollWebView(context);
            } catch (IllegalArgumentException unused) {
                str = "createWebview IllegalArgumentException";
                lw.d(f19346g, str);
            } catch (Exception unused2) {
                str = "createWebview Exception";
                lw.d(f19346g, str);
            }
        } catch (Throwable th2) {
            q.e("fail to create webview, ", f19346g, th2);
        }
    }

    private void e() {
        View viewInflate = View.inflate(getContext(), R.layout.hiad_landing_play_download_button, null);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams.addRule(12);
        addView(viewInflate, layoutParams);
        this.f19349e = (AppDownloadButton) viewInflate.findViewById(R.id.app_download_btn);
        this.f19350f = (ScanningRelativeLayout) viewInflate.findViewById(R.id.hiad_detail_btn_scan);
        this.A = (ParticleRelativeLayout) viewInflate.findViewById(R.id.hiad_detail_btn_particle);
        this.B = (RelativeLayout) viewInflate.findViewById(R.id.app_download_btn_rl);
        int buttonRadius = getButtonRadius();
        if (this.f19350f != null && buttonRadius > 0) {
            lw.b(f19346g, "got button radius: %s", Integer.valueOf(buttonRadius));
            this.f19350f.setRadius(buttonRadius);
        }
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f19349e.getLayoutParams();
        layoutParams2.width = (int) (com.huawei.openalliance.ad.ppskit.utils.f.m(getContext()) * H);
        this.f19349e.setLayoutParamsInner(layoutParams2);
        o();
        if (getContext() instanceof PPSActivity) {
            return;
        }
        this.f19349e.setPosition(4);
    }

    private int getButtonRadius() {
        AppDownloadButton appDownloadButton = this.f19349e;
        if (appDownloadButton == null) {
            return 0;
        }
        return appDownloadButton.getRoundRadius();
    }

    private void o() {
        ContentRecord contentRecord = this.f19348d;
        if (contentRecord != null && tf.w(contentRecord.T())) {
            ScanningRelativeLayout scanningRelativeLayout = this.f19350f;
            this.C = scanningRelativeLayout;
            scanningRelativeLayout.setVisibility(0);
            this.A.setVisibility(8);
            return;
        }
        ContentRecord contentRecord2 = this.f19348d;
        if (contentRecord2 == null || !tf.x(contentRecord2.T())) {
            return;
        }
        this.C = this.A;
        this.f19350f.setVisibility(8);
        this.A.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean p() {
        return q();
    }

    private boolean q() {
        AppDownloadButton appDownloadButton;
        if (this.f19348d == null || this.C == null || (appDownloadButton = this.f19349e) == null) {
            return false;
        }
        AppStatus appStatusE = appDownloadButton.e();
        return appStatusE == AppStatus.DOWNLOAD || appStatusE == AppStatus.INSTALLED;
    }

    private boolean r() {
        ContentRecord contentRecord = this.f19348d;
        if (contentRecord == null || TextUtils.isEmpty(contentRecord.w())) {
            return false;
        }
        EncryptionField<String> encryptionFieldY = this.f19348d.Y();
        return de.c(this.f19348d.w(), encryptionFieldY != null ? encryptionFieldY.a(getContext()) : "");
    }

    @SuppressLint({"JavascriptInterface"})
    public void a(Object obj, String str) {
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.addJavascriptInterface(obj, str);
        }
    }

    public void a(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.b(f19346g, "load page url is empty.");
        } else if (this.f19348d != null) {
            this.f19347c.a(this.f19352i);
            this.f19347c.a(str, this.f19352i);
            this.f19363v = str;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void a(String str, String str2, String str3) {
        this.f19347c.a(str, str2, str3);
    }

    public void b() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void b(String str) {
        this.f19363v = str;
    }

    public void f() {
        Handler handler;
        this.f19347c.b(System.currentTimeMillis());
        if (!this.f19358p) {
            this.f19358p = true;
            this.f19347c.a();
        }
        if (getVisibility() != 0 || (handler = this.I) == null) {
            return;
        }
        handler.sendEmptyMessageDelayed(1001, 100L);
    }

    public void g() {
        this.f19347c.a(this.f19357o);
    }

    public AppDownloadButton getAppDownloadButton() {
        return this.f19349e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public String getCurrentPageUrl() {
        return this.f19363v;
    }

    public CustomEmuiActionBar getCustomEmuiActionBar() {
        return this.j;
    }

    public WebSettings getSettings() {
        WebView webView = this.f19352i;
        if (webView != null) {
            return webView.getSettings();
        }
        return null;
    }

    public sv getWebDetailPresenter() {
        return this.f19347c;
    }

    public long getWebHasShownTime() {
        return this.f19347c.i();
    }

    public WebView getWebView() {
        return this.f19352i;
    }

    public void h() {
        if (this.f19348d != null) {
            this.f19347c.a(this.f19352i);
            this.f19347c.a(this.f19348d.w(), this.f19352i);
            this.f19363v = this.f19348d.w();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void i() {
        View view = this.f19356n;
        if (view != null) {
            view.setVisibility(0);
        }
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.setVisibility(4);
        }
        View view2 = this.f19353k;
        if (view2 != null) {
            view2.setVisibility(8);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void j() {
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.loadUrl(AndroidWebViewClient.BLANK_PAGE);
        }
        View view = this.f19353k;
        if (view != null) {
            view.setVisibility(8);
        }
    }

    public void k() {
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.destroy();
        }
    }

    public void l() {
        AppDownloadButton appDownloadButton = this.f19349e;
        if (appDownloadButton == null) {
            return;
        }
        appDownloadButton.setAppDownloadButtonStyle(this.f19366y ? new j(getContext()) : new i(getContext()));
        this.f19349e.e();
    }

    public void m() {
        l();
        yc ycVar = this.C;
        if (ycVar == null) {
            return;
        }
        ycVar.setAutoRepeat(true);
        lw.b(f19346g, "start animation.");
        try {
            this.C.a(this.B, this.f19348d);
        } catch (Throwable th2) {
            lw.c(f19346g, "start animation error: %s", th2.getClass().getSimpleName());
        }
    }

    public void n() {
        yc ycVar = this.C;
        if (ycVar == null || !ycVar.c()) {
            return;
        }
        lw.b(f19346g, "stop animation.");
        this.C.b();
    }

    public void setAdLandingPageData(ContentRecord contentRecord) {
        this.f19348d = contentRecord;
        this.f19347c.a(contentRecord);
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19348d) && ((getContext() instanceof PPSRewardActivity) || (getContext() instanceof PPSActivity))) {
            ActionBar actionBar = this.f19354l;
            if (actionBar != null) {
                actionBar.hide();
            }
            this.G = true;
            if (!r()) {
                e();
            }
            b();
        } else {
            this.G = false;
        }
        AppDownloadButton appDownloadButton = this.f19349e;
        if (appDownloadButton != null) {
            appDownloadButton.setContentRecord(contentRecord);
            this.f19349e.setNeedShowPermision(true);
            l();
            this.f19349e.setOnDownloadStatusChangedListener(new AppDownloadButton.c() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSWebView.5
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.c
                public void a(AppStatus appStatus) {
                    if (lw.a()) {
                        lw.a(PPSWebView.f19346g, "onStatusChanged: %s", appStatus);
                    }
                    if (8 == PPSWebView.this.getVisibility()) {
                        return;
                    }
                    if ((appStatus == AppStatus.DOWNLOAD || appStatus == AppStatus.INSTALLED) && PPSWebView.this.p()) {
                        PPSWebView.this.m();
                    } else {
                        PPSWebView.this.n();
                    }
                }
            });
        }
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19348d)) {
            this.f19352i.setOnTouchListener(null);
        }
    }

    public void setErrorPageView(View view) {
        if (view == null) {
            return;
        }
        a(view);
    }

    public void setOnShowCloseCallBck(b bVar) {
        this.F = bVar;
        a(this.G);
    }

    public void setPPSWebEventCallback(com.huawei.openalliance.ad.ppskit.inter.listeners.e eVar) {
        this.f19347c.a(eVar);
    }

    public void setRealOpenTime(long j) {
        this.f19347c.c(j);
    }

    public void setScrollListener(View.OnScrollChangeListener onScrollChangeListener) {
        WebView webView;
        if (Build.VERSION.SDK_INT < 23 || (webView = this.f19352i) == null) {
            return;
        }
        webView.setOnScrollChangeListener(onScrollChangeListener);
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        Handler handler;
        super.setVisibility(i10);
        if (i10 != 0 || (handler = this.I) == null) {
            return;
        }
        handler.sendEmptyMessageDelayed(1001, 100L);
    }

    public void setVmallWebViewClient(WebViewClient webViewClient) {
        this.f19355m.a(webViewClient);
    }

    public void setWebChromeClient(WebChromeClient webChromeClient) {
        WebView webView = this.f19352i;
        if (webView != null) {
            webView.setWebChromeClient(webChromeClient);
        }
    }

    public void setWebViewClient(WebViewClient webViewClient) {
        this.f19355m.b(webViewClient);
    }
}
