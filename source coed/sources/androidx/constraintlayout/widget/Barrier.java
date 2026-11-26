package androidx.constraintlayout.widget;

import a0.h;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import d0.d;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class Barrier extends ConstraintHelper {
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f2300k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a0.b f2301l;

    public Barrier(Context context) {
        super(context);
        this.f2302a = new int[32];
        this.f2306e = false;
        this.f2309h = null;
        this.f2310i = new HashMap<>();
        this.f2304c = context;
        i(null);
        super.setVisibility(8);
    }

    public boolean getAllowsGoneWidget() {
        return this.f2301l.f8u0;
    }

    public int getMargin() {
        return this.f2301l.f9v0;
    }

    public int getType() {
        return this.j;
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        this.f2301l = new a0.b();
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21237b);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 26) {
                    setType(typedArrayObtainStyledAttributes.getInt(index, 0));
                } else if (index == 25) {
                    this.f2301l.f8u0 = typedArrayObtainStyledAttributes.getBoolean(index, true);
                } else if (index == 27) {
                    this.f2301l.f9v0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f2305d = this.f2301l;
        m();
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void j(h hVar, boolean z10) {
        int i10 = this.j;
        this.f2300k = i10;
        if (z10) {
            if (i10 == 5) {
                this.f2300k = 1;
            } else if (i10 == 6) {
                this.f2300k = 0;
            }
        } else if (i10 == 5) {
            this.f2300k = 0;
        } else if (i10 == 6) {
            this.f2300k = 1;
        }
        if (hVar instanceof a0.b) {
            ((a0.b) hVar).f7t0 = this.f2300k;
        }
    }

    public void setAllowsGoneWidget(boolean z10) {
        this.f2301l.f8u0 = z10;
    }

    public void setDpMargin(int i10) {
        this.f2301l.f9v0 = (int) ((i10 * getResources().getDisplayMetrics().density) + 0.5f);
    }

    public void setMargin(int i10) {
        this.f2301l.f9v0 = i10;
    }

    public void setType(int i10) {
        this.j = i10;
    }
}
