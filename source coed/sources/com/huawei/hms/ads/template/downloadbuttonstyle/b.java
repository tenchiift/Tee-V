package com.huawei.hms.ads.template.downloadbuttonstyle;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.views.AppDownloadButton;

/* JADX INFO: loaded from: classes3.dex */
public class b extends com.huawei.hms.ads.template.downloadbuttonstyle.a {
    protected int I;
    protected int Z;

    public static class a extends com.huawei.openalliance.ad.views.c {
        public a(Context context, int i10) {
            super(context);
            Resources resources = context.getResources();
            com.huawei.openalliance.ad.views.a.C0185a c0185a = this.V;
            int i11 = R.drawable.hiad_native_tpt_list_page_btn;
            c0185a.Code(resources.getDrawable(i11));
            this.V.V(i10);
            this.V.Code(resources.getColor(R.color.hiad_down_btn_normal));
            this.I.Code(resources.getDrawable(i11));
            this.I.V(i10);
            this.I.Code(resources.getColor(R.color.hiad_down_btn_process));
            this.Z.Code(resources.getDrawable(i11));
            this.Z.V(i10);
            this.Z.Code(resources.getColor(R.color.hiad_down_btn_installing));
        }
    }

    public b(Context context, AppDownloadButton appDownloadButton) {
        super(context, appDownloadButton);
        this.I = (int) context.getResources().getDimension(R.dimen.hiad_12_dp);
        this.Z = (int) context.getResources().getDimension(R.dimen.hiad_6_dp);
    }

    @Override // com.huawei.hms.ads.template.downloadbuttonstyle.a
    public void Code() {
        this.V.setAppDownloadButtonStyle(new a(this.Code, this.I));
    }

    @Override // com.huawei.hms.ads.template.downloadbuttonstyle.a
    public void Code(String str) {
        this.V.setMinWidth((int) this.Code.getResources().getDimension(R.dimen.hiad_64_dp));
        this.V.setPadding(0, 0, 0, this.Z);
        this.V.setMaxWidth((int) this.Code.getResources().getDimension(R.dimen.hiad_144_dp));
        this.V.setFontFamily(w.cW);
        this.V.setTextSize(this.I);
        this.V.setTextColor(this.Code.getResources().getColor(R.color.hiad_down_btn_normal));
        this.V.setBackground(this.Code.getResources().getDrawable(R.drawable.hiad_native_tpt_list_page_btn));
        if (TextUtils.isEmpty(str)) {
            this.V.setText(this.Code.getString(R.string.hiad_detail));
        } else {
            this.V.setText(str);
        }
    }

    @Override // com.huawei.hms.ads.template.downloadbuttonstyle.a
    public void V(Context context) {
        this.V.setMinWidth((int) context.getResources().getDimension(R.dimen.hiad_64_dp));
        this.V.setPadding(0, 0, 0, this.Z);
        this.V.setMaxWidth((int) context.getResources().getDimension(R.dimen.hiad_144_dp));
        this.V.setFontFamily(w.cW);
        this.V.setTextSize(this.I);
        this.V.setVisibility(0);
    }
}
