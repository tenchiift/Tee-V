package androidx.viewpager.widget;

import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import j0.a;

/* JADX INFO: loaded from: classes.dex */
public class PagerTabStrip extends PagerTitleStrip {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4197d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f4198e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f4199f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f4200g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f4201h;

    @Override // androidx.viewpager.widget.PagerTitleStrip
    public final void a(float f10) {
        getHeight();
        throw null;
    }

    public boolean getDrawFullUnderline() {
        return this.f4198e;
    }

    @Override // androidx.viewpager.widget.PagerTitleStrip
    public int getMinHeight() {
        return Math.max(super.getMinHeight(), 0);
    }

    public int getTabIndicatorColor() {
        return this.f4197d;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        getHeight();
        throw null;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0 && this.f4199f) {
            return false;
        }
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        if (action == 0) {
            this.f4200g = x2;
            this.f4201h = y8;
            this.f4199f = false;
            return true;
        }
        if (action == 1) {
            throw null;
        }
        if (action == 2) {
            float f10 = 0;
            if (Math.abs(x2 - this.f4200g) > f10 || Math.abs(y8 - this.f4201h) > f10) {
                this.f4199f = true;
                return true;
            }
        }
        return true;
    }

    @Override // android.view.View
    public void setBackgroundColor(int i10) {
        super.setBackgroundColor(i10);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundResource(int i10) {
        super.setBackgroundResource(i10);
    }

    public void setDrawFullUnderline(boolean z10) {
        this.f4198e = z10;
        invalidate();
    }

    @Override // android.view.View
    public final void setPadding(int i10, int i11, int i12, int i13) {
        if (i13 < 0) {
            i13 = 0;
        }
        super.setPadding(i10, i11, i12, i13);
    }

    public void setTabIndicatorColor(int i10) {
        this.f4197d = i10;
        throw null;
    }

    public void setTabIndicatorColorResource(int i10) {
        setTabIndicatorColor(a.b(i10, getContext()));
    }

    @Override // androidx.viewpager.widget.PagerTitleStrip
    public void setTextSpacing(int i10) {
        if (i10 < 0) {
            i10 = 0;
        }
        super.setTextSpacing(i10);
    }
}
