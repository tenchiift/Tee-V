package com.huawei.openalliance.ad.views;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Build;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.DisplayCutout;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewStub;
import android.view.WindowInsets;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.cj;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.dq;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fo;
import com.huawei.hms.ads.fp;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.id;
import com.huawei.hms.ads.ip;
import com.huawei.hms.ads.jb;
import com.huawei.hms.ads.jf;
import com.huawei.hms.ads.ka;
import com.huawei.hms.ads.kc;
import com.huawei.hms.ads.km;
import com.huawei.hms.ads.ko;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.hms.ads.splash.R;
import com.huawei.hms.ads.splash.SplashView;
import com.huawei.openalliance.ad.beans.metadata.InteractCfg;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.ba;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.dialog.PPSAdvertiserInfoDialog;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class PPSSplashView extends RelativeLayout implements ka, km {
    private PPSSplashSwipeView A;
    protected ec B;
    protected long C;
    SloganView Code;
    private View D;
    private PPSSplashTwistView E;
    private AdSlotParam F;
    private PPSSplashSwipeClickView G;
    private PPSSplashTwistClickView H;
    PPSSkipButton I;
    private b J;
    private AdContentData K;
    private int L;
    RelativeLayout V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private PPSWLSView f20643a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private PPSSplashAdSourceView f20644b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private fs f20645c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private jb f20646d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.b f20647e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.a f20648f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20649g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f20650h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Bitmap f20651i;
    private View j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private kc f20652k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f20653l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f20654m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20655n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f20656o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f20657p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f20658q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f20659r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f20660s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private View f20661t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private int f20662v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private final String f20663w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f20664x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private RewardVerifyConfig f20665y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private PPSSplashProView f20666z;

    public static class a implements View.OnClickListener {
        private WeakReference<PPSSplashView> Code;
        private AdContentData V;

        public a(PPSSplashView pPSSplashView, AdContentData adContentData) {
            this.Code = new WeakReference<>(pPSSplashView);
            this.V = adContentData;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            final PPSSplashView pPSSplashView = this.Code.get();
            if (pPSSplashView != null) {
                final int[] choiceViewLoc = pPSSplashView.f20643a.getChoiceViewLoc();
                final int[] choiceViewSize = pPSSplashView.f20643a.getChoiceViewSize();
                if (w.Code(choiceViewLoc, 2) && w.Code(choiceViewSize, 2)) {
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashView.a.1
                        @Override // java.lang.Runnable
                        public void run() {
                            pPSSplashView.Code(a.this.V, choiceViewLoc, choiceViewSize);
                        }
                    });
                }
            }
        }
    }

    public class b implements com.huawei.openalliance.ad.inter.d.b {
        private b() {
        }

        @Override // com.huawei.openalliance.ad.inter.d.b
        public void Code() {
            ex.V("PPSSplashView", "onStart");
            PPSSplashView.this.d();
        }
    }

    public PPSSplashView(Context context) {
        super(context);
        this.L = 8;
        this.f20649g = false;
        this.f20653l = 0;
        this.f20655n = 0;
        this.f20656o = 1;
        this.f20657p = 0;
        this.f20658q = 0;
        this.f20659r = 0;
        this.f20660s = 0;
        this.u = true;
        this.f20662v = 0;
        this.f20663w = "skip_btn_delay_id_" + hashCode();
        Code(context);
    }

    public PPSSplashView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.L = 8;
        this.f20649g = false;
        this.f20653l = 0;
        this.f20655n = 0;
        this.f20656o = 1;
        this.f20657p = 0;
        this.f20658q = 0;
        this.f20659r = 0;
        this.f20660s = 0;
        this.u = true;
        this.f20662v = 0;
        this.f20663w = "skip_btn_delay_id_" + hashCode();
        Code(context);
    }

    public PPSSplashView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.L = 8;
        this.f20649g = false;
        this.f20653l = 0;
        this.f20655n = 0;
        this.f20656o = 1;
        this.f20657p = 0;
        this.f20658q = 0;
        this.f20659r = 0;
        this.f20660s = 0;
        this.u = true;
        this.f20662v = 0;
        this.f20663w = "skip_btn_delay_id_" + hashCode();
        Code(context);
    }

    private void B() {
        String strConcat;
        int I;
        int i10;
        int i11;
        try {
            if (this.j == null) {
                View viewInflate = ((ViewStub) findViewById(R.id.hiad_logo_stub)).inflate();
                this.j = viewInflate;
                viewInflate.setId(R.id.hiad_full_logo_region);
            }
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.j.getLayoutParams();
            if (1 == this.F.V()) {
                L();
                if (this.f20657p > 0) {
                    ex.Code("PPSSplashView", "left: %s, top: %s, right: %s", Integer.valueOf(layoutParams.leftMargin), Integer.valueOf(layoutParams.topMargin), Integer.valueOf(layoutParams.rightMargin));
                    layoutParams.setMargins(layoutParams.leftMargin, layoutParams.topMargin + this.f20657p, layoutParams.rightMargin, layoutParams.bottomMargin);
                }
                D();
                S();
            }
            ex.V("PPSSplashView", "showFullModeLogo, orientation: %s, leftNotchHeight: %s", Integer.valueOf(this.F.V()), Integer.valueOf(this.f20658q));
            ex.Code("PPSSplashView", "left:%s, top:%s, right:%s, leftNotchHeight:%s", Integer.valueOf(layoutParams.leftMargin), Integer.valueOf(layoutParams.topMargin), Integer.valueOf(layoutParams.rightMargin), Integer.valueOf(this.f20658q));
            if (!cl.V(getContext()) || this.f20658q <= 0) {
                if (!cl.V(getContext()) || (cl.V(getContext()) && TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1 && !m.B(getContext()))) {
                    if (layoutParams.isMarginRelative()) {
                        layoutParams.setMarginStart(bb.I(getContext()));
                    } else {
                        I = bb.I(getContext());
                        i10 = layoutParams.topMargin;
                        i11 = layoutParams.rightMargin;
                        layoutParams.setMargins(I, i10, i11, layoutParams.bottomMargin);
                    }
                }
            } else if (layoutParams.isMarginRelative()) {
                layoutParams.setMarginStart(layoutParams.leftMargin + this.f20658q);
            } else {
                I = layoutParams.leftMargin + this.f20658q;
                i10 = layoutParams.topMargin;
                i11 = layoutParams.rightMargin;
                layoutParams.setMargins(I, i10, i11, layoutParams.bottomMargin);
            }
            layoutParams.topMargin += w.V(getContext(), 12.0f);
            this.j.setLayoutParams(layoutParams);
            D();
            S();
        } catch (Resources.NotFoundException unused) {
            strConcat = "showFullModeLogo res not found";
            ex.I("PPSSplashView", strConcat);
        } catch (Exception e10) {
            strConcat = "showFullModeLogo ".concat(e10.getClass().getSimpleName());
            ex.I("PPSSplashView", strConcat);
        }
    }

    private void C() {
        if (this.j == null) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashView.1
            @Override // java.lang.Runnable
            public void run() {
                PPSSplashView.this.S();
            }
        });
    }

    private PPSSkipButton Code(String str, int i10, String str2, boolean z10, float f10, int i11) {
        boolean z11;
        PPSSkipButton pPSSkipButton;
        int iV = this.F.V();
        int I = this.F.I();
        L();
        if (1 == iV) {
            pPSSkipButton = new PPSSkipButton(getContext(), str, iV, I, i10, str2, z10, this.f20657p, f10, i11, false);
        } else {
            ex.V("PPSSplashView", "createSkipAdButton, orientation: %s, leftNotchHeight: %s, rightNotchHeight: %s", Integer.valueOf(iV), Integer.valueOf(this.f20658q), Integer.valueOf(this.f20659r));
            int i12 = this.f20658q;
            if (i12 > 0) {
                z11 = true;
            } else {
                i12 = this.f20659r;
                z11 = false;
            }
            pPSSkipButton = new PPSSkipButton(getContext(), str, iV, I, i10, str2, z10, i12, f10, i11, z11);
        }
        pPSSkipButton.setAdMediator(this.f20645c);
        return pPSSkipButton;
    }

    private String Code(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.S();
        }
        return null;
    }

    private String Code(InteractCfg interactCfg, String str) {
        if (TextUtils.isEmpty(str)) {
            return (interactCfg == null || interactCfg.a() == null) ? this.B.z() : interactCfg.a();
        }
        return str;
    }

    private String Code(String str) {
        String strCode = com.huawei.openalliance.ad.utils.c.Code(getContext(), this.K, 0);
        if (TextUtils.isEmpty(strCode)) {
            return !TextUtils.isEmpty(this.B.x()) ? this.B.x() : str;
        }
        return strCode;
    }

    private void Code(int i10, String str, boolean z10) {
        ex.V("PPSSplashView", "showClickButton");
        c();
        this.f20666z.setVisibility(4);
        this.f20666z.setDesc(Code(str));
        this.f20666z.setOrientation(this.F.V());
        this.f20666z.Code(z10, i10);
        if (i10 != 0) {
            this.f20666z.setVisibility(0);
        }
    }

    private void Code(Context context) {
        V(context);
        this.f20646d = new ip(context, this);
        this.B = ec.Code(context);
        this.f20664x = m.I(context.getApplicationContext());
        this.J = new b();
        com.huawei.openalliance.ad.inter.d.Code(context.getApplicationContext()).Code(this.J);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(AdContentData adContentData, int[] iArr, int[] iArr2) {
        if (w.Code(iArr, 2) && w.Code(iArr2, 2) && adContentData != null) {
            if (ex.Code()) {
                ex.Code("PPSSplashView", "addComplianceDialog, loc: %s, %s", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
                ex.Code("PPSSplashView", "addComplianceDialog, size: %s, %s", Integer.valueOf(iArr2[0]), Integer.valueOf(iArr2[1]));
            }
            ViewGroup.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            PPSAdvertiserInfoDialog pPSAdvertiserInfoDialog = new PPSAdvertiserInfoDialog(getContext(), iArr, iArr2);
            addView(pPSAdvertiserInfoDialog, layoutParams);
            pPSAdvertiserInfoDialog.setScreenWidth(getMeasuredWidth());
            pPSAdvertiserInfoDialog.setScreenHeight(getMeasuredHeight());
            pPSAdvertiserInfoDialog.setAdContent(adContentData);
        }
    }

    private void Code(boolean z10, int i10) {
        PPSSplashSwipeClickView pPSSplashSwipeClickView;
        View view;
        ex.V("PPSSplashView", "showNewStyle, cfg= %s", Integer.valueOf(i10));
        String strCode = com.huawei.openalliance.ad.utils.c.Code(getContext(), this.K, i10);
        AdContentData adContentData = this.K;
        InteractCfg interactCfgAz = adContentData != null ? adContentData.az() : null;
        if (1 == i10) {
            PPSSplashSwipeView pPSSplashSwipeView = this.A;
            if (pPSSplashSwipeView == null) {
                return;
            }
            pPSSplashSwipeView.setVisibility(4);
            this.A.Code(Code(interactCfgAz), Code(interactCfgAz, strCode));
            this.A.setOrientation(this.F.V());
            this.A.setShowLogo(z10);
            view = this.A;
        } else if (2 == i10) {
            PPSSplashTwistView pPSSplashTwistView = this.E;
            if (pPSSplashTwistView == null) {
                return;
            }
            pPSSplashTwistView.setVisibility(4);
            this.E.Code(V(interactCfgAz), V(interactCfgAz, strCode));
            this.E.setOrientation(this.F.V());
            this.E.setShowLogo(z10);
            view = this.E;
        } else if (3 == i10) {
            PPSSplashTwistClickView pPSSplashTwistClickView = this.H;
            if (pPSSplashTwistClickView == null) {
                return;
            }
            pPSSplashTwistClickView.setVisibility(4);
            this.H.Code(Z(interactCfgAz), V(interactCfgAz, strCode));
            this.H.setOrientation(this.F.V());
            this.H.setShowLogo(z10);
            view = this.H;
        } else {
            if (4 != i10 || (pPSSplashSwipeClickView = this.G) == null) {
                return;
            }
            pPSSplashSwipeClickView.setVisibility(4);
            this.G.Code(I(interactCfgAz), Code(interactCfgAz, strCode));
            this.G.setOrientation(this.F.V());
            this.G.setShowLogo(z10);
            view = this.G;
        }
        view.setVisibility(0);
    }

    private boolean Code(Long l10) {
        if (l10 == null) {
            return false;
        }
        long jAg = ec.Code(getContext()).ag();
        if (jAg == -1) {
            return true;
        }
        return System.currentTimeMillis() < l10.longValue() + (jAg * 86400000);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void D() {
        View view = this.j;
        if (view == null) {
            return;
        }
        ImageView imageView = (ImageView) view.findViewById(R.id.hiad_full_mode_logo);
        int i10 = this.f20650h;
        if (i10 > 0) {
            imageView.setImageResource(i10);
            imageView.setVisibility(0);
            return;
        }
        Bitmap bitmap = this.f20651i;
        if (bitmap == null) {
            imageView.setVisibility(8);
        } else {
            imageView.setImageBitmap(bitmap);
            imageView.setVisibility(0);
        }
    }

    private void F() {
        if (this.j == null) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashView.2
            @Override // java.lang.Runnable
            public void run() {
                PPSSplashView.this.D();
            }
        });
    }

    private int I(AdContentData adContentData) {
        return (adContentData.az() == null || adContentData.az().Code() == null) ? this.B.w() : adContentData.az().Code().intValue();
    }

    private String I(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.D();
        }
        return null;
    }

    private static boolean I(Context context) {
        if (context instanceof Activity) {
            Activity activity = (Activity) context;
            if (!activity.isFinishing() && !activity.isDestroyed()) {
                return false;
            }
        }
        return true;
    }

    private void L() {
        if (this.f20657p > 0 || cl.Code(getContext().getApplicationContext()).Code(getContext().getApplicationContext())) {
            return;
        }
        this.f20657p = w.f(getContext().getApplicationContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S() {
        View view = this.j;
        if (view == null) {
            return;
        }
        TextView textView = (TextView) view.findViewById(R.id.hiad_media_name);
        int i10 = this.f20653l;
        if (i10 > 0) {
            textView.setText(i10);
            textView.setVisibility(0);
            return;
        }
        String str = this.f20654m;
        if (str == null) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
            textView.setVisibility(0);
        }
    }

    private String V(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.F();
        }
        return null;
    }

    private String V(InteractCfg interactCfg, String str) {
        if (TextUtils.isEmpty(str)) {
            return (interactCfg == null || interactCfg.a() == null) ? this.B.E() : interactCfg.a();
        }
        return str;
    }

    private void V(Context context) {
        View.inflate(context, R.layout.hiad_view_splash_ad, this);
        this.V = (RelativeLayout) findViewById(R.id.rl_splash_container);
        this.f20643a = (PPSWLSView) findViewById(R.id.splash_wls_view);
        this.f20644b = (PPSSplashAdSourceView) findViewById(R.id.splash_ad_source_view);
        this.u = cl.Code(context).V();
        this.f20666z = (PPSSplashProView) findViewById(R.id.hiad_splash_pro_view);
        this.A = (PPSSplashSwipeView) findViewById(R.id.hiad_splash_swipe_view);
        this.E = (PPSSplashTwistView) findViewById(R.id.hiad_splash_twist_view);
        this.H = (PPSSplashTwistClickView) findViewById(R.id.hiad_splash_twist_click_view);
        this.G = (PPSSplashSwipeClickView) findViewById(R.id.hiad_splash_swipe_click_view);
    }

    private void V(AdContentData adContentData) {
        boolean z10;
        AdContentData adContentData2;
        boolean z11;
        int i10;
        PPSWLSView pPSWLSView;
        boolean z12;
        if (adContentData != null) {
            int iV = this.F.V();
            Integer numCode = Code(adContentData);
            InteractCfg interactCfgAz = adContentData.az();
            Integer numB = interactCfgAz == null ? null : interactCfgAz.B();
            L();
            if (this.u) {
                this.f20644b.setAdMediator(this.f20645c);
                this.f20644b.Code(this, numCode, numB, w.Code(true, adContentData.aP(), adContentData.aO()));
                this.f20644b.setVisibility(0);
                if (1 == iV) {
                    this.f20644b.Code(adContentData, adContentData.b() == 1, this.f20657p, iV, false);
                    return;
                }
                ex.V("PPSSplashView", "showAdLabel, orientation: %s, leftNotchHeight: %s, rightNotchHeight: %s", Integer.valueOf(iV), Integer.valueOf(this.f20658q), Integer.valueOf(this.f20659r));
                int i11 = this.f20658q;
                if (i11 > 0) {
                    z10 = true;
                } else {
                    i11 = this.f20659r;
                    z10 = false;
                }
                this.f20644b.Code(adContentData, adContentData.b() == 1, i11, iV, z10);
                return;
            }
            this.f20643a.setAdMediator(this.f20645c);
            this.f20643a.Code(numCode, numB);
            this.f20643a.setVisibility(0);
            if (1 == iV) {
                pPSWLSView = this.f20643a;
                z12 = adContentData.b() == 1;
                i10 = this.f20657p;
                z11 = false;
                adContentData2 = adContentData;
            } else {
                adContentData2 = adContentData;
                ex.V("PPSSplashView", "showAdLabel, orientation: %s, leftNotchHeight: %s, rightNotchHeight: %s", Integer.valueOf(iV), Integer.valueOf(this.f20658q), Integer.valueOf(this.f20659r));
                int i12 = this.f20658q;
                if (i12 > 0) {
                    z11 = true;
                } else {
                    i12 = this.f20659r;
                    z11 = false;
                }
                i10 = i12;
                pPSWLSView = this.f20643a;
                z12 = adContentData2.b() == 1;
            }
            pPSWLSView.Code(adContentData2, z12, i10, iV, z11);
            if (ad.Code(adContentData2.aK())) {
                return;
            }
            this.f20643a.setChoiceViewOnClickListener(new a(this, adContentData2));
        }
    }

    private void V(AdContentData adContentData, int i10) {
        String str;
        String str2;
        boolean z10;
        float f10;
        int iAg;
        if (I(getContext())) {
            ex.I("PPSSplashView", "addSkipAdButton - activity finished, not add view");
            return;
        }
        if (adContentData != null) {
            boolean z11 = adContentData.b() == 1;
            String strB = adContentData.B();
            String strO = adContentData.o();
            float fAf = adContentData.af();
            iAg = adContentData.ag();
            z10 = z11;
            str = strB;
            str2 = strO;
            f10 = fAf;
        } else {
            str = null;
            str2 = null;
            z10 = false;
            f10 = 0.0f;
            iAg = 0;
        }
        PPSSkipButton pPSSkipButtonCode = Code(str, i10, str2, z10, f10, iAg);
        this.I = pPSSkipButtonCode;
        pPSSkipButtonCode.setId(R.id.hiad_btn_skip);
        addView(this.I);
        this.I.setVisibility(4);
    }

    private String Z(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.L();
        }
        return null;
    }

    private void Z() {
        List<String> listCode = this.F.Code();
        this.f20646d.Code(!ad.Code(listCode) ? listCode.get(0) : null, 1);
        this.f20646d.S();
        com.huawei.openalliance.ad.inter.d.Code(getContext().getApplicationContext()).Code(false);
    }

    private boolean Z(int i10) {
        return 2 == i10 || 3 == i10;
    }

    private void a() {
        if (this.I != null) {
            ex.Code("PPSSplashView", "%d delay, skip btn show", Integer.valueOf(this.f20662v));
            if (this.f20662v > 0) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSSplashView.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (PPSSplashView.this.I != null) {
                            ex.Code("PPSSplashView", "skip btn show");
                            PPSSplashView.this.I.setVisibility(0);
                        }
                    }
                }, this.f20663w, this.f20662v);
            } else {
                ex.Code("PPSSplashView", "skip btn show");
                this.I.setVisibility(0);
            }
        }
    }

    private boolean b() {
        if (this.B.f()) {
            return !m.Z(getContext().getApplicationContext());
        }
        return true;
    }

    private void c() {
        int iY = this.B.y();
        if (iY > 0) {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f20666z.getLayoutParams();
            int iV = w.V(getContext(), iY);
            this.f20666z.setPadding(iV, iV, iV, iV);
            if (layoutParams.isMarginRelative()) {
                layoutParams.setMarginStart(layoutParams.leftMargin - iV);
                layoutParams.setMarginEnd(layoutParams.rightMargin - iV);
            } else {
                layoutParams.setMargins(layoutParams.leftMargin - iV, layoutParams.topMargin, layoutParams.rightMargin - iV, layoutParams.bottomMargin);
            }
            this.f20666z.setLayoutParams(layoutParams);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        if (!this.f20649g || this.F == null) {
            return;
        }
        ex.V("PPSSplashView", " exsplash start, dismiss");
        Z();
    }

    private void setSkipBtnDelayTime(AdContentData adContentData) {
        if (adContentData == null || adContentData.aq() <= 0) {
            return;
        }
        this.f20662v = adContentData.aq();
    }

    @Override // com.huawei.hms.ads.ka
    public Integer Code(AdContentData adContentData) {
        int iC = jf.C(adContentData.u());
        if (iC == 0) {
            return null;
        }
        int I = I(adContentData);
        ex.V("PPSSplashView", "initial mode: %s", Integer.valueOf(I));
        if (I == 0) {
            return Integer.valueOf(I);
        }
        Map<String, String> mapCode = aa.Code(ec.Code(getContext()).ah());
        if (mapCode != null) {
            if ((2 == I || 3 == I) && Code(ax.I(mapCode.get("twist")))) {
                I = 4;
            }
            if ((1 == I || 4 == I) && Code(ax.I(mapCode.get("swipe")))) {
                return 0;
            }
        }
        if (1 != this.F.V() || 2 != iC) {
            return 0;
        }
        if (!Z(I) || !b()) {
            return Integer.valueOf(I);
        }
        ex.V("PPSSplashView", "can't use twist, enable : %s", Boolean.valueOf(this.B.f()));
        return 0;
    }

    public void Code(int i10) {
        fo foVarCode = fp.Code(i10, this);
        this.f20645c = foVarCode;
        foVarCode.Code(this.f20647e);
        this.f20645c.Code(this.f20648f);
        this.f20645c.Code(this.f20660s);
        this.f20645c.V(this.C);
        this.f20645c.Code(this.f20665y);
        this.f20645c.l();
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(int i10, int i11, String str, boolean z10, Integer num) {
        if (this.f20666z == null) {
            return;
        }
        ex.V("PPSSplashView", "set splashpro mode: %d", Integer.valueOf(i10));
        ex.V("PPSSplashView", "interactCfg = %s", num);
        if (num == null) {
            this.f20666z.setVisibility(8);
        } else if (num.intValue() == 0) {
            Code(i11, str, z10);
        } else {
            Code(z10, num.intValue());
        }
        this.f20666z.setMode(i10);
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(int i10, boolean z10) {
        View view = this.D;
        if (view == null) {
            return;
        }
        if (1 == i10) {
            view.setVisibility(0);
            return;
        }
        view.setVisibility(8);
        if (z10) {
            B();
        }
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(View view) {
        ex.V("PPSSplashView", "showTemplateView");
        if (I(getContext())) {
            ex.I("PPSSplashView", "showAdView - activity finished, not add view");
        } else {
            this.V.addView(view, new RelativeLayout.LayoutParams(-1, -1));
            view.setVisibility(0);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.huawei.hms.ads.ka
    public void Code(kc kcVar, Integer num) {
        if (I(getContext())) {
            ex.I("PPSSplashView", "showAdView - activity finished, not add view");
            return;
        }
        if (kcVar == 0 || !(kcVar instanceof View)) {
            return;
        }
        View view = (View) kcVar;
        this.f20652k = kcVar;
        ViewParent parent = view.getParent();
        if (parent == this.V) {
            view.setVisibility(0);
            return;
        }
        if (parent != null && (parent instanceof ViewGroup)) {
            ((ViewGroup) parent).removeView(view);
        } else if (parent != null) {
            return;
        }
        this.V.addView(view, new RelativeLayout.LayoutParams(-1, -1));
        view.setVisibility(0);
        kcVar.setAudioFocusType(this.f20656o);
        ex.V("PPSSplashView", "set splashpro view to adview");
        if (num != null && num.intValue() == 4) {
            kcVar.Code(this.G.getClickAreaView(), num);
        } else if (num == null || num.intValue() != 3) {
            kcVar.Code(this.f20666z, num);
        } else {
            kcVar.Code(this.H.getClickAreaView(), num);
        }
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(ko koVar) {
        View view = this.D;
        if (view != null) {
            view.setVisibility(this.L);
        }
        View view2 = this.f20661t;
        if (view2 != null) {
            view2.setVisibility(0);
            new id(this.B, koVar).V();
            return;
        }
        SloganView sloganView = this.Code;
        if (sloganView != null) {
            sloganView.setSloganShowListener(koVar);
            this.Code.Code();
            return;
        }
        ex.V("PPSSplashView", "create default slogan");
        setSloganResId(R.drawable.hiad_default_slogan);
        SloganView sloganView2 = this.Code;
        if (sloganView2 != null) {
            sloganView2.setSloganShowListener(koVar);
            this.Code.Code();
        }
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(AdContentData adContentData, int i10) {
        this.K = adContentData;
        setSkipBtnDelayTime(adContentData);
        if (this.I == null) {
            V(adContentData, i10);
        }
        PPSSkipButton pPSSkipButton = this.I;
        if (pPSSkipButton != null) {
            kc kcVar = this.f20652k;
            if (kcVar != null) {
                pPSSkipButton.setShowLeftTime(kcVar.C());
            }
            if (adContentData != null && adContentData.S() != null && adContentData.k() == 9) {
                this.I.Code((int) ((adContentData.S().j() * 1.0f) / 1000.0f));
            }
            a();
        }
        V(adContentData);
    }

    @Override // com.huawei.hms.ads.ka
    public void I(int i10) {
        PPSSkipButton pPSSkipButton = this.I;
        if (pPSSkipButton != null) {
            pPSSkipButton.Code(i10);
        }
    }

    @Override // com.huawei.hms.ads.ka
    public kc V(int i10) {
        if (i10 == 2) {
            return new PPSImageView(getContext());
        }
        if (i10 != 9) {
            return null;
        }
        Context context = getContext();
        int iV = this.F.V();
        int i11 = this.f20659r;
        return new PPSVideoView(context, iV, i11 > 0 ? i11 : 0, this.F.I(), 1);
    }

    @Override // com.huawei.hms.ads.ka
    public void V() {
        SloganView sloganView = this.Code;
        if (sloganView != null) {
            sloganView.V();
        }
        View view = this.f20661t;
        if (view != null) {
            view.setVisibility(8);
        }
    }

    public void destroyView() {
        kc kcVar = this.f20652k;
        if (kcVar != null) {
            kcVar.destroyView();
        }
        try {
            PPSSplashProView pPSSplashProView = this.f20666z;
            if (pPSSplashProView != null) {
                pPSSplashProView.Code();
            }
            PPSSplashSwipeView pPSSplashSwipeView = this.A;
            if (pPSSplashSwipeView != null) {
                pPSSplashSwipeView.V();
            }
            PPSSplashSwipeClickView pPSSplashSwipeClickView = this.G;
            if (pPSSplashSwipeClickView != null) {
                pPSSplashSwipeClickView.V();
            }
            com.huawei.openalliance.ad.inter.d.Code(getContext().getApplicationContext()).V(this.J);
            com.huawei.openalliance.ad.inter.d.Code(getContext().getApplicationContext()).Code(false);
            RelativeLayout relativeLayout = this.V;
            if (relativeLayout != null) {
                relativeLayout.removeAllViews();
            }
        } catch (Throwable th2) {
            ex.V("PPSSplashView", "destroy err: %s", th2.getClass().getSimpleName());
        }
        this.f20649g = false;
    }

    public com.huawei.openalliance.ad.inter.listeners.b getAdListener() {
        return this.f20647e;
    }

    public fs getAdMediator() {
        return this.f20645c;
    }

    @Override // com.huawei.hms.ads.ka
    public AdSlotParam getAdSlotParam() {
        return this.F;
    }

    @Override // com.huawei.hms.ads.ka
    public int getAdType() {
        return 1;
    }

    @Override // com.huawei.hms.ads.ka
    public int getAudioFocusType() {
        return this.f20656o;
    }

    public View getLogo() {
        return this.D;
    }

    public Bitmap getLogoBitmap() {
        return this.f20651i;
    }

    public int getLogoResId() {
        return this.f20650h;
    }

    public int getMediaNameResId() {
        return this.f20653l;
    }

    public String getMediaNameString() {
        return this.f20654m;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    public View getSloganView() {
        return this.f20661t;
    }

    public jb getSplashPresenter() {
        return this.f20646d;
    }

    public String getUniqueId() {
        fs fsVar = this.f20645c;
        if (fsVar != null) {
            return fsVar.k();
        }
        return null;
    }

    public boolean isLoaded() {
        fs fsVar = this.f20645c;
        return fsVar != null && fsVar.V() == com.huawei.openalliance.ad.constant.b.LOADED;
    }

    public boolean isLoading() {
        fs fsVar = this.f20645c;
        if (fsVar == null) {
            return this.f20649g;
        }
        return fsVar.V() == com.huawei.openalliance.ad.constant.b.LOADING;
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        DisplayCutout displayCutout;
        ex.V("PPSSplashView", "onApplyWindowInsets");
        if (bb.V() && windowInsets != null && (displayCutout = windowInsets.getDisplayCutout()) != null) {
            List<Rect> boundingRects = displayCutout.getBoundingRects();
            if (!ad.Code(boundingRects)) {
                this.f20657p = boundingRects.get(0).height();
            }
            this.f20658q = displayCutout.getSafeInsetLeft();
            ex.V("PPSSplashView", "notchHeight left:" + this.f20658q);
            this.f20659r = displayCutout.getSafeInsetRight();
            ex.V("PPSSplashView", "notchHeight right:" + this.f20659r);
        }
        if (this.f20657p <= 0 && Build.VERSION.SDK_INT >= 26 && cl.Code(getContext()).Code(getContext())) {
            this.f20657p = Math.max(this.f20657p, cl.Code(getContext()).Code(this));
        }
        ex.V("PPSSplashView", "notchHeight:" + this.f20657p);
        return super.onApplyWindowInsets(windowInsets);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        ex.V("PPSSplashView", "onAttachedToWindow");
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        bd.Code(this.f20663w);
        PPSSplashProView pPSSplashProView = this.f20666z;
        if (pPSSplashProView != null) {
            pPSSplashProView.Code();
        }
        PPSSplashSwipeView pPSSplashSwipeView = this.A;
        if (pPSSplashSwipeView != null) {
            pPSSplashSwipeView.V();
        }
        PPSSplashSwipeClickView pPSSplashSwipeClickView = this.G;
        if (pPSSplashSwipeClickView != null) {
            pPSSplashSwipeClickView.V();
        }
    }

    public void pauseView() {
        kc kcVar = this.f20652k;
        if (kcVar != null) {
            kcVar.pauseView();
        }
        PPSSplashProView pPSSplashProView = this.f20666z;
        if (pPSSplashProView != null) {
            pPSSplashProView.Code();
        }
        PPSSplashSwipeView pPSSplashSwipeView = this.A;
        if (pPSSplashSwipeView != null) {
            pPSSplashSwipeView.V();
        }
        PPSSplashSwipeClickView pPSSplashSwipeClickView = this.G;
        if (pPSSplashSwipeClickView != null) {
            pPSSplashSwipeClickView.V();
        }
    }

    public void resumeView() {
        kc kcVar = this.f20652k;
        if (kcVar != null) {
            kcVar.resumeView();
        }
    }

    public void setAdActionListener(com.huawei.openalliance.ad.inter.listeners.a aVar) {
        this.f20648f = aVar;
        fs fsVar = this.f20645c;
        if (fsVar != null) {
            fsVar.Code(aVar);
        }
    }

    public void setAdListener(com.huawei.openalliance.ad.inter.listeners.b bVar) {
        this.f20647e = bVar;
        this.f20646d.Code(bVar);
        fs fsVar = this.f20645c;
        if (fsVar != null) {
            fsVar.Code(bVar);
        }
    }

    public void setAdSlotParam(AdSlotParam adSlotParam) {
        if (w.Code(getContext())) {
            int iCode = ba.Code(getContext(), adSlotParam.V());
            int iV = ba.V(getContext(), adSlotParam.V());
            adSlotParam.Z(iCode);
            adSlotParam.B(iV);
            adSlotParam.I(this.f20664x);
            adSlotParam.L(Integer.valueOf(this.f20660s));
            adSlotParam.Code(cj.Code(adSlotParam.B()));
            adSlotParam.Z((Integer) 0);
            adSlotParam.B(Integer.valueOf((HiAd.Code(getContext()).isNewProcess() && com.huawei.openalliance.ad.utils.d.L(getContext())) ? 0 : 1));
            this.F = adSlotParam;
            com.huawei.openalliance.ad.inter.h hVarCode = com.huawei.openalliance.ad.inter.g.Code(getContext());
            if (hVarCode instanceof com.huawei.openalliance.ad.inter.g) {
                ((com.huawei.openalliance.ad.inter.g) hVarCode).I(adSlotParam);
            }
        }
    }

    public void setAudioFocusType(int i10) {
        this.f20656o = i10;
        kc kcVar = this.f20652k;
        if (kcVar != null) {
            kcVar.setAudioFocusType(i10);
        }
    }

    public void setLinkedSupportMode(int i10) {
        this.f20660s = i10;
    }

    public void setLogo(View view) {
        setLogo(view, 8);
    }

    public void setLogo(View view, int i10) {
        this.D = view;
        view.setVisibility(i10);
        this.L = i10;
    }

    public void setLogoBitmap(Bitmap bitmap) {
        this.f20651i = bitmap;
        this.f20650h = 0;
        F();
    }

    public void setLogoResId(int i10) {
        this.f20650h = i10;
        this.f20651i = null;
        F();
    }

    public void setMediaNameResId(int i10) {
        this.f20653l = i10;
        this.f20654m = null;
        C();
    }

    public void setMediaNameString(String str) {
        this.f20654m = str;
        this.f20653l = 0;
        C();
    }

    public void setRewardVerifyConfig(RewardVerifyConfig rewardVerifyConfig) {
        this.f20665y = rewardVerifyConfig;
    }

    public void setSloganResId(int i10) {
        if (w.Code(getContext())) {
            if (I(getContext())) {
                ex.I("PPSSplashView", "setSloganResId - activity finished, not add view");
                return;
            }
            if (this.F == null && !(this instanceof SplashView)) {
                throw new dq("Must invoke SplashAdView's setAdSlotParam method before invoke setSloganResId method");
            }
            if (this.Code == null) {
                SloganView sloganView = new SloganView(getContext(), i10, 1);
                this.Code = sloganView;
                int i11 = this.f20655n;
                if (i11 > 0) {
                    sloganView.setWideSloganResId(i11);
                }
                this.V.addView(this.Code, new RelativeLayout.LayoutParams(-1, -1));
                this.Code.V();
            }
        }
    }

    public void setSloganView(View view) {
        if (view != null) {
            this.f20661t = view;
            view.setVisibility(8);
        }
    }

    public void setWideSloganResId(int i10) {
        SloganView sloganView = this.Code;
        if (sloganView != null) {
            sloganView.setWideSloganResId(i10);
        } else {
            this.f20655n = i10;
        }
    }
}
