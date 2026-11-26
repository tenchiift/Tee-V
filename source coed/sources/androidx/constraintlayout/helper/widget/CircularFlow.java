package androidx.constraintlayout.helper.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.VirtualLayout;
import d0.d;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class CircularFlow extends VirtualLayout {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static int f2203v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static float f2204w;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ConstraintLayout f2205l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2206m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float[] f2207n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int[] f2208o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f2209p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f2210q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f2211r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f2212s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Float f2213t;
    public Integer u;

    private void setAngles(String str) {
        if (str == null) {
            return;
        }
        int i10 = 0;
        this.f2210q = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i10);
            if (iIndexOf == -1) {
                o(str.substring(i10).trim());
                return;
            } else {
                o(str.substring(i10, iIndexOf).trim());
                i10 = iIndexOf + 1;
            }
        }
    }

    private void setRadius(String str) {
        if (str == null) {
            return;
        }
        int i10 = 0;
        this.f2209p = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i10);
            if (iIndexOf == -1) {
                p(str.substring(i10).trim());
                return;
            } else {
                p(str.substring(i10, iIndexOf).trim());
                i10 = iIndexOf + 1;
            }
        }
    }

    public float[] getAngles() {
        return Arrays.copyOf(this.f2207n, this.f2210q);
    }

    public int[] getRadius() {
        return Arrays.copyOf(this.f2208o, this.f2209p);
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21237b);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 33) {
                    this.f2206m = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                } else if (index == 29) {
                    String string = typedArrayObtainStyledAttributes.getString(index);
                    this.f2211r = string;
                    setAngles(string);
                } else if (index == 32) {
                    String string2 = typedArrayObtainStyledAttributes.getString(index);
                    this.f2212s = string2;
                    setRadius(string2);
                } else if (index == 30) {
                    Float fValueOf = Float.valueOf(typedArrayObtainStyledAttributes.getFloat(index, f2204w));
                    this.f2213t = fValueOf;
                    setDefaultAngle(fValueOf.floatValue());
                } else if (index == 31) {
                    Integer numValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getDimensionPixelSize(index, f2203v));
                    this.u = numValueOf;
                    setDefaultRadius(numValueOf.intValue());
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public final void o(String str) {
        float[] fArr;
        if (str == null || str.length() == 0 || this.f2304c == null || (fArr = this.f2207n) == null) {
            return;
        }
        if (this.f2210q + 1 > fArr.length) {
            this.f2207n = Arrays.copyOf(fArr, fArr.length + 1);
        }
        this.f2207n[this.f2210q] = Integer.parseInt(str);
        this.f2210q++;
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        String str = this.f2211r;
        if (str != null) {
            this.f2207n = new float[1];
            setAngles(str);
        }
        String str2 = this.f2212s;
        if (str2 != null) {
            this.f2208o = new int[1];
            setRadius(str2);
        }
        Float f10 = this.f2213t;
        if (f10 != null) {
            setDefaultAngle(f10.floatValue());
        }
        Integer num = this.u;
        if (num != null) {
            setDefaultRadius(num.intValue());
        }
        HashMap<Integer, String> map = this.f2310i;
        this.f2205l = (ConstraintLayout) getParent();
        for (int i10 = 0; i10 < this.f2303b; i10++) {
            View viewB = this.f2205l.b(this.f2302a[i10]);
            if (viewB != null) {
                int i11 = f2203v;
                float f11 = f2204w;
                int[] iArr = this.f2208o;
                if (iArr == null || i10 >= iArr.length) {
                    Integer num2 = this.u;
                    if (num2 == null || num2.intValue() == -1) {
                        Log.e("CircularFlow", "Added radius to view with id: " + map.get(Integer.valueOf(viewB.getId())));
                    } else {
                        this.f2209p++;
                        if (this.f2208o == null) {
                            this.f2208o = new int[1];
                        }
                        int[] radius = getRadius();
                        this.f2208o = radius;
                        radius[this.f2209p - 1] = i11;
                    }
                } else {
                    i11 = iArr[i10];
                }
                float[] fArr = this.f2207n;
                if (fArr == null || i10 >= fArr.length) {
                    Float f12 = this.f2213t;
                    if (f12 == null || f12.floatValue() == -1.0f) {
                        Log.e("CircularFlow", "Added angle to view with id: " + map.get(Integer.valueOf(viewB.getId())));
                    } else {
                        this.f2210q++;
                        if (this.f2207n == null) {
                            this.f2207n = new float[1];
                        }
                        float[] angles = getAngles();
                        this.f2207n = angles;
                        angles[this.f2210q - 1] = f11;
                    }
                } else {
                    f11 = fArr[i10];
                }
                ConstraintLayout.a aVar = (ConstraintLayout.a) viewB.getLayoutParams();
                aVar.f2358r = f11;
                aVar.f2354p = this.f2206m;
                aVar.f2356q = i11;
                viewB.setLayoutParams(aVar);
            }
        }
        d();
    }

    public final void p(String str) {
        int[] iArr;
        Context context = this.f2304c;
        if (str == null || str.length() == 0 || context == null || (iArr = this.f2208o) == null) {
            return;
        }
        if (this.f2209p + 1 > iArr.length) {
            this.f2208o = Arrays.copyOf(iArr, iArr.length + 1);
        }
        this.f2208o[this.f2209p] = (int) (Integer.parseInt(str) * context.getResources().getDisplayMetrics().density);
        this.f2209p++;
    }

    public void setDefaultAngle(float f10) {
        f2204w = f10;
    }

    public void setDefaultRadius(int i10) {
        f2203v = i10;
    }
}
