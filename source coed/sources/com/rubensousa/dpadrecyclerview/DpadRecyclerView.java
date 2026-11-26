package com.rubensousa.dpadrecyclerview;

import ah.q1;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.s0;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t;
import androidx.recyclerview.widget.z;
import cc.n;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;
import za.j;
import za.k;
import za.l;
import za.m;
import za.q;
import za.s;

/* JADX INFO: loaded from: classes3.dex */
public class DpadRecyclerView extends RecyclerView {

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public static final /* synthetic */ int f21113a1 = 0;
    public final s N0;
    public final k O0;
    public final ArrayList P0;
    public final h Q0;
    public final n R0;
    public boolean S0;
    public PivotLayoutManager T0;
    public boolean U0;
    public boolean V0;
    public boolean W0;
    public boolean X0;
    public boolean Y0;
    public b Z0;

    public final class a implements RecyclerView.j {
        public a() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.j
        public final int a(int i10, int i11) {
            View viewR;
            int iIndexOfChild;
            DpadRecyclerView dpadRecyclerView = DpadRecyclerView.this;
            PivotLayoutManager pivotLayoutManager = dpadRecyclerView.T0;
            if (pivotLayoutManager != null) {
                int i12 = pivotLayoutManager.f21142s.f518d;
                if (pivotLayoutManager != null && (viewR = pivotLayoutManager.r(i12)) != null && i11 >= (iIndexOfChild = dpadRecyclerView.indexOfChild(viewR))) {
                    return i11 < i10 + (-1) ? ((iIndexOfChild + i10) - 1) - i11 : iIndexOfChild;
                }
            }
            return i11;
        }
    }

    public interface b {
        boolean a(KeyEvent keyEvent);
    }

    public interface c {
        void a();
    }

    public interface d {
    }

    public interface e {
    }

    public interface f {
    }

    public interface g {
    }

