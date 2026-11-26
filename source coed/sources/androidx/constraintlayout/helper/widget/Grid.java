package androidx.constraintlayout.helper.widget;

import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.VirtualLayout;
import d0.d;
import java.lang.reflect.Array;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class Grid extends VirtualLayout {
    public int[] A;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View[] f2215l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ConstraintLayout f2216m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2217n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2218o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f2219p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f2220q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f2221r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f2222s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f2223t;
    public String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f2224v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public float f2225w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f2226x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f2227y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean[][] f2228z;

    private int getNextPosition() {
        boolean z10 = false;
        int i10 = 0;
        while (!z10) {
            i10 = this.f2227y;
            int i11 = this.f2217n;
            int i12 = this.f2219p;
            if (i10 >= i11 * i12) {
                return -1;
            }
            int i13 = this.f2226x;
            int i14 = i13 == 1 ? i10 % i11 : i10 / i12;
            int i15 = i13 == 1 ? i10 / i11 : i10 % i12;
            boolean[] zArr = this.f2228z[i14];
            if (zArr[i15]) {
                zArr[i15] = false;
                z10 = true;
            }
            this.f2227y = i10 + 1;
        }
        return i10;
    }

    public static void o(View view) {
        ConstraintLayout.a aVar = (ConstraintLayout.a) view.getLayoutParams();
        aVar.H = -1.0f;
        aVar.f2336f = -1;
        aVar.f2334e = -1;
        aVar.f2338g = -1;
        aVar.f2340h = -1;
        ((ViewGroup.MarginLayoutParams) aVar).leftMargin = -1;
        view.setLayoutParams(aVar);
    }

    public static void p(View view) {
        ConstraintLayout.a aVar = (ConstraintLayout.a) view.getLayoutParams();
        aVar.I = -1.0f;
        aVar.j = -1;
        aVar.f2342i = -1;
        aVar.f2345k = -1;
        aVar.f2347l = -1;
        ((ViewGroup.MarginLayoutParams) aVar).topMargin = -1;
        view.setLayoutParams(aVar);
    }

    public static int[][] t(String str) {
        String[] strArrSplit = str.split(",");
        int[][] iArr = (int[][]) Array.newInstance((Class<?>) Integer.TYPE, strArrSplit.length, 3);
        for (int i10 = 0; i10 < strArrSplit.length; i10++) {
            String[] strArrSplit2 = strArrSplit[i10].trim().split(":");
            String[] strArrSplit3 = strArrSplit2[1].split("x");
            iArr[i10][0] = Integer.parseInt(strArrSplit2[0]);
            iArr[i10][1] = Integer.parseInt(strArrSplit3[0]);
            iArr[i10][2] = Integer.parseInt(strArrSplit3[1]);
        }
        return iArr;
    }

    public static float[] u(int i10, String str) {
        if (str == null || str.trim().isEmpty()) {
            return null;
        }
        String[] strArrSplit = str.split(",");
        if (strArrSplit.length != i10) {
            return null;
        }
        float[] fArr = new float[i10];
        for (int i11 = 0; i11 < i10; i11++) {
            fArr[i11] = Float.parseFloat(strArrSplit[i11].trim());
        }
        return fArr;
    }

    public String getColumnWeights() {
        return this.u;
    }

    public int getColumns() {
        return this.f2220q;
    }

    public float getHorizontalGaps() {
        return this.f2224v;
    }

    public int getOrientation() {
        return this.f2226x;
    }

    public String getRowWeights() {
        return this.f2223t;
    }

    public int getRows() {
        return this.f2218o;
    }

    public String getSkips() {
        return this.f2222s;
    }

    public String getSpans() {
        return this.f2221r;
    }

    public float getVerticalGaps() {
        return this.f2225w;
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        this.f2306e = true;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21241f);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 5) {
                    this.f2218o = typedArrayObtainStyledAttributes.getInteger(index, 0);
                } else if (index == 1) {
                    this.f2220q = typedArrayObtainStyledAttributes.getInteger(index, 0);
                } else if (index == 7) {
                    this.f2221r = typedArrayObtainStyledAttributes.getString(index);
                } else if (index == 6) {
                    this.f2222s = typedArrayObtainStyledAttributes.getString(index);
                } else if (index == 4) {
                    this.f2223t = typedArrayObtainStyledAttributes.getString(index);
                } else if (index == 0) {
                    this.u = typedArrayObtainStyledAttributes.getString(index);
                } else if (index == 3) {
                    this.f2226x = typedArrayObtainStyledAttributes.getInt(index, 0);
                } else if (index == 2) {
                    this.f2224v = typedArrayObtainStyledAttributes.getDimension(index, 0.0f);
                } else if (index == 10) {
                    this.f2225w = typedArrayObtainStyledAttributes.getDimension(index, 0.0f);
                } else if (index == 9) {
                    typedArrayObtainStyledAttributes.getBoolean(index, false);
                } else if (index == 8) {
                    typedArrayObtainStyledAttributes.getBoolean(index, false);
                }
            }
            v();
            r();
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // androidx.constraintlayout.widget.VirtualLayout, androidx.constraintlayout.widget.ConstraintHelper, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f2216m = (ConstraintLayout) getParent();
        q(false);
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper, android.view.View
    public final void onDraw(Canvas canvas) {
        if (isInEditMode()) {
            Paint paint = new Paint();
            paint.setColor(-65536);
            paint.setStyle(Paint.Style.STROKE);
            int top = getTop();
            int left = getLeft();
            int bottom = getBottom();
            int right = getRight();
            for (View view : this.f2215l) {
                int left2 = view.getLeft() - left;
                int top2 = view.getTop() - top;
                int right2 = view.getRight() - left;
                int bottom2 = view.getBottom() - top;
                canvas.drawRect(left2, 0.0f, right2, bottom - top, paint);
                canvas.drawRect(0.0f, top2, right - left, bottom2, paint);
            }
        }
    }

    public final void q(boolean z10) {
        int i10;
        int i11;
        int i12;
        int i13;
        int[][] iArrT;
        int[][] iArrT2;
        if (this.f2216m == null || (i10 = this.f2217n) < 1 || (i11 = this.f2219p) < 1) {
            return;
        }
        if (z10) {
            for (int i14 = 0; i14 < this.f2228z.length; i14++) {
                int i15 = 0;
                while (true) {
                    boolean[][] zArr = this.f2228z;
                    if (i15 < zArr[0].length) {
                        zArr[i14][i15] = true;
                        i15++;
                    }
                }
            }
            throw null;
        }
        this.f2227y = 0;
        int iMax = Math.max(i10, i11);
        if (iMax != this.f2215l.length) {
            View[] viewArr = new View[iMax];
            for (int i16 = 0; i16 < iMax; i16++) {
                View[] viewArr2 = this.f2215l;
                if (i16 < viewArr2.length) {
                    viewArr[i16] = viewArr2[i16];
                } else {
                    View view = new View(getContext());
                    view.setId(View.generateViewId());
                    view.setVisibility(4);
                    this.f2216m.addView(view, new ConstraintLayout.a(0, 0));
                    viewArr[i16] = view;
                }
            }
            int i17 = iMax;
            while (true) {
                View[] viewArr3 = this.f2215l;
                if (i17 >= viewArr3.length) {
                    break;
                }
                this.f2216m.removeView(viewArr3[i17]);
                i17++;
            }
            this.f2215l = viewArr;
        }
        this.A = new int[iMax];
        int i18 = 0;
        while (true) {
            View[] viewArr4 = this.f2215l;
            if (i18 >= viewArr4.length) {
                break;
            }
            this.A[i18] = viewArr4[i18].getId();
            i18++;
        }
        int id2 = getId();
        int iMax2 = Math.max(this.f2217n, this.f2219p);
        float[] fArrU = u(this.f2217n, this.f2223t);
        if (this.f2217n == 1) {
            ConstraintLayout.a aVar = (ConstraintLayout.a) this.f2215l[0].getLayoutParams();
            p(this.f2215l[0]);
            aVar.f2342i = id2;
            aVar.f2347l = id2;
            this.f2215l[0].setLayoutParams(aVar);
        } else {
            int i19 = 0;
            while (true) {
                i12 = this.f2217n;
                if (i19 >= i12) {
                    break;
                }
                ConstraintLayout.a aVar2 = (ConstraintLayout.a) this.f2215l[i19].getLayoutParams();
                p(this.f2215l[i19]);
                if (fArrU != null) {
                    aVar2.I = fArrU[i19];
                }
                if (i19 > 0) {
                    aVar2.j = this.A[i19 - 1];
                } else {
                    aVar2.f2342i = id2;
                }
                if (i19 < this.f2217n - 1) {
                    aVar2.f2345k = this.A[i19 + 1];
                } else {
                    aVar2.f2347l = id2;
                }
                if (i19 > 0) {
                    ((ViewGroup.MarginLayoutParams) aVar2).topMargin = (int) this.f2224v;
                }
                this.f2215l[i19].setLayoutParams(aVar2);
                i19++;
            }
            while (i12 < iMax2) {
                ConstraintLayout.a aVar3 = (ConstraintLayout.a) this.f2215l[i12].getLayoutParams();
                p(this.f2215l[i12]);
                aVar3.f2342i = id2;
                aVar3.f2347l = id2;
                this.f2215l[i12].setLayoutParams(aVar3);
                i12++;
            }
        }
        int id3 = getId();
        int iMax3 = Math.max(this.f2217n, this.f2219p);
        float[] fArrU2 = u(this.f2219p, this.u);
        ConstraintLayout.a aVar4 = (ConstraintLayout.a) this.f2215l[0].getLayoutParams();
        if (this.f2219p == 1) {
            o(this.f2215l[0]);
            aVar4.f2334e = id3;
            aVar4.f2340h = id3;
            this.f2215l[0].setLayoutParams(aVar4);
        } else {
            int i20 = 0;
            while (true) {
                i13 = this.f2219p;
                if (i20 >= i13) {
                    break;
                }
                ConstraintLayout.a aVar5 = (ConstraintLayout.a) this.f2215l[i20].getLayoutParams();
                o(this.f2215l[i20]);
                if (fArrU2 != null) {
                    aVar5.H = fArrU2[i20];
                }
                if (i20 > 0) {
                    aVar5.f2336f = this.A[i20 - 1];
                } else {
                    aVar5.f2334e = id3;
                }
                if (i20 < this.f2219p - 1) {
                    aVar5.f2338g = this.A[i20 + 1];
                } else {
                    aVar5.f2340h = id3;
                }
                if (i20 > 0) {
                    ((ViewGroup.MarginLayoutParams) aVar5).leftMargin = (int) this.f2224v;
                }
                this.f2215l[i20].setLayoutParams(aVar5);
                i20++;
            }
            while (i13 < iMax3) {
                ConstraintLayout.a aVar6 = (ConstraintLayout.a) this.f2215l[i13].getLayoutParams();
                o(this.f2215l[i13]);
                aVar6.f2334e = id3;
                aVar6.f2340h = id3;
                this.f2215l[i13].setLayoutParams(aVar6);
                i13++;
            }
        }
        String str = this.f2222s;
        if (str != null && !str.trim().isEmpty() && (iArrT2 = t(this.f2222s)) != null) {
            for (int[] iArr : iArrT2) {
                int i21 = iArr[0];
                int i22 = this.f2226x;
                if (!s(i22 == 1 ? i21 % this.f2217n : i21 / this.f2219p, i22 == 1 ? i21 / this.f2217n : i21 % this.f2219p, iArr[1], iArr[2])) {
                    break;
                }
            }
        }
        String str2 = this.f2221r;
        if (str2 != null && !str2.trim().isEmpty() && (iArrT = t(this.f2221r)) != null) {
            int[] iArr2 = this.f2302a;
            View[] viewArrH = h(this.f2216m);
            if (iArrT.length > 0) {
                int[] iArr3 = iArrT[0];
                int i23 = iArr3[0];
                int i24 = this.f2226x;
                int i25 = i24 == 1 ? i23 % this.f2217n : i23 / this.f2219p;
                int i26 = i24 == 1 ? i23 / this.f2217n : i23 % this.f2219p;
                if (s(i25, i26, iArr3[1], iArr3[2])) {
                    View view2 = viewArrH[0];
                    int[] iArr4 = iArrT[0];
                    int i27 = iArr4[1];
                    int i28 = iArr4[2];
                    ConstraintLayout.a aVar7 = (ConstraintLayout.a) view2.getLayoutParams();
                    int[] iArr5 = this.A;
                    aVar7.f2334e = iArr5[i26];
                    aVar7.f2342i = iArr5[i25];
                    aVar7.f2340h = iArr5[(i26 + i28) - 1];
                    aVar7.f2347l = iArr5[(i25 + i27) - 1];
                    view2.setLayoutParams(aVar7);
                    int i29 = iArr2[0];
                    throw null;
                }
            }
        }
        h(this.f2216m);
        if (this.f2303b <= 0) {
            return;
        }
        int i30 = this.f2302a[0];
        throw null;
    }

    public final void r() {
        boolean[][] zArr = (boolean[][]) Array.newInstance((Class<?>) Boolean.TYPE, this.f2217n, this.f2219p);
        this.f2228z = zArr;
        for (boolean[] zArr2 : zArr) {
            Arrays.fill(zArr2, true);
        }
    }

    public final boolean s(int i10, int i11, int i12, int i13) {
        for (int i14 = i10; i14 < i10 + i12; i14++) {
            for (int i15 = i11; i15 < i11 + i13; i15++) {
                boolean[][] zArr = this.f2228z;
                if (i14 < zArr.length && i15 < zArr[0].length) {
                    boolean[] zArr2 = zArr[i14];
                    if (zArr2[i15]) {
                        zArr2[i15] = false;
                    }
                }
                return false;
            }
        }
        return true;
    }

    public void setColumnWeights(String str) {
        String str2 = this.u;
        if (str2 == null || !str2.equals(str)) {
            this.u = str;
            q(true);
            invalidate();
        }
    }

    public void setColumns(int i10) {
        if (i10 <= 50 && this.f2220q != i10) {
            this.f2220q = i10;
            v();
            r();
            q(false);
            invalidate();
        }
    }

    public void setHorizontalGaps(float f10) {
        if (f10 >= 0.0f && this.f2224v != f10) {
            this.f2224v = f10;
            q(true);
            invalidate();
        }
    }

    public void setOrientation(int i10) {
        if ((i10 == 0 || i10 == 1) && this.f2226x != i10) {
            this.f2226x = i10;
            q(true);
            invalidate();
        }
    }

    public void setRowWeights(String str) {
        String str2 = this.f2223t;
        if (str2 == null || !str2.equals(str)) {
            this.f2223t = str;
            q(true);
            invalidate();
        }
    }

    public void setRows(int i10) {
        if (i10 <= 50 && this.f2218o != i10) {
            this.f2218o = i10;
            v();
            r();
            q(false);
            invalidate();
        }
    }

    public void setSkips(String str) {
        String str2 = this.f2222s;
        if (str2 == null || !str2.equals(str)) {
            this.f2222s = str;
            q(true);
            invalidate();
        }
    }

    public void setSpans(CharSequence charSequence) {
        String str = this.f2221r;
        if (str == null || !str.contentEquals(charSequence)) {
            this.f2221r = charSequence.toString();
            q(true);
            invalidate();
        }
    }

    public void setVerticalGaps(float f10) {
        if (f10 >= 0.0f && this.f2225w != f10) {
            this.f2225w = f10;
            q(true);
            invalidate();
        }
    }

    public final void v() {
        int i10;
        int i11 = this.f2218o;
        if (i11 != 0 && (i10 = this.f2220q) != 0) {
            this.f2217n = i11;
            this.f2219p = i10;
            return;
        }
        int i12 = this.f2220q;
        if (i12 > 0) {
            this.f2219p = i12;
            this.f2217n = ((this.f2303b + i12) - 1) / i12;
        } else if (i11 > 0) {
            this.f2217n = i11;
            this.f2219p = ((this.f2303b + i11) - 1) / i11;
        } else {
            int iSqrt = (int) (Math.sqrt(this.f2303b) + 1.5d);
            this.f2217n = iSqrt;
            this.f2219p = ((this.f2303b + iSqrt) - 1) / iSqrt;
        }
    }
}
