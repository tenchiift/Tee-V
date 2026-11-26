package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class j extends a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f19679f = "ExtandAppDownloadButtonStyleHm";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f19680g = 20;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f19681h = 18;

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public j(Context context) {
        a.C0174a c0174a;
        Drawable drawableA;
        super(context);
        boolean zH = ay.h(context);
        Resources resources = context.getResources();
        this.f19566a.a(resources.getDrawable(zH ? R.drawable.hiad_extand_landing_app_down_btn_normal_hm_elderly : R.drawable.hiad_extand_landing_app_down_btn_normal_hm));
        this.f19566a.a(resources.getColor(R.color.hiad_emui_white));
        LayerDrawable layerDrawable = (LayerDrawable) a(context, zH ? R.drawable.hiad_ppswebview_app_down_btn_processing_hm_elderly : R.drawable.hiad_ppswebview_app_down_btn_processing_hm);
        Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(android.R.id.progress);
        if (drawableFindDrawableByLayerId instanceof ClipDrawable) {
            h hVar = new h(drawableFindDrawableByLayerId, 17, 1);
            layerDrawable.mutate();
            layerDrawable.setDrawableByLayerId(android.R.id.progress, hVar);
            drawableA = layerDrawable;
            c0174a = this.f19567b;
        } else {
            lw.c("ExtandAppDownloadButtonStyleHm", "not clipDrawable");
            int i10 = zH ? R.drawable.hiad_extand_app_down_btn_processing_elderly : R.drawable.hiad_extand_app_down_btn_processing;
            a.C0174a c0174a2 = this.f19567b;
            drawableA = a(context, i10);
            c0174a = c0174a2;
        }
        c0174a.a(drawableA);
        this.f19567b.a(resources.getColor(R.color.hiad_emui_black));
        LayerDrawable layerDrawable2 = (LayerDrawable) a(context, zH ? R.drawable.hiad_ppswebview_app_down_btn_installing_hm_elderly : R.drawable.hiad_ppswebview_app_down_btn_installing_hm);
        boolean z10 = layerDrawable2.findDrawableByLayerId(android.R.id.progress) instanceof ClipDrawable;
        int i11 = R.drawable.hiad_ppswebview_app_down_btn_installing;
        if (z10) {
            f fVar = new f(ay.a(context, zH ? 20 : 18));
            layerDrawable2.mutate();
            layerDrawable2.setDrawableByLayerId(android.R.id.progress, fVar);
            this.f19570e.a(layerDrawable2);
            fVar.a();
        } else {
            lw.c("ExtandAppDownloadButtonStyleHm", "not clipDrawable");
            this.f19570e.a(a(context, zH ? R.drawable.hiad_ppswebview_app_down_btn_installing_elderly : R.drawable.hiad_ppswebview_app_down_btn_installing));
        }
        this.f19570e.a(resources.getColor(R.color.hiad_emui_white));
        this.f19568c.a(resources.getDrawable(zH ? R.drawable.hiad_ppswebview_app_down_btn_installing_elderly : i11));
        this.f19568c.a(resources.getColor(R.color.hiad_emui_white));
    }
}
