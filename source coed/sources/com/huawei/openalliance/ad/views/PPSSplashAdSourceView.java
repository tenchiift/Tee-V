package com.huawei.openalliance.ad.views;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.dj;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.gb;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.beans.metadata.AdSource;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog;
import java.lang.ref.WeakReference;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class PPSSplashAdSourceView extends RelativeLayout {
    private fs B;
    private Integer C;
    private boolean D;
    private WeakReference<gb> F;
    private TextView I;
    private boolean L;
    private Integer S;
    private PPSSplashLabelView V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private d f20634a;

    public static class a implements PPSLabelView.a {
        private fs B;
        private WeakReference<PPSSplashAdSourceView> Code;
        private boolean I;
        private AdContentData V;
        private Integer Z;

        public a(PPSSplashAdSourceView pPSSplashAdSourceView, AdContentData adContentData, boolean z10, Integer num, fs fsVar) {
            this.Code = new WeakReference<>(pPSSplashAdSourceView);
            this.V = adContentData;
            this.I = z10;
            this.Z = num;
            this.B = fsVar;
        }

        private boolean Code(PPSLinkedView pPSLinkedView, boolean z10, Integer num, RelativeLayout.LayoutParams layoutParams, PPSTransparencyDialog pPSTransparencyDialog) {
            SplashLinkedVideoView splashLinkedVideoViewH = pPSLinkedView.h();
            if (splashLinkedVideoViewH == null) {
                ex.I("PPSSplashAdSourceView", "linked splash container is null");
                return false;
            }
            pPSTransparencyDialog.Code(z10, new c(num, this.B), new b(this.B));
            splashLinkedVideoViewH.addView(pPSTransparencyDialog, layoutParams);
            pPSTransparencyDialog.setScreenHeight(splashLinkedVideoViewH.getMeasuredHeight());
            pPSTransparencyDialog.setScreenWidth(splashLinkedVideoViewH.getMeasuredWidth());
            return true;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.huawei.openalliance.ad.views.PPSLabelView.a
        public void Code(gb gbVar, int[] iArr, int[] iArr2) {
            boolean z10;
            a aVar;
            if (gbVar == 0 || !(((z10 = gbVar instanceof PPSSplashView)) || (gbVar instanceof PPSLinkedView))) {
                return;
            }
            if (!w.Code(iArr, 2) || !w.Code(iArr2, 2)) {
                ex.I("PPSSplashAdSourceView", "anchor is invalid.");
                return;
            }
            if (ex.Code()) {
                ex.Code("PPSSplashAdSourceView", "addTransparencyDialog, loc: %s, %s", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
                ex.Code("PPSSplashAdSourceView", "addTransparencyDialog, size: %s, %s", Integer.valueOf(iArr2[0]), Integer.valueOf(iArr2[1]));
            }
            RelativeLayout relativeLayout = (RelativeLayout) gbVar;
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            PPSTransparencyDialog pPSTransparencyDialog = new PPSTransparencyDialog(relativeLayout.getContext(), iArr, iArr2, 1);
            PPSSplashAdSourceView pPSSplashAdSourceView = this.Code.get();
            if (pPSSplashAdSourceView != null) {
                pPSSplashAdSourceView.setTransparencyDialogCallback(new d(pPSTransparencyDialog));
            }
            if (!z10) {
                if (gbVar instanceof PPSLinkedView) {
                    aVar = this;
                    if (!aVar.Code((PPSLinkedView) gbVar, this.I, this.Z, layoutParams, pPSTransparencyDialog)) {
                        return;
                    }
                }
                pPSTransparencyDialog.setAdContent(aVar.V);
            }
            pPSTransparencyDialog.Code(this.I, new c(this.Z, this.B), new b(this.B));
            relativeLayout.addView(pPSTransparencyDialog, layoutParams);
            pPSTransparencyDialog.setScreenHeight(relativeLayout.getMeasuredHeight());
            pPSTransparencyDialog.setScreenWidth(relativeLayout.getMeasuredWidth());
            aVar = this;
            pPSTransparencyDialog.setAdContent(aVar.V);
        }
    }

    public static class b implements com.huawei.openalliance.ad.views.dsa.a {
        private fs Code;

        public b(fs fsVar) {
            this.Code = fsVar;
        }

        @Override // com.huawei.openalliance.ad.views.dsa.a
        public void Code() {
            fs fsVar = this.Code;
            if (fsVar != null) {
                fsVar.B();
            }
        }
    }

    public static class c implements PPSLabelView.d {
        private Integer Code;
        private fs V;

        public c(Integer num, fs fsVar) {
            this.Code = num;
            this.V = fsVar;
        }

        private int Code(Context context, int i10) {
            Integer numA = w.a(context);
            if (!w.I() && (numA == null || numA.intValue() < 30454100)) {
                ex.V("PPSSplashAdSourceView", "HMS version is low, interactMode is %s", Integer.valueOf(i10));
                if (i10 == 4) {
                    i10 = 1;
                }
                if (i10 == 3) {
                    return 2;
                }
            }
            return i10;
        }

        @Override // com.huawei.openalliance.ad.views.PPSLabelView.d
        public void Code(View view) {
            dj.Code(view.getContext()).Code();
            cz.Code(view.getContext());
            Intent intent = new Intent();
            intent.setAction("com.huawei.hms.pps.action.PPS_SPLASH_FEEDBACK");
            intent.setPackage(w.Z(view.getContext()));
            intent.putExtra("splash_clickable_type", Code(view.getContext(), this.Code.intValue()));
            if (!(view.getContext() instanceof Activity)) {
                intent.addFlags(268435456);
            }
            bb.Code(view.getContext(), intent);
            fs fsVar = this.V;
            if (fsVar != null) {
                fsVar.C();
            }
        }
    }

    public static class d {
        PPSTransparencyDialog Code;

        public d(PPSTransparencyDialog pPSTransparencyDialog) {
            this.Code = pPSTransparencyDialog;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void Code() {
            PPSTransparencyDialog pPSTransparencyDialog = this.Code;
            if (pPSTransparencyDialog != null) {
                pPSTransparencyDialog.S();
            }
        }
    }

    public PPSSplashAdSourceView(Context context) {
        super(context, null);
        this.D = false;
        this.L = false;
    }

    public PPSSplashAdSourceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.D = false;
        this.L = false;
    }

    public PPSSplashAdSourceView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.D = false;
        this.L = false;
    }

    public PPSSplashAdSourceView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10);
        this.D = false;
        this.L = false;
    }

    private void Code(int i10, int i11, boolean z10, int i12, int i13, RelativeLayout.LayoutParams layoutParams) {
        layoutParams.addRule(10);
        layoutParams.addRule(21);
        layoutParams.rightMargin = i12;
        layoutParams.setMarginEnd(i12);
        layoutParams.topMargin = i13;
        if (i11 != 0) {
            layoutParams.topMargin = i13 + i10;
            return;
        }
        if (!z10) {
            layoutParams.setMarginEnd(layoutParams.rightMargin + i10);
            layoutParams.rightMargin += i10;
        }
        if (cl.V(getContext())) {
            layoutParams.setMarginEnd(bb.I(getContext()) + layoutParams.rightMargin);
            layoutParams.rightMargin = bb.I(getContext()) + layoutParams.rightMargin;
        } else {
            layoutParams.setMarginEnd(bb.I(getContext()));
            layoutParams.rightMargin = bb.I(getContext());
        }
        layoutParams.topMargin = w.V(getContext(), 12.0f) + layoutParams.topMargin;
    }

    private void Code(Context context) {
        View.inflate(context, getRootLayoutId(), this);
        PPSSplashLabelView pPSSplashLabelView = (PPSSplashLabelView) findViewById(R.id.hiad_ad_label);
        this.V = pPSSplashLabelView;
        pPSSplashLabelView.setVisibility(8);
        TextView textView = (TextView) findViewById(R.id.hiad_ad_source);
        this.I = textView;
        textView.setVisibility(8);
    }

    private void Code(AdContentData adContentData) {
        PPSSplashLabelView pPSSplashLabelView;
        int i10;
        String strQ = adContentData.q();
        MetaData metaDataS = adContentData.S();
        AdSource adSourceCode = (metaDataS == null || metaDataS.k() == null) ? null : AdSource.Code(metaDataS.k());
        if (TextUtils.isEmpty(strQ)) {
            pPSSplashLabelView = this.V;
            i10 = 8;
        } else {
            PPSSplashLabelView pPSSplashLabelView2 = this.V;
            a aVar = new a(this, adContentData, this.L, this.C, this.B);
            WeakReference<gb> weakReference = this.F;
            pPSSplashLabelView2.Code(aVar, weakReference != null ? weakReference.get() : null, adContentData, this.D);
            this.V.Code(adSourceCode, strQ, this.L);
            pPSSplashLabelView = this.V;
            i10 = 0;
        }
        pPSSplashLabelView.setVisibility(i10);
    }

    private void Code(boolean z10, int i10, int i11, boolean z11, int i12, int i13, RelativeLayout.LayoutParams layoutParams) {
        layoutParams.addRule(12);
        layoutParams.addRule(20);
        layoutParams.leftMargin = i12;
        layoutParams.setMarginStart(i12);
        layoutParams.bottomMargin = i13;
        if (i11 != 0) {
            if (z10) {
                return;
            }
            layoutParams.bottomMargin = bb.I(getContext()) + i13;
            return;
        }
        if (cl.V(getContext()) && z11) {
            layoutParams.setMarginStart(layoutParams.leftMargin + i10);
            layoutParams.leftMargin += i10;
        } else if (!cl.V(getContext()) || (cl.V(getContext()) && TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1)) {
            layoutParams.setMarginStart(bb.I(getContext()));
            layoutParams.leftMargin = bb.I(getContext());
        }
        if (z10) {
            return;
        }
        if (m.B(getContext()) || m.S(getContext())) {
            layoutParams.bottomMargin = bb.I(getContext()) + layoutParams.bottomMargin;
        }
    }

    public static boolean Code(Context context, Integer num, Integer num2) {
        if (!cl.Code(context).V() || num == null || num2 == null) {
            return false;
        }
        return ((num.intValue() == 1 || num.intValue() == 4) && (num2.intValue() == 2 || num2.intValue() == 3)) || ((num.intValue() == 2 || num.intValue() == 3) && (num2.intValue() == 1 || num2.intValue() == 3));
    }

    private void V(AdContentData adContentData) {
        TextView textView;
        int i10;
        MetaData metaDataS = adContentData.S();
        if (metaDataS == null || this.I == null) {
            return;
        }
        String strV = ax.V(metaDataS.D());
        if (TextUtils.isEmpty(strV)) {
            textView = this.I;
            i10 = 8;
        } else {
            this.I.setText(strV);
            textView = this.I;
            i10 = 0;
        }
        textView.setVisibility(i10);
    }

    private boolean V() {
        ex.V("PPSSplashAdSourceView", "isSplashClickable: %s, isShowTransparency: %s", Boolean.valueOf(this.L), Boolean.valueOf(this.D));
        return this.L || this.D;
    }

    public void Code() {
        d dVar = this.f20634a;
        if (dVar != null) {
            dVar.Code();
        }
    }

    public void Code(gb gbVar, Integer num, Integer num2, boolean z10) {
        ex.V("PPSSplashAdSourceView", "setAdLabelConfig %s %s %s", num, num2, Boolean.valueOf(z10));
        this.F = new WeakReference<>(gbVar);
        this.C = num;
        this.S = num2;
        this.D = z10;
    }

    public void Code(AdContentData adContentData, boolean z10, int i10, int i11, boolean z11) {
        RelativeLayout.LayoutParams layoutParams;
        Code(getContext());
        String strR = adContentData.r() == null ? com.huawei.openalliance.ad.ppskit.constant.cz.f14673b : adContentData.r();
        ViewGroup.LayoutParams layoutParams2 = getLayoutParams();
        Resources resources = getResources();
        int i12 = R.dimen.hiad_splash_label_side_margin;
        int dimensionPixelSize = resources.getDimensionPixelSize(i12);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(i12);
        if (layoutParams2 instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) layoutParams2;
            if (com.huawei.openalliance.ad.ppskit.constant.cz.f14672a.equals(strR)) {
                layoutParams = layoutParams3;
                Code(i10, i11, z11, dimensionPixelSize, dimensionPixelSize2, layoutParams);
            } else {
                Code(z10, i10, i11, z11, dimensionPixelSize, dimensionPixelSize2, layoutParams3);
                layoutParams = layoutParams3;
            }
            setLayoutParams(layoutParams);
        }
        Code(adContentData);
        V(adContentData);
    }

    public int getRootLayoutId() {
        this.L = Code(getContext(), this.C, this.S);
        return V() ? R.layout.hiad_splash_ad_source_with_click : R.layout.hiad_splash_ad_source;
    }

    public void setAdMediator(fs fsVar) {
        this.B = fsVar;
    }

    public void setTransparencyDialogCallback(d dVar) {
        this.f20634a = dVar;
    }
}
