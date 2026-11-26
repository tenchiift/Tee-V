package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.ih;
import com.huawei.hms.ads.jw;
import com.huawei.hms.ads.splash.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSImageView extends PPSBaseView implements jw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private ImageView f20525a;

    public PPSImageView(Context context) {
        super(context);
        Code(context);
        this.B = new ih(context, this);
    }

    private void Code(Context context) {
        View.inflate(context, R.layout.hiad_view_image_ad, this);
        this.f20525a = (ImageView) findViewById(R.id.iv_ad_content);
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public boolean C() {
        return true;
    }

    @Override // com.huawei.hms.ads.jw
    public void Code(Drawable drawable) {
        ex.V("PPSImageView", "onAdImageLoaded - set image to view");
        this.f20525a.setImageDrawable(drawable);
        this.B.Code(this.F);
    }
}
