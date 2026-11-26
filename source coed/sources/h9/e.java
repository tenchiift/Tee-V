package h9;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.graphics.ColorFilter;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.util.Property;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class e extends Drawable implements Animatable {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f23858f = new a(Float.class, "growFraction");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ObjectAnimator f23859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ObjectAnimator f23860b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ArrayList f23861c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f23862d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23863e;

    public class a extends Property<e, Float> {
        @Override // android.util.Property
        public final Float get(e eVar) {
            eVar.getClass();
            throw null;
        }

        @Override // android.util.Property
        public final void set(e eVar, Float f10) {
            e eVar2 = eVar;
            float fFloatValue = f10.floatValue();
            if (eVar2.f23862d != fFloatValue) {
                eVar2.f23862d = fFloatValue;
                eVar2.invalidateSelf();
            }
        }
    }

    public boolean b(boolean z10) {
        ObjectAnimator objectAnimator = this.f23859a;
        a aVar = f23858f;
        if (objectAnimator == null) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, aVar, 0.0f, 1.0f);
            this.f23859a = objectAnimatorOfFloat;
            objectAnimatorOfFloat.setDuration(500L);
            this.f23859a.setInterpolator(o8.a.f29733b);
            ObjectAnimator objectAnimator2 = this.f23859a;
            if (objectAnimator2 != null && objectAnimator2.isRunning()) {
                throw new IllegalArgumentException("Cannot set showAnimator while the current showAnimator is running.");
            }
            this.f23859a = objectAnimator2;
            objectAnimator2.addListener(new c());
        }
        int i10 = 0;
        if (this.f23860b == null) {
            ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this, aVar, 1.0f, 0.0f);
            this.f23860b = objectAnimatorOfFloat2;
            objectAnimatorOfFloat2.setDuration(500L);
            this.f23860b.setInterpolator(o8.a.f29733b);
            ObjectAnimator objectAnimator3 = this.f23860b;
            if (objectAnimator3 != null && objectAnimator3.isRunning()) {
                throw new IllegalArgumentException("Cannot set hideAnimator while the current hideAnimator is running.");
            }
            this.f23860b = objectAnimator3;
            objectAnimator3.addListener(new d(this, i10));
        }
        if (!isVisible() && !z10) {
            return false;
        }
        ObjectAnimator objectAnimator4 = z10 ? this.f23859a : this.f23860b;
        ObjectAnimator objectAnimator5 = z10 ? this.f23860b : this.f23859a;
        if (objectAnimator5.isRunning()) {
            new ValueAnimator[]{objectAnimator5}[0].cancel();
        }
        if (objectAnimator4.isRunning()) {
            objectAnimator4.end();
        } else {
            new ValueAnimator[]{objectAnimator4}[0].end();
        }
        return super.setVisible(z10, false);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f23863e;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        ObjectAnimator objectAnimator = this.f23859a;
        if (objectAnimator != null && objectAnimator.isRunning()) {
            return true;
        }
        ObjectAnimator objectAnimator2 = this.f23860b;
        return objectAnimator2 != null && objectAnimator2.isRunning();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        this.f23863e = i10;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        throw null;
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        b(true);
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        b(false);
    }
}