    public static final class h extends RecyclerView.h {
        public h() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeInserted(int i10, int i11) {
            int i12 = DpadRecyclerView.f21113a1;
            DpadRecyclerView.this.w0();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeMoved(int i10, int i11, int i12) {
            int i13 = DpadRecyclerView.f21113a1;
            DpadRecyclerView.this.w0();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeRemoved(int i10, int i11) {
            int i12 = DpadRecyclerView.f21113a1;
            DpadRecyclerView.this.w0();
        }
    }

    public static final class i implements c {
        public i() {
        }

        @Override // com.rubensousa.dpadrecyclerview.DpadRecyclerView.c
        public final void a() {
            DpadRecyclerView.this.Y0 = false;
        }
    }

    public DpadRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public DpadRecyclerView(Context context, AttributeSet attributeSet, int i10) {
        int i11;
        attributeSet = (i10 & 2) != 0 ? null : attributeSet;
        super(context, attributeSet, R.attr.dpadRecyclerViewStyle);
        this.N0 = new s();
        RecyclerView.j aVar = new a();
        this.O0 = new k();
        this.P0 = new ArrayList();
        this.Q0 = new h();
        this.R0 = new n(new q1(this, 12));
        this.U0 = true;
        this.X0 = true;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, q.f37427a, R.attr.dpadRecyclerViewStyle, 0);
        if (!typedArrayObtainStyledAttributes.hasValue(1)) {
            setFocusable(true);
        }
        if (!typedArrayObtainStyledAttributes.hasValue(2)) {
            setFocusableInTouchMode(true);
        }
        PivotLayoutManager pivotLayoutManager = new PivotLayoutManager(RecyclerView.o.M(context, attributeSet, 0, 0));
        ab.c cVar = pivotLayoutManager.f21140q;
        boolean z10 = typedArrayObtainStyledAttributes.getBoolean(8, cVar.f496e);
        boolean z11 = typedArrayObtainStyledAttributes.getBoolean(7, cVar.f497f);
        cVar.f496e = z10;
        cVar.f497f = z11;
        boolean z12 = typedArrayObtainStyledAttributes.getBoolean(10, cVar.f498g);
        boolean z13 = typedArrayObtainStyledAttributes.getBoolean(9, cVar.f499h);
        cVar.f498g = z12;
        cVar.f499h = z13;
        pivotLayoutManager.S0((l) l.f37426c.get(typedArrayObtainStyledAttributes.getInt(11, 0)));
        za.a aVar2 = (za.a) za.a.f37395d.get(typedArrayObtainStyledAttributes.getInt(16, 0));
        if (cVar.f495d != aVar2) {
            cVar.f495d = aVar2;
            pivotLayoutManager.A0();
        }
        cVar.f505o = typedArrayObtainStyledAttributes.getBoolean(22, true);
        if (typedArrayObtainStyledAttributes.hasValue(0) && cVar.f494c != (i11 = typedArrayObtainStyledAttributes.getInt(0, 0))) {
            cVar.f494c = i11;
            pivotLayoutManager.A0();
        }
        ParentAlignment.b bVar = (ParentAlignment.b) ParentAlignment.b.f21131f.get(typedArrayObtainStyledAttributes.getInt(17, 3));
        ParentAlignment parentAlignment = new ParentAlignment(bVar, typedArrayObtainStyledAttributes.getDimensionPixelSize(20, 0), typedArrayObtainStyledAttributes.getFloat(18, 0.5f), typedArrayObtainStyledAttributes.getBoolean(19, true), typedArrayObtainStyledAttributes.getBoolean(21, bVar == ParentAlignment.b.f21128c));
        ChildAlignment childAlignment = new ChildAlignment(typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 0), typedArrayObtainStyledAttributes.getFloat(4, 0.5f), typedArrayObtainStyledAttributes.getBoolean(5, true), 24);
        bb.b bVar2 = pivotLayoutManager.f21143t;
        bVar2.f4588d = parentAlignment;
        bVar2.f4587c = childAlignment;
        pivotLayoutManager.A0();
        setLayoutManager(pivotLayoutManager);
        if (typedArrayObtainStyledAttributes.hasValue(15)) {
            setItemSpacing(typedArrayObtainStyledAttributes.getDimensionPixelSize(15, 0));
        }
        if (typedArrayObtainStyledAttributes.hasValue(12)) {
            setItemEdgeSpacing(typedArrayObtainStyledAttributes.getDimensionPixelSize(12, 0));
        } else {
            if (typedArrayObtainStyledAttributes.hasValue(14)) {
                setItemMinEdgeSpacing(typedArrayObtainStyledAttributes.getDimensionPixelSize(14, 0));
            }
            if (typedArrayObtainStyledAttributes.hasValue(13)) {
                setItemMaxEdgeSpacing(typedArrayObtainStyledAttributes.getDimensionPixelSize(13, 0));
            }
        }
        setPreserveFocusAfterLayout(false);
        setDescendantFocusability(InputConfigFlags.CFG_LAZY_PARSING);
        setItemAnimator(getItemAnimator());
        int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(3, 0);
        if (dimensionPixelOffset > 0) {
            setFadingEdgeLength(dimensionPixelOffset);
        }
        setWillNotDraw(true);
        setChildDrawingOrderCallback(aVar);
        setOverScrollMode(2);
        typedArrayObtainStyledAttributes.recycle();
        this.f3734p.add(new RecyclerView.w() { // from class: za.f
            @Override // androidx.recyclerview.widget.RecyclerView.w
            public final void a(RecyclerView.d0 d0Var) {
                PivotLayoutManager pivotLayoutManager2;
                int i12 = DpadRecyclerView.f21113a1;
                int absoluteAdapterPosition = d0Var.getAbsoluteAdapterPosition();
                if (absoluteAdapterPosition != -1) {
                    DpadRecyclerView dpadRecyclerView = this.f37404a;
                    if (absoluteAdapterPosition != dpadRecyclerView.getSelectedPosition() || (pivotLayoutManager2 = dpadRecyclerView.T0) == null) {
                        return;
                    }
                    ab.e eVar = pivotLayoutManager2.f21142s;
                    if (pivotLayoutManager2.C) {
                        eVar.f518d = 0;
                        eVar.f519e = 0;
                        eVar.f520f = 0;
                    }
                    Object obj = eVar.f525l;
                    if (obj != null) {
                        if (obj instanceof i) {
                            ((i) obj).c();
                        }
                        if (eVar.f521g != null) {
                            ArrayList<p> arrayList = eVar.f523i;
                            for (int size = arrayList.size() - 1; -1 < size; size--) {
                                arrayList.get(size).getClass();
                            }
                        }
                    }
                    eVar.f525l = null;
                }
            }
        });
    }

