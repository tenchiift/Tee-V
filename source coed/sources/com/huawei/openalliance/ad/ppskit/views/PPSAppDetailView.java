package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.aw;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.tt;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.ds;
import com.huawei.openalliance.ad.ppskit.utils.o;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.utils.y;
import com.huawei.openalliance.ad.ppskit.xz;
import com.huawei.openalliance.ad.ppskit.ya;
import com.huawei.openalliance.ad.ppskit.yc;
import com.huawei.openalliance.ad.ppskit.yr;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSAppDetailView extends RelativeLayout {
    private static final double A = 0.25d;
    private static final int E = 1001;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18992d = "PPSAppDetailView";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final double f18993y = 0.3d;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final double f18994z = 0.25d;
    private yc B;
    private ScanningRelativeLayout C;
    private ParticleRelativeLayout D;
    private int F;
    private Handler G;
    private boolean H;
    private int I;
    private View.OnTouchListener J;
    private View.OnClickListener K;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f18995a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f18996b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected SixElementsView f18997c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AppDownloadButton f18998e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ImageView f18999f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSLabelView f19000g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f19001h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private AppInfo f19002i;
    private kl j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ContentRecord f19003k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private View f19004l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private aw f19005m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f19006n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f19007o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f19008p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f19009q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19010r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private ya f19011s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.d f19012t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f19013v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String f19014w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private aj f19015x;

    public PPSAppDetailView(Context context) {
        super(context);
        this.f19001h = false;
        this.f19007o = 0;
        this.f19008p = 0;
        this.f19009q = true;
        this.f19010r = true;
        this.u = false;
        this.f18996b = 0;
        this.G = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSAppDetailView.this.m()) {
                    return true;
                }
                PPSAppDetailView.this.d();
                return true;
            }
        });
        this.H = true;
        this.I = 0;
        this.J = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSAppDetailView.f18992d, "action:" + motionEvent.getAction());
                if (PPSAppDetailView.this.f18998e != null) {
                    int action = motionEvent.getAction();
                    if (action == 0) {
                        PPSAppDetailView.this.f19007o = (int) motionEvent.getRawX();
                        PPSAppDetailView.this.f19008p = (int) motionEvent.getRawY();
                    } else if (action == 1) {
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        if (PPSAppDetailView.this.f19009q) {
                            PPSAppDetailView.this.f18998e.setClickActionListener(new yr() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2.1
                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void a(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, false, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }

                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void b(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }
                            });
                        }
                        PPSAppDetailView pPSAppDetailView = PPSAppDetailView.this;
                        pPSAppDetailView.a(pPSAppDetailView.f19009q);
                        if (!dh.a(PPSAppDetailView.this.f19007o, PPSAppDetailView.this.f19008p, rawX, rawY, PPSAppDetailView.this.f19006n)) {
                            if (lw.a()) {
                                lw.a(PPSAppDetailView.f18992d, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                            }
                            PPSAppDetailView.this.f19005m.a(rawX, rawY, PPSAppDetailView.this.f19003k);
                        }
                    }
                }
                return true;
            }
        };
        this.K = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSAppDetailView.this.f19009q) {
                    if (PPSAppDetailView.this.f19011s != null) {
                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == PPSAppDetailView.this.f18998e.getStatus() ? "app" : ""));
                    }
                    PPSAppDetailView.this.f18998e.onClick(null);
                } else if (PPSAppDetailView.this.f19011s != null) {
                    PPSAppDetailView.this.f19011s.a(new xz(false, false, PPSAppDetailView.this.getClickDestination()));
                } else {
                    lw.b(PPSAppDetailView.f18992d, "onButtonClick, appDetailClickListener is null");
                }
            }
        };
        b(context, (AttributeSet) null);
    }

    public PPSAppDetailView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19001h = false;
        this.f19007o = 0;
        this.f19008p = 0;
        this.f19009q = true;
        this.f19010r = true;
        this.u = false;
        this.f18996b = 0;
        this.G = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSAppDetailView.this.m()) {
                    return true;
                }
                PPSAppDetailView.this.d();
                return true;
            }
        });
        this.H = true;
        this.I = 0;
        this.J = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSAppDetailView.f18992d, "action:" + motionEvent.getAction());
                if (PPSAppDetailView.this.f18998e != null) {
                    int action = motionEvent.getAction();
                    if (action == 0) {
                        PPSAppDetailView.this.f19007o = (int) motionEvent.getRawX();
                        PPSAppDetailView.this.f19008p = (int) motionEvent.getRawY();
                    } else if (action == 1) {
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        if (PPSAppDetailView.this.f19009q) {
                            PPSAppDetailView.this.f18998e.setClickActionListener(new yr() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2.1
                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void a(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, false, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }

                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void b(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }
                            });
                        }
                        PPSAppDetailView pPSAppDetailView = PPSAppDetailView.this;
                        pPSAppDetailView.a(pPSAppDetailView.f19009q);
                        if (!dh.a(PPSAppDetailView.this.f19007o, PPSAppDetailView.this.f19008p, rawX, rawY, PPSAppDetailView.this.f19006n)) {
                            if (lw.a()) {
                                lw.a(PPSAppDetailView.f18992d, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                            }
                            PPSAppDetailView.this.f19005m.a(rawX, rawY, PPSAppDetailView.this.f19003k);
                        }
                    }
                }
                return true;
            }
        };
        this.K = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSAppDetailView.this.f19009q) {
                    if (PPSAppDetailView.this.f19011s != null) {
                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == PPSAppDetailView.this.f18998e.getStatus() ? "app" : ""));
                    }
                    PPSAppDetailView.this.f18998e.onClick(null);
                } else if (PPSAppDetailView.this.f19011s != null) {
                    PPSAppDetailView.this.f19011s.a(new xz(false, false, PPSAppDetailView.this.getClickDestination()));
                } else {
                    lw.b(PPSAppDetailView.f18992d, "onButtonClick, appDetailClickListener is null");
                }
            }
        };
        b(context, attributeSet);
    }

    public PPSAppDetailView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19001h = false;
        this.f19007o = 0;
        this.f19008p = 0;
        this.f19009q = true;
        this.f19010r = true;
        this.u = false;
        this.f18996b = 0;
        this.G = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (!PPSAppDetailView.this.m()) {
                    return true;
                }
                PPSAppDetailView.this.d();
                return true;
            }
        });
        this.H = true;
        this.I = 0;
        this.J = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSAppDetailView.f18992d, "action:" + motionEvent.getAction());
                if (PPSAppDetailView.this.f18998e != null) {
                    int action = motionEvent.getAction();
                    if (action == 0) {
                        PPSAppDetailView.this.f19007o = (int) motionEvent.getRawX();
                        PPSAppDetailView.this.f19008p = (int) motionEvent.getRawY();
                    } else if (action == 1) {
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        if (PPSAppDetailView.this.f19009q) {
                            PPSAppDetailView.this.f18998e.setClickActionListener(new yr() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.2.1
                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void a(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, false, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }

                                @Override // com.huawei.openalliance.ad.ppskit.yr
                                public void b(AppDownloadButton appDownloadButton) {
                                    if (PPSAppDetailView.this.f19011s != null) {
                                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                                    }
                                }
                            });
                        }
                        PPSAppDetailView pPSAppDetailView = PPSAppDetailView.this;
                        pPSAppDetailView.a(pPSAppDetailView.f19009q);
                        if (!dh.a(PPSAppDetailView.this.f19007o, PPSAppDetailView.this.f19008p, rawX, rawY, PPSAppDetailView.this.f19006n)) {
                            if (lw.a()) {
                                lw.a(PPSAppDetailView.f18992d, "touch up download area x=%d, y=%d", Integer.valueOf(rawX), Integer.valueOf(rawY));
                            }
                            PPSAppDetailView.this.f19005m.a(rawX, rawY, PPSAppDetailView.this.f19003k);
                        }
                    }
                }
                return true;
            }
        };
        this.K = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSAppDetailView.this.f19009q) {
                    if (PPSAppDetailView.this.f19011s != null) {
                        PPSAppDetailView.this.f19011s.a(new xz(PPSAppDetailView.this.f19009q, true, AppStatus.INSTALLED == PPSAppDetailView.this.f18998e.getStatus() ? "app" : ""));
                    }
                    PPSAppDetailView.this.f18998e.onClick(null);
                } else if (PPSAppDetailView.this.f19011s != null) {
                    PPSAppDetailView.this.f19011s.a(new xz(false, false, PPSAppDetailView.this.getClickDestination()));
                } else {
                    lw.b(PPSAppDetailView.f18992d, "onButtonClick, appDetailClickListener is null");
                }
            }
        };
        b(context, attributeSet);
    }

    private void a(View view, int i10) {
        if (view != null) {
            view.setVisibility(i10);
        }
    }

    private void a(View view, boolean z10) {
        if (view != null) {
            view.setClickable(z10);
        }
    }

    private void a(TextView textView, String str) {
        if (textView == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            a(textView, 8);
        } else {
            textView.setText(str);
        }
    }

    private void a(AppInfo appInfo) {
        new tt(this.f18995a).a(appInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        int i10;
        if (!z10) {
            if (this.f19011s == null || g()) {
                return;
            }
            this.f19011s.a(new xz(false, false, getClickDestination(), 28));
            return;
        }
        if (h()) {
            this.f18998e.setSource(5);
            this.f18998e.performClick();
        } else if (this.f19011s != null) {
            xz xzVar = new xz(true, false, "web", 28);
            if (!i()) {
                i10 = g() ? 1 : 0;
                this.f19011s.a(xzVar);
            }
            xzVar.a(i10);
            this.f19011s.a(xzVar);
        }
    }

    private int b(Context context) {
        if (R.layout.hiad_landing_expand_button_detail_half == a(context)) {
            return ay.a(context, dh.z(context) ? 270 : 480);
        }
        return dh.a(context, dh.y(context));
    }

    private void b(Context context, AttributeSet attributeSet) {
        String str;
        try {
            a(context, attributeSet);
            this.f18995a = context;
            this.f19015x = s.a(context);
            this.j = af.a(context);
            this.f19005m = new aw(context);
            this.f19006n = ViewConfiguration.get(context).getScaledTouchSlop();
            this.f19004l = View.inflate(context, a(context), this);
            this.C = (ScanningRelativeLayout) findViewById(R.id.hiad_detail_btn_scan);
            this.D = (ParticleRelativeLayout) findViewById(R.id.hiad_detail_btn_particle);
            this.f18999f = (ImageView) findViewById(R.id.app_icon);
            this.f18997c = (SixElementsView) findViewById(R.id.app_detail_six_elements);
            PPSLabelView pPSLabelView = (PPSLabelView) findViewById(R.id.hiad_dsp_info);
            this.f19000g = pPSLabelView;
            if (pPSLabelView != null) {
                pPSLabelView.setVisibility(8);
            }
            AppDownloadButton appDownloadButton = (AppDownloadButton) findViewById(R.id.app_download_btn);
            this.f18998e = appDownloadButton;
            if (appDownloadButton != null) {
                appDownloadButton.setClickListenerInner(this.K);
            }
            int buttonRadius = getButtonRadius();
            if (this.C != null && buttonRadius > 0) {
                lw.b(f18992d, "got button radius: %s", Integer.valueOf(buttonRadius));
                this.C.setRadius(buttonRadius);
            }
            int iB = b(context);
            lw.b(f18992d, "screenWidth is %d", Integer.valueOf(iB));
            if (this.f19000g == null || !dh.f18614a.equalsIgnoreCase(com.huawei.openalliance.ad.ppskit.utils.f.a())) {
                return;
            }
            this.f19000g.setMaxWidth((int) (((double) iB) * 0.25d));
        } catch (RuntimeException unused) {
            str = "init RuntimeException";
            lw.c(f18992d, str);
        } catch (Exception unused2) {
            str = "init error";
            lw.c(f18992d, str);
        }
    }

    private boolean g() {
        ContentRecord contentRecord = this.f19003k;
        if (contentRecord != null) {
            return tf.m(contentRecord.T()) || (tf.o(this.f19003k.T()) && this.I == 1);
        }
        return false;
    }

    private int getButtonRadius() {
        AppDownloadButton appDownloadButton = getAppDownloadButton();
        if (appDownloadButton == null) {
            return 0;
        }
        return appDownloadButton.getRoundRadius();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getClickDestination() {
        return this.F == 9 ? "harmonyService" : "web";
    }

    private boolean h() {
        ContentRecord contentRecord = this.f19003k;
        if (contentRecord != null) {
            return tf.n(contentRecord.T());
        }
        return false;
    }

    private boolean i() {
        ContentRecord contentRecord = this.f19003k;
        return contentRecord != null && tf.o(contentRecord.T()) && this.I == 0;
    }

    private void j() {
        ContentRecord contentRecord;
        MetaData metaDataD;
        AdSource adSourceB;
        if (!dh.f18614a.equalsIgnoreCase(com.huawei.openalliance.ad.ppskit.utils.f.a()) || (contentRecord = this.f19003k) == null || !this.f19001h || (metaDataD = contentRecord.d()) == null || (adSourceB = AdSource.b(metaDataD.I())) == null || this.f19000g == null) {
            return;
        }
        if (TextUtils.isEmpty(adSourceB.a()) && TextUtils.isEmpty(adSourceB.b())) {
            lw.a(f18992d, "loadDspInfo error");
            this.f19000g.setVisibility(8);
        } else {
            lw.a(f18992d, "loading dsp info");
            this.f19000g.setVisibility(8);
            this.f19000g.setTextForAppDetailView(adSourceB);
        }
    }

    private void k() {
        AppDownloadButton appDownloadButton;
        a cVar;
        aj ajVar = this.f19015x;
        if (ajVar == null || this.f18998e == null) {
            return;
        }
        if (ajVar.f()) {
            appDownloadButton = this.f18998e;
            cVar = new d(this.f18995a);
        } else {
            appDownloadButton = this.f18998e;
            cVar = new c(this.f18995a);
        }
        appDownloadButton.setAppDownloadButtonStyle(cVar);
        this.f18998e.e();
    }

    private void l() {
        if (tf.w(this.f19003k.T())) {
            ScanningRelativeLayout scanningRelativeLayout = this.C;
            this.B = scanningRelativeLayout;
            ds.a(scanningRelativeLayout, true);
            ds.a(this.D, false);
            return;
        }
        if (!tf.x(this.f19003k.T())) {
            ds.a(this.C, false);
            ds.a(this.D, false);
        } else {
            this.B = this.D;
            ds.a(this.C, false);
            ds.a(this.D, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean m() {
        return p() && !tf.v(this.f19003k.T());
    }

    private boolean n() {
        return p() && tf.x(this.f19003k.T());
    }

    private boolean o() {
        return p() && tf.w(this.f19003k.T());
    }

    private boolean p() {
        AppDownloadButton appDownloadButton;
        if (this.f19003k == null || this.B == null || (appDownloadButton = this.f18998e) == null) {
            return false;
        }
        AppStatus appStatusE = appDownloadButton.e();
        return appStatusE == AppStatus.DOWNLOAD || appStatusE == AppStatus.INSTALLED;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCancelDownloadButtonVisibility(AppStatus appStatus) {
        AppInfo appInfoP;
        if (appStatus == AppStatus.DOWNLOAD && (appInfoP = this.f19003k.P()) != null && appInfoP.u()) {
            a(appInfoP);
        }
    }

    public int a(Context context) {
        return this.f18996b == 1 ? R.layout.hiad_landing_app_detail_half : R.layout.hiad_landing_app_detail;
    }

    public void a() {
        yc ycVar;
        yc ycVar2;
        j();
        SixElementsView sixElementsView = this.f18997c;
        if (sixElementsView != null) {
            sixElementsView.a();
            this.f18997c.a(this.f19003k);
        }
        if (this.f19010r) {
            a(this.f18999f, this.f19002i.getIconUrl(), new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.4
                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a() {
                }

                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a(String str, final Drawable drawable) {
                    if (drawable != null) {
                        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSAppDetailView.this.f18999f.setBackground(null);
                                PPSAppDetailView.this.f18999f.setImageDrawable(drawable);
                            }
                        });
                    }
                }
            });
        }
        this.f19004l.setOnTouchListener(this.J);
        l();
        AppDownloadButton appDownloadButton = this.f18998e;
        if (appDownloadButton != null) {
            appDownloadButton.setContentRecord(this.f19003k);
            this.f18998e.setNeedShowPermision(this.u);
            lw.b(f18992d, "enable btn scan: %s, particle: %s", Boolean.valueOf(tf.w(this.f19003k.T())), Boolean.valueOf(tf.x(this.f19003k.T())));
            if (!o() || (ycVar2 = this.B) == null || ycVar2.c()) {
                if (n() && (ycVar = this.B) != null && !ycVar.c()) {
                    lw.b(f18992d, "show btn particle animation");
                }
                k();
            } else {
                this.f18998e.setAppDownloadButtonStyle(new m(this.f18995a));
            }
            this.f18998e.setOnDownloadStatusChangedListener(new AppDownloadButton.c() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.5
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.c
                public void a(AppStatus appStatus) {
                    PPSAppDetailView.this.setCancelDownloadButtonVisibility(appStatus);
                    if (lw.a()) {
                        lw.a(PPSAppDetailView.f18992d, "onStatusChanged: %s", appStatus);
                    }
                    if ((appStatus == AppStatus.DOWNLOAD || appStatus == AppStatus.INSTALLED) && PPSAppDetailView.this.m()) {
                        PPSAppDetailView.this.d();
                    } else {
                        PPSAppDetailView.this.e();
                    }
                }
            });
            this.f18998e.setButtonTextWatcher(new AppDownloadButton.a() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.6
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.a
                public CharSequence a(CharSequence charSequence, AppStatus appStatus) {
                    return !PPSAppDetailView.this.f19009q ? o.a(PPSAppDetailView.this.f19014w, PPSAppDetailView.this.f18995a.getString(R.string.hiad_download_open)) : charSequence;
                }
            });
            this.f18998e.setOnNonWifiDownloadListener(new AppDownloadButton.d() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.7
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.d
                public boolean a(AppInfo appInfo, long j) {
                    if (!(PPSAppDetailView.this.f19012t != null ? PPSAppDetailView.this.f19012t.a(appInfo, j) : false) && PPSAppDetailView.this.j.z(PPSAppDetailView.this.f19013v) && PPSAppDetailView.this.H) {
                        PPSAppDetailView.this.f18998e.g();
                        return false;
                    }
                    PPSAppDetailView.this.f18998e.setAllowedNonWifiNetwork(true);
                    return true;
                }
            });
            this.f18998e.setSource(5);
        }
        this.G.sendEmptyMessageDelayed(1001, ParticleRelativeLayout.f19375b);
        AppDownloadButton appDownloadButton2 = this.f18998e;
        if (appDownloadButton2 != null) {
            setCancelDownloadButtonVisibility(appDownloadButton2.e());
        }
    }

    public void a(Context context, AttributeSet attributeSet) {
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23390h);
            if (typedArrayObtainStyledAttributes != null) {
                try {
                    int integer = typedArrayObtainStyledAttributes.getInteger(0, 0);
                    this.f18996b = integer;
                    lw.a(f18992d, "FullScreen %s", Integer.valueOf(integer));
                    typedArrayObtainStyledAttributes.recycle();
                } catch (Throwable th2) {
                    typedArrayObtainStyledAttributes.recycle();
                    throw th2;
                }
            }
            TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, ga.d.f23386d);
            if (typedArrayObtainStyledAttributes2 != null) {
                try {
                    int integer2 = typedArrayObtainStyledAttributes2.getInteger(0, 0);
                    this.I = integer2;
                    lw.a(f18992d, "detailViewType %d", Integer.valueOf(integer2));
                } finally {
                    typedArrayObtainStyledAttributes2.recycle();
                }
            }
        }
    }

    public void a(ImageView imageView, final String str, final ch chVar) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f18992d, "load app icon:" + de.b(str));
        r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.8
            @Override // java.lang.Runnable
            public void run() {
                SourceParam sourceParam = new SourceParam();
                sourceParam.b(false);
                sourceParam.c(true);
                sourceParam.a("icon");
                sourceParam.c(str);
                if (!PPSAppDetailView.this.f19009q) {
                    sourceParam.a(PPSAppDetailView.this.j.c(PPSAppDetailView.this.f19013v));
                }
                com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(PPSAppDetailView.this.f18995a, sourceParam).a();
                if (dVarA != null) {
                    String strA = dVarA.a();
                    if (TextUtils.isEmpty(strA)) {
                        return;
                    }
                    String strC = im.a(PPSAppDetailView.this.f18995a, com.huawei.openalliance.ad.ppskit.constant.aw.hr).c(PPSAppDetailView.this.f18995a, strA);
                    if (TextUtils.isEmpty(strC)) {
                        return;
                    }
                    SourceParam sourceParam2 = new SourceParam();
                    sourceParam2.c(strC);
                    bk.a(PPSAppDetailView.this.f18995a, sourceParam2, chVar);
                }
            }
        });
    }

    public void b() {
        AppDownloadButton appDownloadButton = this.f18998e;
        if (appDownloadButton != null) {
            appDownloadButton.setClickable(false);
        }
    }

    public void c() {
        AppDownloadButton appDownloadButton = this.f18998e;
        if (appDownloadButton != null) {
            a(appDownloadButton, 8);
        }
    }

    public void d() {
        k();
        yc ycVar = this.B;
        if (ycVar == null || ycVar.c()) {
            return;
        }
        this.B.setAutoRepeat(true);
        lw.b(f18992d, "start animation.");
        try {
            this.B.a((RelativeLayout) findViewById(R.id.app_download_btn_rl), this.f19003k);
        } catch (Throwable th2) {
            lw.c(f18992d, "start animation error: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iA = y.a(motionEvent);
            if (iA == 0) {
                MaterialClickInfo materialClickInfoB = y.b(this, motionEvent);
                AppDownloadButton appDownloadButton = this.f18998e;
                if (appDownloadButton != null) {
                    appDownloadButton.setClickInfo(materialClickInfoB);
                }
            }
            if (1 == iA) {
                MaterialClickInfo materialClickInfoB2 = y.b(this, motionEvent);
                AppDownloadButton appDownloadButton2 = this.f18998e;
                if (appDownloadButton2 != null && appDownloadButton2.getClickInfo() != null) {
                    if (materialClickInfoB2 != null) {
                        this.f18998e.getClickInfo().b(materialClickInfoB2.e());
                        this.f18998e.getClickInfo().c(materialClickInfoB2.f());
                    }
                    this.f18998e.getClickInfo().a(com.huawei.openalliance.ad.ppskit.constant.aw.kG);
                    this.f18998e.getClickInfo().a(Float.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.b(getContext())));
                }
            }
        } catch (Throwable th2) {
            lw.c(f18992d, "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void e() {
        yc ycVar = this.B;
        if (ycVar == null || !ycVar.c()) {
            return;
        }
        lw.b(f18992d, "stop animation.");
        this.B.b();
    }

    public boolean f() {
        return this.f19010r;
    }

    public AppDownloadButton getAppDownloadButton() {
        return this.f18998e;
    }

    public AppInfo getAppInfo() {
        return this.f19002i;
    }

    public int getDetailStyle() {
        return 1;
    }

    public void setAdLandingData(ContentRecord contentRecord) {
        String str;
        if (contentRecord == null) {
            return;
        }
        try {
            lw.b(f18992d, "set ad landing data");
            this.f19003k = contentRecord;
            this.f19002i = contentRecord.P();
            this.f19013v = contentRecord.ac();
            if (this.f19002i == null) {
                lw.a(f18992d, "appInfo is null, hide appDetailView");
                a(this.f19004l, 8);
            } else {
                a();
            }
            MetaData metaDataD = contentRecord.d();
            if (metaDataD != null) {
                this.f19014w = de.e(metaDataD.a());
            }
            this.H = contentRecord.aF();
        } catch (RuntimeException unused) {
            str = "setAdLandingPageData RuntimeException";
            lw.c(f18992d, str);
        } catch (Exception unused2) {
            str = "setAdLandingPageData error";
            lw.c(f18992d, str);
        }
    }

    public void setAppDetailClickListener(ya yaVar) {
        this.f19011s = yaVar;
    }

    public void setAppIconImageDrawable(Drawable drawable) {
        ImageView imageView = this.f18999f;
        if (imageView == null || drawable == null) {
            return;
        }
        imageView.setBackground(null);
        this.f18999f.setImageDrawable(drawable);
    }

    public void setAppRelated(boolean z10) {
        this.f19009q = z10;
    }

    public void setDetailViewType(int i10) {
        this.I = i10;
    }

    public void setInterType(int i10) {
        this.F = i10;
    }

    public void setLoadAppIconSelf(boolean z10) {
        this.f19010r = z10;
    }

    public void setNeedPerBeforDownload(boolean z10) {
        this.u = z10;
    }

    public void setNeedShowDspInfo(boolean z10) {
        this.f19001h = z10;
    }

    public void setOnNonWifiDownloadListener(com.huawei.openalliance.ad.ppskit.inter.listeners.d dVar) {
        this.f19012t = dVar;
    }
}
