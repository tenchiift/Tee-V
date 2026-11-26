package m0;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class g extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f28010a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Drawable.ConstantState f28011b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f28012c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public PorterDuff.Mode f28013d;

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final int getChangingConfigurations() {
        int i10 = this.f28010a;
        Drawable.ConstantState constantState = this.f28011b;
        return i10 | (constantState != null ? constantState.getChangingConfigurations() : 0);
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        return newDrawable(null);
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources) {
        f fVar = new f();
        fVar.f28006d = this;
        Drawable.ConstantState constantState = this.f28011b;
        if (constantState != null) {
            fVar.b(constantState.newDrawable(resources));
        }
        f.f();
        return fVar;
    }
}
