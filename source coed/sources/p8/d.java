package p8;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.i;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.search.SearchBar;
import java.util.ArrayList;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public abstract class d extends e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f30892c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f30893d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f30894e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f30895f;

    public d() {
        this.f30892c = new Rect();
        this.f30893d = new Rect();
        this.f30894e = 0;
    }

    public d(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f30892c = new Rect();
        this.f30893d = new Rect();
        this.f30894e = 0;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12) {
        AppBarLayout appBarLayoutV;
        x0 lastWindowInsets;
        int i13 = view.getLayoutParams().height;
        if ((i13 != -1 && i13 != -2) || (appBarLayoutV = v(coordinatorLayout.d(view))) == null) {
            return false;
        }
        int size = View.MeasureSpec.getSize(i12);
        if (size <= 0) {
            size = coordinatorLayout.getHeight();
        } else if (appBarLayoutV.getFitsSystemWindows() && (lastWindowInsets = coordinatorLayout.getLastWindowInsets()) != null) {
            size += lastWindowInsets.a() + lastWindowInsets.d();
        }
        int iX = x(appBarLayoutV) + size;
        int measuredHeight = appBarLayoutV.getMeasuredHeight();
        if (this instanceof SearchBar.ScrollingViewBehavior) {
            view.setTranslationY(-measuredHeight);
        } else {
            view.setTranslationY(0.0f);
            iX -= measuredHeight;
        }
        coordinatorLayout.r(view, i10, i11, View.MeasureSpec.makeMeasureSpec(iX, i13 == -1 ? 1073741824 : Integer.MIN_VALUE));
        return true;
    }

    @Override // p8.e
    public final void u(CoordinatorLayout coordinatorLayout, View view, int i10) {
        AppBarLayout appBarLayoutV = v(coordinatorLayout.d(view));
        int iH = 0;
        if (appBarLayoutV == null) {
            coordinatorLayout.q(i10, view);
            this.f30894e = 0;
            return;
        }
        CoordinatorLayout.f fVar = (CoordinatorLayout.f) view.getLayoutParams();
        int paddingLeft = coordinatorLayout.getPaddingLeft() + ((ViewGroup.MarginLayoutParams) fVar).leftMargin;
        int bottom = appBarLayoutV.getBottom() + ((ViewGroup.MarginLayoutParams) fVar).topMargin;
        int width = (coordinatorLayout.getWidth() - coordinatorLayout.getPaddingRight()) - ((ViewGroup.MarginLayoutParams) fVar).rightMargin;
        int bottom2 = ((appBarLayoutV.getBottom() + coordinatorLayout.getHeight()) - coordinatorLayout.getPaddingBottom()) - ((ViewGroup.MarginLayoutParams) fVar).bottomMargin;
        Rect rect = this.f30892c;
        rect.set(paddingLeft, bottom, width, bottom2);
        x0 lastWindowInsets = coordinatorLayout.getLastWindowInsets();
        if (lastWindowInsets != null && coordinatorLayout.getFitsSystemWindows() && !view.getFitsSystemWindows()) {
            rect.left = lastWindowInsets.b() + rect.left;
            rect.right -= lastWindowInsets.c();
        }
        int i11 = fVar.f2524c;
        int i12 = i11 == 0 ? 8388659 : i11;
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        Rect rect2 = this.f30893d;
        Gravity.apply(i12, measuredWidth, measuredHeight, rect, rect2, i10);
        if (this.f30895f != 0) {
            float fW = w(appBarLayoutV);
            int i13 = this.f30895f;
            iH = i.h((int) (fW * i13), 0, i13);
        }
        view.layout(rect2.left, rect2.top - iH, rect2.right, rect2.bottom - iH);
        this.f30894e = rect2.top - appBarLayoutV.getBottom();
    }

    public abstract AppBarLayout v(ArrayList arrayList);

    public float w(View view) {
        return 1.0f;
    }

    public int x(View view) {
        return view.getMeasuredHeight();
    }
}
