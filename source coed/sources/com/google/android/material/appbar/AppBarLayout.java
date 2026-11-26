package com.google.android.material.appbar;

import android.animation.ObjectAnimator;
import android.animation.StateListAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.AbsListView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import androidx.appcompat.widget.i;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.appbar.AppBarLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import l9.h;
import p8.f;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.o;

/* JADX INFO: loaded from: classes.dex */
public class AppBarLayout extends LinearLayout implements CoordinatorLayout.b {
    public static final /* synthetic */ int u = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11269a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11270b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11271c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11272d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f11273e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11274f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f11275g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f11276h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f11277i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f11278k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11279l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public WeakReference<View> f11280m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ValueAnimator f11281n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ValueAnimator.AnimatorUpdateListener f11282o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int[] f11283p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f11284q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f11285r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Integer f11286s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Behavior f11287t;

    public static class BaseBehavior<T extends AppBarLayout> extends p8.c<T> {
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f11288k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public ValueAnimator f11289l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public SavedState f11290m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public WeakReference<View> f11291n;

        public static class SavedState extends AbsSavedState {
            public static final Parcelable.Creator<SavedState> CREATOR = new a();

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public boolean f11292c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public boolean f11293d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public int f11294e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public float f11295f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public boolean f11296g;

            public class a implements Parcelable.ClassLoaderCreator<SavedState> {
                @Override // android.os.Parcelable.Creator
                public final Object createFromParcel(Parcel parcel) {
                    return new SavedState(parcel, null);
                }

                @Override // android.os.Parcelable.ClassLoaderCreator
                public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                    return new SavedState(parcel, classLoader);
                }

                @Override // android.os.Parcelable.Creator
                public final Object[] newArray(int i10) {
                    return new SavedState[i10];
                }
            }

            public SavedState(Parcel parcel, ClassLoader classLoader) {
                super(parcel, classLoader);
                this.f11292c = parcel.readByte() != 0;
                this.f11293d = parcel.readByte() != 0;
                this.f11294e = parcel.readInt();
                this.f11295f = parcel.readFloat();
                this.f11296g = parcel.readByte() != 0;
            }

            @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
            public final void writeToParcel(Parcel parcel, int i10) {
                super.writeToParcel(parcel, i10);
                parcel.writeByte(this.f11292c ? (byte) 1 : (byte) 0);
                parcel.writeByte(this.f11293d ? (byte) 1 : (byte) 0);
                parcel.writeInt(this.f11294e);
                parcel.writeFloat(this.f11295f);
                parcel.writeByte(this.f11296g ? (byte) 1 : (byte) 0);
            }
        }

        public BaseBehavior() {
        }

