package m0;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public class e extends Drawable implements Drawable.Callback, d, c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final PorterDuff.Mode f28002g = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f28003a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public PorterDuff.Mode f28004b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f28005c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public g f28006d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f28007e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f28008f;

    @Override // m0.d
    public final Drawable a() {
        return this.f28008f;
    }

    @Override // m0.d
    public final void b(Drawable drawable) {
        Drawable drawable2 = this.f28008f;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f28008f = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            setVisible(drawable.isVisible(), true);
            setState(drawable.getState());
            setLevel(drawable.getLevel());
            setBounds(drawable.getBounds());
            g gVar = this.f28006d;
            if (gVar != null) {
                gVar.f28011b = drawable.getConstantState();
            }
        }
        invalidateSelf();
    }

    public boolean c() {
        throw null;
    }

    public final g d() {
        g gVar = this.f28006d;
        g gVar2 = new g();
        gVar2.f28012c = null;
        gVar2.f28013d = f28002g;
        if (gVar != null) {
            gVar2.f28010a = gVar.f28010a;
            gVar2.f28011b = gVar.f28011b;
            gVar2.f28012c = gVar.f28012c;
            gVar2.f28013d = gVar.f28013d;
        }
        return gVar2;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        this.f28008f.draw(canvas);
    }

    public final boolean e(int[] iArr) {
        if (c()) {
            g gVar = this.f28006d;
            ColorStateList colorStateList = gVar.f28012c;
            PorterDuff.Mode mode = gVar.f28013d;
            if (colorStateList == null || mode == null) {
                this.f28005c = false;
                clearColorFilter();
                return false;
            }
            int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
            if (!this.f28005c || colorForState != this.f28003a || mode != this.f28004b) {
                setColorFilter(colorForState, mode);
                this.f28003a = colorForState;
                this.f28004b = mode;
                this.f28005c = true;
                return true;
            }
        }
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        int changingConfigurations = super.getChangingConfigurations();
        g gVar = this.f28006d;
        return changingConfigurations | (gVar != null ? gVar.getChangingConfigurations() : 0) | this.f28008f.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        g gVar = this.f28006d;
        if (gVar == null || gVar.f28011b == null) {
            return null;
        }
        gVar.f28010a = getChangingConfigurations();
        return this.f28006d;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable getCurrent() {
        return this.f28008f.getCurrent();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f28008f.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f28008f.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getLayoutDirection() {
        return a.b(this.f28008f);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getMinimumHeight() {
        return this.f28008f.getMinimumHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getMinimumWidth() {
        return this.f28008f.getMinimumWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return this.f28008f.getOpacity();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean getPadding(Rect rect) {
        return this.f28008f.getPadding(rect);
    }

    @Override // android.graphics.drawable.Drawable
    public final int[] getState() {
        return this.f28008f.getState();
    }

    @Override // android.graphics.drawable.Drawable
    public final Region getTransparentRegion() {
        return this.f28008f.getTransparentRegion();
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        return this.f28008f.isAutoMirrored();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        g gVar;
        ColorStateList colorStateList = (!c() || (gVar = this.f28006d) == null) ? null : gVar.f28012c;
        return (colorStateList != null && colorStateList.isStateful()) || this.f28008f.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final void jumpToCurrentState() {
        this.f28008f.jumpToCurrentState();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        if (!this.f28007e && super.mutate() == this) {
            this.f28006d = d();
            Drawable drawable = this.f28008f;
            if (drawable != null) {
                drawable.mutate();
            }
            g gVar = this.f28006d;
            if (gVar != null) {
                Drawable drawable2 = this.f28008f;
                gVar.f28011b = drawable2 != null ? drawable2.getConstantState() : null;
            }
            this.f28007e = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f28008f;
        if (drawable != null) {
            drawable.setBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLayoutDirectionChanged(int i10) {
        return a.c(this.f28008f, i10);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i10) {
        return this.f28008f.setLevel(i10);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        scheduleSelf(runnable, j);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        this.f28008f.setAlpha(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z10) {
        this.f28008f.setAutoMirrored(z10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setChangingConfigurations(int i10) {
        this.f28008f.setChangingConfigurations(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f28008f.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setDither(boolean z10) {
        this.f28008f.setDither(z10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setFilterBitmap(boolean z10) {
        this.f28008f.setFilterBitmap(z10);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setState(int[] iArr) {
        return e(iArr) || this.f28008f.setState(iArr);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTint(int i10) {
        setTintList(ColorStateList.valueOf(i10));
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(ColorStateList colorStateList) {
        this.f28006d.f28012c = colorStateList;
        e(this.f28008f.getState());
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(PorterDuff.Mode mode) {
        this.f28006d.f28013d = mode;
        e(this.f28008f.getState());
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        return super.setVisible(z10, z11) || this.f28008f.setVisible(z10, z11);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        unscheduleSelf(runnable);
    }
}
