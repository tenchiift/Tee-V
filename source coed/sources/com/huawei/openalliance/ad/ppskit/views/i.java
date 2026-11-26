package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.Resources;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class i extends a {
    public i(Context context) {
        super(context);
        boolean zH = ay.h(context);
        Resources resources = context.getResources();
        this.f19566a.a(resources.getDrawable(zH ? R.drawable.hiad_extand_landing_app_down_btn_normal_elderly : R.drawable.hiad_extand_landing_app_down_btn_normal));
        this.f19566a.a(resources.getColor(R.color.hiad_emui_white));
        this.f19567b.a(a(context, zH ? R.drawable.hiad_ppswebview_app_down_btn_processing_elderly : R.drawable.hiad_ppswebview_app_down_btn_processing));
        this.f19567b.a(resources.getColor(R.color.hiad_emui_black));
        this.f19570e.a(resources.getDrawable(zH ? R.drawable.hiad_ppswebview_app_down_btn_installing_elderly : R.drawable.hiad_ppswebview_app_down_btn_installing));
        this.f19570e.a(resources.getColor(R.color.hiad_app_down_installing_text));
        this.f19568c.a(resources.getDrawable(zH ? R.drawable.hiad_linked_app_down_btn_installing_elderly : R.drawable.hiad_linked_app_down_btn_installing));
        this.f19568c.a(resources.getColor(R.color.hiad_emui_white));
    }
}