        public BaseBehavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public static View B(BaseBehavior baseBehavior, CoordinatorLayout coordinatorLayout) {
            int childCount = coordinatorLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = coordinatorLayout.getChildAt(i10);
                if (((CoordinatorLayout.f) childAt.getLayoutParams()).f2522a instanceof ScrollingViewBehavior) {
                    return childAt;
                }
            }
            return null;
        }

        public static View D(CoordinatorLayout coordinatorLayout) {
            int childCount = coordinatorLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = coordinatorLayout.getChildAt(i10);
                if ((childAt instanceof o) || (childAt instanceof AbsListView) || (childAt instanceof ScrollView)) {
                    return childAt;
                }
            }
            return null;
        }

        /* JADX WARN: Code duplicated, block: B:26:0x005a  */
        public static void H(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i10, int i11, boolean z10) {
            View childAt;
            boolean zF;
            int iAbs = Math.abs(i10);
            int childCount = appBarLayout.getChildCount();
            int i12 = 0;
            while (true) {
                if (i12 >= childCount) {
                    childAt = null;
                    break;
                }
                childAt = appBarLayout.getChildAt(i12);
                if (iAbs >= childAt.getTop() && iAbs <= childAt.getBottom()) {
                    break;
                } else {
                    i12++;
                }
            }
            if (childAt != null) {
                int i13 = ((d) childAt.getLayoutParams()).f11299a;
                if ((i13 & 1) != 0) {
                    int minimumHeight = childAt.getMinimumHeight();
                    zF = true;
                    if (i11 <= 0 || (i13 & 12) == 0 ? (i13 & 2) == 0 || (-i10) < (childAt.getBottom() - minimumHeight) - appBarLayout.getTopInset() : (-i10) < (childAt.getBottom() - minimumHeight) - appBarLayout.getTopInset()) {
                        zF = false;
                    }
                } else {
                    zF = false;
                }
            } else {
                zF = false;
            }
            if (appBarLayout.j) {
                zF = appBarLayout.f(D(coordinatorLayout));
            }
            boolean zE = appBarLayout.e(zF);
            if (!z10) {
                if (zE) {
                    List list = (List) coordinatorLayout.f2502b.f22631b.get(appBarLayout);
                    ArrayList arrayList = coordinatorLayout.f2504d;
                    arrayList.clear();
                    if (list != null) {
                        arrayList.addAll(list);
                    }
                    int size = arrayList.size();
                    for (int i14 = 0; i14 < size; i14++) {
                        CoordinatorLayout.c cVar = ((CoordinatorLayout.f) ((View) arrayList.get(i14)).getLayoutParams()).f2522a;
                        if (cVar instanceof ScrollingViewBehavior) {
                            if (((ScrollingViewBehavior) cVar).f30895f == 0) {
                                return;
                            }
                        }
                    }
                    return;
                }
                return;
            }
            if (appBarLayout.getBackground() != null) {
                appBarLayout.getBackground().jumpToCurrentState();
            }
            if (Build.VERSION.SDK_INT >= 23 && appBarLayout.getForeground() != null) {
                appBarLayout.getForeground().jumpToCurrentState();
            }
            if (appBarLayout.getStateListAnimator() != null) {
                appBarLayout.getStateListAnimator().jumpToCurrentState();
            }
        }

        public final void C(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i10) {
            int iAbs = Math.abs(t() - i10);
            float fAbs = Math.abs(0.0f);
            int iRound = fAbs > 0.0f ? Math.round((iAbs / fAbs) * 1000.0f) * 3 : (int) (((iAbs / appBarLayout.getHeight()) + 1.0f) * 150.0f);
            int iT = t();
            if (iT == i10) {
                ValueAnimator valueAnimator = this.f11289l;
                if (valueAnimator == null || !valueAnimator.isRunning()) {
                    return;
                }
                this.f11289l.cancel();
                return;
            }
            ValueAnimator valueAnimator2 = this.f11289l;
            if (valueAnimator2 == null) {
                ValueAnimator valueAnimator3 = new ValueAnimator();
                this.f11289l = valueAnimator3;
                valueAnimator3.setInterpolator(o8.a.f29736e);
                this.f11289l.addUpdateListener(new com.google.android.material.appbar.a(coordinatorLayout, this, appBarLayout));
            } else {
                valueAnimator2.cancel();
            }
            this.f11289l.setDuration(Math.min(iRound, 600));
            this.f11289l.setIntValues(iT, i10);
            this.f11289l.start();
        }

        /* JADX WARN: Code duplicated, block: B:9:0x002c  */
        public final void E(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i10, int[] iArr) {
            AppBarLayout appBarLayout2;
            int i11;
            int downNestedPreScrollRange;
            if (i10 == 0) {
                appBarLayout2 = appBarLayout;
            } else {
                if (i10 < 0) {
                    i11 = -appBarLayout.getTotalScrollRange();
                    downNestedPreScrollRange = appBarLayout.getDownNestedPreScrollRange() + i11;
                } else {
                    i11 = -appBarLayout.getUpNestedPreScrollRange();
                    downNestedPreScrollRange = 0;
                }
                int i12 = i11;
                if (i12 != downNestedPreScrollRange) {
                    appBarLayout2 = appBarLayout;
                    iArr[1] = z(coordinatorLayout, appBarLayout2, t() - i10, i12, downNestedPreScrollRange);
                } else {
                    appBarLayout2 = appBarLayout;
                }
            }
            if (appBarLayout2.j) {
                appBarLayout2.e(appBarLayout2.f(view));
            }
        }

        public final SavedState F(Parcelable parcelable, T t10) {
            int iS = s();
            int childCount = t10.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = t10.getChildAt(i10);
                int bottom = childAt.getBottom() + iS;
                if (childAt.getTop() + iS <= 0 && bottom >= 0) {
                    if (parcelable == null) {
                        parcelable = AbsSavedState.f2621b;
                    }
                    SavedState savedState = new SavedState(parcelable);
                    boolean z10 = iS == 0;
                    savedState.f11293d = z10;
                    savedState.f11292c = !z10 && (-iS) >= t10.getTotalScrollRange();
                    savedState.f11294e = i10;
                    savedState.f11296g = bottom == t10.getTopInset() + childAt.getMinimumHeight();
                    savedState.f11295f = bottom / childAt.getHeight();
                    return savedState;
                }
            }
            return null;
        }

        public final void G(CoordinatorLayout coordinatorLayout, T t10) {
            int paddingTop = t10.getPaddingTop() + t10.getTopInset();
            int iT = t() - paddingTop;
            int childCount = t10.getChildCount();
            int i10 = 0;
            while (true) {
                if (i10 >= childCount) {
                    i10 = -1;
                    break;
                }
                View childAt = t10.getChildAt(i10);
                int top = childAt.getTop();
                int bottom = childAt.getBottom();
                d dVar = (d) childAt.getLayoutParams();
                if ((dVar.f11299a & 32) == 32) {
                    top -= ((LinearLayout.LayoutParams) dVar).topMargin;
                    bottom += ((LinearLayout.LayoutParams) dVar).bottomMargin;
                }
                int i11 = -iT;
                if (top <= i11 && bottom >= i11) {
                    break;
                } else {
                    i10++;
                }
            }
            if (i10 >= 0) {
                View childAt2 = t10.getChildAt(i10);
                d dVar2 = (d) childAt2.getLayoutParams();
                int i12 = dVar2.f11299a;
                if ((i12 & 17) == 17) {
                    int topInset = -childAt2.getTop();
                    int minimumHeight = -childAt2.getBottom();
                    if (i10 == 0 && t10.getFitsSystemWindows() && childAt2.getFitsSystemWindows()) {
                        topInset -= t10.getTopInset();
                    }
                    if ((i12 & 2) == 2) {
                        minimumHeight += childAt2.getMinimumHeight();
                    } else if ((i12 & 5) == 5) {
                        int minimumHeight2 = childAt2.getMinimumHeight() + minimumHeight;
                        if (iT < minimumHeight2) {
                            topInset = minimumHeight2;
                        } else {
                            minimumHeight = minimumHeight2;
                        }
                    }
                    if ((i12 & 32) == 32) {
                        topInset += ((LinearLayout.LayoutParams) dVar2).topMargin;
                        minimumHeight -= ((LinearLayout.LayoutParams) dVar2).bottomMargin;
                    }
                    if (iT < (minimumHeight + topInset) / 2) {
                        topInset = minimumHeight;
                    }
                    C(coordinatorLayout, t10, i.h(topInset + paddingTop, -t10.getTotalScrollRange(), 0));
                }
            }
        }

        @Override // p8.e, androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean h(CoordinatorLayout coordinatorLayout, View view, int i10) {
            int iRound;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            super.h(coordinatorLayout, appBarLayout, i10);
            int pendingAction = appBarLayout.getPendingAction();
            SavedState savedState = this.f11290m;
            if (savedState == null || (pendingAction & 8) != 0) {
                if (pendingAction != 0) {
                    boolean z10 = (pendingAction & 4) != 0;
                    if ((pendingAction & 2) != 0) {
                        int i11 = -appBarLayout.getUpNestedPreScrollRange();
                        if (z10) {
                            C(coordinatorLayout, appBarLayout, i11);
                        } else {
                            A(coordinatorLayout, appBarLayout, i11);
                        }
                    } else if ((pendingAction & 1) != 0) {
                        if (z10) {
                            C(coordinatorLayout, appBarLayout, 0);
                        } else {
                            A(coordinatorLayout, appBarLayout, 0);
                        }
                    }
                }
            } else if (savedState.f11292c) {
                A(coordinatorLayout, appBarLayout, -appBarLayout.getTotalScrollRange());
            } else if (savedState.f11293d) {
                A(coordinatorLayout, appBarLayout, 0);
            } else {
                View childAt = appBarLayout.getChildAt(savedState.f11294e);
                int i12 = -childAt.getBottom();
                if (this.f11290m.f11296g) {
                    iRound = appBarLayout.getTopInset() + childAt.getMinimumHeight() + i12;
                } else {
                    iRound = Math.round(childAt.getHeight() * this.f11290m.f11295f) + i12;
                }
                A(coordinatorLayout, appBarLayout, iRound);
            }
            appBarLayout.f11274f = 0;
            this.f11290m = null;
            int iH = i.h(s(), -appBarLayout.getTotalScrollRange(), 0);
            f fVar = this.f30896a;
            if (fVar != null) {
                fVar.b(iH);
            } else {
                this.f30897b = iH;
            }
            H(coordinatorLayout, appBarLayout, s(), 0, true);
            appBarLayout.d(s());
            if (i0.d(coordinatorLayout) != null) {
                return true;
            }
            i0.q(coordinatorLayout, new com.google.android.material.appbar.b(coordinatorLayout, this, appBarLayout));
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12) {
            AppBarLayout appBarLayout = (AppBarLayout) view;
            if (((ViewGroup.MarginLayoutParams) ((CoordinatorLayout.f) appBarLayout.getLayoutParams())).height != -2) {
                return false;
            }
            coordinatorLayout.r(appBarLayout, i10, i11, View.MeasureSpec.makeMeasureSpec(0, 0));
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final /* bridge */ /* synthetic */ void k(CoordinatorLayout coordinatorLayout, View view, View view2, int i10, int i11, int[] iArr, int i12) {
            E(coordinatorLayout, (AppBarLayout) view, view2, i11, iArr);
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final void l(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12, int[] iArr) {
            CoordinatorLayout coordinatorLayout2;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            if (i12 < 0) {
                coordinatorLayout2 = coordinatorLayout;
                iArr[1] = z(coordinatorLayout2, appBarLayout, t() - i12, -appBarLayout.getDownNestedScrollRange(), 0);
            } else {
                coordinatorLayout2 = coordinatorLayout;
            }
            if (i12 == 0 && i0.d(coordinatorLayout2) == null) {
                i0.q(coordinatorLayout2, new com.google.android.material.appbar.b(coordinatorLayout2, this, appBarLayout));
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final void n(View view, Parcelable parcelable) {
            if (parcelable instanceof SavedState) {
                this.f11290m = (SavedState) parcelable;
            } else {
                this.f11290m = null;
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final Parcelable o(View view) {
            android.view.AbsSavedState absSavedState = View.BaseSavedState.EMPTY_STATE;
            SavedState savedStateF = F(absSavedState, (AppBarLayout) view);
            return savedStateF == null ? absSavedState : savedStateF;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean p(CoordinatorLayout coordinatorLayout, View view, View view2, View view3, int i10, int i11) {
            ValueAnimator valueAnimator;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            boolean z10 = (i10 & 2) != 0 && (appBarLayout.j || appBarLayout.f11277i || (appBarLayout.getTotalScrollRange() != 0 && coordinatorLayout.getHeight() - view2.getHeight() <= appBarLayout.getHeight()));
            if (z10 && (valueAnimator = this.f11289l) != null) {
                valueAnimator.cancel();
            }
            this.f11291n = null;
            this.f11288k = i11;
            return z10;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final void q(CoordinatorLayout coordinatorLayout, View view, View view2, int i10) {
            AppBarLayout appBarLayout = (AppBarLayout) view;
            if (this.f11288k == 0 || i10 == 1) {
                G(coordinatorLayout, appBarLayout);
                if (appBarLayout.j) {
                    appBarLayout.e(appBarLayout.f(view2));
                }
            }
            this.f11291n = new WeakReference<>(view2);
        }

        @Override // p8.e
        public final int t() {
            return s() + this.j;
        }

        @Override // p8.c
        public final boolean v(View view) {
            WeakReference<View> weakReference = this.f11291n;
            if (weakReference == null) {
                return true;
            }
            View view2 = weakReference.get();
            return (view2 == null || !view2.isShown() || view2.canScrollVertically(-1)) ? false : true;
        }

        @Override // p8.c
        public final int w(View view) {
            AppBarLayout appBarLayout = (AppBarLayout) view;
            return appBarLayout.getTopInset() + (-appBarLayout.getDownNestedScrollRange());
        }

        @Override // p8.c
        public final int x(View view) {
            return ((AppBarLayout) view).getTotalScrollRange();
        }

        @Override // p8.c
        public final void y(CoordinatorLayout coordinatorLayout, View view) {
            AppBarLayout appBarLayout = (AppBarLayout) view;
            G(coordinatorLayout, appBarLayout);
            if (appBarLayout.j) {
                appBarLayout.e(appBarLayout.f(D(coordinatorLayout)));
            }
        }

        @Override // p8.c
        public final int z(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12) {
            int top;
            boolean zB;
            List list;
            int topInset;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            int iT = t();
            int i13 = 0;
            if (i11 == 0 || iT < i11 || iT > i12) {
                this.j = 0;
            } else {
                int iH = i.h(i10, i11, i12);
                if (iT != iH) {
                    if (!appBarLayout.f11273e) {
                        top = iH;
                        break;
                    }
                    int iAbs = Math.abs(iH);
                    int childCount = appBarLayout.getChildCount();
                    int i14 = 0;
                    while (true) {
                        if (i14 < childCount) {
                            View childAt = appBarLayout.getChildAt(i14);
                            d dVar = (d) childAt.getLayoutParams();
                            Interpolator interpolator = dVar.f11301c;
                            if (iAbs < childAt.getTop() || iAbs > childAt.getBottom()) {
                                i14++;
                            } else if (interpolator != null) {
                                int i15 = dVar.f11299a;
                                if ((i15 & 1) != 0) {
                                    topInset = childAt.getHeight() + ((LinearLayout.LayoutParams) dVar).topMargin + ((LinearLayout.LayoutParams) dVar).bottomMargin;
                                    if ((i15 & 2) != 0) {
                                        topInset -= childAt.getMinimumHeight();
                                    }
                                } else {
                                    topInset = 0;
                                }
                                if (childAt.getFitsSystemWindows()) {
                                    topInset -= appBarLayout.getTopInset();
                                }
                                if (topInset > 0) {
                                    float f10 = topInset;
                                    top = (childAt.getTop() + Math.round(interpolator.getInterpolation((iAbs - childAt.getTop()) / f10) * f10)) * Integer.signum(iH);
                                    break;
                                }
                            }
                        }
                        top = iH;
                        break;
                    }
                    f fVar = this.f30896a;
                    if (fVar != null) {
                        zB = fVar.b(top);
                    } else {
                        this.f30897b = top;
                        zB = false;
                    }
                    int i16 = iT - iH;
                    this.j = iH - top;
                    int i17 = 1;
                    if (zB) {
                        int i18 = 0;
                        while (i18 < appBarLayout.getChildCount()) {
                            d dVar2 = (d) appBarLayout.getChildAt(i18).getLayoutParams();
                            c cVar = dVar2.f11300b;
                            if (cVar != null && (dVar2.f11299a & i17) != 0) {
                                View childAt2 = appBarLayout.getChildAt(i18);
                                float fS = s();
                                Rect rect = cVar.f11298b;
                                Rect rect2 = cVar.f11297a;
                                childAt2.getDrawingRect(rect2);
                                appBarLayout.offsetDescendantRectToMyCoords(childAt2, rect2);
                                rect2.offset(0, -appBarLayout.getTopInset());
                                float fAbs = rect2.top - Math.abs(fS);
                                if (fAbs <= 0.0f) {
                                    float fG = 1.0f - i.g(Math.abs(fAbs / rect2.height()), 0.0f, 1.0f);
                                    float fHeight = (-fAbs) - ((rect2.height() * 0.3f) * (1.0f - (fG * fG)));
                                    childAt2.setTranslationY(fHeight);
                                    childAt2.getDrawingRect(rect);
                                    rect.offset(0, (int) (-fHeight));
                                    if (fHeight >= rect.height()) {
                                        childAt2.setAlpha(0.0f);
                                    } else {
                                        childAt2.setAlpha(1.0f);
                                    }
                                    childAt2.setClipBounds(rect);
                                } else {
                                    childAt2.setClipBounds(null);
                                    childAt2.setTranslationY(0.0f);
                                    childAt2.setAlpha(1.0f);
                                }
                            }
                            i18++;
                            i17 = 1;
                        }
                    }
                    if (!zB && appBarLayout.f11273e && (list = (List) coordinatorLayout.f2502b.f22631b.get(appBarLayout)) != null && !list.isEmpty()) {
                        for (int i19 = 0; i19 < list.size(); i19++) {
                            View view2 = (View) list.get(i19);
                            CoordinatorLayout.c cVar2 = ((CoordinatorLayout.f) view2.getLayoutParams()).f2522a;
                            if (cVar2 != null) {
                                cVar2.d(coordinatorLayout, view2, appBarLayout);
                            }
                        }
                    }
                    appBarLayout.d(s());
                    H(coordinatorLayout, appBarLayout, iH, iH < iT ? -1 : 1, false);
                    i13 = i16;
                }
            }
            if (i0.d(coordinatorLayout) != null) {
                return i13;
            }
            i0.q(coordinatorLayout, new com.google.android.material.appbar.b(coordinatorLayout, this, appBarLayout));
            return i13;
        }
    }

    public static class Behavior extends BaseBehavior<AppBarLayout> {
        public Behavior() {
        }

        public Behavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }
    }

    public static class ScrollingViewBehavior extends p8.d {
        public ScrollingViewBehavior() {
        }

        public ScrollingViewBehavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.A);
            this.f30895f = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
            typedArrayObtainStyledAttributes.recycle();
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean b(View view, View view2) {
            return view2 instanceof AppBarLayout;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public boolean d(CoordinatorLayout coordinatorLayout, View view, View view2) {
            int iH;
            CoordinatorLayout.c cVar = ((CoordinatorLayout.f) view2.getLayoutParams()).f2522a;
            if (cVar instanceof BaseBehavior) {
                int bottom = (view2.getBottom() - view.getTop()) + ((BaseBehavior) cVar).j + this.f30894e;
                if (this.f30895f == 0) {
                    iH = 0;
                } else {
                    float fW = w(view2);
                    int i10 = this.f30895f;
                    iH = i.h((int) (fW * i10), 0, i10);
                }
                i0.l(bottom - iH, view);
            }
            if (view2 instanceof AppBarLayout) {
                AppBarLayout appBarLayout = (AppBarLayout) view2;
                if (appBarLayout.j) {
                    appBarLayout.e(appBarLayout.f(view));
                }
            }
            return false;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final void e(CoordinatorLayout coordinatorLayout, View view) {
            if (view instanceof AppBarLayout) {
                i0.q(coordinatorLayout, null);
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean m(CoordinatorLayout coordinatorLayout, View view, Rect rect, boolean z10) {
            AppBarLayout appBarLayout;
            ArrayList arrayListD = coordinatorLayout.d(view);
            int size = arrayListD.size();
            int i10 = 0;
            while (true) {
                if (i10 >= size) {
                    appBarLayout = null;
                    break;
                }
                View view2 = (View) arrayListD.get(i10);
                if (view2 instanceof AppBarLayout) {
                    appBarLayout = (AppBarLayout) view2;
                    break;
                }
                i10++;
            }
            if (appBarLayout != null) {
                Rect rect2 = new Rect(rect);
                rect2.offset(view.getLeft(), view.getTop());
                int width = coordinatorLayout.getWidth();
                int height = coordinatorLayout.getHeight();
                Rect rect3 = this.f30892c;
                rect3.set(0, 0, width, height);
                if (!rect3.contains(rect2)) {
                    appBarLayout.f11274f = (z10 ? 0 : 4) | 10;
                    appBarLayout.requestLayout();
                    return true;
                }
            }
            return false;
        }

        @Override // p8.d
        public final AppBarLayout v(ArrayList arrayList) {
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                View view = (View) arrayList.get(i10);
                if (view instanceof AppBarLayout) {
                    return (AppBarLayout) view;
                }
            }
            return null;
        }

        @Override // p8.d
        public final float w(View view) {
            int i10;
            if (view instanceof AppBarLayout) {
                AppBarLayout appBarLayout = (AppBarLayout) view;
                int totalScrollRange = appBarLayout.getTotalScrollRange();
                int downNestedPreScrollRange = appBarLayout.getDownNestedPreScrollRange();
                CoordinatorLayout.c cVar = ((CoordinatorLayout.f) appBarLayout.getLayoutParams()).f2522a;
                int iT = cVar instanceof BaseBehavior ? ((BaseBehavior) cVar).t() : 0;
                if ((downNestedPreScrollRange == 0 || totalScrollRange + iT > downNestedPreScrollRange) && (i10 = totalScrollRange - downNestedPreScrollRange) != 0) {
                    return (iT / i10) + 1.0f;
                }
            }
            return 0.0f;
        }

        @Override // p8.d
        public final int x(View view) {
            return view instanceof AppBarLayout ? ((AppBarLayout) view).getTotalScrollRange() : view.getMeasuredHeight();
        }
    }

    public interface a<T extends AppBarLayout> {
        void a(int i10);
    }

    public static abstract class b {
    }

    public static class c extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Rect f11297a = new Rect();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Rect f11298b = new Rect();
    }

    public static class d extends LinearLayout.LayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11299a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public c f11300b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Interpolator f11301c;
    }

    public static d b(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof LinearLayout.LayoutParams) {
            d dVar = new d((LinearLayout.LayoutParams) layoutParams);
            dVar.f11299a = 1;
            return dVar;
        }
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            d dVar2 = new d((ViewGroup.MarginLayoutParams) layoutParams);
            dVar2.f11299a = 1;
            return dVar2;
        }
        d dVar3 = new d(layoutParams);
        dVar3.f11299a = 1;
        return dVar3;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final d generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        d dVar = new d(context, attributeSet);
        dVar.f11299a = 1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28925a);
        dVar.f11299a = typedArrayObtainStyledAttributes.getInt(1, 0);
        dVar.f11300b = typedArrayObtainStyledAttributes.getInt(0, 0) != 1 ? null : new c();
        if (typedArrayObtainStyledAttributes.hasValue(2)) {
            dVar.f11301c = AnimationUtils.loadInterpolator(context, typedArrayObtainStyledAttributes.getResourceId(2, 0));
        }
        typedArrayObtainStyledAttributes.recycle();
        return dVar;
    }

    public final void c() {
        BaseBehavior.SavedState savedStateF = (this.f11270b == -1 || this.f11274f != 0) ? null : this.f11287t.F(AbsSavedState.f2621b, this);
        this.f11270b = -1;
        this.f11271c = -1;
        this.f11272d = -1;
        if (savedStateF != null) {
            Behavior behavior = this.f11287t;
            if (behavior.f11290m != null) {
                return;
            }
            behavior.f11290m = savedStateF;
        }
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof d;
    }

    public final void d(int i10) {
        this.f11269a = i10;
        if (!willNotDraw()) {
            postInvalidateOnAnimation();
        }
        throw null;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
        if (this.f11285r == null || getTopInset() <= 0) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(0.0f, -this.f11269a);
        this.f11285r.draw(canvas);
        canvas.restoreToCount(iSave);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f11285r;
        if (drawable != null && drawable.isStateful() && drawable.setState(drawableState)) {
            invalidateDrawable(drawable);
        }
    }

    public final boolean e(boolean z10) {
        if (this.f11275g || this.f11277i == z10) {
            return false;
        }
        this.f11277i = z10;
        refreshDrawableState();
        if (!(getBackground() instanceof h)) {
            return true;
        }
        if (this.f11278k != null) {
            g(z10 ? 0.0f : 1.0f, z10 ? 1.0f : 0.0f);
            return true;
        }
        if (!this.j) {
            return true;
        }
        g(0.0f, 0.0f);
        return true;
    }

    public final boolean f(View view) {
        int i10;
        if (this.f11280m == null && (i10 = this.f11279l) != -1) {
            View viewFindViewById = view != null ? view.findViewById(i10) : null;
            if (viewFindViewById == null && (getParent() instanceof ViewGroup)) {
                viewFindViewById = ((ViewGroup) getParent()).findViewById(this.f11279l);
            }
            if (viewFindViewById != null) {
                this.f11280m = new WeakReference<>(viewFindViewById);
            }
        }
        WeakReference<View> weakReference = this.f11280m;
        View view2 = weakReference != null ? weakReference.get() : null;
        if (view2 != null) {
            view = view2;
        }
        if (view != null) {
            return view.canScrollVertically(-1) || view.getScrollY() > 0;
        }
        return false;
    }

    public final void g(float f10, float f11) {
        ValueAnimator valueAnimator = this.f11281n;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f10, f11);
        this.f11281n = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(0L);
        this.f11281n.setInterpolator(null);
        ValueAnimator.AnimatorUpdateListener animatorUpdateListener = this.f11282o;
        if (animatorUpdateListener != null) {
            this.f11281n.addUpdateListener(animatorUpdateListener);
        }
        this.f11281n.start();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        d dVar = new d(-1, -2);
        dVar.f11299a = 1;
        return dVar;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final LinearLayout.LayoutParams generateDefaultLayoutParams() {
        d dVar = new d(-1, -2);
        dVar.f11299a = 1;
        return dVar;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return b(layoutParams);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final /* bridge */ /* synthetic */ LinearLayout.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return b(layoutParams);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.b
    public CoordinatorLayout.c<AppBarLayout> getBehavior() {
        Behavior behavior = new Behavior();
        this.f11287t = behavior;
        return behavior;
    }

    public int getDownNestedPreScrollRange() {
        int iMin;
        int minimumHeight;
        int i10 = this.f11271c;
        if (i10 != -1) {
            return i10;
        }
        int i11 = 0;
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = getChildAt(childCount);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                int measuredHeight = childAt.getMeasuredHeight();
                int i12 = dVar.f11299a;
                if ((i12 & 5) != 5) {
                    if (i11 > 0) {
                        break;
                    }
                } else {
                    int i13 = ((LinearLayout.LayoutParams) dVar).topMargin + ((LinearLayout.LayoutParams) dVar).bottomMargin;
                    if ((i12 & 8) != 0) {
                        minimumHeight = childAt.getMinimumHeight();
                    } else {
                        if ((i12 & 2) != 0) {
                            minimumHeight = measuredHeight - childAt.getMinimumHeight();
                        } else {
                            iMin = i13 + measuredHeight;
                        }
                        if (childCount == 0 && childAt.getFitsSystemWindows()) {
                            iMin = Math.min(iMin, measuredHeight - getTopInset());
                        }
                        i11 += iMin;
                    }
                    iMin = minimumHeight + i13;
                    if (childCount == 0) {
                        iMin = Math.min(iMin, measuredHeight - getTopInset());
                    }
                    i11 += iMin;
                }
            }
        }
        int iMax = Math.max(0, i11);
        this.f11271c = iMax;
        return iMax;
    }

    public int getDownNestedScrollRange() {
        int i10 = this.f11272d;
        if (i10 != -1) {
            return i10;
        }
        int childCount = getChildCount();
        int minimumHeight = 0;
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                int measuredHeight = ((LinearLayout.LayoutParams) dVar).topMargin + ((LinearLayout.LayoutParams) dVar).bottomMargin + childAt.getMeasuredHeight();
                int i12 = dVar.f11299a;
                if ((i12 & 1) == 0) {
                    break;
                }
                minimumHeight += measuredHeight;
                if ((i12 & 2) != 0) {
                    minimumHeight -= childAt.getMinimumHeight();
                    break;
                }
            }
        }
        int iMax = Math.max(0, minimumHeight);
        this.f11272d = iMax;
        return iMax;
    }

    public int getLiftOnScrollTargetViewId() {
        return this.f11279l;
    }

    public h getMaterialShapeBackground() {
        Drawable background = getBackground();
        if (background instanceof h) {
            return (h) background;
        }
        return null;
    }

    public final int getMinimumHeightForVisibleOverlappingContent() {
        int topInset = getTopInset();
        int minimumHeight = getMinimumHeight();
        if (minimumHeight != 0) {
            int i10 = (minimumHeight * 2) + topInset;
            return i10 < getHeight() ? i10 : minimumHeight + topInset;
        }
        int childCount = getChildCount();
        int minimumHeight2 = childCount >= 1 ? getChildAt(childCount - 1).getMinimumHeight() : 0;
        if (minimumHeight2 == 0) {
            return getHeight() / 3;
        }
        int i11 = (minimumHeight2 * 2) + topInset;
        return i11 < getHeight() ? i11 : minimumHeight2 + topInset;
    }

    public int getPendingAction() {
        return this.f11274f;
    }

    public Drawable getStatusBarForeground() {
        return this.f11285r;
    }

    @Deprecated
    public float getTargetElevation() {
        return 0.0f;
    }

    public final int getTopInset() {
        return 0;
    }

    public final int getTotalScrollRange() {
        int i10 = this.f11270b;
        if (i10 != -1) {
            return i10;
        }
        int childCount = getChildCount();
        int minimumHeight = 0;
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                int measuredHeight = childAt.getMeasuredHeight();
                int i12 = dVar.f11299a;
                if ((i12 & 1) == 0) {
                    break;
                }
                int topInset = measuredHeight + ((LinearLayout.LayoutParams) dVar).topMargin + ((LinearLayout.LayoutParams) dVar).bottomMargin + minimumHeight;
                if (i11 == 0 && childAt.getFitsSystemWindows()) {
                    topInset -= getTopInset();
                }
                minimumHeight = topInset;
                if ((i12 & 2) != 0) {
                    minimumHeight -= childAt.getMinimumHeight();
                    break;
                }
            }
        }
        int iMax = Math.max(0, minimumHeight);
        this.f11270b = iMax;
        return iMax;
    }

    public int getUpNestedPreScrollRange() {
        return getTotalScrollRange();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a4.b.p(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        if (this.f11283p == null) {
            this.f11283p = new int[4];
        }
        int[] iArr = this.f11283p;
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + iArr.length);
        boolean z10 = this.f11276h;
        iArr[0] = z10 ? R.attr.state_liftable : -2130969982;
        iArr[1] = (z10 && this.f11277i) ? R.attr.state_lifted : -2130969983;
        iArr[2] = z10 ? R.attr.state_collapsible : -2130969978;
        iArr[3] = (z10 && this.f11277i) ? R.attr.state_collapsed : -2130969977;
        return View.mergeDrawableStates(iArrOnCreateDrawableState, iArr);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        WeakReference<View> weakReference = this.f11280m;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f11280m = null;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        boolean z11 = true;
        if (getFitsSystemWindows() && getChildCount() > 0) {
            View childAt = getChildAt(0);
            if (childAt.getVisibility() != 8 && !childAt.getFitsSystemWindows()) {
                int topInset = getTopInset();
                for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                    i0.l(topInset, getChildAt(childCount));
                }
            }
        }
        c();
        this.f11273e = false;
        int childCount2 = getChildCount();
        for (int i14 = 0; i14 < childCount2; i14++) {
            if (((d) getChildAt(i14).getLayoutParams()).f11301c != null) {
                this.f11273e = true;
                break;
            }
        }
        Drawable drawable = this.f11285r;
        if (drawable != null) {
            drawable.setBounds(0, 0, getWidth(), getTopInset());
        }
        if (this.f11275g) {
            return;
        }
        if (!this.j) {
            int childCount3 = getChildCount();
            int i15 = 0;
            while (true) {
                if (i15 >= childCount3) {
                    z11 = false;
                    break;
                }
                int i16 = ((d) getChildAt(i15).getLayoutParams()).f11299a;
                if ((i16 & 1) == 1 && (i16 & 10) != 0) {
                    break;
                } else {
                    i15++;
                }
            }
        }
        if (this.f11276h != z11) {
            this.f11276h = z11;
            refreshDrawableState();
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        int mode = View.MeasureSpec.getMode(i11);
        if (mode != 1073741824 && getFitsSystemWindows() && getChildCount() > 0) {
            View childAt = getChildAt(0);
            if (childAt.getVisibility() != 8 && !childAt.getFitsSystemWindows()) {
                int measuredHeight = getMeasuredHeight();
                if (mode == Integer.MIN_VALUE) {
                    measuredHeight = i.h(getTopInset() + getMeasuredHeight(), 0, View.MeasureSpec.getSize(i11));
                } else if (mode == 0) {
                    measuredHeight += getTopInset();
                }
                setMeasuredDimension(getMeasuredWidth(), measuredHeight);
            }
        }
        c();
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        final h hVar;
        ColorStateList colorStateList;
        Context context = getContext();
        final Integer numValueOf = null;
        if (drawable instanceof h) {
            hVar = (h) drawable;
        } else {
            ColorStateList colorStateListD = a9.c.d(drawable);
            if (colorStateListD == null) {
                hVar = null;
            } else {
                h hVar2 = new h();
                hVar2.o(colorStateListD);
                hVar = hVar2;
            }
        }
        if (hVar != null && (colorStateList = hVar.f27530b.f27558d) != null) {
            this.f11284q = colorStateList.getDefaultColor();
            final ColorStateList colorStateList2 = this.f11278k;
            if (colorStateList2 != null) {
                Context context2 = getContext();
                TypedValue typedValueA = i9.b.a(R.attr.colorSurface, context2);
                if (typedValueA != null) {
                    int i10 = typedValueA.resourceId;
                    numValueOf = Integer.valueOf(i10 != 0 ? j0.a.b(i10, context2) : typedValueA.data);
                }
                this.f11282o = new ValueAnimator.AnimatorUpdateListener() { // from class: p8.a
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        Integer num;
                        int i11 = AppBarLayout.u;
                        AppBarLayout appBarLayout = this.f30876a;
                        appBarLayout.getClass();
                        int iG = ah.a.g(appBarLayout.f11284q, ((Float) valueAnimator.getAnimatedValue()).floatValue(), colorStateList2.getDefaultColor());
                        hVar.o(ColorStateList.valueOf(iG));
                        if (appBarLayout.f11285r != null && (num = appBarLayout.f11286s) != null && num.equals(numValueOf)) {
                            appBarLayout.f11285r.setTint(iG);
                        }
                        throw null;
                    }
                };
            } else {
                hVar.l(context);
                this.f11282o = new ValueAnimator.AnimatorUpdateListener() { // from class: p8.b
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        int i11 = AppBarLayout.u;
                        AppBarLayout appBarLayout = this.f30880a;
                        appBarLayout.getClass();
                        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        hVar.n(fFloatValue);
                        Drawable drawable2 = appBarLayout.f11285r;
                        if (drawable2 instanceof h) {
                            ((h) drawable2).n(fFloatValue);
                        }
                        throw null;
                    }
                };
            }
            drawable = hVar;
        }
        super.setBackground(drawable);
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        a4.b.n(this, f10);
    }

    public void setExpanded(boolean z10) {
        this.f11274f = (z10 ? 1 : 2) | (isLaidOut() ? 4 : 0) | 8;
        requestLayout();
    }

    public void setLiftOnScroll(boolean z10) {
        this.j = z10;
    }

    public void setLiftOnScrollColor(ColorStateList colorStateList) {
        if (this.f11278k != colorStateList) {
            this.f11278k = colorStateList;
            setBackground(getBackground());
        }
    }

    public void setLiftOnScrollTargetView(View view) {
        this.f11279l = -1;
        if (view != null) {
            this.f11280m = new WeakReference<>(view);
            return;
        }
        WeakReference<View> weakReference = this.f11280m;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f11280m = null;
    }

    public void setLiftOnScrollTargetViewId(int i10) {
        this.f11279l = i10;
        WeakReference<View> weakReference = this.f11280m;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f11280m = null;
    }

    public void setLiftableOverrideEnabled(boolean z10) {
        this.f11275g = z10;
    }

    @Override // android.widget.LinearLayout
    public void setOrientation(int i10) {
        if (i10 != 1) {
            throw new IllegalArgumentException("AppBarLayout is always vertical and does not support horizontal orientation");
        }
        super.setOrientation(i10);
    }

    public void setPendingAction(int i10) {
        this.f11274f = i10;
    }

    public void setStatusBarForeground(Drawable drawable) {
        Drawable drawable2 = this.f11285r;
        if (drawable2 != drawable) {
            Integer numValueOf = null;
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f11285r = drawableMutate;
            if (drawableMutate instanceof h) {
                numValueOf = Integer.valueOf(((h) drawableMutate).f27548v);
            } else {
                ColorStateList colorStateListD = a9.c.d(drawableMutate);
                if (colorStateListD != null) {
                    numValueOf = Integer.valueOf(colorStateListD.getDefaultColor());
                }
            }
            this.f11286s = numValueOf;
            Drawable drawable3 = this.f11285r;
            boolean z10 = false;
            if (drawable3 != null) {
                if (drawable3.isStateful()) {
                    this.f11285r.setState(getDrawableState());
                }
                m0.a.c(this.f11285r, getLayoutDirection());
                this.f11285r.setVisible(getVisibility() == 0, false);
                this.f11285r.setCallback(this);
            }
            if (this.f11285r != null && getTopInset() > 0) {
                z10 = true;
            }
            setWillNotDraw(!z10);
            postInvalidateOnAnimation();
        }
    }

    public void setStatusBarForegroundColor(int i10) {
        setStatusBarForeground(new ColorDrawable(i10));
    }

    public void setStatusBarForegroundResource(int i10) {
        setStatusBarForeground(cc.f.d(i10, getContext()));
    }

    @Deprecated
    public void setTargetElevation(float f10) {
        int integer = getResources().getInteger(R.integer.app_bar_elevation_anim_duration);
        StateListAnimator stateListAnimator = new StateListAnimator();
        long j = integer;
        stateListAnimator.addState(new int[]{android.R.attr.state_enabled, R.attr.state_liftable, -2130969983}, ObjectAnimator.ofFloat(this, "elevation", 0.0f).setDuration(j));
        stateListAnimator.addState(new int[]{android.R.attr.state_enabled}, ObjectAnimator.ofFloat(this, "elevation", f10).setDuration(j));
        stateListAnimator.addState(new int[0], ObjectAnimator.ofFloat(this, "elevation", 0.0f).setDuration(0L));
        setStateListAnimator(stateListAnimator);
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        boolean z10 = i10 == 0;
        Drawable drawable = this.f11285r;
        if (drawable != null) {
            drawable.setVisible(z10, false);
        }
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f11285r;
    }
}
