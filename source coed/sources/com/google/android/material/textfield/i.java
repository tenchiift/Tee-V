package com.google.android.material.textfield;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public class i extends l9.h {
    public static final /* synthetic */ int I = 0;
    public a H;

    public static final class a extends l9.h.c {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public final RectF f12211r;

        public a(a aVar) {
            super(aVar);
            this.f12211r = aVar.f12211r;
        }

        public a(l9.k kVar, RectF rectF) {
            super(kVar);
            this.f12211r = rectF;
        }

        @Override // l9.h.c, android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            b bVar = new b(this);
            bVar.H = this;
            bVar.invalidateSelf();
            return bVar;
        }
    }

    public static class b extends i {
        @Override // l9.h
        public final void g(Canvas canvas) {
            if (this.H.f12211r.isEmpty()) {
                super.g(canvas);
                return;
            }
            canvas.save();
            if (Build.VERSION.SDK_INT >= 26) {
                canvas.clipOutRect(this.H.f12211r);
            } else {
                canvas.clipRect(this.H.f12211r, Region.Op.DIFFERENCE);
            }
            super.g(canvas);
            canvas.restore();
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final Drawable mutate() {
        this.H = new a(this.H);
        return this;
    }

    public final void u(float f10, float f11, float f12, float f13) {
        RectF rectF = this.H.f12211r;
        if (f10 == rectF.left && f11 == rectF.top && f12 == rectF.right && f13 == rectF.bottom) {
            return;
        }
        rectF.set(f10, f11, f12, f13);
        invalidateSelf();
    }
}
