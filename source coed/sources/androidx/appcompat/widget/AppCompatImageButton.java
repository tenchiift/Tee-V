package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.widget.ImageButton;
import android.widget.ImageView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatImageButton extends ImageButton {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f1802a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f1803b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1804c;

    public AppCompatImageButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.imageButtonStyle);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatImageButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        n0.a(context);
        this.f1804c = false;
        l0.a(getContext(), this);
        c cVar = new c(this);
        this.f1802a = cVar;
        cVar.d(attributeSet, i10);
        j jVar = new j(this);
        this.f1803b = jVar;
        jVar.b(attributeSet, i10);
    }

    @Override // android.widget.ImageView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        c cVar = this.f1802a;
        if (cVar != null) {
            cVar.a();
        }
        j jVar = this.f1803b;
        if (jVar != null) {
            jVar.a();
        }
    }

    public ColorStateList getSupportBackgroundTintList() {
        c cVar = this.f1802a;
        if (cVar != null) {
            return cVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        c cVar = this.f1802a;
        if (cVar != null) {
            return cVar.c();
        }
        return null;
    }

    public ColorStateList getSupportImageTintList() {
        o0 o0Var;
        j jVar = this.f1803b;
        if (jVar == null || (o0Var = jVar.f2078b) == null) {
            return null;
        }
        return o0Var.f2107a;
    }

    public PorterDuff.Mode getSupportImageTintMode() {
        o0 o0Var;
        j jVar = this.f1803b;
        if (jVar == null || (o0Var = jVar.f2078b) == null) {
            return null;
        }
        return o0Var.f2108b;
    }

    @Override // android.widget.ImageView, android.view.View
    public final boolean hasOverlappingRendering() {
        return !(this.f1803b.f2077a.getBackground() instanceof RippleDrawable) && super.hasOverlappingRendering();
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        c cVar = this.f1802a;
        if (cVar != null) {
            cVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i10) {
        super.setBackgroundResource(i10);
        c cVar = this.f1802a;
        if (cVar != null) {
            cVar.f(i10);
        }
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        super.setImageBitmap(bitmap);
        j jVar = this.f1803b;
        if (jVar != null) {
            jVar.a();
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        j jVar = this.f1803b;
        if (jVar != null && drawable != null && !this.f1804c) {
            jVar.f2080d = drawable.getLevel();
        }
        super.setImageDrawable(drawable);
        if (jVar != null) {
            jVar.a();
            if (this.f1804c) {
                return;
            }
            ImageView imageView = jVar.f2077a;
            if (imageView.getDrawable() != null) {
                imageView.getDrawable().setLevel(jVar.f2080d);
            }
        }
    }

    @Override // android.widget.ImageView
    public void setImageLevel(int i10) {
        super.setImageLevel(i10);
        this.f1804c = true;
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i10) {
        j jVar = this.f1803b;
        ImageView imageView = jVar.f2077a;
        if (i10 != 0) {
            Drawable drawableD = cc.f.d(i10, imageView.getContext());
            if (drawableD != null) {
                b0.a(drawableD);
            }
            imageView.setImageDrawable(drawableD);
        } else {
            imageView.setImageDrawable(null);
        }
        jVar.a();
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        super.setImageURI(uri);
        j jVar = this.f1803b;
        if (jVar != null) {
            jVar.a();
        }
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        c cVar = this.f1802a;
        if (cVar != null) {
            cVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        c cVar = this.f1802a;
        if (cVar != null) {
            cVar.i(mode);
        }
    }

    public void setSupportImageTintList(ColorStateList colorStateList) {
        j jVar = this.f1803b;
        if (jVar != null) {
            if (jVar.f2078b == null) {
                jVar.f2078b = new o0();
            }
            o0 o0Var = jVar.f2078b;
            o0Var.f2107a = colorStateList;
            o0Var.f2110d = true;
            jVar.a();
        }
    }

    public void setSupportImageTintMode(PorterDuff.Mode mode) {
        j jVar = this.f1803b;
        if (jVar != null) {
            if (jVar.f2078b == null) {
                jVar.f2078b = new o0();
            }
            o0 o0Var = jVar.f2078b;
            o0Var.f2108b = mode;
            o0Var.f2109c = true;
            jVar.a();
        }
    }
}
