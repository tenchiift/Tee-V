package com.huawei.openalliance.ad.ppskit;

import android.graphics.drawable.Drawable;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class yy implements ch {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20277a = "AppDetailOIDL";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PPSRewardView f20278b;

    public yy(PPSRewardView pPSRewardView) {
        this.f20278b = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
    public void a() {
        lw.b(f20277a, "get icon failed");
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
    public void a(String str, final Drawable drawable) {
        if (drawable != null) {
            final Drawable drawableA = com.huawei.openalliance.ad.ppskit.utils.bi.a(this.f20278b.getContext(), drawable, 5.0f, 8.0f);
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.yy.1
                @Override // java.lang.Runnable
                public void run() {
                    yy.this.f20278b.getAppDetailView().setAppIconImageDrawable(drawable);
                    if (yy.this.f20278b.getRewardappDetailtemplate() != null) {
                        yy.this.f20278b.getRewardappDetailtemplate().setAppIconImageDrawable(drawable);
                    }
                    if (!(drawable instanceof jk) && yy.this.f20278b.getRewardView() != null && drawableA != null && yy.this.f20278b.getmInsreTemplate() != 3) {
                        yy.this.f20278b.getRewardView().setBackground(drawableA);
                        View viewD = Cdo.d(yy.this.f20278b.getContext());
                        if (viewD != null) {
                            yy.this.f20278b.getRewardView().addView(viewD, 0);
                        }
                    }
                    lw.a(yy.f20277a, "get icon suucess");
                }
            });
        }
    }
}