    private final cb.h getGlobalFocusChangeListener() {
        return (cb.h) this.R0.getValue();
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void Y(int i10) {
        PivotLayoutManager pivotLayoutManager;
        if (i10 != 0) {
            if (!this.W0 || (pivotLayoutManager = this.T0) == null) {
                return;
            }
            pivotLayoutManager.f21140q.f512w = true;
            pivotLayoutManager.C = true;
            return;
        }
        if (this.Y0 && !this.W0) {
            s0 s0Var = new s0(this, 5);
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            postOnAnimation(s0Var);
        }
        this.W0 = false;
        PivotLayoutManager pivotLayoutManager2 = this.T0;
        if (pivotLayoutManager2 != null) {
            pivotLayoutManager2.f21140q.f512w = false;
            pivotLayoutManager2.C = false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0057  */
    /* JADX WARN: Code duplicated, block: B:4:0x000d  */
    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        int top;
        int paddingTop;
        boolean z10;
        int childCount;
        int bottom;
        int height;
        int paddingBottom;
        int paddingLeft;
        int paddingBottom2;
        int height2;
        k kVar = this.O0;
        boolean z11 = kVar.f37415a;
        Paint paint = kVar.j;
        Rect rect = kVar.f37423i;
        boolean z12 = true;
        if (z11 && getChildCount() != 0) {
            View childAt = getChildAt(0);
            boolean z13 = getOrientation() == 0;
            RecyclerView.d0 d0VarO = RecyclerView.O(childAt);
            boolean z14 = (d0VarO != null ? d0VarO.getLayoutPosition() : -1) == 0;
            if (z13) {
                top = childAt.getLeft();
                paddingTop = getPaddingLeft();
            } else {
                top = childAt.getTop();
                paddingTop = getPaddingTop();
            }
            if ((top >= kVar.f37417c + paddingTop || z14) && (top >= paddingTop || !z14)) {
                z10 = false;
            } else {
                z10 = true;
            }
        } else {
            z10 = false;
        }
        if (kVar.f37418d && (childCount = getChildCount()) != 0) {
            boolean z15 = getOrientation() == 0;
            View childAt2 = getChildAt(childCount - 1);
            RecyclerView.f adapter = getAdapter();
            int itemCount = adapter != null ? adapter.getItemCount() : 0;
            RecyclerView.d0 d0VarO2 = RecyclerView.O(childAt2);
            boolean z16 = (d0VarO2 != null ? d0VarO2.getLayoutPosition() : -1) == itemCount - 1;
            if (z15) {
                bottom = childAt2.getRight();
                height = getWidth();
                paddingBottom = getPaddingRight();
            } else {
                bottom = childAt2.getBottom();
                height = getHeight();
                paddingBottom = getPaddingBottom();
            }
            int i10 = height - paddingBottom;
            if ((bottom <= i10 - kVar.f37420f || z16) && (bottom <= i10 || !z16)) {
                z12 = false;
            }
        } else {
            z12 = false;
        }
        if (!z12 && !z10) {
            super.dispatchDraw(canvas);
            return;
        }
        int i11 = z10 ? kVar.f37416b : 0;
        int i12 = z12 ? kVar.f37419e : 0;
        if (kVar.f37415a) {
            paddingLeft = (getOrientation() == 0 ? getPaddingLeft() : getPaddingTop()) + kVar.f37417c;
        } else {
            paddingLeft = 0;
        }
        if (getOrientation() == 0) {
            paddingBottom2 = getPaddingRight();
            height2 = getWidth();
        } else {
            paddingBottom2 = getPaddingBottom();
            height2 = getHeight();
        }
        if (kVar.f37418d) {
            height2 = (height2 - paddingBottom2) - kVar.f37420f;
        }
        int iSave = canvas.save();
        if (getOrientation() == 0) {
            if (!z10) {
                paddingLeft = 0;
            }
            if (!z12) {
                height2 = getWidth();
            }
            canvas.clipRect(paddingLeft, 0, height2, getHeight());
        } else {
            if (!z10) {
                paddingLeft = 0;
            }
            if (!z12) {
                height2 = getHeight();
            }
            canvas.clipRect(0, paddingLeft, getWidth(), height2);
        }
        super.dispatchDraw(canvas);
        if (i11 > 0) {
            paint.setShader(kVar.f37421g);
            if (getOrientation() == 0) {
                rect.top = 0;
                rect.bottom = getHeight();
                int i13 = kVar.f37417c;
                rect.left = i13;
                rect.right = i13 + kVar.f37416b;
            } else {
                rect.left = 0;
                rect.right = getWidth();
                int i14 = kVar.f37417c;
                rect.top = i14;
                rect.bottom = i14 + kVar.f37416b;
            }
            canvas.drawRect(rect, paint);
        }
        if (i12 > 0) {
            paint.setShader(kVar.f37422h);
            if (getOrientation() == 0) {
                rect.top = 0;
                rect.bottom = getHeight();
                int width = (getWidth() - getPaddingRight()) - kVar.f37420f;
                rect.right = width;
                rect.left = width - kVar.f37419e;
            } else {
                rect.left = 0;
                rect.right = getWidth();
                int height3 = (getHeight() - getPaddingBottom()) - kVar.f37420f;
                rect.bottom = height3;
                rect.top = height3 - kVar.f37419e;
            }
            canvas.drawRect(rect, paint);
        }
        canvas.restoreToCount(iSave);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchGenericFocusedEvent(MotionEvent motionEvent) {
        return super.dispatchGenericFocusedEvent(motionEvent);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (keyEvent == null) {
            return false;
        }
        b bVar = this.Z0;
        return (bVar != null && bVar.a(keyEvent)) || super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.View
    public final View focusSearch(int i10) {
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager == null) {
            return super.focusSearch(i10);
        }
        View viewR = pivotLayoutManager.r(pivotLayoutManager.f21142s.f518d);
        return viewR != null ? focusSearch(viewR, i10) : focusSearch(this, i10);
    }

    public final ChildAlignment getChildAlignment() {
        return y0().f21143t.f4587c;
    }

    public final int getCurrentSubPositions() {
        List<SubPositionAlignment> listB;
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            Object obj = pivotLayoutManager.f21142s.f525l;
            za.i iVar = obj instanceof za.i ? (za.i) obj : null;
            if (iVar != null && (listB = iVar.b()) != null) {
                return listB.size();
            }
        }
        return 0;
    }

    public final l getFocusableDirection() {
        return y0().f21140q.f500i;
    }

    public final int getInitialPrefetchItemCount() {
        return y0().f21140q.f504n;
    }

    public final za.a getLoopDirection() {
        return y0().f21140q.f495d;
    }

    public final int getMaxEdgeFadingLength() {
        return this.O0.f37419e;
    }

    public final int getMaxEdgeFadingOffset() {
        return this.O0.f37420f;
    }

    public final int getMinEdgeFadingLength() {
        return this.O0.f37416b;
    }

    public final int getMinEdgeFadingOffset() {
        return this.O0.f37417c;
    }

    public final b getOnKeyInterceptListener() {
        return this.Z0;
    }

    public final d getOnMotionInterceptListener() {
        return null;
    }

    public final f getOnUnhandledKeyListener() {
        return null;
    }

    public final int getOrientation() {
        return y0().f21140q.f492a;
    }

    public final ParentAlignment getParentAlignment() {
        return y0().f21143t.f4588d;
    }

    public final int getSelectedPosition() {
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            return pivotLayoutManager.f21142s.f518d;
        }
        return -1;
    }

    public final int getSelectedSubPosition() {
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            return pivotLayoutManager.f21142s.f519e;
        }
        return -1;
    }

