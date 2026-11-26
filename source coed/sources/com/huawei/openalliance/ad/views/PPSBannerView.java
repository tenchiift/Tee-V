package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.location.Location;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.ChoicesView;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.banner.R;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fx;
import com.huawei.hms.ads.gb;
import com.huawei.hms.ads.gk;
import com.huawei.hms.ads.hk;
import com.huawei.hms.ads.hl;
import com.huawei.hms.ads.ia;
import com.huawei.hms.ads.iq;
import com.huawei.hms.ads.je;
import com.huawei.hms.ads.jv;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.hms.ads.whythisad.CusWhyThisAdView;
import com.huawei.openalliance.ad.activity.ComplianceActivity;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.inter.data.s;
import com.huawei.openalliance.ad.inter.listeners.o;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.bg;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class PPSBannerView extends RelativeLayout implements gk, jv, PPSLabelView.a {
    private ec A;
    private String E;
    private ImageView G;
    private final byte[] H;
    private boolean J;
    private String K;
    private b M;
    private a N;
    private int O;
    private List<String> P;
    private String Q;
    private String R;
    private RequestOptions T;
    private Location U;
    Handler V;
    private s W;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private Integer f20465aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private float f20466ab;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private RewardVerifyConfig f20467ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private fx f20468ad;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private iq f20469d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f20470e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f20471f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f20472g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.d f20473h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private o f20474i;
    private com.huawei.openalliance.ad.inter.data.b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private PPSNativeView f20475k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private PPSNativeView f20476l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ImageView f20477m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ImageView f20478n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ChoicesView f20479o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private CusWhyThisAdView f20480p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private ImageView f20481q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f20482r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private LinearLayout f20483s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private PPSLabelSourceView f20484t;
    private PPSLabelView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private TextView f20485v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private AutoScaleSizeRelativeLayout f20486w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.data.g f20487x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.data.g f20488y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int f20489z;

    public enum a {
        STARTED,
        PAUSED,
        RESUMED,
        DESTROYED
    }

    public enum b {
        IDLE,
        LOADING
    }

    public PPSBannerView(Context context) {
        super(context);
        this.j = com.huawei.openalliance.ad.inter.data.b.Code;
        this.f20482r = true;
        this.f20489z = 0;
        this.H = new byte[0];
        this.J = true;
        this.M = b.IDLE;
        this.N = a.STARTED;
        this.O = 0;
        this.f20466ab = 0.05f;
        this.f20468ad = new fx(this) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                ex.Code("PPSBannerView", "onViewShowStart");
                PPSBannerView.this.setBannerVisibility(0);
                PPSBannerView.this.b();
                PPSBannerView.this.g();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i10) {
                ex.Code("PPSBannerView", "onViewShowEnd");
                PPSBannerView.this.setBannerVisibility(4);
                PPSBannerView.this.c();
                PPSBannerView.this.h();
            }
        };
        this.V = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.2
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                int i10 = message.what;
                if (i10 == 1000) {
                    PPSBannerView.this.Code();
                } else {
                    if (i10 != 1001) {
                        return;
                    }
                    PPSBannerView pPSBannerView = PPSBannerView.this;
                    pPSBannerView.Code(1, pPSBannerView.f20487x, (List<String>) null);
                }
            }
        };
        Code(context);
    }

    public PPSBannerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.j = com.huawei.openalliance.ad.inter.data.b.Code;
        this.f20482r = true;
        this.f20489z = 0;
        this.H = new byte[0];
        this.J = true;
        this.M = b.IDLE;
        this.N = a.STARTED;
        this.O = 0;
        this.f20466ab = 0.05f;
        this.f20468ad = new fx(this) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                ex.Code("PPSBannerView", "onViewShowStart");
                PPSBannerView.this.setBannerVisibility(0);
                PPSBannerView.this.b();
                PPSBannerView.this.g();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i10) {
                ex.Code("PPSBannerView", "onViewShowEnd");
                PPSBannerView.this.setBannerVisibility(4);
                PPSBannerView.this.c();
                PPSBannerView.this.h();
            }
        };
        this.V = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.2
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                int i10 = message.what;
                if (i10 == 1000) {
                    PPSBannerView.this.Code();
                } else {
                    if (i10 != 1001) {
                        return;
                    }
                    PPSBannerView pPSBannerView = PPSBannerView.this;
                    pPSBannerView.Code(1, pPSBannerView.f20487x, (List<String>) null);
                }
            }
        };
        Code(attributeSet);
        Code(context);
    }

    public PPSBannerView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.j = com.huawei.openalliance.ad.inter.data.b.Code;
        this.f20482r = true;
        this.f20489z = 0;
        this.H = new byte[0];
        this.J = true;
        this.M = b.IDLE;
        this.N = a.STARTED;
        this.O = 0;
        this.f20466ab = 0.05f;
        this.f20468ad = new fx(this) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                ex.Code("PPSBannerView", "onViewShowStart");
                PPSBannerView.this.setBannerVisibility(0);
                PPSBannerView.this.b();
                PPSBannerView.this.g();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i11) {
                ex.Code("PPSBannerView", "onViewShowEnd");
                PPSBannerView.this.setBannerVisibility(4);
                PPSBannerView.this.c();
                PPSBannerView.this.h();
            }
        };
        this.V = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PPSBannerView.2
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                int i11 = message.what;
                if (i11 == 1000) {
                    PPSBannerView.this.Code();
                } else {
                    if (i11 != 1001) {
                        return;
                    }
                    PPSBannerView pPSBannerView = PPSBannerView.this;
                    pPSBannerView.Code(1, pPSBannerView.f20487x, (List<String>) null);
                }
            }
        };
        Code(attributeSet);
        Code(context);
    }

    private long Code(com.huawei.openalliance.ad.inter.data.g gVar) {
        long j = 0;
        if (gVar != null) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            long jF = gVar.f();
            j = jCurrentTimeMillis < jF ? jF - jCurrentTimeMillis : 0L;
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("calcAdLeftTime,currentTime:", jCurrentTimeMillis, ",expireTime:");
            sbD.append(jF);
            sbD.append(",leftTime:");
            sbD.append(j);
            ex.Code("PPSBannerView", sbD.toString());
        }
        return j;
    }

    private void Code(int i10, int i11) {
        com.huawei.openalliance.ad.inter.listeners.d dVar = this.f20473h;
        if (dVar == null) {
            return;
        }
        if (i10 == 0) {
            dVar.F();
        } else if (i10 == 1) {
            dVar.Code(i11);
        } else {
            if (i10 != 2) {
                return;
            }
            dVar.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0025, code lost:
    
        r4.Code(r6);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public void Code(int r4, com.huawei.openalliance.ad.inter.data.g r5, java.util.List<java.lang.String> r6) {
        /*
            r3 = this;
            com.huawei.openalliance.ad.views.AutoScaleSizeRelativeLayout r0 = r3.f20486w
            if (r0 == 0) goto L4d
            r1 = 2
            r2 = 1
            if (r4 == 0) goto L1b
            if (r4 == r2) goto L11
            if (r4 == r1) goto Ld
            goto L2e
        Ld:
            r3.I(r5)
            goto L2e
        L11:
            int r4 = r0.getVisibility()
            if (r4 != 0) goto L2e
            r3.V(r5)
            goto L2e
        L1b:
            int r4 = r3.f20489z
            int r4 = r4 - r2
            int r4 = r4 % r1
            if (r4 != 0) goto L29
            com.huawei.openalliance.ad.views.PPSNativeView r4 = r3.f20475k
            if (r4 == 0) goto L2e
        L25:
            r4.Code(r6)
            goto L2e
        L29:
            com.huawei.openalliance.ad.views.PPSNativeView r4 = r3.f20476l
            if (r4 == 0) goto L2e
            goto L25
        L2e:
            com.huawei.openalliance.ad.views.PPSNativeView r4 = r3.f20475k
            r5 = 8
            if (r4 == 0) goto L37
            r4.setVisibility(r5)
        L37:
            com.huawei.openalliance.ad.views.PPSNativeView r4 = r3.f20476l
            if (r4 == 0) goto L3e
            r4.setVisibility(r5)
        L3e:
            com.huawei.openalliance.ad.views.AutoScaleSizeRelativeLayout r4 = r3.f20486w
            r4.setVisibility(r5)
            com.huawei.hms.ads.fx r4 = r3.f20468ad
            if (r4 == 0) goto L4a
            r4.onGlobalLayout()
        L4a:
            r3.S()
        L4d:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.huawei.openalliance.ad.views.PPSBannerView.Code(int, com.huawei.openalliance.ad.inter.data.g, java.util.List):void");
    }

    private void Code(Context context) {
        this.f20469d = new ia(context, this);
        ec ecVarCode = ec.Code(context);
        this.A = ecVarCode;
        this.f20466ab = ecVarCode.s();
        V(context);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:36:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:39:0x0123  */
    /* JADX WARN: Code duplicated, block: B:41:0x0146  */
    private void Code(Drawable drawable) {
        ImageView imageView;
        int i10;
        PPSNativeView pPSNativeView;
        com.huawei.openalliance.ad.inter.data.g gVar;
        ex.Code("PPSBannerView", "show Ad");
        com.huawei.openalliance.ad.inter.data.g gVar2 = this.f20487x;
        if (gVar2 instanceof m) {
            RewardVerifyConfig rewardVerifyConfig = this.f20467ac;
            if (rewardVerifyConfig != null) {
                gVar2.Code(rewardVerifyConfig);
            }
            this.f20469d.Code((m) this.f20487x);
            m mVar = (m) this.f20487x;
            boolean zCode = w.Code(this.f20482r, mVar.X(), mVar.W());
            this.f20484t.Code(getContext(), zCode);
            this.f20484t.Code(this, this, mVar.m(), zCode);
            this.u = this.f20484t.getAdLabel();
            this.f20485v = this.f20484t.getAdSource();
            this.u.setText(getResources().getString(R.string.hiad_ad_label_new));
            this.u.Code(mVar.M(), mVar.N(), mVar.O());
        }
        this.f20486w.setVisibility(0);
        this.u.setVisibility(0);
        String str = this.E;
        if (str == null || str.isEmpty()) {
            this.f20485v.setVisibility(8);
        } else {
            this.f20485v.setText(this.E);
            this.f20485v.setVisibility(0);
        }
        if (!this.f20482r) {
            CusWhyThisAdView cusWhyThisAdView = this.f20480p;
            if (cusWhyThisAdView != null) {
                cusWhyThisAdView.Code();
            }
            ChoicesView choicesView = this.f20479o;
            if (choicesView != null) {
                choicesView.setVisibility(0);
                setChoiceViewPosition(1);
            }
            if (this.G != null && (gVar = this.f20487x) != null && !ad.Code(gVar.m().aK())) {
                imageView = this.G;
            }
            i10 = this.f20489z;
            this.f20489z = i10 + 1;
            if (i10 % 2 == 0) {
                this.f20478n.setBackground(null);
                this.f20478n.setImageDrawable(null);
                this.f20476l.setVisibility(8);
                this.f20469d.Code(getContext(), this.f20477m, drawable);
                this.f20477m.setImageDrawable(drawable);
                if (!this.f20482r) {
                    this.f20475k.setIsCustomDislikeThisAdEnabled(true);
                    this.f20475k.setChoiceViewPosition(4);
                }
                S();
                this.f20475k.Code(this.f20487x);
                I(this.f20475k);
                V(this.f20475k);
                pPSNativeView = this.f20475k;
            } else {
                this.f20477m.setBackground(null);
                this.f20477m.setImageDrawable(null);
                this.f20475k.setVisibility(8);
                this.f20469d.Code(getContext(), this.f20478n, drawable);
                this.f20478n.setImageDrawable(drawable);
                if (!this.f20482r) {
                    this.f20476l.setIsCustomDislikeThisAdEnabled(true);
                    this.f20476l.setChoiceViewPosition(4);
                }
                S();
                this.f20476l.Code(this.f20487x);
                I(this.f20476l);
                V(this.f20476l);
                pPSNativeView = this.f20476l;
            }
            pPSNativeView.setVisibility(0);
            bg.Code(this.f20484t);
            bg.Code(this.f20483s);
            this.f20486w.requestLayout();
        }
        imageView = this.f20481q;
        imageView.setVisibility(0);
        i10 = this.f20489z;
        this.f20489z = i10 + 1;
        if (i10 % 2 == 0) {
            this.f20478n.setBackground(null);
            this.f20478n.setImageDrawable(null);
            this.f20476l.setVisibility(8);
            this.f20469d.Code(getContext(), this.f20477m, drawable);
            this.f20477m.setImageDrawable(drawable);
            if (!this.f20482r) {
                this.f20475k.setIsCustomDislikeThisAdEnabled(true);
                this.f20475k.setChoiceViewPosition(4);
            }
            S();
            this.f20475k.Code(this.f20487x);
            I(this.f20475k);
            V(this.f20475k);
            pPSNativeView = this.f20475k;
        } else {
            this.f20477m.setBackground(null);
            this.f20477m.setImageDrawable(null);
            this.f20475k.setVisibility(8);
            this.f20469d.Code(getContext(), this.f20478n, drawable);
            this.f20478n.setImageDrawable(drawable);
            if (!this.f20482r) {
                this.f20476l.setIsCustomDislikeThisAdEnabled(true);
                this.f20476l.setChoiceViewPosition(4);
            }
            S();
            this.f20476l.Code(this.f20487x);
            I(this.f20476l);
            V(this.f20476l);
            pPSNativeView = this.f20476l;
        }
        pPSNativeView.setVisibility(0);
        bg.Code(this.f20484t);
        bg.Code(this.f20483s);
        this.f20486w.requestLayout();
    }

    private void Code(AttributeSet attributeSet) {
        String strConcat;
        com.huawei.openalliance.ad.inter.data.b bVar;
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, R.styleable.PPSBannerView);
        try {
            if (typedArrayObtainStyledAttributes != null) {
                try {
                    String string = typedArrayObtainStyledAttributes.getString(R.styleable.PPSBannerView_hiad_adId);
                    if (string != null && !string.isEmpty()) {
                        this.f20472g = string;
                    }
                    String string2 = typedArrayObtainStyledAttributes.getString(R.styleable.PPSBannerView_hiad_bannerSize);
                    if (string2 != null && !string2.isEmpty()) {
                        if (string2.equals("BANNER")) {
                            bVar = com.huawei.openalliance.ad.inter.data.b.Code;
                        } else if (string2.equals("LARGE_BANNER")) {
                            bVar = com.huawei.openalliance.ad.inter.data.b.V;
                        }
                        this.j = bVar;
                    }
                    typedArrayObtainStyledAttributes.recycle();
                } catch (RuntimeException e10) {
                    strConcat = "initDefAttr ".concat(e10.getClass().getSimpleName());
                    ex.I("PPSBannerView", strConcat);
                    typedArrayObtainStyledAttributes.recycle();
                } catch (Throwable th2) {
                    strConcat = "initDefAttr ".concat(th2.getClass().getSimpleName());
                    ex.I("PPSBannerView", strConcat);
                    typedArrayObtainStyledAttributes.recycle();
                }
            }
        } catch (Throwable th3) {
            typedArrayObtainStyledAttributes.recycle();
            throw th3;
        }
    }

    private void Code(final PPSNativeView pPSNativeView) {
        pPSNativeView.setOnNativeAdImpressionListener(new PPSNativeView.c() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.4
            @Override // com.huawei.openalliance.ad.views.PPSNativeView.c
            public void Code() {
                pPSNativeView.setAdContainerSizeMatched(PPSBannerView.this.f20465aa == com.huawei.openalliance.ad.constant.w.aK ? PPSBannerView.this.J : PPSBannerView.this.f20469d.Code(PPSBannerView.this.j, PPSBannerView.this.f20466ab) ? "1" : "0");
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10, int i10, int i11) {
        ex.Code("PPSBannerView", "notifyResult isRefreshAd:%s,resultType:%s", Boolean.valueOf(z10), Integer.valueOf(i10));
        Code(i10, i11);
        if (z10) {
            return;
        }
        c();
    }

    private boolean Code(String str, List<String> list) {
        ex.Code("PPSBannerView", "invalidcontentIds is %s", list);
        ex.Code("PPSBannerView", "currentContentId is %s", str);
        return (TextUtils.isEmpty(str) || list == null || list.isEmpty() || !list.contains(str)) ? false : true;
    }

    private void D() {
        ex.Code("PPSBannerView", "initChoicesView start");
        if (this.f20479o == null) {
            ChoicesView choicesView = new ChoicesView(getContext());
            this.f20479o = choicesView;
            choicesView.setId(R.id.hiad_choice_view);
            this.f20486w.addView(this.f20479o);
        }
        this.f20479o.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSBannerView.this.f20480p != null) {
                    PPSBannerView.this.L();
                    PPSBannerView.this.f20480p.V();
                } else if (PPSBannerView.this.f20487x instanceof m) {
                    w.Code(PPSBannerView.this.getContext(), ((m) PPSBannerView.this.f20487x).m());
                }
                PPSBannerView.this.f20479o.setVisibility(8);
            }
        });
        if (com.huawei.openalliance.ad.inter.data.b.Code == getBannerSize()) {
            this.f20479o.V();
            this.f20479o.Code(R.dimen.hiad_banner_choice_view_size);
        }
    }

    private void F() {
        if (this.G == null) {
            return;
        }
        ex.V("PPSBannerView", "init compliance activity");
        this.G.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSBannerView.this.f20487x == null || !(PPSBannerView.this.f20487x instanceof m)) {
                    return;
                }
                ComplianceActivity.Code(PPSBannerView.this.getContext(), view, ((m) PPSBannerView.this.f20487x).m(), false);
            }
        });
    }

    private void I(long j) {
        Handler handler = this.V;
        if (handler == null) {
            return;
        }
        if (handler.hasMessages(1000)) {
            this.V.removeMessages(1000);
        }
        if (getBannerVisibility() == 4 || getBannerState() == a.PAUSED || getBannerState() == a.DESTROYED) {
            ex.V("PPSBannerView", "stopRefreshAd");
        } else if (0 != j) {
            ex.V("PPSBannerView", "start refreshAd ad will be refreshed in %s", Long.valueOf(j));
            this.V.sendEmptyMessageDelayed(1000, j * 1000);
        }
    }

    private void I(com.huawei.openalliance.ad.inter.data.g gVar) {
        if (this.f20469d == null || gVar == null) {
            return;
        }
        ex.Code("PPSBannerView", "reportAdCancelled");
        this.f20469d.Code(com.huawei.openalliance.ad.beans.inner.a.V, gVar, 0L);
    }

    private void I(PPSNativeView pPSNativeView) {
        if (this.f20474i == null) {
            return;
        }
        pPSNativeView.setOnNativeAdClickListener(new PPSNativeView.b() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.8
            @Override // com.huawei.openalliance.ad.views.PPSNativeView.b
            public void Code(View view) {
                PPSBannerView.this.f20474i.D();
            }
        });
        pPSNativeView.setOnNativeAdStatusTrackingListener(new PPSNativeView.e() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.9
            @Override // com.huawei.openalliance.ad.views.PPSNativeView.e
            public void B() {
                PPSBannerView.this.f20474i.c();
            }

            @Override // com.huawei.openalliance.ad.views.PPSNativeView.e
            public void I() {
                PPSBannerView.this.f20474i.a();
            }

            @Override // com.huawei.openalliance.ad.views.PPSNativeView.e
            public void V() {
                PPSBannerView.this.f20474i.L();
            }

            @Override // com.huawei.openalliance.ad.views.PPSNativeView.e
            public void Z() {
                PPSBannerView.this.f20474i.b();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L() {
        CusWhyThisAdView cusWhyThisAdView = this.f20480p;
        if (cusWhyThisAdView != null) {
            ViewGroup viewGroup = (ViewGroup) cusWhyThisAdView.getParent();
            if (viewGroup != null) {
                setChildrenViewsInVisible(viewGroup);
            }
            this.f20480p.setVisibility(0);
        }
        AutoScaleSizeRelativeLayout autoScaleSizeRelativeLayout = this.f20486w;
        if (autoScaleSizeRelativeLayout != null) {
            autoScaleSizeRelativeLayout.setBackgroundColor(getResources().getColor(R.color.hiad_whythisad_root_bg));
        }
    }

    private long V(long j) {
        ec ecVar;
        if (0 == j || (ecVar = this.A) == null) {
            return 0L;
        }
        long jN = ecVar.n();
        long jP = this.A.p();
        if (ex.Code()) {
            ex.Code("PPSBannerView", "setBannerRefresh,minInterval:%s,maxInterval:%s", Long.valueOf(jN), Long.valueOf(jP));
        }
        if (jN > jP) {
            return 0L;
        }
        return j < jN ? jN : Math.min(j, jP);
    }

    private void V(Context context) {
        View.inflate(context, R.layout.hiad_view_banner_ad, this);
        this.f20475k = (PPSNativeView) findViewById(R.id.hiad_banner_layout_1);
        this.f20476l = (PPSNativeView) findViewById(R.id.hiad_banner_layout_2);
        this.f20477m = (ImageView) findViewById(R.id.hiad_banner_image_1);
        this.f20478n = (ImageView) findViewById(R.id.hiad_banner_image_2);
        this.f20484t = (PPSLabelSourceView) findViewById(R.id.custom_ad_bg_layout);
        this.f20483s = (LinearLayout) findViewById(R.id.custom_ad_bg_layout_container);
        this.G = (ImageView) findViewById(R.id.compliance_icon_banner);
        this.f20486w = (AutoScaleSizeRelativeLayout) findViewById(R.id.hiad_banner_ad);
        setAdViewParam(context);
        this.f20486w.setVisibility(8);
        boolean zV = cl.Code(context).V();
        this.f20482r = zV;
        ex.Code("PPSBannerView", "isChinaRom = %s", Boolean.valueOf(zV));
        if (this.f20482r) {
            ImageView imageView = (ImageView) findViewById(R.id.hiad_banner_close_button);
            this.f20481q = imageView;
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PPSBannerView pPSBannerView = PPSBannerView.this;
                    pPSBannerView.Code(0, pPSBannerView.f20487x, (List<String>) null);
                    PPSBannerView pPSBannerView2 = PPSBannerView.this;
                    pPSBannerView2.Code(pPSBannerView2.d(), 2, 0);
                }
            });
        } else {
            a();
            D();
            F();
        }
        Code(this.f20475k);
        Code(this.f20476l);
    }

    private void V(com.huawei.openalliance.ad.inter.data.g gVar) {
        if (this.f20469d == null || gVar == null) {
            return;
        }
        ex.Code("PPSBannerView", "reportAdExpire");
        this.f20469d.Code(com.huawei.openalliance.ad.beans.inner.a.Code, gVar, gVar.f());
    }

    private void V(PPSNativeView pPSNativeView) {
        hl adSessionAgent = pPSNativeView.getAdSessionAgent();
        if (adSessionAgent != null) {
            adSessionAgent.Code(this.f20481q, hk.CLOSE_AD, null);
            PPSLabelView pPSLabelView = this.u;
            hk hkVar = hk.OTHER;
            adSessionAgent.Code(pPSLabelView, hkVar, null);
            adSessionAgent.Code(this.f20485v, hkVar, null);
            adSessionAgent.Code(this.f20479o, hkVar, null);
            adSessionAgent.Code(this.f20480p, hkVar, null);
        }
    }

    private void a() {
        if (this.f20480p != null) {
            ex.Code("PPSBannerView", "SDK-banner cusWhyView is not null");
            return;
        }
        CusWhyThisAdView cusWhyThisAdView = new CusWhyThisAdView(getContext(), this.f20486w);
        this.f20480p = cusWhyThisAdView;
        cusWhyThisAdView.setOnCloseCallBack(new com.huawei.hms.ads.whythisad.b() { // from class: com.huawei.openalliance.ad.views.PPSBannerView.7
            @Override // com.huawei.hms.ads.whythisad.b
            public void Code() {
                if (PPSBannerView.this.f20475k != null) {
                    PPSBannerView.this.f20475k.setVisibility(8);
                }
                if (PPSBannerView.this.f20476l != null) {
                    PPSBannerView.this.f20476l.setVisibility(8);
                }
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public void Code(String str) {
                if (PPSBannerView.this.f20475k != null) {
                    PPSBannerView.this.f20475k.setVisibility(8);
                }
                if (PPSBannerView.this.f20476l != null) {
                    PPSBannerView.this.f20476l.setVisibility(8);
                }
                ArrayList arrayList = new ArrayList();
                if (str == null || str.isEmpty()) {
                    arrayList = null;
                } else {
                    arrayList.add(str);
                }
                PPSBannerView pPSBannerView = PPSBannerView.this;
                pPSBannerView.Code(0, pPSBannerView.f20487x, arrayList);
                PPSBannerView pPSBannerView2 = PPSBannerView.this;
                pPSBannerView2.Code(pPSBannerView2.d(), 2, 0);
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public List<String> I() {
                if (PPSBannerView.this.f20487x == null) {
                    return null;
                }
                return PPSBannerView.this.f20487x.l();
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public void V() {
                if (PPSBannerView.this.f20487x instanceof m) {
                    w.Code(PPSBannerView.this.getContext(), ((m) PPSBannerView.this.f20487x).m());
                }
            }
        });
        this.f20486w.addView(this.f20480p);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.f20480p.getLayoutParams());
        layoutParams.addRule(13);
        this.f20480p.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        long j = this.f20470e;
        if (j != 0) {
            I(j);
        } else {
            I(this.f20471f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        Handler handler = this.V;
        if (handler == null || !handler.hasMessages(1000)) {
            return;
        }
        ex.V("PPSBannerView", "stopRefreshAd");
        this.V.removeMessages(1000);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean d() {
        return this.f20470e > 0 || this.f20471f > 0;
    }

    private void e() {
        ex.V("PPSBannerView", "hide activity");
        com.huawei.openalliance.ad.msgnotify.b.Code(getContext(), "feedback_receive", new Intent("com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"));
    }

    private void f() {
        ex.V("PPSBannerView", "hide dsa activity");
        com.huawei.openalliance.ad.msgnotify.b.Code(getContext(), com.huawei.openalliance.ad.utils.f.I(getContext()), "feedback_receive", new Intent("com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        if (this.V == null || this.f20487x == null || d()) {
            return;
        }
        if (this.V.hasMessages(1001)) {
            this.V.removeMessages(1001);
        }
        ex.Code("PPSBannerView", "start closeAdWhenExpire");
        this.V.sendEmptyMessageDelayed(1001, Code(this.f20487x));
    }

    private b getAdLoadState() {
        b bVar;
        synchronized (this.H) {
            bVar = this.M;
        }
        return bVar;
    }

    private int getBannerVisibility() {
        int i10;
        synchronized (this.H) {
            i10 = this.O;
        }
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        Handler handler = this.V;
        if (handler == null || !handler.hasMessages(1001)) {
            return;
        }
        ex.Code("PPSBannerView", "stopCloseAdWhenExpire");
        this.V.removeMessages(1001);
    }

    private void setAdLoadState(b bVar) {
        synchronized (this.H) {
            this.M = bVar;
        }
    }

    private void setAdViewParam(Context context) {
        AutoScaleSizeRelativeLayout autoScaleSizeRelativeLayout = this.f20486w;
        if (autoScaleSizeRelativeLayout == null || this.j == null || context == null) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) autoScaleSizeRelativeLayout.getLayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        this.f20486w.setLayoutParams(layoutParams);
        this.f20486w.setRatio(Float.valueOf((this.j.Code() * 1.0f) / this.j.V()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBannerVisibility(int i10) {
        synchronized (this.H) {
            this.O = i10;
        }
    }

    private void setChildrenViewsInVisible(View view) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                viewGroup.getChildAt(i10).setVisibility(4);
            }
        }
    }

    private void setChoiceViewPosition(int i10) {
        ex.Code("PPSBannerView", "bannerView option = %s", Integer.valueOf(i10));
        if (this.f20479o == null) {
            ex.Code("PPSBannerView", "choicesView is null, error");
            return;
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.f20479o.getLayoutParams());
        Resources resources = getResources();
        int i11 = R.dimen.hiad_banner_choice_custom_margin;
        int dimensionPixelOffset = resources.getDimensionPixelOffset(i11);
        int dimensionPixelOffset2 = getResources().getDimensionPixelOffset(i11);
        if (i10 != 0) {
            if (i10 != 2) {
                if (i10 == 3) {
                    layoutParams.addRule(12);
                    layoutParams.addRule(20);
                    layoutParams.setMargins(dimensionPixelOffset, 0, 0, dimensionPixelOffset2);
                } else if (i10 != 4) {
                    layoutParams.addRule(10);
                    layoutParams.addRule(21);
                    layoutParams.setMargins(0, dimensionPixelOffset2, dimensionPixelOffset, 0);
                } else {
                    this.f20479o.setVisibility(8);
                }
                this.f20479o.setLayoutParams(layoutParams);
                this.f20479o.bringToFront();
            }
            layoutParams.addRule(12);
            layoutParams.addRule(21);
            layoutParams.setMargins(0, 0, dimensionPixelOffset, dimensionPixelOffset2);
            layoutParams.setMarginEnd(dimensionPixelOffset);
            this.f20479o.setLayoutParams(layoutParams);
            this.f20479o.bringToFront();
        }
        layoutParams.addRule(10);
        layoutParams.addRule(20);
        layoutParams.setMargins(dimensionPixelOffset, dimensionPixelOffset2, 0, 0);
        layoutParams.setMarginStart(dimensionPixelOffset);
        this.f20479o.setLayoutParams(layoutParams);
        this.f20479o.bringToFront();
    }

    @Override // com.huawei.hms.ads.jv
    public void B() {
        com.huawei.openalliance.ad.inter.data.g gVar = this.f20487x;
        cz.Code(getContext(), gVar instanceof m ? ((m) gVar).i_() : "", this.f20472g, 8, 499, "Fail to display ad because of missing presentation material");
    }

    public boolean C() {
        return getAdLoadState() == b.LOADING;
    }

    public void Code() {
        if (!this.f20469d.C()) {
            Code(d(), 1, 1001);
            return;
        }
        if (getAdLoadState() != b.IDLE) {
            ex.I("PPSBannerView", "ad is loading now!");
            Code(d(), 1, 701);
            return;
        }
        setAdLoadState(b.LOADING);
        ArrayList arrayList = new ArrayList();
        String str = this.Q;
        if (str == null || str.isEmpty()) {
            arrayList = null;
        } else {
            arrayList.add(this.Q);
        }
        this.f20469d.Code(this.U);
        this.f20469d.Code(this.T);
        this.f20469d.Code(this.W);
        this.f20469d.Code(this.f20465aa);
        this.f20469d.V(Integer.valueOf(this.j.Code()));
        this.f20469d.I(Integer.valueOf(this.j.V()));
        this.f20469d.V(this.K);
        this.f20469d.Code(this.f20472g, 8, arrayList, this.f20470e == 0 ? 0 : 1);
        b();
    }

    @Override // com.huawei.hms.ads.jv
    public void Code(int i10) {
        ex.Code("PPSBannerView", "onReqAdFail ");
        if (Code(this.Q, this.P)) {
            Code(2, this.f20487x, (List<String>) null);
            Code(false, 1, ag.R);
        } else {
            Code(d(), 1, i10);
        }
        setAdLoadState(b.IDLE);
    }

    @Override // com.huawei.hms.ads.jv
    public void Code(long j) {
        this.f20471f = V(j);
        b();
    }

    @Override // com.huawei.hms.ads.jv
    public void Code(Drawable drawable, com.huawei.openalliance.ad.inter.data.g gVar) {
        if (drawable == null || gVar == null) {
            Code(d(), 1, 499);
            ex.I("PPSBannerView", "onAdContentLoaded,content is null");
        } else {
            this.f20487x = gVar;
            this.E = gVar.d();
            this.Q = gVar.L();
            if (0 == Code(gVar)) {
                V(gVar);
                ex.Code("PPSBannerView", "do not show ad due to ad expired");
                Code(false, 1, ag.Q);
                if (Code(this.R, this.P)) {
                    Code(2, this.f20488y, (List<String>) null);
                }
            } else if (Code(this.Q, this.P)) {
                ex.Code("PPSBannerView", "do not show ad due to ad cancelled");
                I(gVar);
                Code(false, 1, ag.R);
            } else {
                e();
                f();
                Code(drawable);
                Code(d(), 0, 0);
                g();
            }
            this.R = this.Q;
            this.f20488y = gVar;
        }
        setAdLoadState(b.IDLE);
    }

    @Override // com.huawei.openalliance.ad.views.PPSLabelView.a
    public void Code(gb gbVar, int[] iArr, int[] iArr2) {
        ex.Code("PPSBannerView", "on label click");
        com.huawei.openalliance.ad.inter.data.g gVar = this.f20487x;
        if (gVar == null || !(gVar instanceof m)) {
            return;
        }
        ck.Code(getContext(), this.u, this.f20487x.m());
    }

    @Override // com.huawei.hms.ads.jv
    public void Code(List<String> list) {
        this.P = list;
    }

    public void I() {
        if (getBannerState() == a.DESTROYED) {
            ex.V("PPSBannerView", "hasDestroyed");
            return;
        }
        ex.V("PPSBannerView", fv.f15055z);
        setBannerState(a.PAUSED);
        c();
    }

    public void S() {
        PPSNativeView pPSNativeView = this.f20475k;
        if (pPSNativeView != null) {
            pPSNativeView.S();
        }
        PPSNativeView pPSNativeView2 = this.f20476l;
        if (pPSNativeView2 != null) {
            pPSNativeView2.S();
        }
    }

    public void V() {
        ex.V("PPSBannerView", "destroy");
        setBannerState(a.DESTROYED);
        c();
        h();
        f();
        this.V = null;
    }

    public void Z() {
        if (getBannerState() == a.DESTROYED) {
            ex.V("PPSBannerView", "hasDestroyed");
            return;
        }
        ex.V("PPSBannerView", "resume");
        setBannerState(a.RESUMED);
        b();
    }

    public String getAdId() {
        return this.f20472g;
    }

    public long getBannerRefresh() {
        return this.f20470e;
    }

    public com.huawei.openalliance.ad.inter.data.b getBannerSize() {
        return this.j;
    }

    public a getBannerState() {
        a aVar;
        synchronized (this.H) {
            aVar = this.N;
        }
        return aVar;
    }

    public Integer getIsSmart() {
        return this.f20465aa;
    }

    public Location getLocation() {
        return this.U;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    public RequestOptions getRequestOptions() {
        return this.T;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        fx fxVar = this.f20468ad;
        if (fxVar != null) {
            fxVar.D();
        }
        je.Code(getContext()).V(getContext());
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        fx fxVar = this.f20468ad;
        if (fxVar != null) {
            fxVar.L();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        fx fxVar = this.f20468ad;
        if (fxVar != null) {
            fxVar.a();
        }
    }

    public void setAdContainerSizeMatched(boolean z10) {
        this.J = z10;
    }

    public void setAdId(String str) {
        this.f20472g = str;
    }

    public void setAdListener(com.huawei.openalliance.ad.inter.listeners.d dVar) {
        this.f20473h = dVar;
    }

    public void setBannerRefresh(long j) {
        long jV = V(j);
        this.f20470e = jV;
        ex.V("PPSBannerView", "setBannerRefresh:%s", Long.valueOf(jV));
    }

    public void setBannerSize(com.huawei.openalliance.ad.inter.data.b bVar) {
        this.j = bVar;
        setAdViewParam(getContext());
    }

    public void setBannerState(a aVar) {
        synchronized (this.H) {
            this.N = aVar;
        }
    }

    public void setContentBundle(String str) {
        this.K = str;
    }

    public void setIsSmart(Integer num) {
        this.f20465aa = num;
    }

    public void setLocation(Location location) {
        this.U = location;
    }

    public void setOnBannerAdStatusTrackingListener(o oVar) {
        this.f20474i = oVar;
    }

    public void setRequestOptions(RequestOptions requestOptions) {
        this.T = requestOptions;
    }

    public void setRewardVerifyConfig(RewardVerifyConfig rewardVerifyConfig) {
        this.f20467ac = rewardVerifyConfig;
    }

    public void setTargetingInfo(s sVar) {
        this.W = sVar;
    }
}
