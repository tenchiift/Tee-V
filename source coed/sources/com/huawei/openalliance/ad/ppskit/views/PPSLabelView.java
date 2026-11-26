package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ImageSpan;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nz;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog;
import java.lang.ref.WeakReference;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSLabelView extends TextView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f19189a = " ";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19190b = 4;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19191g = "PPSLabelView";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected WeakReference<nz> f19192c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f19193d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected boolean f19194e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected a f19195f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f19196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f19197i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f19198k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f19199l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private RelativeLayout.LayoutParams f19200m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Drawable f19201n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ContentRecord f19202o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private d f19203p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private View.OnClickListener f19204q;

    public interface a {
        void a(nz nzVar, int[] iArr, int[] iArr2);
    }

    public static class b implements ch {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<PPSLabelView> f19210a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f19211b;

        public b(PPSLabelView pPSLabelView, String str) {
            this.f19210a = new WeakReference<>(pPSLabelView);
            this.f19211b = str;
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ch
        public void a() {
            lw.b(PPSLabelView.f19191g, "start - dspLogo load failed");
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.b.2
                @Override // java.lang.Runnable
                public void run() {
                    PPSLabelView pPSLabelView = (PPSLabelView) b.this.f19210a.get();
                    if (pPSLabelView != null) {
                        pPSLabelView.setTextWhenImgLoadFail(b.this.f19211b);
                    }
                }
            });
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ch
        public void a(String str, final Drawable drawable) {
            lw.b(PPSLabelView.f19191g, "start - dspLogo load onSuccess");
            if (drawable != null) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.b.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSLabelView pPSLabelView = (PPSLabelView) b.this.f19210a.get();
                        if (pPSLabelView != null) {
                            pPSLabelView.a(b.this.f19211b, drawable);
                        }
                    }
                });
            }
        }
    }

    public interface c {
        void a(View view);
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<PPSTransparencyDialog> f19215a;

        private d(PPSTransparencyDialog pPSTransparencyDialog) {
            this.f19215a = new WeakReference<>(pPSTransparencyDialog);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a() {
            PPSTransparencyDialog pPSTransparencyDialog;
            WeakReference<PPSTransparencyDialog> weakReference = this.f19215a;
            if (weakReference == null || (pPSTransparencyDialog = weakReference.get()) == null) {
                return;
            }
            pPSTransparencyDialog.i();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean b() {
            PPSTransparencyDialog pPSTransparencyDialog;
            WeakReference<PPSTransparencyDialog> weakReference = this.f19215a;
            if (weakReference == null || (pPSTransparencyDialog = weakReference.get()) == null) {
                return false;
            }
            return pPSTransparencyDialog.j();
        }
    }

    public PPSLabelView(Context context) {
        super(context);
        this.f19196h = true;
        this.f19197i = false;
        this.f19193d = false;
        this.f19194e = false;
        this.f19204q = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSLabelView.f19191g, "onClick");
                WeakReference<nz> weakReference = PPSLabelView.this.f19192c;
                if (weakReference == null) {
                    lw.c(PPSLabelView.f19191g, "onClick, adview is null");
                    return;
                }
                final nz nzVar = weakReference.get();
                if (nzVar == null) {
                    lw.c(PPSLabelView.f19191g, "adView is null");
                    return;
                }
                final int[] iArrC = dh.c(view);
                final int[] iArrD = dh.d(view);
                if (ay.a(iArrC, 2) && ay.a(iArrD, 2)) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            lw.b(PPSLabelView.f19191g, "adLabelClickListener %s", PPSLabelView.this.f19195f);
                            PPSLabelView pPSLabelView = PPSLabelView.this;
                            a aVar = pPSLabelView.f19195f;
                            if (aVar != null) {
                                aVar.a(nzVar, iArrC, iArrD);
                                return;
                            }
                            Object obj = nzVar;
                            if ((obj instanceof PPSRewardView) || (obj instanceof PPSInterstitialView)) {
                                pPSLabelView.a((RelativeLayout) obj, pPSLabelView.f19202o, iArrC, iArrD);
                            }
                        }
                    });
                }
            }
        };
        a(context);
    }

    public PPSLabelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19196h = true;
        this.f19197i = false;
        this.f19193d = false;
        this.f19194e = false;
        this.f19204q = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSLabelView.f19191g, "onClick");
                WeakReference<nz> weakReference = PPSLabelView.this.f19192c;
                if (weakReference == null) {
                    lw.c(PPSLabelView.f19191g, "onClick, adview is null");
                    return;
                }
                final nz nzVar = weakReference.get();
                if (nzVar == null) {
                    lw.c(PPSLabelView.f19191g, "adView is null");
                    return;
                }
                final int[] iArrC = dh.c(view);
                final int[] iArrD = dh.d(view);
                if (ay.a(iArrC, 2) && ay.a(iArrD, 2)) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            lw.b(PPSLabelView.f19191g, "adLabelClickListener %s", PPSLabelView.this.f19195f);
                            PPSLabelView pPSLabelView = PPSLabelView.this;
                            a aVar = pPSLabelView.f19195f;
                            if (aVar != null) {
                                aVar.a(nzVar, iArrC, iArrD);
                                return;
                            }
                            Object obj = nzVar;
                            if ((obj instanceof PPSRewardView) || (obj instanceof PPSInterstitialView)) {
                                pPSLabelView.a((RelativeLayout) obj, pPSLabelView.f19202o, iArrC, iArrD);
                            }
                        }
                    });
                }
            }
        };
        a(context);
    }

    public PPSLabelView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19196h = true;
        this.f19197i = false;
        this.f19193d = false;
        this.f19194e = false;
        this.f19204q = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSLabelView.f19191g, "onClick");
                WeakReference<nz> weakReference = PPSLabelView.this.f19192c;
                if (weakReference == null) {
                    lw.c(PPSLabelView.f19191g, "onClick, adview is null");
                    return;
                }
                final nz nzVar = weakReference.get();
                if (nzVar == null) {
                    lw.c(PPSLabelView.f19191g, "adView is null");
                    return;
                }
                final int[] iArrC = dh.c(view);
                final int[] iArrD = dh.d(view);
                if (ay.a(iArrC, 2) && ay.a(iArrD, 2)) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSLabelView.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            lw.b(PPSLabelView.f19191g, "adLabelClickListener %s", PPSLabelView.this.f19195f);
                            PPSLabelView pPSLabelView = PPSLabelView.this;
                            a aVar = pPSLabelView.f19195f;
                            if (aVar != null) {
                                aVar.a(nzVar, iArrC, iArrD);
                                return;
                            }
                            Object obj = nzVar;
                            if ((obj instanceof PPSRewardView) || (obj instanceof PPSInterstitialView)) {
                                pPSLabelView.a((RelativeLayout) obj, pPSLabelView.f19202o, iArrC, iArrD);
                            }
                        }
                    });
                }
            }
        };
        a(context);
    }

    private SpannableStringBuilder a(SpannableString spannableString) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(spannableString);
        ImageSpan clickImageSpan = getClickImageSpan();
        if (clickImageSpan != null) {
            spannableStringBuilder.setSpan(clickImageSpan, spannableString.length() - 1, spannableString.length(), 33);
        }
        return spannableStringBuilder;
    }

    private void a(int i10, int i11, boolean z10) {
        this.f19200m.addRule(10);
        this.f19200m.addRule(21);
        RelativeLayout.LayoutParams layoutParams = this.f19200m;
        int i12 = this.f19198k;
        layoutParams.rightMargin = i12;
        layoutParams.setMarginEnd(i12);
        RelativeLayout.LayoutParams layoutParams2 = this.f19200m;
        int i13 = this.f19199l;
        layoutParams2.topMargin = i13;
        if (i11 != 0) {
            layoutParams2.topMargin = i13 + i10;
            return;
        }
        if (!z10) {
            if (layoutParams2.isMarginRelative()) {
                RelativeLayout.LayoutParams layoutParams3 = this.f19200m;
                layoutParams3.setMarginEnd(layoutParams3.rightMargin + i10);
            } else {
                this.f19200m.rightMargin += i10;
            }
        }
        if (!ah.l(getContext())) {
            this.f19200m.topMargin = this.j;
        }
        if (TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1) {
            if (z10) {
                if (this.f19200m.isMarginRelative()) {
                    this.f19200m.setMarginEnd(this.f19198k + i10);
                    return;
                } else {
                    this.f19200m.rightMargin = this.f19198k + i10;
                    return;
                }
            }
            if (this.f19200m.isMarginRelative()) {
                this.f19200m.setMarginEnd(this.f19198k);
            } else {
                this.f19200m.rightMargin = this.f19198k;
            }
        }
    }

    private void a(Context context) {
        try {
            this.j = ay.a(context.getApplicationContext());
            this.f19201n = context.getResources().getDrawable(R.drawable.hiad_default_dsp_logo);
        } catch (Throwable unused) {
            lw.c(f19191g, "init error");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(RelativeLayout relativeLayout, ContentRecord contentRecord, int[] iArr, int[] iArr2) {
        if (relativeLayout == null || contentRecord == null) {
            return;
        }
        if (!ay.a(iArr, 2) || !ay.a(iArr2, 2)) {
            lw.c(f19191g, "anchor is invalid.");
            return;
        }
        if (lw.a()) {
            lw.a(f19191g, "addTransparencyDialog, loc: %s, %s", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
            lw.a(f19191g, "addTransparencyDialog, size: %s, %s", Integer.valueOf(iArr2[0]), Integer.valueOf(iArr2[1]));
        }
        a(relativeLayout, iArr);
        ViewGroup.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        PPSTransparencyDialog pPSTransparencyDialog = new PPSTransparencyDialog(relativeLayout.getContext(), iArr, iArr2);
        this.f19203p = new d(pPSTransparencyDialog);
        lw.a(f19191g, "addTransparencyDialog, adview: %s, %s", Integer.valueOf(relativeLayout.getMeasuredHeight()), Integer.valueOf(relativeLayout.getMeasuredWidth()));
        relativeLayout.addView(pPSTransparencyDialog, layoutParams);
        pPSTransparencyDialog.setScreenHeight(relativeLayout.getMeasuredHeight());
        pPSTransparencyDialog.setScreenWidth(relativeLayout.getMeasuredWidth());
        if (dh.S(getContext())) {
            pPSTransparencyDialog.b();
        }
        pPSTransparencyDialog.setAdContent(contentRecord);
    }

    private void a(RelativeLayout relativeLayout, int[] iArr) {
        if (dh.d(dh.e(relativeLayout))) {
            int iL = dh.L(getContext());
            lw.b(f19191g, "drag H: %s", Integer.valueOf(iL));
            iArr[1] = iArr[1] - iL;
        } else if (relativeLayout instanceof PPSInterstitialView) {
            int iA = s.a(getContext()).a(this);
            lw.b(f19191g, "notch H: %s", Integer.valueOf(iA));
            if (dh.z(getContext())) {
                iArr[1] = iArr[1] - iA;
            } else {
                iArr[0] = iArr[0] - iA;
            }
        }
    }

    private void a(boolean z10, int i10, int i11, boolean z11) {
        this.f19200m.addRule(12);
        this.f19200m.addRule(20);
        RelativeLayout.LayoutParams layoutParams = this.f19200m;
        int i12 = this.f19198k;
        layoutParams.leftMargin = i12;
        layoutParams.setMarginStart(i12);
        RelativeLayout.LayoutParams layoutParams2 = this.f19200m;
        int i13 = this.f19199l;
        layoutParams2.bottomMargin = i13;
        if (i11 != 0) {
            if (z10) {
                return;
            }
            layoutParams2.bottomMargin = dh.q(getContext()) + i13;
            return;
        }
        if (z11) {
            if (layoutParams2.isMarginRelative()) {
                RelativeLayout.LayoutParams layoutParams3 = this.f19200m;
                layoutParams3.setMarginStart(layoutParams3.leftMargin + i10);
            } else {
                this.f19200m.leftMargin += i10;
            }
        }
        if (TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1) {
            if (z11) {
                if (this.f19200m.isMarginRelative()) {
                    this.f19200m.setMarginStart(this.f19198k);
                } else {
                    this.f19200m.leftMargin = this.f19198k;
                }
            } else if (this.f19200m.isMarginRelative()) {
                this.f19200m.setMarginStart(this.f19198k + i10);
            } else {
                this.f19200m.leftMargin = this.f19198k + i10;
            }
        }
        if (z10) {
            return;
        }
        if (ah.l(getContext()) || ah.m(getContext())) {
            RelativeLayout.LayoutParams layoutParams4 = this.f19200m;
            layoutParams4.bottomMargin = dh.q(getContext()) + layoutParams4.bottomMargin;
        }
    }

    private ImageSpan getClickImageSpan() {
        try {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_chevron_right);
            drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
            if (!dh.c()) {
                return new com.huawei.openalliance.ad.ppskit.views.b(drawable, 2, ay.a(getContext(), 4.0f), 0);
            }
            return new com.huawei.openalliance.ad.ppskit.views.b(getContext(), bk.b(drawable), 2, ay.a(getContext(), 4.0f), 0);
        } catch (Throwable unused) {
            return null;
        }
    }

    private String getDefaultAdSign() {
        return this.f19196h ? getResources().getString(R.string.hiad_ad_label_new) : "";
    }

    public ImageSpan a(Drawable drawable, boolean z10) {
        Bitmap bitmapA = bk.a(drawable);
        if (bitmapA == null) {
            lw.b(f19191g, "originImage bitmap is null");
            return null;
        }
        float textSize = getTextSize();
        BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), Bitmap.createScaledBitmap(bitmapA, Math.round(textSize), Math.round(textSize), false));
        bitmapDrawable.setBounds(0, 0, bitmapDrawable.getIntrinsicWidth(), bitmapDrawable.getIntrinsicHeight());
        return new com.huawei.openalliance.ad.ppskit.views.b(bitmapDrawable, 2, 0, z10 ? ay.a(getContext(), 4.0f) : 0);
    }

    public void a() {
        d dVar = this.f19203p;
        if (dVar != null) {
            dVar.a();
        }
    }

    public void a(AdSource adSource, String str) {
        if (adSource != null && !TextUtils.isEmpty(str)) {
            b(adSource, str);
        } else {
            lw.b(f19191g, "setTextWithDspInfo, use default adSign");
            setClick(new SpannableStringBuilder(getText()));
        }
    }

    public void a(nz nzVar, ContentRecord contentRecord, boolean z10) {
        this.f19202o = contentRecord;
        this.f19194e = z10;
        this.f19192c = new WeakReference<>(nzVar);
    }

    public void a(String str, Drawable drawable) {
        try {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(" ");
            String defaultAdSign = getDefaultAdSign();
            if (TextUtils.isEmpty(str)) {
                str = defaultAdSign;
            }
            boolean z10 = !TextUtils.isEmpty(str);
            spannableStringBuilder.append((CharSequence) str);
            ImageSpan imageSpanA = a(drawable, z10);
            if (imageSpanA != null) {
                spannableStringBuilder.setSpan(imageSpanA, 0, 1, 33);
            }
            setClick(spannableStringBuilder);
        } catch (Throwable unused) {
            lw.c(f19191g, "setTextWhenImgLoaded error");
        }
    }

    public void a(String str, String str2) {
        lw.b(f19191g, "loadAndSetDspInfo, start");
        ip ipVarA = im.a(getContext(), aw.hr);
        String strC = ipVarA.c(getContext(), ipVarA.d(getContext(), str2));
        if (!this.f19197i) {
            if (TextUtils.isEmpty(str) || !TextUtils.isEmpty(strC)) {
                a(str, this.f19201n);
                bk.a(getContext(), strC, aw.hr, new b(this, str));
                return;
            } else {
                lw.b(f19191g, "displayTextWithDspInfo, use dspNameWithAdSign");
                setTextWhenImgLoadFail(str);
                return;
            }
        }
        a(str, this.f19201n);
        if (!TextUtils.isEmpty(strC)) {
            bk.a(getContext(), strC, aw.hr, new b(this, str));
            return;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.b(false);
        sourceParam.c(true);
        sourceParam.c(str2);
        bk.a(getContext(), sourceParam, aw.hr, (String) null, new b(this, str));
    }

    public void a(String str, boolean z10, int i10, int i11, boolean z11) {
        if (str == null) {
            str = cz.f14673b;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        Resources resources = getResources();
        this.f19198k = resources.getDimensionPixelSize(R.dimen.hiad_splash_label_side_margin);
        this.f19199l = resources.getDimensionPixelSize(R.dimen.hiad_splash_label_vertical_marging);
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            this.f19200m = (RelativeLayout.LayoutParams) layoutParams;
            if (cz.f14672a.equals(str)) {
                a(i10, i11, z11);
            } else {
                a(z10, i10, i11, z11);
            }
            setLayoutParams(this.f19200m);
        }
    }

    public void b(AdSource adSource, String str) {
        if (adSource == null) {
            return;
        }
        String strE = de.e(adSource.a()) == null ? "" : de.e(adSource.a());
        if (str == null) {
            str = "";
        }
        String strD = a9.a.d(strE, str);
        String strB = adSource.b();
        if (TextUtils.isEmpty(strE) && TextUtils.isEmpty(strB)) {
            lw.b(f19191g, "displayTextWithDspInfo, use default adSign");
            setClick(new SpannableStringBuilder(getText()));
        } else if (TextUtils.isEmpty(strE) || !TextUtils.isEmpty(strB)) {
            a(strD, strB);
        } else {
            lw.b(f19191g, "displayTextWithDspInfo, use dspNameWithAdSign");
            setText(strD);
        }
    }

    public boolean b() {
        d dVar = this.f19203p;
        if (dVar == null) {
            return false;
        }
        return dVar.b();
    }

    public void setAdLabelClickListener(a aVar) {
        lw.b(f19191g, "setAdLabelClickListener %s", aVar);
        this.f19195f = aVar;
    }

    public void setClick(SpannableStringBuilder spannableStringBuilder) {
        if (!this.f19194e && !this.f19193d) {
            setText(spannableStringBuilder);
            return;
        }
        spannableStringBuilder.append(" ");
        setText(a(new SpannableString(spannableStringBuilder)));
        setOnClickListener(this.f19204q);
    }

    public void setTextForAppDetailView(AdSource adSource) {
        if (adSource == null) {
            lw.b(f19191g, "setTextWithDspInfo, use default adSign");
            return;
        }
        this.f19196h = false;
        this.f19197i = true;
        b(adSource, "");
    }

    public void setTextWhenImgLoadFail(String str) {
        String defaultAdSign = getDefaultAdSign();
        if (TextUtils.isEmpty(str)) {
            str = defaultAdSign;
        }
        if (TextUtils.isEmpty(str) && !this.f19196h) {
            setVisibility(8);
        }
        setText(str);
        setClick(new SpannableStringBuilder(getText()));
    }
}
