package net.steamcrafted.materialiconlib;

import ah.d0;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.widget.ImageView;
import cc.n;
import gg.b;
import td.a;

/* JADX INFO: loaded from: classes3.dex */
public final class MaterialIconView extends ImageView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f29001e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n f29002a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a.C0365a f29003b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Integer f29004c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f29005d;

    public MaterialIconView(Context context) {
        super(context);
        this.f29002a = new n(new d0(this, 15));
        this.f29005d = -1;
    }

    public MaterialIconView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f29002a = new n(new d0(this, 15));
        this.f29005d = -1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.f23530a);
        try {
            int i10 = typedArrayObtainStyledAttributes.getInt(0, 0);
            if (i10 >= 0) {
                setIcon(Integer.valueOf(i10));
            }
        } catch (Exception unused) {
        }
        try {
            setColor(typedArrayObtainStyledAttributes.getColor(1, -16777216));
        } catch (Exception unused2) {
        }
        try {
            int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, -1);
            if (dimensionPixelSize >= 0) {
                setSizePx(dimensionPixelSize);
            }
        } catch (Exception unused3) {
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    private final a getMBuilder() {
        return (a) this.f29002a.getValue();
    }

    public final void a() {
        if (this.f29004c != null) {
            a.C0365a c0365aA = getMBuilder().a();
            this.f29003b = c0365aA;
            setImageDrawable(c0365aA);
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002b  */
    /* JADX WARN: Code duplicated, block: B:18:0x0030  */
    /* JADX WARN: Code duplicated, block: B:19:0x003e  */
    @Override // android.widget.ImageView, android.view.View
    public final void onDraw(Canvas canvas) {
        if (getWidth() == 0 || getHeight() == 0) {
            return;
        }
        int measuredWidth = getMeasuredWidth();
        int measuredHeight = getMeasuredHeight();
        int iMin = this.f29005d;
        if (iMin < 0) {
            iMin = Math.min(measuredHeight, measuredWidth);
        }
        a.C0365a c0365a = this.f29003b;
        if (c0365a == null) {
            if (this.f29005d >= 0) {
                a mBuilder = getMBuilder();
                int i10 = this.f29005d;
                mBuilder.f34421d = i10;
                mBuilder.f34423f.set(0, 0, i10, i10);
            } else {
                a mBuilder2 = getMBuilder();
                mBuilder2.f34421d = iMin;
                mBuilder2.f34423f.set(0, 0, iMin, iMin);
            }
            a();
        } else {
            int i11 = c0365a.f34427d;
            if (Math.min(i11, i11) != iMin) {
                if (this.f29005d >= 0) {
                    a mBuilder3 = getMBuilder();
                    int i12 = this.f29005d;
                    mBuilder3.f34421d = i12;
                    mBuilder3.f34423f.set(0, 0, i12, i12);
                } else {
                    a mBuilder4 = getMBuilder();
                    mBuilder4.f34421d = iMin;
                    mBuilder4.f34423f.set(0, 0, iMin, iMin);
                }
                a();
            }
        }
        super.onDraw(canvas);
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onMeasure(int i10, int i11) {
        if (this.f29003b != null) {
            super.onMeasure(i10, i11);
            return;
        }
        int iApplyDimension = (int) TypedValue.applyDimension(1, 24.0f, getContext().getResources().getDisplayMetrics());
        int mode = View.MeasureSpec.getMode(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int paddingRight = getPaddingRight() + getPaddingLeft();
        int paddingBottom = getPaddingBottom() + getPaddingTop();
        if (mode != 0 || mode2 != 0) {
            if (mode == 0) {
                iApplyDimension = View.MeasureSpec.getSize(i11) - paddingBottom;
            } else {
                iApplyDimension = mode2 == 0 ? View.MeasureSpec.getSize(i10) - paddingRight : Math.min(View.MeasureSpec.getSize(i11) - paddingBottom, View.MeasureSpec.getSize(i10) - paddingRight);
            }
        }
        Math.max(0, iApplyDimension);
        super.onMeasure(i10, i11);
        a();
    }

    public final void setColor(int i10) {
        getMBuilder().b(i10);
        a();
    }

    public final void setColorResource(int i10) {
        a mBuilder = getMBuilder();
        mBuilder.b(mBuilder.f34418a.getResources().getColor(i10));
        a();
    }

    public final void setIcon(Integer num) {
        this.f29004c = num;
        getMBuilder().c(num);
        a();
    }

    public final void setSizeDp(int i10) {
        a mBuilder = getMBuilder();
        float f10 = i10;
        int iApplyDimension = (int) TypedValue.applyDimension(1, f10, mBuilder.f34418a.getResources().getDisplayMetrics());
        mBuilder.f34421d = iApplyDimension;
        mBuilder.f34423f.set(0, 0, iApplyDimension, iApplyDimension);
        this.f29005d = (int) TypedValue.applyDimension(1, f10, getContext().getResources().getDisplayMetrics());
        a();
    }

    public final void setSizePx(int i10) {
        a mBuilder = getMBuilder();
        mBuilder.f34421d = i10;
        mBuilder.f34423f.set(0, 0, i10, i10);
        this.f29005d = i10;
        a();
    }

    public final void setSizeResource(int i10) {
        a mBuilder = getMBuilder();
        int dimensionPixelSize = mBuilder.f34418a.getResources().getDimensionPixelSize(i10);
        mBuilder.f34421d = dimensionPixelSize;
        mBuilder.f34423f.set(0, 0, dimensionPixelSize, dimensionPixelSize);
        this.f29005d = getContext().getResources().getDimensionPixelSize(i10);
        a();
    }

    public final void setStyle(Paint.Style style) {
        getMBuilder().f34420c.setStyle(style);
        a();
    }
}
