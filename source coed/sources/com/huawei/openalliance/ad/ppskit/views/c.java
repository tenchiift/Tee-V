package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class c extends a {
    public c(Context context) {
        super(context);
        boolean zH = ay.h(context);
        this.f19566a.a(context.getResources().getDrawable(zH ? R.drawable.hiad_extand_landing_app_down_btn_normal_elderly : R.drawable.hiad_extand_landing_app_down_btn_normal));
        this.f19566a.a(context.getResources().getColor(R.color.hiad_emui_white));
        this.f19567b.a(a(context, zH ? R.drawable.hiad_extand_app_down_btn_processing_elderly : R.drawable.hiad_extand_app_down_btn_processing));
        this.f19567b.a(context.getResources().getColor(R.color.hiad_emui_black));
        this.f19570e.a(context.getResources().getDrawable(zH ? R.drawable.hiad_extand_app_down_btn_installing_elderly : R.drawable.hiad_extand_app_down_btn_installing));
        this.f19570e.a(context.getResources().getColor(R.color.hiad_app_down_installing_text));
        this.f19568c.a(context.getResources().getDrawable(zH ? R.drawable.hiad_linked_app_down_btn_installing_elderly : R.drawable.hiad_linked_app_down_btn_installing));
        this.f19568c.a(context.getResources().getColor(R.color.hiad_emui_white));
    }
}
