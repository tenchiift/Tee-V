package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ImageSpan;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.gb;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.beans.metadata.AdSource;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.am;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.utils.z;
import java.lang.ref.WeakReference;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class PPSLabelView extends TextView {
    public static final String Code = " ";
    private static final String F = "PPSLabelView";
    public static final int V = 4;
    protected boolean B;
    protected boolean C;
    private AdContentData D;
    protected WeakReference<gb> I;
    private boolean L;
    protected a S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Drawable f20526a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private View.OnClickListener f20527b;

    public interface a {
        void Code(gb gbVar, int[] iArr, int[] iArr2);
    }

    public static class b implements am {
        private final WeakReference<PPSLabelView> Code;
        private String V;

        public b(PPSLabelView pPSLabelView, String str) {
            this.Code = new WeakReference<>(pPSLabelView);
            this.V = str;
        }

        @Override // com.huawei.openalliance.ad.utils.am
        public void Code() {
            ex.V(PPSLabelView.F, "start - dspLogo load failed");
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.b.2
                @Override // java.lang.Runnable
                public void run() {
                    PPSLabelView pPSLabelView = (PPSLabelView) b.this.Code.get();
                    if (pPSLabelView != null) {
                        pPSLabelView.setTextWhenImgLoadFail(b.this.V);
                    }
                }
            });
        }

        @Override // com.huawei.openalliance.ad.utils.am
        public void Code(String str, final Drawable drawable) {
            ex.V(PPSLabelView.F, "start - dspLogo load onSuccess");
            if (drawable != null) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.b.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSLabelView pPSLabelView = (PPSLabelView) b.this.Code.get();
                        if (pPSLabelView != null) {
                            pPSLabelView.Code(b.this.V, drawable);
                        }
                    }
                });
            }
        }
    }

    public static class c implements RemoteCallResultCallback<String> {
        private final WeakReference<PPSLabelView> Code;
        private String V;

        public c(PPSLabelView pPSLabelView, String str) {
            this.Code = new WeakReference<>(pPSLabelView);
            this.V = str;
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            String data = callResult.getData();
            PPSLabelView pPSLabelView = this.Code.get();
            if (pPSLabelView != null) {
                if (TextUtils.isEmpty(data) || !data.startsWith(bx.CONTENT.toString())) {
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.c.1
                        @Override // java.lang.Runnable
                        public void run() {
                            PPSLabelView pPSLabelView2 = (PPSLabelView) c.this.Code.get();
                            if (pPSLabelView2 != null) {
                                pPSLabelView2.setTextWhenImgLoadFail(c.this.V);
                            }
                        }
                    });
                    return;
                }
                SourceParam sourceParam = new SourceParam();
                sourceParam.V(false);
                sourceParam.I(true);
                sourceParam.I(data);
                z.Code(pPSLabelView.getContext(), sourceParam, new b(pPSLabelView, this.V));
            }
        }
    }

    public interface d {
        void Code(View view);
    }

    public PPSLabelView(Context context) {
        super(context);
        this.B = false;
        this.C = false;
        this.L = true;
        this.f20527b = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                a aVar;
                WeakReference<gb> weakReference = PPSLabelView.this.I;
                if (weakReference != null) {
                    final gb gbVar = weakReference.get();
                    if (gbVar == null) {
                        ex.I(PPSLabelView.F, "adView is null");
                        return;
                    }
                    final int[] iArrZ = bb.Z(view);
                    final int[] iArrB = bb.B(view);
                    if (w.Code(iArrZ, 2) && w.Code(iArrB, 2) && (aVar = PPSLabelView.this.S) != null) {
                        ex.V(PPSLabelView.F, "adLabelClickListener %s", aVar);
                        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSLabelView.this.S.Code(gbVar, iArrZ, iArrB);
                            }
                        });
                    }
                }
            }
        };
        Code(context);
    }

    public PPSLabelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.B = false;
        this.C = false;
        this.L = true;
        this.f20527b = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                a aVar;
                WeakReference<gb> weakReference = PPSLabelView.this.I;
                if (weakReference != null) {
                    final gb gbVar = weakReference.get();
                    if (gbVar == null) {
                        ex.I(PPSLabelView.F, "adView is null");
                        return;
                    }
                    final int[] iArrZ = bb.Z(view);
                    final int[] iArrB = bb.B(view);
                    if (w.Code(iArrZ, 2) && w.Code(iArrB, 2) && (aVar = PPSLabelView.this.S) != null) {
                        ex.V(PPSLabelView.F, "adLabelClickListener %s", aVar);
                        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSLabelView.this.S.Code(gbVar, iArrZ, iArrB);
                            }
                        });
                    }
                }
            }
        };
        Code(context);
    }

    public PPSLabelView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.B = false;
        this.C = false;
        this.L = true;
        this.f20527b = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                a aVar;
                WeakReference<gb> weakReference = PPSLabelView.this.I;
                if (weakReference != null) {
                    final gb gbVar = weakReference.get();
                    if (gbVar == null) {
                        ex.I(PPSLabelView.F, "adView is null");
                        return;
                    }
                    final int[] iArrZ = bb.Z(view);
                    final int[] iArrB = bb.B(view);
                    if (w.Code(iArrZ, 2) && w.Code(iArrB, 2) && (aVar = PPSLabelView.this.S) != null) {
                        ex.V(PPSLabelView.F, "adLabelClickListener %s", aVar);
                        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLabelView.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSLabelView.this.S.Code(gbVar, iArrZ, iArrB);
                            }
                        });
                    }
                }
            }
        };
        Code(context);
    }

    private SpannableStringBuilder Code(SpannableString spannableString) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(spannableString);
        ImageSpan clickImageSpanRight = getClickImageSpanRight();
        if (clickImageSpanRight != null) {
            spannableStringBuilder.setSpan(clickImageSpanRight, spannableString.length() - 1, spannableString.length(), 33);
        }
        return spannableStringBuilder;
    }

    private void Code(Context context) {
        try {
            this.f20526a = context.getResources().getDrawable(R.drawable.hiad_default_dsp_logo);
        } catch (Throwable unused) {
            ex.I(F, "init error");
        }
    }

    private ImageSpan getClickImageSpanRight() {
        try {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_chevron_right);
            drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
            if (!bb.I()) {
                return new com.huawei.openalliance.ad.views.b(drawable, 2, w.V(getContext(), 4.0f), 0);
            }
            return new com.huawei.openalliance.ad.views.b(getContext(), z.V(drawable), 2, w.V(getContext(), 4.0f), 0);
        } catch (Throwable unused) {
            return null;
        }
    }

    private String getDefaultAdSign() {
        return this.L ? getResources().getString(R.string.hiad_ad_label_new) : "";
    }

    public ImageSpan Code(Drawable drawable, boolean z10) {
        Bitmap bitmapCode = z.Code(drawable);
        if (bitmapCode == null) {
            ex.V(F, "originImage bitmap is null");
            return null;
        }
        float textSize = getTextSize();
        BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), Bitmap.createScaledBitmap(bitmapCode, Math.round(textSize), Math.round(textSize), false));
        bitmapDrawable.setBounds(0, 0, bitmapDrawable.getIntrinsicWidth(), bitmapDrawable.getIntrinsicHeight());
        return new com.huawei.openalliance.ad.views.b(bitmapDrawable, 2, 0, z10 ? w.V(getContext(), 4.0f) : 0);
    }

    public void Code(AdSource adSource, String str) {
        if (adSource == null) {
            return;
        }
        String strV = ax.V(adSource.Code()) == null ? "" : ax.V(adSource.Code());
        if (str == null) {
            str = "";
        }
        String strD = a9.a.d(strV, str);
        String strV2 = adSource.V();
        if (TextUtils.isEmpty(strV) && TextUtils.isEmpty(strV2)) {
            ex.V(F, "displayTextWithDspInfo, use default adSign");
        } else if (TextUtils.isEmpty(strV) || !TextUtils.isEmpty(strV2)) {
            Code(strD, strV2);
        } else {
            ex.V(F, "displayTextWithDspInfo, use dspNameWithAdSign");
            setText(strD);
        }
    }

    public void Code(a aVar, gb gbVar, AdContentData adContentData, boolean z10) {
        this.S = aVar;
        this.D = adContentData;
        this.C = z10;
        this.I = new WeakReference<>(gbVar);
    }

    public void Code(String str, Drawable drawable) {
        try {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(" ");
            String defaultAdSign = getDefaultAdSign();
            if (TextUtils.isEmpty(str)) {
                str = defaultAdSign;
            }
            boolean z10 = !TextUtils.isEmpty(str);
            spannableStringBuilder.append((CharSequence) str);
            ImageSpan imageSpanCode = Code(drawable, z10);
            if (imageSpanCode != null) {
                spannableStringBuilder.setSpan(imageSpanCode, 0, 1, 33);
            }
            setClick(spannableStringBuilder);
        } catch (Throwable unused) {
            ex.I(F, "setTextWhenImgLoaded error");
        }
    }

    public void Code(String str, String str2) {
        ex.V(F, "loadAndSetDspInfo, start");
        Code(str, this.f20526a);
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("video_download_url", str2);
            com.huawei.openalliance.ad.ipc.g.V(getContext()).Code("checkCachedVideo", jSONObject.toString(), new c(this, str), String.class);
        } catch (Throwable unused) {
            ex.I(F, "loadAndSetDspInfo error");
        }
    }

    public void Code(String str, String str2, String str3) {
        if ((TextUtils.isEmpty(str) && TextUtils.isEmpty(str2)) || TextUtils.isEmpty(str3)) {
            ex.V(F, "dspInfo all empty or logo2Text is empty");
            ex.V(F, "setTextWithDspInfo, use default adSign");
            setClick(new SpannableStringBuilder(getText()));
            return;
        }
        if (str == null) {
            str = "";
        }
        if (str3 == null) {
            str3 = "";
        }
        String strConcat = str.concat(str3);
        if (TextUtils.isEmpty(strConcat) && TextUtils.isEmpty(str2)) {
            ex.V(F, "setTextWithDspInfo, use default adSign");
        } else if (TextUtils.isEmpty(strConcat) || !TextUtils.isEmpty(str2)) {
            Code(strConcat, str2);
        } else {
            ex.V(F, "setTextWithDspInfo, use dspNameWithAdSign");
            setText(strConcat);
        }
    }

    public void V(AdSource adSource, String str) {
        if (adSource != null && !TextUtils.isEmpty(str)) {
            Code(adSource, str);
        } else {
            ex.V(F, "setTextWithDspInfo, use default adSign");
            setClick(new SpannableStringBuilder(getText()));
        }
    }

    public void setAdLabelClickListener(a aVar) {
        ex.V(F, "setAdLabelClickListener %s", aVar);
        this.S = aVar;
    }

    public void setClick(SpannableStringBuilder spannableStringBuilder) {
        if (!this.C && !this.B) {
            setText(spannableStringBuilder);
            return;
        }
        spannableStringBuilder.append(" ");
        setText(Code(new SpannableString(spannableStringBuilder)));
        setOnClickListener(this.f20527b);
    }

    public void setTextForAppDetailView(AdSource adSource) {
        if (adSource == null) {
            ex.V(F, "setTextWithDspInfo, use default adSign");
        } else {
            this.L = false;
            Code(adSource, "");
        }
    }

    public void setTextWhenImgLoadFail(String str) {
        String defaultAdSign = getDefaultAdSign();
        if (TextUtils.isEmpty(str)) {
            str = defaultAdSign;
        }
        if (TextUtils.isEmpty(str) && !this.L) {
            setVisibility(8);
        }
        setText(str);
        setClick(new SpannableStringBuilder(getText()));
    }
}
