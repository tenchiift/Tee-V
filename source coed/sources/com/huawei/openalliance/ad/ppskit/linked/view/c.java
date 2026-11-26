package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import com.huawei.openalliance.ad.ppskit.s;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected a f16640a = new a();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        protected Drawable f16641a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        protected int f16642b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        protected int f16643c = 12;

        public Drawable a() {
            return this.f16641a;
        }

        public void a(int i10) {
            this.f16642b = i10;
        }

        public void a(Drawable drawable) {
            this.f16641a = drawable;
        }

        public int b() {
            return this.f16642b;
        }

        public void b(int i10) {
            this.f16643c = i10;
        }

        public int c() {
            return this.f16643c;
        }
    }

    public c(Context context) {
        a aVar;
        Resources resources;
        int i10;
        if (s.a(context).f()) {
            aVar = this.f16640a;
            resources = context.getResources();
            i10 = R.drawable.hiad_extand_landing_app_down_btn_normal_hm;
        } else {
            aVar = this.f16640a;
            resources = context.getResources();
            i10 = R.drawable.hiad_extand_landing_app_down_btn_normal;
        }
        aVar.f16641a = resources.getDrawable(i10);
        this.f16640a.f16642b = context.getResources().getColor(R.color.hiad_emui_white);
    }

    public a a() {
        return this.f16640a;
    }

    public void a(a aVar) {
        this.f16640a = aVar;
    }
}
