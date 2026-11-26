package com.huawei.openalliance.ad.ppskit.views;

import android.app.Dialog;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.CountDownTimer;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.jk;
import com.huawei.openalliance.ad.ppskit.jm;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nj;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.nu;
import com.huawei.openalliance.ad.ppskit.nz;
import com.huawei.openalliance.ad.ppskit.pp;
import com.huawei.openalliance.ad.ppskit.ps;
import com.huawei.openalliance.ad.ppskit.qe;
import com.huawei.openalliance.ad.ppskit.ra;
import com.huawei.openalliance.ad.ppskit.rz;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.uriaction.p;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ai;
import com.huawei.openalliance.ad.ppskit.utils.an;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bi;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.bn;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.ds;
import com.huawei.openalliance.ad.ppskit.utils.y;
import com.huawei.openalliance.ad.ppskit.xe;
import com.huawei.openalliance.ad.ppskit.xz;
import com.huawei.openalliance.ad.ppskit.ya;
import java.util.HashMap;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSInterstitialView extends AutoScaleSizeRelativeLayout implements View.OnClickListener, nj, nl, nn, nu.a, nz, pp, VideoView.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19133a = "PPSInterstitialView";

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private static final double f19134ae = 0.5d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19135b = "interstitial_imp_monitor_";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f19136d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19137e = -1;
    private rz A;
    private ChoicesView B;
    private TextView C;
    private boolean D;
    private Dialog E;
    private ProgressBar F;
    private boolean G;
    private int H;
    private boolean I;
    private long J;
    private int K;
    private long L;
    private boolean M;
    private boolean N;
    private boolean O;
    private int P;
    private int Q;
    private long R;
    private boolean S;
    private boolean T;
    private int U;
    private Context V;
    private boolean W;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private boolean f19138aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private nu f19139ab;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.c f19140ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private final String f19141ad;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private PPSAppDetailTemplateView f19142af;

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private TextView f19143ag;

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private PPSAppDownLoadWithAnimationView f19144ah;
    private MaterialClickInfo ai;
    private boolean aj;
    private boolean ak;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private qe f19145c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f19146f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ContentRecord f19147g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.data.b f19148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f19149i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private InterstitialVideoView f19150k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ImageView f19151l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19152m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private View f19153n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private PPSAppDetailView f19154o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private PPSAppDetailView f19155p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private PPSExpandButtonDetailView f19156q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private ImageView f19157r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private ImageView f19158s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private CountDownTimer f19159t;
    private ViewGroup u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private PPSLabelSourceView f19160v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private PPSLabelView f19161w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private TextView f19162x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private boolean f19163y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private b f19164z;

    public class a implements jm {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Drawable f19186b;

        public a(Drawable drawable) {
            this.f19186b = drawable;
        }

        @Override // com.huawei.openalliance.ad.ppskit.jm
        public void a() {
            if (PPSInterstitialView.this.T || this.f19186b.getIntrinsicHeight() == PPSInterstitialView.this.K || this.f19186b.getIntrinsicWidth() == PPSInterstitialView.this.K) {
                return;
            }
            PPSInterstitialView.this.T = true;
            PPSInterstitialView.this.F.setVisibility(8);
            PPSInterstitialView.this.f19158s.requestLayout();
            PPSInterstitialView.this.S = true;
            PPSInterstitialView.this.R = System.currentTimeMillis();
            PPSInterstitialView.this.F();
        }

        @Override // com.huawei.openalliance.ad.ppskit.jm
        public void b() {
            PPSInterstitialView.this.f19162x.setVisibility(8);
            PPSInterstitialView.this.f19157r.setVisibility(0);
        }

        @Override // com.huawei.openalliance.ad.ppskit.jm
        public void c() {
        }
    }

    public interface b {
        void f_();
    }

    public PPSInterstitialView(Context context) {
        super(context);
        this.f19145c = new ps();
        this.f19163y = true;
        this.D = true;
        this.G = true;
        this.H = -1;
        this.I = false;
        this.J = -1L;
        this.K = -1;
        this.L = 0L;
        this.M = false;
        this.N = false;
        this.O = false;
        this.S = false;
        this.T = false;
        this.U = 0;
        this.f19138aa = false;
        this.f19141ad = f19135b + hashCode();
        this.aj = true;
        this.ak = false;
        a(context, (AttributeSet) null);
    }

    public PPSInterstitialView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19145c = new ps();
        this.f19163y = true;
        this.D = true;
        this.G = true;
        this.H = -1;
        this.I = false;
        this.J = -1L;
        this.K = -1;
        this.L = 0L;
        this.M = false;
        this.N = false;
        this.O = false;
        this.S = false;
        this.T = false;
        this.U = 0;
        this.f19138aa = false;
        this.f19141ad = f19135b + hashCode();
        this.aj = true;
        this.ak = false;
        a(context, attributeSet);
    }

    public PPSInterstitialView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19145c = new ps();
        this.f19163y = true;
        this.D = true;
        this.G = true;
        this.H = -1;
        this.I = false;
        this.J = -1L;
        this.K = -1;
        this.L = 0L;
        this.M = false;
        this.N = false;
        this.O = false;
        this.S = false;
        this.T = false;
        this.U = 0;
        this.f19138aa = false;
        this.f19141ad = f19135b + hashCode();
        this.aj = true;
        this.ak = false;
        a(context, attributeSet);
    }

    public PPSInterstitialView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19145c = new ps();
        this.f19163y = true;
        this.D = true;
        this.G = true;
        this.H = -1;
        this.I = false;
        this.J = -1L;
        this.K = -1;
        this.L = 0L;
        this.M = false;
        this.N = false;
        this.O = false;
        this.S = false;
        this.T = false;
        this.U = 0;
        this.f19138aa = false;
        this.f19141ad = f19135b + hashCode();
        this.aj = true;
        this.ak = false;
        a(context, attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A() {
        if (bn.b(this.f19148h.G())) {
            this.f19138aa = true;
        }
        boolean z10 = (this.U != 1 || ay.h(this.V)) && c(this.f19147g);
        int i10 = this.f19152m;
        boolean z11 = i10 == 4 || i10 == 5;
        if (z10 && z11) {
            this.f19154o = this.f19144ah;
        } else {
            this.f19155p = (PPSAppDetailView) findViewById(R.id.interstitial_download_area);
            this.f19156q = (PPSExpandButtonDetailView) findViewById(R.id.interstitial_expand_button_download_area);
            this.f19154o = (D() || this.f19138aa) ? this.f19156q : this.f19155p;
            this.f19154o.setBackgroundColor(getResources().getColor(R.color.hiad_90_percent_white));
        }
        this.f19154o.setVisibility(0);
        if (bn.c(this.f19148h.G())) {
            this.f19147g.b(true);
        } else {
            if (TextUtils.isEmpty(this.f19148h.K()) && TextUtils.isEmpty(this.f19148h.c())) {
                this.f19154o.setVisibility(8);
            } else {
                AppInfo appInfo = new AppInfo();
                appInfo.m(this.f19148h.K());
                this.f19147g.a(appInfo);
                this.f19154o.setAppRelated(false);
            }
            if (this.f19148h.G() == 0) {
                this.f19154o.setVisibility(8);
            }
        }
        this.f19154o.setAppDetailClickListener(new ya() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.5
            @Override // com.huawei.openalliance.ad.ppskit.ya
            public void a(xz xzVar) {
                if (xzVar == null || xzVar.e() == null) {
                    lw.c(PPSInterstitialView.f19133a, "invalid click");
                    return;
                }
                Integer numE = xzVar.e();
                int iIntValue = numE.intValue();
                lw.b(PPSInterstitialView.f19133a, "action: %d", numE);
                if (iIntValue != 0) {
                    return;
                }
                PPSInterstitialView.this.a(xzVar);
            }
        });
        this.f19154o.setNeedPerBeforDownload(true);
        int i11 = this.f19152m;
        if (i11 == 1 || i11 == 3 || i11 == 5) {
            this.f19154o.setLoadAppIconSelf(false);
        }
        this.f19154o.setAdLandingData(this.f19147g);
        if (this.f19154o.getAppDownloadButton() != null) {
            this.f19154o.getAppDownloadButton().setCallerPackageName(this.f19149i);
            this.f19154o.getAppDownloadButton().setSdkVersion(this.j);
            this.f19154o.getAppDownloadButton().a(true, C());
        }
        a(this.f19147g.P());
    }

    private void B() {
        TextView textView;
        if ((D() || this.f19138aa) && (textView = this.f19143ag) != null && this.f19152m == 3) {
            textView.setVisibility(8);
        }
    }

    private Map<String, String> C() {
        HashMap map = new HashMap();
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        if (bVar != null) {
            map.put("appId", bVar.x());
            map.put("thirdId", this.f19148h.y());
            map.put(di.aN, ay.b(getContext()) ? "1" : "0");
        }
        return map;
    }

    private boolean D() {
        return tf.d(this.f19147g.T()) == 2 || ay.h(this.V);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void E() {
        if (!w()) {
            this.f19150k.setVisibility(8);
            this.f19151l.setVisibility(8);
            this.f19153n.setVisibility(8);
            return;
        }
        this.f19150k.a((nj) this);
        this.f19150k.a((nl) this);
        this.f19150k.a((nn) this);
        this.f19150k.a((VideoView.f) this);
        a(this.f19147g);
        this.f19150k.a(this.f19148h, this.f19147g);
        this.f19151l.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSInterstitialView.this.f19163y) {
                    PPSInterstitialView.this.f19150k.h();
                } else {
                    PPSInterstitialView.this.f19150k.g();
                }
                if (PPSInterstitialView.this.A != null) {
                    PPSInterstitialView.this.A.b(!PPSInterstitialView.this.f19163y);
                }
            }
        });
        VideoInfo videoInfoF = this.f19148h.F();
        if (videoInfoF != null) {
            if (!videoInfoF.d()) {
                this.f19151l.setVisibility(4);
            }
            if (this.Q <= 0) {
                this.Q = videoInfoF.getVideoDuration();
            }
        }
        if (this.Q <= 0) {
            this.Q = (int) this.f19148h.N();
        }
        this.f19153n.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSInterstitialView.this.p();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void F() {
        if (this.f19148h != null) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.10
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.ppskit.inter.data.b bVar = PPSInterstitialView.this.f19148h;
                    if (PPSInterstitialView.this.S) {
                        if ((PPSInterstitialView.this.y() || PPSInterstitialView.this.x()) && PPSInterstitialView.this.f19139ab != null) {
                            PPSInterstitialView.this.a(Long.valueOf(bVar.v()), Integer.valueOf(PPSInterstitialView.this.f19139ab.c()), (Integer) null);
                        }
                    }
                }
            }, this.f19141ad, this.f19148h.v());
        }
    }

    private void G() {
        PPSLabelView pPSLabelView = this.f19161w;
        if (pPSLabelView == null) {
            return;
        }
        pPSLabelView.a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, boolean z10) {
        if (this.f19162x == null) {
            return;
        }
        if (z10 && (i10 = e(i10)) == 0) {
            this.f19162x.setVisibility(8);
        }
        this.f19162x.setText(b(i10, z10));
    }

    private void a(Context context) {
        if (ay.h(context)) {
            this.f19143ag.setTextSize(1, 21.0f);
            int i10 = this.f19152m;
            if (i10 == 3) {
                this.f19143ag.setVisibility(8);
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f19142af.getLayoutParams();
                layoutParams.setMargins(layoutParams.leftMargin, layoutParams.topMargin, layoutParams.rightMargin, layoutParams.bottomMargin - ((int) Cdo.a(context, 14)));
                this.f19142af.setLayoutParams(layoutParams);
                return;
            }
            if (i10 == 4) {
                RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f19142af.getLayoutParams();
                layoutParams2.setMargins(layoutParams2.leftMargin, layoutParams2.topMargin - ((int) Cdo.a(context, 8)), layoutParams2.rightMargin, layoutParams2.bottomMargin);
                this.f19142af.setLayoutParams(layoutParams2);
                RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) this.f19143ag.getLayoutParams();
                layoutParams3.setMargins(layoutParams3.leftMargin, layoutParams3.topMargin, layoutParams3.rightMargin, layoutParams3.bottomMargin);
                this.f19143ag.setLayoutParams(layoutParams3);
                return;
            }
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) this.f19142af.getLayoutParams();
            layoutParams4.setMargins(layoutParams4.leftMargin, layoutParams4.topMargin, layoutParams4.rightMargin, layoutParams4.bottomMargin + ((int) Cdo.a(context, 2)));
            this.f19142af.setLayoutParams(layoutParams4);
            RelativeLayout.LayoutParams layoutParams5 = (RelativeLayout.LayoutParams) this.f19143ag.getLayoutParams();
            layoutParams5.setMargins(layoutParams5.leftMargin, layoutParams5.topMargin, layoutParams5.rightMargin, layoutParams5.bottomMargin);
            this.f19143ag.setLayoutParams(layoutParams5);
            PPSAppDownLoadWithAnimationView pPSAppDownLoadWithAnimationView = this.f19144ah;
            if (pPSAppDownLoadWithAnimationView != null) {
                RelativeLayout.LayoutParams layoutParams6 = (RelativeLayout.LayoutParams) pPSAppDownLoadWithAnimationView.getLayoutParams();
                layoutParams6.setMargins(layoutParams6.leftMargin, layoutParams6.topMargin + ((int) Cdo.a(context, 12)), layoutParams6.rightMargin, layoutParams6.bottomMargin);
                this.f19144ah.setLayoutParams(layoutParams6);
            }
        }
    }

    private void a(Context context, int i10, int i11, int i12) {
        View.inflate(context, i10, this);
        ViewGroup viewGroup = (ViewGroup) findViewById(i11);
        this.u = viewGroup;
        viewGroup.setBackgroundColor(getResources().getColor(i12));
    }

    private void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes;
        if (attributeSet != null && (typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23390h)) != null) {
            try {
                int integer = typedArrayObtainStyledAttributes.getInteger(0, 0);
                this.U = integer;
                lw.a(f19133a, "mFullScreen %s", Integer.valueOf(integer));
                typedArrayObtainStyledAttributes.recycle();
            } catch (Throwable th2) {
                typedArrayObtainStyledAttributes.recycle();
                throw th2;
            }
        }
        this.V = context;
        this.A = new rz(context, this);
        this.f19139ab = new nu(this, this);
        this.W = true;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0054  */
    private void a(Context context, ContentRecord contentRecord) {
        int iB = b(contentRecord);
        this.f19152m = iB;
        lw.b(f19133a, "insreTemplate %s", Integer.valueOf(iB));
        if (this.U == 1 && !ay.h(context)) {
            a(context, R.layout.hiad_interstitial_half_layout, R.id.interstitial_content_view, R.color.hiad_black);
        } else if (c(contentRecord)) {
            int i10 = this.f19152m;
            if (i10 == 1) {
                a(context, R.layout.hiad_interstitial_layout, R.id.interstitial_content_view, R.color.hiad_emui_color_subbg);
            } else if (i10 == 2) {
                a(context, R.layout.hiad_interstitial_layout, R.id.interstitial_content_view, R.color.hiad_black);
            } else if (i10 != 3) {
                if (i10 == 4) {
                    a(context, R.layout.hiad_interstitial_layout4, R.id.interstitial_content_view, R.color.hiad_emui_color_subbg);
                    this.f19142af = (PPSAppDetailTemplateView) findViewById(R.id.interstitial_app_detail_template);
                } else if (i10 != 5) {
                    a(context, R.layout.hiad_interstitial_layout, R.id.interstitial_content_view, R.color.hiad_black);
                } else {
                    a(context, R.layout.hiad_interstitial_layout5, R.id.interstitial_content_view, R.color.hiad_emui_color_subbg);
                    PPSAppDetailTemplateView pPSAppDetailTemplateView = (PPSAppDetailTemplateView) findViewById(R.id.interstitial_app_detail_template);
                    this.f19142af = pPSAppDetailTemplateView;
                    pPSAppDetailTemplateView.setLoadAppIconSelf(false);
                }
                this.f19143ag = (TextView) findViewById(R.id.interstitial_app_detail_appdesc_template);
                this.f19144ah = (PPSAppDownLoadWithAnimationView) findViewById(R.id.interstitial_app_download_btn_template);
            } else {
                a(context, R.layout.hiad_interstitial_layout3, R.id.interstitial_content_view, R.color.hiad_emui_color_subbg);
                PPSAppDetailTemplateView pPSAppDetailTemplateView2 = (PPSAppDetailTemplateView) findViewById(R.id.interstitial_app_detail_template);
                this.f19142af = pPSAppDetailTemplateView2;
                pPSAppDetailTemplateView2.setLoadAppIconSelf(false);
                this.f19143ag = (TextView) findViewById(R.id.interstitial_app_detail_appdesc_template);
            }
        } else {
            a(context, R.layout.hiad_interstitial_layout, R.id.interstitial_content_view, R.color.hiad_black);
        }
        this.f19146f = af.a(context).bh(context.getPackageName());
        InterstitialVideoView interstitialVideoView = (InterstitialVideoView) findViewById(R.id.interstitial_video_view);
        this.f19150k = interstitialVideoView;
        interstitialVideoView.setOnClickListener(this);
        this.f19153n = findViewById(R.id.video_control_view);
        this.B = (ChoicesView) findViewById(R.id.interstitial_info);
        boolean zC = s.a(context).c();
        this.D = zC;
        if (zC) {
            this.B.setVisibility(8);
        }
        this.f19160v = (PPSLabelSourceView) findViewById(R.id.custom_ad_bg_layout);
        boolean zA = ay.a(this.D, contentRecord.bl(), contentRecord.bk());
        this.f19160v.a(context, zA);
        this.f19160v.a(this, contentRecord, zA);
        this.f19161w = this.f19160v.getAdLabel();
        this.C = this.f19160v.getAdSource();
        this.f19151l = (ImageView) findViewById((context.getResources().getConfiguration().orientation == 1 || !this.D) ? R.id.interstitial_oversea_mute_icon : R.id.interstitial_mute_icon);
        this.f19161w.setVisibility(0);
        this.f19151l.setImageResource(dh.a(this.f19152m, this.f19163y));
        this.f19151l.setVisibility(0);
        dh.a(this.f19151l);
        ImageView imageView = (ImageView) findViewById(R.id.interstitial_close);
        this.f19157r = imageView;
        imageView.setOnClickListener(this);
        this.f19155p = (PPSAppDetailView) findViewById(R.id.interstitial_download_area);
        this.f19156q = (PPSExpandButtonDetailView) findViewById(R.id.interstitial_expand_button_download_area);
        ImageView imageView2 = (ImageView) findViewById(R.id.interstitial_image_view);
        this.f19158s = imageView2;
        imageView2.setOnClickListener(this);
        this.F = (ProgressBar) findViewById(R.id.interstitial_progress);
        this.f19162x = (TextView) findViewById(R.id.insterstitial_count_down);
        i();
    }

    private void a(ContentRecord contentRecord) {
        this.f19150k.setVideoBackgroundColor(getResources().getColor(R.color.hiad_black));
        this.f19150k.setBackgroundColor(getResources().getColor(R.color.hiad_black));
        this.f19150k.setVideoScaleMode(1);
        if (!c(contentRecord)) {
            this.f19150k.setAutoScaleResizeLayoutOnVideoSizeChange(false);
            return;
        }
        int i10 = this.f19152m;
        if (i10 == 1 || i10 == 2) {
            this.f19150k.setAutoScaleResizeLayoutOnVideoSizeChange(false);
            return;
        }
        if (i10 != 3 && i10 != 4 && i10 != 5) {
            this.f19150k.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        } else {
            this.f19150k.setUnUseDefault(false);
            this.f19150k.setAutoScaleResizeLayoutOnVideoSizeChange(true);
        }
    }

    private void a(AppInfo appInfo) {
        if (appInfo == null || TextUtils.isEmpty(appInfo.getIconUrl()) || !c(this.f19147g)) {
            return;
        }
        int i10 = this.f19152m;
        if (i10 == 1 || i10 == 3 || i10 == 5) {
            this.f19154o.a(new ImageView(this.V), appInfo.getIconUrl(), new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.6
                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a() {
                    lw.b(PPSInterstitialView.f19133a, "get icon failed");
                }

                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a(String str, final Drawable drawable) {
                    if (drawable != null) {
                        final Drawable drawableA = bi.a(PPSInterstitialView.this.V, drawable, 5.0f, 8.0f);
                        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.6.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSInterstitialView.this.f19154o.setAppIconImageDrawable(drawable);
                                if (PPSInterstitialView.this.f19142af != null) {
                                    PPSInterstitialView.this.f19142af.setAppIconImageDrawable(drawable);
                                }
                                if (!(drawable instanceof jk) && PPSInterstitialView.this.u != null && drawableA != null && PPSInterstitialView.this.f19152m != 3) {
                                    PPSInterstitialView.this.u.setBackground(drawableA);
                                    View viewD = Cdo.d(PPSInterstitialView.this.V);
                                    if (viewD != null) {
                                        PPSInterstitialView.this.u.addView(viewD, 0);
                                    }
                                }
                                lw.a(PPSInterstitialView.f19133a, "get icon suucess");
                            }
                        });
                    }
                }
            });
        }
    }

    private void a(qe qeVar, ContentRecord contentRecord) {
        if (this.f19150k != null && contentRecord.O() != null) {
            this.f19150k.a(qeVar);
        } else {
            if (this.f19158s == null || de.a(contentRecord.v())) {
                return;
            }
            qeVar.h();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(xz xzVar) {
        lw.b(f19133a, "onClick, isAppRelated: %s, isHandled: %s, destination:%s", Boolean.valueOf(xzVar.a()), Boolean.valueOf(xzVar.b()), xzVar.c());
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.i();
        }
        c((Integer) 1);
        if (xzVar.b()) {
            a((Integer) 1);
        } else {
            b(xzVar.d());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Long l10, Integer num, Integer num2) {
        rz rzVar;
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        if (bVar != null) {
            boolean zA = com.huawei.openalliance.ad.ppskit.utils.e.a(bVar.e(), num2);
            if (this.f19148h.O() && (!zA || this.f19148h.a())) {
                return;
            }
            rz rzVar2 = this.A;
            if (rzVar2 != null) {
                rzVar2.a(l10.longValue(), num.intValue(), num2);
            }
            if (zA) {
                this.f19148h.a(true);
            }
            if (this.f19148h.O()) {
                return;
            }
            this.f19148h.f(true);
            qe qeVar = this.f19145c;
            if (qeVar != null) {
                qeVar.g();
            }
        }
        if (num2 == null || num2.intValue() != 3 || (rzVar = this.A) == null) {
            return;
        }
        rzVar.a(true);
    }

    private void a(boolean z10) {
        int iA = dh.a(this.f19152m, z10);
        ImageView imageView = this.f19151l;
        if (imageView != null) {
            imageView.setImageResource(iA);
            dh.a(this.f19151l);
        }
    }

    private int b(ContentRecord contentRecord) {
        int iE = (contentRecord == null || contentRecord.d() == null) ? 2 : contentRecord.d().E();
        if ((this.U == 1 && !ay.h(this.V)) || iE < 1 || iE > 5 || ((iE == 1 || iE == 5) && (contentRecord == null || contentRecord.P() == null || TextUtils.isEmpty(contentRecord.P().getIconUrl())))) {
            return 2;
        }
        if (2 == getResources().getConfiguration().orientation && iE != 1) {
            return 2;
        }
        int iY = dh.y(getContext());
        if (((iY == 0 || 8 == iY) && iE != 1) || !c(contentRecord)) {
            return 2;
        }
        return iE;
    }

    private String b(int i10, boolean z10) {
        return z10 ? getResources().getQuantityString(R.plurals.hiad_reward_countdown, i10, Integer.valueOf(i10)) : getResources().getQuantityString(R.plurals.hiad_interstitial_time_countdown, i10, Integer.valueOf(i10));
    }

    private boolean b(Integer num) {
        xe xeVarA = p.a(getContext(), this.f19147g, C(), true);
        if (!xeVarA.a()) {
            return false;
        }
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.g();
        }
        rz rzVar = this.A;
        if (rzVar != null) {
            rzVar.a(xeVarA, num, this.ai);
            this.ai = null;
        }
        a((Integer) 1);
        return true;
    }

    private void c(int i10) {
        int i11;
        if (this.I && (i11 = this.H) >= 0) {
            this.J = i10 - i11;
            this.I = false;
        }
        this.H = -1;
    }

    private void c(long j, int i10) {
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        if (bVar == null || this.M || j <= bVar.v() || i10 < this.f19148h.w()) {
            return;
        }
        this.M = true;
        a(Long.valueOf(j), Integer.valueOf(i10), (Integer) null);
    }

    private void c(Integer num) {
        if (this.f19139ab != null) {
            a(Long.valueOf(System.currentTimeMillis() - this.f19139ab.d()), Integer.valueOf(this.f19139ab.c()), num);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(boolean z10) {
        lw.b(f19133a, "resume %s", Boolean.valueOf(z10));
        if (w()) {
            if (z10 && this.ak) {
                return;
            }
            this.ak = true;
            InterstitialVideoView interstitialVideoView = this.f19150k;
            if (interstitialVideoView != null) {
                interstitialVideoView.c();
                p();
                if (this.f19163y) {
                    this.f19150k.g();
                } else {
                    this.f19150k.h();
                }
            }
            a(this.f19163y);
        }
    }

    private boolean c(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        return bn.a(contentRecord.x());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(final int i10) {
        if (w()) {
            this.f19158s.setVisibility(8);
            return;
        }
        try {
            Context context = getContext();
            SourceParam sourceParam = new SourceParam();
            sourceParam.c(this.f19147g.v());
            sourceParam.e(aw.hs);
            sourceParam.c(true);
            bk.a(context, sourceParam, new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.9
                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a() {
                    lw.d(PPSInterstitialView.f19133a, "loadImage fail");
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.9.2
                        @Override // java.lang.Runnable
                        public void run() {
                            PPSInterstitialView.this.f19162x.setVisibility(8);
                            PPSInterstitialView.this.f19157r.setVisibility(0);
                            PPSInterstitialView.this.f19158s.setImageResource(i10);
                        }
                    });
                }

                @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                public void a(String str, final Drawable drawable) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.9.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (PPSInterstitialView.this.U == 1 && !ay.h(PPSInterstitialView.this.V)) {
                                PPSInterstitialView.this.u.setBackgroundColor(PPSInterstitialView.this.getResources().getColor(R.color.hiad_70_percent_black));
                            }
                            if (drawable instanceof jk) {
                                PPSInterstitialView.this.f19158s.setImageDrawable(drawable);
                                Drawable drawable2 = drawable;
                                ((jk) drawable2).a(PPSInterstitialView.this.new a(drawable2));
                            } else {
                                PPSInterstitialView.this.F.setVisibility(8);
                                PPSInterstitialView.this.f19158s.setImageDrawable(drawable);
                                PPSInterstitialView.this.S = true;
                                PPSInterstitialView.this.R = System.currentTimeMillis();
                                PPSInterstitialView.this.F();
                            }
                            PPSInterstitialView pPSInterstitialView = PPSInterstitialView.this;
                            pPSInterstitialView.f(pPSInterstitialView.f19146f * 1000);
                        }
                    });
                }
            });
        } catch (RuntimeException unused) {
            lw.d(f19133a, "Glide load Exception");
        }
    }

    private int e(int i10) {
        int i11 = (this.Q / 1000) - i10;
        if (i11 < 0) {
            return 0;
        }
        return i11;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(int i10) {
        this.f19162x.setVisibility(0);
        CountDownTimer countDownTimer = this.f19159t;
        if (countDownTimer != null) {
            countDownTimer.cancel();
        }
        CountDownTimer countDownTimer2 = new CountDownTimer(i10, 500L) { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.2
            @Override // android.os.CountDownTimer
            public void onFinish() {
                PPSInterstitialView.this.f19162x.setVisibility(8);
                PPSInterstitialView.this.f19157r.setVisibility(0);
            }

            @Override // android.os.CountDownTimer
            public void onTick(long j) {
                int i11 = (int) (j / 1000);
                PPSInterstitialView.this.a(i11 + 1, false);
                lw.a(PPSInterstitialView.f19133a, "count down time: %d seconds: %d", Long.valueOf(j), Integer.valueOf(i11));
            }
        };
        this.f19159t = countDownTimer2;
        countDownTimer2.start();
    }

    private void i() {
        this.f19162x.setMaxWidth((int) (((double) dh.a(getContext(), dh.y(getContext()))) * f19134ae));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        if (af.a(this.V).bk(this.f19149i) != 0) {
            if (this.U != 1 || ay.h(this.V)) {
                this.u.setOnClickListener(this);
                PPSAppDetailTemplateView pPSAppDetailTemplateView = this.f19142af;
                if (pPSAppDetailTemplateView != null) {
                    pPSAppDetailTemplateView.setEnabled(false);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        PPSAppDetailTemplateView pPSAppDetailTemplateView;
        if (c(this.f19147g)) {
            int i10 = this.f19152m;
            if ((i10 != 3 && i10 != 4 && i10 != 5) || (pPSAppDetailTemplateView = this.f19142af) == null || this.f19143ag == null) {
                return;
            }
            pPSAppDetailTemplateView.setVisibility(0);
            this.f19142af.setAdLandingData(this.f19147g);
            com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
            if (bVar == null || bVar.A() == null || TextUtils.isEmpty(this.f19148h.A().getAppDesc())) {
                this.f19143ag.setVisibility(4);
            } else {
                this.f19143ag.setVisibility(0);
                this.f19143ag.setText(this.f19148h.A().getAppDesc());
            }
            a(this.V);
            B();
        }
    }

    private void m() {
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.i();
        }
        c((Integer) 1);
        b((Integer) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n() {
        b bVar = this.f19164z;
        if (bVar != null) {
            bVar.f_();
        }
        rz rzVar = this.A;
        if (rzVar != null) {
            rzVar.b();
        }
        c((Integer) 3);
        a((Integer) 3);
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.l();
        }
        CountDownTimer countDownTimer = this.f19159t;
        if (countDownTimer != null) {
            countDownTimer.cancel();
            this.f19159t = null;
        }
    }

    private void o() {
        TextView textView = this.f19162x;
        if (textView != null) {
            textView.setVisibility(8);
        }
        ImageView imageView = this.f19157r;
        if (imageView != null) {
            imageView.setVisibility(0);
        }
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.j();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        if (q()) {
            v();
            return;
        }
        if (!cf.e(getContext())) {
            Toast.makeText(getContext().getApplicationContext(), R.string.hiad_network_error, 0).show();
        } else if (this.G) {
            z();
        } else {
            v();
        }
    }

    private boolean q() {
        if (!t()) {
            return r();
        }
        lw.b(f19133a, "in play");
        return true;
    }

    private boolean r() {
        if (w()) {
            return s() || cf.c(getContext());
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean s() {
        if (!w()) {
            return false;
        }
        String strA = this.f19147g.O().a();
        boolean z10 = (de.i(strA) && TextUtils.isEmpty(im.a(this.V, aw.hs).d(getContext(), strA))) ? false : true;
        lw.b(f19133a, "cache %s", Boolean.valueOf(z10));
        return z10;
    }

    private void setAdInfoWrapper(final AdContentData adContentData) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.1
            @Override // java.lang.Runnable
            public void run() {
                if (PPSInterstitialView.this.f19147g == null) {
                    return;
                }
                PPSInterstitialView pPSInterstitialView = PPSInterstitialView.this;
                pPSInterstitialView.f19148h = new com.huawei.openalliance.ad.ppskit.inter.data.b(adContentData, pPSInterstitialView.f19149i);
                if (PPSInterstitialView.this.f19139ab != null) {
                    PPSInterstitialView.this.f19139ab.b(PPSInterstitialView.this.f19148h.v(), PPSInterstitialView.this.f19148h.w());
                }
                if (PPSInterstitialView.this.A != null) {
                    PPSInterstitialView.this.A.a(PPSInterstitialView.this.f19148h, PPSInterstitialView.this.f19147g);
                }
                if (TextUtils.equals(PPSInterstitialView.this.f19148h.g(), "1")) {
                    PPSInterstitialView.this.f19161w.setVisibility(8);
                }
                PPSInterstitialView.this.A();
                PPSInterstitialView.this.k();
                PPSInterstitialView.this.j();
                new ao(PPSInterstitialView.this.V).a(PPSInterstitialView.this.f19149i, PPSInterstitialView.this.f19147g, !PPSInterstitialView.this.s() ? 1 : 0);
                PPSInterstitialView.this.E();
                PPSInterstitialView.this.d(R.drawable.hiad_loading_image);
                String strK = PPSInterstitialView.this.f19148h.k();
                if (!PPSInterstitialView.this.D || TextUtils.isEmpty(strK)) {
                    PPSInterstitialView.this.C.setVisibility(8);
                } else {
                    PPSInterstitialView.this.C.setText(strK);
                }
                if (PPSInterstitialView.this.D) {
                    return;
                }
                String strAb = PPSInterstitialView.this.f19148h.s().ab();
                String strAc = PPSInterstitialView.this.f19148h.s().ac();
                if (!TextUtils.isEmpty(strAb)) {
                    if (TextUtils.isEmpty(strAc)) {
                        PPSInterstitialView.this.B.a();
                    } else {
                        PPSInterstitialView.this.B.setAdChoiceIcon(strAc);
                    }
                }
                PPSInterstitialView.this.B.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.1.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        if (PPSInterstitialView.this.f19148h == null || PPSInterstitialView.this.f19148h.s() == null) {
                            lw.c(PPSInterstitialView.f19133a, "AdInfo is null or contentData is null");
                            return;
                        }
                        AdContentData adContentDataS = PPSInterstitialView.this.f19148h.s();
                        if (!br.a(adContentDataS.az())) {
                            ComplianceActivity.a(PPSInterstitialView.this.getContext(), view, adContentDataS, true);
                            return;
                        }
                        if (TextUtils.isEmpty(adContentDataS.ab())) {
                            adContentDataS.aa();
                        }
                        ay.a(PPSInterstitialView.this.getContext(), adContentDataS);
                    }
                });
            }
        });
    }

    private void setTryResumeVideoView(boolean z10) {
        this.ak = z10;
    }

    private boolean t() {
        return this.f19150k != null && w() && this.f19150k.b();
    }

    private void u() {
        lw.b(f19133a, "loop");
        if (r()) {
            v();
            return;
        }
        if (t()) {
            this.f19150k.a();
        }
        this.G = true;
        View view = this.f19153n;
        if (view != null) {
            view.setVisibility(0);
        }
    }

    private void v() {
        if (t()) {
            lw.b(f19133a, "played");
            return;
        }
        View view = this.f19153n;
        if (view != null) {
            view.setVisibility(8);
        }
        InterstitialVideoView interstitialVideoView = this.f19150k;
        if (interstitialVideoView != null) {
            interstitialVideoView.a(true);
        }
    }

    private boolean w() {
        ContentRecord contentRecord = this.f19147g;
        return (contentRecord == null || contentRecord.O() == null || this.f19147g.z() != 9) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean x() {
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        return bVar != null && bVar.i() == 4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean y() {
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        return bVar != null && bVar.i() == 2;
    }

    private void z() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.4
            @Override // java.lang.Runnable
            public void run() {
                if (PPSInterstitialView.this.E != null && PPSInterstitialView.this.E.isShowing()) {
                    PPSInterstitialView.this.E.dismiss();
                }
                lw.b(PPSInterstitialView.f19133a, "pop up dialog");
                Resources resources = PPSInterstitialView.this.getResources();
                String string = resources.getString(R.string.hiad_consume_data_to_play_video_no_data_size);
                String string2 = resources.getString(R.string.hiad_reward_close_dialog_continue);
                String string3 = resources.getString(R.string.hiad_reward_close_dialog_close);
                PPSInterstitialView pPSInterstitialView = PPSInterstitialView.this;
                pPSInterstitialView.E = ai.a(pPSInterstitialView.getContext(), "", string, string2, string3, new ai.d() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.4.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
                    public void a() {
                        PPSInterstitialView.this.G = false;
                        PPSInterstitialView.this.c(false);
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
                    public void b() {
                        PPSInterstitialView.this.n();
                    }
                });
                PPSInterstitialView.this.E.setCancelable(false);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.nl
    public void a() {
        this.f19163y = true;
        a(true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nj
    public void a(int i10) {
        lw.a(f19133a, "onDurationReady %s", Integer.valueOf(i10));
        if (i10 > 0) {
            this.Q = i10;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void a(long j, int i10) {
        nu nuVar;
        dn.a(this.f19141ad);
        if (this.S) {
            if ((y() || x()) && (nuVar = this.f19139ab) != null) {
                c(j - (this.R - nuVar.d()), i10);
            }
        }
    }

    public void a(ContentRecord contentRecord, String str, int i10, String str2) {
        ImageView imageView;
        int i11;
        this.f19147g = contentRecord;
        this.f19149i = str;
        this.j = str2;
        this.P = i10;
        try {
            a(this.V, contentRecord);
            rz rzVar = this.A;
            if (rzVar != null) {
                rzVar.a(this.u);
            }
            AdContentData adContentDataA = AdContentData.a(getContext(), contentRecord);
            setAdInfoWrapper(adContentDataA);
            this.f19146f = af.a(this.V).bh(str);
            if (adContentDataA != null && adContentDataA.ah() != null) {
                this.f19145c.a(getContext(), adContentDataA, this, true);
                this.f19145c.a(false);
                this.f19145c.b();
                a(this.f19145c, contentRecord);
            }
            if (af.a(this.V).bj(this.f19149i) == 1 && (imageView = this.f19158s) != null && (i11 = this.f19152m) != 3 && i11 != 4 && i11 != 5) {
                ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
                layoutParams.width = -1;
                layoutParams.height = -1;
                this.f19158s.setLayoutParams(layoutParams);
            }
            ds.a(this.f19160v);
            this.f19161w.a(AdSource.a(this.f19148h.l()), this.f19148h.m());
        } catch (RuntimeException | Exception unused) {
            lw.d(f19133a, "refresh ui error");
        }
    }

    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar) {
        if (cVar == null) {
            return;
        }
        this.f19140ac = cVar;
    }

    public void a(Integer num) {
        if (this.f19145c == null || num == null) {
            return;
        }
        int iIntValue = num.intValue();
        if (iIntValue == 1) {
            this.f19145c.a(ra.CLICK);
        } else if (iIntValue == 3 && !this.O) {
            this.f19145c.l();
            this.f19145c.a();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10) {
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar;
        if (lw.a()) {
            lw.a(f19133a, "video start");
        }
        if (this.W) {
            TextView textView = this.f19162x;
            if (textView != null) {
                textView.setVisibility(0);
            }
            this.W = false;
        }
        ProgressBar progressBar = this.F;
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
        if (!this.I && (cVar = this.f19140ac) != null) {
            cVar.m();
        }
        this.I = true;
        this.H = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10, int i11) {
        int i12;
        boolean z10 = this.I;
        if (!z10 && this.H < 0) {
            this.H = i11;
            this.I = true;
        } else if (z10 && (i12 = this.H) >= 0) {
            long j = i11 - i12;
            this.J = j;
            nu nuVar = this.f19139ab;
            if (nuVar != null) {
                c(this.L + j, nuVar.c());
            }
            rz rzVar = this.A;
            if (rzVar != null) {
                rzVar.a(this.V, i11, this.Q);
            }
        }
        int i13 = this.Q;
        if (i11 > i13 && i13 > 0) {
            i11 = i13;
        }
        int i14 = i11 / 1000;
        if (this.f19146f * 1000 >= i13) {
            this.f19146f = i13 / 1000;
        }
        int i15 = this.f19146f - i14;
        if (i15 > 0) {
            a(i15, false);
        } else {
            ImageView imageView = this.f19157r;
            if (imageView != null) {
                imageView.setVisibility(0);
            }
            a(i14, true);
        }
        if (i11 >= this.Q) {
            this.L += (long) (i11 - this.H);
            InterstitialVideoView interstitialVideoView = this.f19150k;
            if (interstitialVideoView != null) {
                interstitialVideoView.c(i11);
            }
            TextView textView = this.f19162x;
            if (textView != null) {
                textView.setVisibility(8);
            }
            lw.b(f19133a, "check end");
            d(str, i11);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10, int i11, int i12) {
        TextView textView = this.f19162x;
        if (textView != null) {
            textView.setVisibility(8);
        }
        ImageView imageView = this.f19157r;
        if (imageView != null) {
            imageView.setVisibility(0);
        }
        if (!cf.e(getContext())) {
            Toast.makeText(getContext().getApplicationContext(), R.string.hiad_network_error, 0).show();
        }
        c(i10);
        com.huawei.openalliance.ad.ppskit.inter.listeners.c cVar = this.f19140ac;
        if (cVar != null) {
            cVar.a(i11, i12);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nl
    public void b() {
        this.f19163y = false;
        a(false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nj
    public void b(int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void b(long j, int i10) {
        dn.a(this.f19141ad);
        if (!this.N) {
            this.N = true;
            rz rzVar = this.A;
            if (rzVar != null) {
                rzVar.a(j, i10);
            }
        }
        G();
        g();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void b(String str, int i10) {
        c(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void b(boolean z10) {
        this.G = !z10;
        if (z10 || !t() || s()) {
            return;
        }
        g();
        z();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void c() {
        this.H = -1;
        this.I = false;
        this.L = 0L;
        if (this.S) {
            F();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void c(String str, int i10) {
        if (this.O) {
            return;
        }
        c(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void d() {
        this.M = false;
        this.N = false;
        long jD = ay.d();
        String strValueOf = String.valueOf(jD);
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f19148h;
        if (bVar != null) {
            bVar.f(false);
            this.f19148h.a(false);
        }
        rz rzVar = this.A;
        if (rzVar != null) {
            rzVar.a(strValueOf);
            this.A.a(jD);
        }
        InterstitialVideoView interstitialVideoView = this.f19150k;
        if (interstitialVideoView != null) {
            interstitialVideoView.a(strValueOf);
            this.f19150k.a(jD);
        }
        rz rzVar2 = this.A;
        if (rzVar2 != null) {
            rzVar2.c();
        }
        f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void d(String str, int i10) {
        if (!this.O) {
            this.O = true;
            c(i10);
            o();
            rz rzVar = this.A;
            if (rzVar != null) {
                long j = i10;
                rzVar.a(this.V, j, j);
            }
        }
        u();
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iA = y.a(motionEvent);
            if (iA == 0) {
                this.ai = y.a(this, motionEvent);
            }
            if (1 == iA) {
                y.a(this, motionEvent, null, this.ai);
            }
        } catch (Throwable th2) {
            lw.c(f19133a, "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void e() {
        this.f19140ac = null;
    }

    public void f() {
        c(true);
    }

    public void g() {
        lw.b(f19133a, "pauseView");
        setTryResumeVideoView(false);
        InterstitialVideoView interstitialVideoView = this.f19150k;
        if (interstitialVideoView != null) {
            interstitialVideoView.d();
        }
        if (w()) {
            View view = this.f19153n;
            if (view != null) {
                view.setVisibility(0);
            }
            InterstitialVideoView interstitialVideoView2 = this.f19150k;
            if (interstitialVideoView2 != null) {
                interstitialVideoView2.a();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.pp
    public View getOpenMeasureView() {
        return this;
    }

    public int getmInsreTemplate() {
        return this.f19152m;
    }

    public void h() {
        dn.a(this.f19141ad);
        nu nuVar = this.f19139ab;
        if (nuVar != null) {
            nuVar.b();
        }
        if (this.f19150k != null) {
            setTryResumeVideoView(false);
            if (w()) {
                this.f19150k.f();
            }
            this.f19150k.e();
        }
        CountDownTimer countDownTimer = this.f19159t;
        if (countDownTimer != null) {
            countDownTimer.cancel();
            this.f19159t = null;
        }
        this.f19145c.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void l() {
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        lw.a(f19133a, "onAttachedToWindow");
        nu nuVar = this.f19139ab;
        if (nuVar != null) {
            nuVar.e();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.aj) {
            this.aj = false;
            int id2 = view.getId();
            an.b();
            if (id2 == R.id.interstitial_close) {
                n();
            } else if (id2 == R.id.interstitial_video_view || id2 == R.id.interstitial_image_view || id2 == R.id.interstitial_content_view) {
                m();
            } else {
                lw.d(f19133a, "un handle action");
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.3
                @Override // java.lang.Runnable
                public void run() {
                    PPSInterstitialView.this.aj = true;
                }
            }, 500L);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f19133a, "onDetechedFromWindow");
        nu nuVar = this.f19139ab;
        if (nuVar != null) {
            nuVar.f();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        nu nuVar = this.f19139ab;
        if (nuVar != null) {
            nuVar.g();
        }
    }

    public void setOnCloseListener(b bVar) {
        this.f19164z = bVar;
    }
}
