package j3;

import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import androidx.lifecycle.d;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c, d, b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25514a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f25515b;

    public a(ImageView imageView) {
        this.f25515b = imageView;
    }

    @Override // androidx.lifecycle.d
    public final void b() {
        this.f25514a = false;
        k();
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void c() {
    }

    @Override // j3.b
    public final void d(Drawable drawable) {
        l(drawable);
    }

    @Override // j3.b
    public final void e(Drawable drawable) {
        l(drawable);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof a) {
            return l.a(this.f25515b, ((a) obj).f25515b);
        }
        return false;
    }

    @Override // j3.c
    public final ImageView f() {
        return this.f25515b;
    }

    @Override // j3.b
    public final void h(Drawable drawable) {
        l(drawable);
    }

    public final int hashCode() {
        return this.f25515b.hashCode();
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void i() {
    }

    public final Drawable j() {
        return this.f25515b.getDrawable();
    }

    public final void k() {
        Object drawable = this.f25515b.getDrawable();
        Animatable animatable = drawable instanceof Animatable ? (Animatable) drawable : null;
        if (animatable == null) {
            return;
        }
        if (this.f25514a) {
            animatable.start();
        } else {
            animatable.stop();
        }
    }

    public final void l(Drawable drawable) {
        ImageView imageView = this.f25515b;
        Object drawable2 = imageView.getDrawable();
        Animatable animatable = drawable2 instanceof Animatable ? (Animatable) drawable2 : null;
        if (animatable != null) {
            animatable.stop();
        }
        imageView.setImageDrawable(drawable);
        k();
    }

    @Override // androidx.lifecycle.d
    public final void onStart() {
        this.f25514a = true;
        k();
    }
}
