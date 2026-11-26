package androidx.constraintlayout.helper.widget;

import a0.h;
import a0.j;
import a0.o;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import androidx.constraintlayout.widget.VirtualLayout;
import d0.d;

/* JADX INFO: loaded from: classes.dex */
public class Flow extends VirtualLayout {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public j f2214l;

    public Flow(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        this.f2214l = new j();
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21237b);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 0) {
                    this.f2214l.W0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 1) {
                    j jVar = this.f2214l;
                    int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                    jVar.f129t0 = dimensionPixelSize;
                    jVar.f130u0 = dimensionPixelSize;
                    jVar.f131v0 = dimensionPixelSize;
                    jVar.f132w0 = dimensionPixelSize;
                } else if (index == 18) {
                    j jVar2 = this.f2214l;
                    int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                    jVar2.f131v0 = dimensionPixelSize2;
                    jVar2.f133x0 = dimensionPixelSize2;
                    jVar2.f134y0 = dimensionPixelSize2;
                } else if (index == 19) {
                    this.f2214l.f132w0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 2) {
                    this.f2214l.f133x0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 3) {
                    this.f2214l.f129t0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 4) {
                    this.f2214l.f134y0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 5) {
                    this.f2214l.f130u0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 54) {
                    this.f2214l.U0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 44) {
                    this.f2214l.E0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 53) {
                    this.f2214l.F0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 38) {
                    this.f2214l.G0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 46) {
                    this.f2214l.I0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 40) {
                    this.f2214l.H0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 48) {
                    this.f2214l.J0 = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 42) {
                    this.f2214l.K0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 37) {
                    this.f2214l.M0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 45) {
                    this.f2214l.O0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 39) {
                    this.f2214l.N0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 47) {
                    this.f2214l.P0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 51) {
                    this.f2214l.L0 = typedArrayObtainStyledAttributes.getFloat(index, 0.5f);
                } else if (index == 41) {
                    this.f2214l.S0 = typedArrayObtainStyledAttributes.getInt(index, 2);
                } else if (index == 50) {
                    this.f2214l.T0 = typedArrayObtainStyledAttributes.getInt(index, 2);
                } else if (index == 43) {
                    this.f2214l.Q0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 52) {
                    this.f2214l.R0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                } else if (index == 49) {
                    this.f2214l.V0 = typedArrayObtainStyledAttributes.getInt(index, -1);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f2305d = this.f2214l;
        m();
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void j(h hVar, boolean z10) {
        j jVar = this.f2214l;
        int i10 = jVar.f131v0;
        if (i10 > 0 || jVar.f132w0 > 0) {
            if (z10) {
                jVar.f133x0 = jVar.f132w0;
                jVar.f134y0 = i10;
            } else {
                jVar.f133x0 = i10;
                jVar.f134y0 = jVar.f132w0;
            }
        }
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
        n(this.f2214l, i10, i11);
    }

    public void setFirstHorizontalBias(float f10) {
        this.f2214l.M0 = f10;
        requestLayout();
    }

    public void setFirstHorizontalStyle(int i10) {
        this.f2214l.G0 = i10;
        requestLayout();
    }

    public void setFirstVerticalBias(float f10) {
        this.f2214l.N0 = f10;
        requestLayout();
    }

    public void setFirstVerticalStyle(int i10) {
        this.f2214l.H0 = i10;
        requestLayout();
    }

    public void setHorizontalAlign(int i10) {
        this.f2214l.S0 = i10;
        requestLayout();
    }

    public void setHorizontalBias(float f10) {
        this.f2214l.K0 = f10;
        requestLayout();
    }

    public void setHorizontalGap(int i10) {
        this.f2214l.Q0 = i10;
        requestLayout();
    }

    public void setHorizontalStyle(int i10) {
        this.f2214l.E0 = i10;
        requestLayout();
    }

    public void setLastHorizontalBias(float f10) {
        this.f2214l.O0 = f10;
        requestLayout();
    }

    public void setLastHorizontalStyle(int i10) {
        this.f2214l.I0 = i10;
        requestLayout();
    }

    public void setLastVerticalBias(float f10) {
        this.f2214l.P0 = f10;
        requestLayout();
    }

    public void setLastVerticalStyle(int i10) {
        this.f2214l.J0 = i10;
        requestLayout();
    }

    public void setMaxElementsWrap(int i10) {
        this.f2214l.V0 = i10;
        requestLayout();
    }

    public void setOrientation(int i10) {
        this.f2214l.W0 = i10;
        requestLayout();
    }

    public void setPadding(int i10) {
        j jVar = this.f2214l;
        jVar.f129t0 = i10;
        jVar.f130u0 = i10;
        jVar.f131v0 = i10;
        jVar.f132w0 = i10;
        requestLayout();
    }

    public void setPaddingBottom(int i10) {
        this.f2214l.f130u0 = i10;
        requestLayout();
    }

    public void setPaddingLeft(int i10) {
        this.f2214l.f133x0 = i10;
        requestLayout();
    }

    public void setPaddingRight(int i10) {
        this.f2214l.f134y0 = i10;
        requestLayout();
    }

    public void setPaddingTop(int i10) {
        this.f2214l.f129t0 = i10;
        requestLayout();
    }

    public void setVerticalAlign(int i10) {
        this.f2214l.T0 = i10;
        requestLayout();
    }

    public void setVerticalBias(float f10) {
        this.f2214l.L0 = f10;
        requestLayout();
    }

    public void setVerticalGap(int i10) {
        this.f2214l.R0 = i10;
        requestLayout();
    }

    public void setVerticalStyle(int i10) {
        this.f2214l.F0 = i10;
        requestLayout();
    }

    public void setWrapMode(int i10) {
        this.f2214l.U0 = i10;
        requestLayout();
    }
}