    public final int getSmoothScrollMaxPendingAlignments() {
        return y0().f21140q.f507q;
    }

    public final int getSmoothScrollMaxPendingMoves() {
        return y0().f21140q.f506p;
    }

    public final float getSmoothScrollSpeedFactor() {
        return y0().f21140q.u;
    }

    public final ib.c getSpacingDecoration() {
        int itemDecorationCount = getItemDecorationCount();
        for (int i10 = 0; i10 < itemDecorationCount; i10++) {
            int itemDecorationCount2 = getItemDecorationCount();
            if (i10 < 0 || i10 >= itemDecorationCount2) {
                throw new IndexOutOfBoundsException(i10 + " is an invalid index for size " + itemDecorationCount2);
            }
            RecyclerView.n nVar = this.f3736q.get(i10);
            if (nVar instanceof ib.c) {
                return (ib.c) nVar;
            }
        }
        return null;
    }

    public final int getSpanCount() {
        return y0().f21140q.f493b;
    }

    public final za.h getSpanSizeLookup() {
        return y0().f21140q.f510t;
    }

    @Override // android.view.View
    public final boolean hasOverlappingRendering() {
        return this.U0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void m0(int i10, int i11) {
        o0(i10, i11, false);
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void n0(int i10, int i11) {
        o0(i10, i11, false);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.P0.isEmpty() || this.S0) {
            return;
        }
        this.S0 = true;
        if (getViewTreeObserver().isAlive()) {
            getViewTreeObserver().addOnGlobalFocusChangeListener(getGlobalFocusChangeListener());
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.S0) {
            this.S0 = false;
            if (getViewTreeObserver().isAlive()) {
                getViewTreeObserver().removeOnGlobalFocusChangeListener(getGlobalFocusChangeListener());
            }
        }
    }

    @Override // android.view.View
    public final void onFocusChanged(boolean z10, int i10, Rect rect) {
        int i11;
        View viewR;
        super.onFocusChanged(z10, i10, rect);
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager == null || pivotLayoutManager.C) {
            return;
        }
        cb.f fVar = pivotLayoutManager.f21147y;
        PivotLayoutManager pivotLayoutManager2 = fVar.f5563a;
        if (!z10 || fVar.f5565c.f23951k == null) {
            if ((!z10 || fVar.f5564b.f509s) && z10 && (i11 = fVar.f5567e.f518d) != -1) {
                for (i11 = fVar.f5567e.f518d; i11 < pivotLayoutManager2.G() && (viewR = pivotLayoutManager2.r(i11)) != null; i11++) {
                    if (db.b.l(viewR)) {
                        if (viewR.hasFocus()) {
                            return;
                        }
                        viewR.postOnAnimation(new cb.e(0, fVar, viewR));
                        return;
                    }
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    public final void onMeasure(int i10, int i11) {
        if (getLayoutManager() == null) {
            super.onMeasure(i10, i11);
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (getOrientation() == 1 && layoutParams.height == -2) {
            super.onMeasure(i10, View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i11), 1073741824));
        } else if (getOrientation() == 0 && layoutParams.width == -2) {
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i10), 1073741824), i11);
        } else {
            super.onMeasure(i10, i11);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup
    public final boolean onRequestFocusInDescendants(int i10, Rect rect) {
        PivotLayoutManager pivotLayoutManager;
        View viewR;
        if (this.V0 || (pivotLayoutManager = this.T0) == null) {
            return false;
        }
        cb.f fVar = pivotLayoutManager.f21147y;
        if (fVar.f5564b.f502l || (viewR = fVar.f5563a.r(fVar.f5567e.f518d)) == null) {
            return false;
        }
        return viewR.requestFocus(i10, rect);
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i10) {
        super.onRtlPropertiesChanged(i10);
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager == null || pivotLayoutManager.f21139p == i10) {
            return;
        }
        pivotLayoutManager.f21139p = i10;
        pivotLayoutManager.A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        k kVar = this.O0;
        if (kVar.f37419e == 0) {
            return;
        }
        if (getOrientation() == 0) {
            if (i10 == i12) {
                return;
            } else {
                kVar.f37422h = kVar.a(i10, getPaddingRight());
            }
        } else if (i11 == i13) {
            return;
        } else {
            kVar.f37422h = kVar.b(i11, getPaddingBottom());
        }
        invalidate();
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final boolean r0(int i10, int i11) {
        boolean zR0 = super.r0(i10, i11);
        if (i11 == 0) {
            this.W0 = true;
        }
        return zR0;
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        x0(view.hasFocus());
        super.removeView(view);
        if (this.V0 && !hasFocus()) {
            requestFocus();
        }
        this.V0 = false;
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            pivotLayoutManager.f21142s.f517c = false;
        }
    }

    @Override // android.view.ViewGroup
    public final void removeViewAt(int i10) {
        View childAt = getChildAt(i10);
        x0(childAt != null ? childAt.hasFocus() : false);
        super.removeViewAt(i10);
        if (this.V0 && !hasFocus()) {
            requestFocus();
        }
        this.V0 = false;
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            pivotLayoutManager.f21142s.f517c = false;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View, android.view.ViewParent
    public final void requestLayout() {
        if (getScrollState() == 0 || this.X0) {
            super.requestLayout();
        } else {
            this.Y0 = true;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void setAdapter(RecyclerView.f<?> fVar) {
        RecyclerView.f adapter = getAdapter();
        h hVar = this.Q0;
        if (adapter != null) {
            adapter.unregisterAdapterDataObserver(hVar);
        }
        super.setAdapter(fVar);
        if (fVar != null) {
            fVar.registerAdapterDataObserver(hVar);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void setChildDrawingOrderCallback(RecyclerView.j jVar) {
        super.setChildDrawingOrderCallback(jVar);
    }

    public final void setExtraLayoutSpaceStrategy(j jVar) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        pivotLayoutManagerY0.f21140q.getClass();
        za.a aVar = za.a.f37392a;
        pivotLayoutManagerY0.A0();
    }

    @Override // android.view.View
    public final void setFadingEdgeLength(int i10) {
        super.setFadingEdgeLength(i10);
        if (getLayoutManager() != null) {
            k kVar = this.O0;
            if (!kVar.f37415a) {
                kVar.f37415a = true;
                invalidate();
                if (kVar.f37415a || kVar.f37418d) {
                    setLayerType(2, null);
                    setWillNotDraw(false);
                } else {
                    setLayerType(0, null);
                    setWillNotDraw(true);
                }
            }
            if (!kVar.f37418d) {
                kVar.f37418d = true;
                invalidate();
                if (kVar.f37415a || kVar.f37418d) {
                    setLayerType(2, null);
                    setWillNotDraw(false);
                } else {
                    setLayerType(0, null);
                    setWillNotDraw(true);
                }
            }
            setMaxEdgeFadingLength(i10);
            setMinEdgeFadingLength(i10);
        }
    }

    public final void setFocusDrawingOrderEnabled(boolean z10) {
        super.setChildrenDrawingOrderEnabled(z10);
        y0().f21140q.f508r = z10;
    }

    public final void setFocusSearchDisabled(boolean z10) {
        setDescendantFocusability(z10 ? 393216 : InputConfigFlags.CFG_LAZY_PARSING);
        y0().f21140q.f502l = z10;
    }

    public final void setFocusSearchEnabledDuringAnimations(boolean z10) {
        y0().f21140q.f503m = z10;
    }

    public final void setFocusableDirection(l lVar) {
        y0().S0(lVar);
    }

    public final void setGravity(int i10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f494c != i10) {
            cVar.f494c = i10;
            pivotLayoutManagerY0.A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void setHasFixedSize(boolean z10) {
        super.setHasFixedSize(z10);
    }

    public final void setHasOverlappingRendering(boolean z10) {
        this.U0 = z10;
    }

    public final void setInitialPrefetchItemCount(int i10) {
        ab.c cVar = y0().f21140q;
        if (i10 >= 0) {
            cVar.f504n = i10;
        } else {
            cVar.getClass();
            throw new IllegalArgumentException("Failed requirement.");
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void setItemAnimator(RecyclerView.l lVar) {
        super.setItemAnimator(lVar);
        if (lVar instanceof z) {
            ((z) lVar).f4074g = false;
        }
    }

    public final void setItemEdgeSpacing(final int i10) {
        z0(new pc.l() { // from class: za.b
            @Override // pc.l
            public final Object invoke(Object obj) {
                RecyclerView.n nVar = (RecyclerView.n) obj;
                int i11 = DpadRecyclerView.f21113a1;
                boolean z10 = nVar instanceof ib.a;
                int i12 = i10;
                if (z10) {
                    return ib.a.g((ib.a) nVar, 0, i12, i12, 0, 9);
                }
                if (nVar instanceof ib.b) {
                    return ib.b.g((ib.b) nVar, 0, i12, i12, 9);
                }
                return this.getSpanCount() == 1 ? new ib.b(0, i12, i12) : new ib.a(0, i12, i12, 0);
            }
        });
    }

    public final void setItemMaxEdgeSpacing(final int i10) {
        z0(new pc.l() { // from class: za.d
            @Override // pc.l
            public final Object invoke(Object obj) {
                RecyclerView.n nVar = (RecyclerView.n) obj;
                int i11 = DpadRecyclerView.f21113a1;
                boolean z10 = nVar instanceof ib.a;
                int i12 = i10;
                if (z10) {
                    return ib.a.g((ib.a) nVar, 0, 0, i12, 0, 11);
                }
                if (nVar instanceof ib.b) {
                    return ib.b.g((ib.b) nVar, 0, 0, i12, 11);
                }
                return this.getSpanCount() == 1 ? ib.b.a.a(0, 0, i12, 10) : ib.a.C0249a.a(0, 0, i12, 10);
            }
        });
    }

    public final void setItemMinEdgeSpacing(final int i10) {
        z0(new pc.l() { // from class: za.c
            @Override // pc.l
            public final Object invoke(Object obj) {
                RecyclerView.n nVar = (RecyclerView.n) obj;
                int i11 = DpadRecyclerView.f21113a1;
                boolean z10 = nVar instanceof ib.a;
                int i12 = i10;
                if (z10) {
                    return ib.a.g((ib.a) nVar, 0, i12, 0, 0, 13);
                }
                if (nVar instanceof ib.b) {
                    return ib.b.g((ib.b) nVar, 0, i12, 0, 13);
                }
                return this.getSpanCount() == 1 ? ib.b.a.a(0, i12, 0, 12) : ib.a.C0249a.a(0, i12, 0, 12);
            }
        });
    }

    public final void setItemPrefetchEnabled(boolean z10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        if (z10 != pivotLayoutManagerY0.f3786i) {
            pivotLayoutManagerY0.f3786i = z10;
            pivotLayoutManagerY0.j = 0;
            RecyclerView recyclerView = pivotLayoutManagerY0.f3779b;
            if (recyclerView != null) {
                recyclerView.f3710c.n();
            }
        }
    }

    public final void setItemSpacing(final int i10) {
        z0(new pc.l() { // from class: za.e
            @Override // pc.l
            public final Object invoke(Object obj) {
                RecyclerView.n nVar = (RecyclerView.n) obj;
                int i11 = DpadRecyclerView.f21113a1;
                boolean z10 = nVar instanceof ib.a;
                int i12 = i10;
                if (z10) {
                    return ib.a.g((ib.a) nVar, i12, 0, 0, i12, 6);
                }
                if (nVar instanceof ib.b) {
                    return ib.b.g((ib.b) nVar, i12, 0, 0, 14);
                }
                return this.getSpanCount() == 1 ? ib.b.a.a(i12, 0, 0, 8) : ib.a.C0249a.a(i12, 0, 0, 8);
            }
        });
    }

    public final void setLayoutEnabled(boolean z10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f509s != z10) {
            cVar.f509s = z10;
            pivotLayoutManagerY0.A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final void setLayoutManager(RecyclerView.o oVar) {
        PivotLayoutManager pivotLayoutManager;
        super.setLayoutManager(oVar);
        s sVar = this.N0;
        if (sVar != null && (pivotLayoutManager = this.T0) != null) {
            pivotLayoutManager.f21142s.f523i.remove(sVar);
        }
        PivotLayoutManager pivotLayoutManager2 = this.T0;
        if (pivotLayoutManager2 != null) {
            pivotLayoutManager2.T0(null);
        }
        PivotLayoutManager pivotLayoutManager3 = this.T0;
        if (pivotLayoutManager3 != oVar) {
            if (pivotLayoutManager3 != null) {
                pivotLayoutManager3.D = null;
            }
            if (pivotLayoutManager3 != null) {
                pivotLayoutManager3.f21145w.j.clear();
            }
            PivotLayoutManager pivotLayoutManager4 = this.T0;
            if (pivotLayoutManager4 != null) {
                pivotLayoutManager4.f21142s.f523i.clear();
            }
        }
        this.T0 = null;
        if (oVar != null && !(oVar instanceof PivotLayoutManager)) {
            throw new IllegalArgumentException("Only com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager is supported, but got " + oVar);
        }
        if (oVar != null) {
            PivotLayoutManager pivotLayoutManager5 = (PivotLayoutManager) oVar;
            pivotLayoutManager5.T0(this);
            pivotLayoutManager5.D = new i();
            if (sVar != null) {
                pivotLayoutManager5.f21142s.f523i.add(sVar);
            }
            this.T0 = pivotLayoutManager5;
        }
    }

    public final void setLayoutWhileScrollingEnabled(boolean z10) {
        this.X0 = z10;
    }

    public final void setLoopDirection(za.a aVar) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f495d != aVar) {
            cVar.f495d = aVar;
            za.a aVar2 = za.a.f37392a;
            pivotLayoutManagerY0.A0();
        }
    }

    public final void setMaxEdgeFadingLength(int i10) {
        LinearGradient linearGradientA;
        k kVar = this.O0;
        if (kVar.f37419e == i10) {
            return;
        }
        kVar.f37419e = i10;
        if (i10 != 0) {
            linearGradientA = getOrientation() == 0 ? kVar.a(getWidth(), getPaddingRight()) : kVar.b(getHeight(), getPaddingBottom());
        } else {
            linearGradientA = null;
        }
        kVar.f37422h = linearGradientA;
        invalidate();
    }

    public final void setMaxEdgeFadingOffset(int i10) {
        k kVar = this.O0;
        if (kVar.f37420f != i10) {
            kVar.f37420f = i10;
            invalidate();
        }
    }

    public final void setMinEdgeFadingLength(int i10) {
        LinearGradient linearGradient;
        k kVar = this.O0;
        if (kVar.f37416b == i10) {
            return;
        }
        kVar.f37416b = i10;
        if (i10 != 0) {
            linearGradient = getOrientation() == 0 ? new LinearGradient(0.0f, 0.0f, kVar.f37416b, 0.0f, 0, -16777216, Shader.TileMode.CLAMP) : new LinearGradient(0.0f, 0.0f, 0.0f, kVar.f37416b, 0, -16777216, Shader.TileMode.CLAMP);
        } else {
            linearGradient = null;
        }
        kVar.f37421g = linearGradient;
        invalidate();
    }

    public final void setMinEdgeFadingOffset(int i10) {
        k kVar = this.O0;
        if (kVar.f37417c != i10) {
            kVar.f37417c = i10;
            invalidate();
        }
    }

    public final void setOnChildLaidOutListener(m mVar) {
        y0().f21145w.j.clear();
        if (mVar != null) {
            y0().f21145w.f21156h.add(mVar);
        }
    }

    public final void setOnKeyInterceptListener(b bVar) {
        this.Z0 = bVar;
    }

    public final void setOnMotionInterceptListener(d dVar) {
    }

    public final void setOnTouchInterceptListener(e eVar) {
    }

    public final void setOnUnhandledKeyListener(f fVar) {
    }

    public final void setOrientation(int i10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f492a != i10) {
            if (i10 != 0 && i10 != 1) {
                throw new IllegalArgumentException("Invalid orientation value. Must be RecyclerView.HORIZONTAL or RecyclerView.VERTICAL");
            }
            cVar.f492a = i10;
            db.b bVar = pivotLayoutManagerY0.f21141r;
            PivotLayoutManager pivotLayoutManager = bVar.f21663a;
            ab.c cVar2 = bVar.f21664b;
            bVar.f21665c = t.a(pivotLayoutManager, cVar2.f492a);
            bVar.f21666d = t.a(pivotLayoutManager, 1 ^ (cVar2.b() ? 1 : 0));
            pivotLayoutManagerY0.A0();
        }
    }

    public final void setRecycleChildrenOnDetach(boolean z10) {
        y0().f21140q.f511v = z10;
    }

    public final void setReverseLayout(boolean z10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.j != z10) {
            cVar.j = z10;
            pivotLayoutManagerY0.A0();
        }
    }

    public final void setScrollEnabled(boolean z10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f501k == z10) {
            return;
        }
        cVar.f501k = z10;
        if (z10) {
            hb.b.d(pivotLayoutManagerY0.f21144v, cVar.f505o);
        }
    }

    public final void setSelectedPosition(int i10) {
        y0().f21144v.c(i10, 0, false);
    }

    public final void setSelectedPositionSmooth(int i10) {
        y0().f21144v.c(i10, 0, true);
    }

    public final void setSelectedSubPosition(int i10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        pivotLayoutManagerY0.f21144v.c(pivotLayoutManagerY0.f21142s.f518d, i10, false);
    }

    public final void setSelectedSubPositionSmooth(int i10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        pivotLayoutManagerY0.f21144v.c(pivotLayoutManagerY0.f21142s.f518d, i10, true);
    }

    public final void setSmoothFocusChangesEnabled(boolean z10) {
        y0().f21140q.f505o = z10;
    }

    public final void setSmoothScrollBehavior(g gVar) {
    }

    public final void setSmoothScrollMaxPendingAlignments(int i10) {
        ab.c cVar = y0().f21140q;
        if (i10 > 0) {
            cVar.f507q = i10;
        } else {
            cVar.getClass();
            throw new IllegalArgumentException("Failed requirement.");
        }
    }

    public final void setSmoothScrollMaxPendingMoves(int i10) {
        ab.c cVar = y0().f21140q;
        if (i10 >= 0) {
            cVar.f506p = i10;
        } else {
            cVar.getClass();
            throw new IllegalArgumentException("Failed requirement.");
        }
    }

    public final void setSmoothScrollSpeedFactor(float f10) {
        ab.c cVar = y0().f21140q;
        if (f10 > 0.0f) {
            cVar.u = f10;
        } else {
            cVar.getClass();
            throw new IllegalArgumentException("Failed requirement.");
        }
    }

    public final void setSpanCount(int i10) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (cVar.f493b != i10) {
            if (i10 > 1) {
                pivotLayoutManagerY0.f21143t.getClass();
            }
            cVar.f493b = Math.max(1, i10);
            za.h hVar = cVar.f510t;
            hVar.f37411a.clear();
            hVar.f37412b.clear();
            pivotLayoutManagerY0.u.f5582b = -1;
            PivotLayout pivotLayout = pivotLayoutManagerY0.f21145w;
            PivotLayout.a aVar = pivotLayout.f21155g;
            bb.b bVar = pivotLayout.f21150b;
            db.b bVar2 = pivotLayout.f21154f;
            PivotLayoutManager pivotLayoutManager = pivotLayout.f21149a;
            pivotLayout.f21157i = pivotLayout.f21151c.f493b > 1 ? new eb.a(pivotLayoutManager, bVar2, bVar, aVar) : new fb.a(pivotLayoutManager, bVar2, bVar, aVar);
            pivotLayout.c();
            pivotLayoutManagerY0.A0();
        }
    }

    public final void setSpanSizeLookup(za.h hVar) {
        PivotLayoutManager pivotLayoutManagerY0 = y0();
        ab.c cVar = pivotLayoutManagerY0.f21140q;
        if (hVar != cVar.f510t) {
            cVar.f510t = hVar;
            if (hVar != za.h.f37410e) {
                hVar.f37413c = true;
                hVar.f37414d = true;
            }
            pivotLayoutManagerY0.u.f5582b = -1;
            pivotLayoutManagerY0.A0();
        }
    }

    @Override // android.view.View
    public final void setWillNotDraw(boolean z10) {
        super.setWillNotDraw(z10);
    }

    public final void w0() {
        if (R() || getScrollState() != 0) {
            post(new com.applovin.impl.sdk.z(this, 3));
            return;
        }
        if (this.f3736q.size() == 0) {
            return;
        }
        RecyclerView.o oVar = this.f3731n;
        if (oVar != null) {
            oVar.c("Cannot invalidate item decorations during a scroll or layout");
        }
        T();
        requestLayout();
    }

    public final void x0(boolean z10) {
        boolean z11 = z10 && isFocusable();
        this.V0 = z11;
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            pivotLayoutManager.f21142s.f517c = z11;
        }
        if (z11) {
            requestFocus();
        }
    }

    public final PivotLayoutManager y0() {
        PivotLayoutManager pivotLayoutManager = this.T0;
        if (pivotLayoutManager != null) {
            return pivotLayoutManager;
        }
        throw new IllegalArgumentException("PivotLayoutManager is null. Check for unnecessary usages of RecyclerView.setLayoutManager(null) or just set a new PivotLayoutManager.");
    }

    public final void z0(pc.l<? super RecyclerView.n, ? extends RecyclerView.n> lVar) {
        ib.c spacingDecoration = getSpacingDecoration();
        RecyclerView.n nVar = (RecyclerView.n) lVar.invoke(spacingDecoration);
        if (spacingDecoration != null) {
            g0(spacingDecoration);
        }
        i(nVar);
    }
}
