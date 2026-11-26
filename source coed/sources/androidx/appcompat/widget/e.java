package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.CompoundButton;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CompoundButton f2019a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f2020b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PorterDuff.Mode f2021c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2022d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2023e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f2024f;

    public e(CompoundButton compoundButton) {
        this.f2019a = compoundButton;
    }

    public final void a() {
        CompoundButton compoundButton = this.f2019a;
        Drawable drawableA = w0.b.a(compoundButton);
        if (drawableA != null) {
            if (this.f2022d || this.f2023e) {
                Drawable drawableMutate = m0.a.g(drawableA).mutate();
                if (this.f2022d) {
                    drawableMutate.setTintList(this.f2020b);
                }
                if (this.f2023e) {
                    drawableMutate.setTintMode(this.f2021c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(compoundButton.getDrawableState());
                }
                compoundButton.setButtonDrawable(drawableMutate);
            }
        }
    }

    public final void b(AttributeSet attributeSet, int i10) {
        int resourceId;
        int resourceId2;
        CompoundButton compoundButton = this.f2019a;
        Context context = compoundButton.getContext();
        int[] iArr = i.a.f24168m;
        q0 q0VarE = q0.e(context, attributeSet, iArr, i10);
        TypedArray typedArray = q0VarE.f2114b;
        t0.i0.p(compoundButton, compoundButton.getContext(), iArr, attributeSet, q0VarE.f2114b, i10);
        try {
            if (typedArray.hasValue(1) && (resourceId2 = typedArray.getResourceId(1, 0)) != 0) {
                try {
                    compoundButton.setButtonDrawable(cc.f.d(resourceId2, compoundButton.getContext()));
                } catch (Resources.NotFoundException unused) {
                    if (typedArray.hasValue(0)) {
                        compoundButton.setButtonDrawable(cc.f.d(resourceId, compoundButton.getContext()));
                    }
                }
            } else if (typedArray.hasValue(0) && (resourceId = typedArray.getResourceId(0, 0)) != 0) {
                compoundButton.setButtonDrawable(cc.f.d(resourceId, compoundButton.getContext()));
            }
            if (typedArray.hasValue(2)) {
                compoundButton.setButtonTintList(q0VarE.a(2));
            }
            if (typedArray.hasValue(3)) {
                compoundButton.setButtonTintMode(b0.c(typedArray.getInt(3, -1), null));
            }
        } finally {
            q0VarE.f();
        }
    }
}
