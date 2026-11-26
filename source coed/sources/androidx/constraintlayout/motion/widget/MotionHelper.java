package androidx.constraintlayout.motion.widget;

import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintHelper;
import androidx.constraintlayout.widget.ConstraintLayout;
import d0.d;

/* JADX INFO: loaded from: classes.dex */
public class MotionHelper extends ConstraintHelper implements MotionLayout.c {
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2242k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f2243l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View[] f2244m;

    public float getProgress() {
        return this.f2243l;
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21244i);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 1) {
                    this.j = typedArrayObtainStyledAttributes.getBoolean(index, this.j);
                } else if (index == 0) {
                    this.f2242k = typedArrayObtainStyledAttributes.getBoolean(index, this.f2242k);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public void setProgress(float f10) {
        this.f2243l = f10;
        int i10 = 0;
        if (this.f2303b > 0) {
            this.f2244m = h((ConstraintLayout) getParent());
            while (i10 < this.f2303b) {
                View view = this.f2244m[i10];
                i10++;
            }
            return;
        }
        ViewGroup viewGroup = (ViewGroup) getParent();
        int childCount = viewGroup.getChildCount();
        while (i10 < childCount) {
            viewGroup.getChildAt(i10);
            i10++;
        }
    }
}
