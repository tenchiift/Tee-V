package androidx.constraintlayout.helper.widget;

import a0.n;
import a0.o;
import android.annotation.SuppressLint;
import android.util.AttributeSet;
import android.view.View;
import androidx.constraintlayout.widget.VirtualLayout;

/* JADX INFO: loaded from: classes.dex */
public class MotionPlaceholder extends VirtualLayout {
    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        this.f2305d = new n();
        m();
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout
    public final void n(o oVar, int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int size2 = View.MeasureSpec.getSize(i11);
        if (oVar == null) {
            setMeasuredDimension(0, 0);
        } else {
            oVar.T(mode, size, mode2, size2);
            setMeasuredDimension(oVar.A0, oVar.B0);
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper, android.view.View
    @SuppressLint({"WrongCall"})
    public final void onMeasure(int i10, int i11) {
        n(null, i10, i11);
    }
}
