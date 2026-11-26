package androidx.appcompat.widget;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AppCompatCheckedTextView f2002a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f2003b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PorterDuff.Mode f2004c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2005d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2006e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f2007f;

    public d(AppCompatCheckedTextView appCompatCheckedTextView) {
        this.f2002a = appCompatCheckedTextView;
    }

    public final void a() {
        AppCompatCheckedTextView appCompatCheckedTextView = this.f2002a;
        Drawable checkMarkDrawable = appCompatCheckedTextView.getCheckMarkDrawable();
        if (checkMarkDrawable != null) {
            if (this.f2005d || this.f2006e) {
                Drawable drawableMutate = m0.a.g(checkMarkDrawable).mutate();
                if (this.f2005d) {
                    drawableMutate.setTintList(this.f2003b);
                }
                if (this.f2006e) {
                    drawableMutate.setTintMode(this.f2004c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(appCompatCheckedTextView.getDrawableState());
                }
                appCompatCheckedTextView.setCheckMarkDrawable(drawableMutate);
            }
        }
    }
}
