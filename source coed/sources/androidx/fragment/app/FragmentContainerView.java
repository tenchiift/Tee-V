package androidx.fragment.app;

import android.animation.LayoutTransition;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import java.util.ArrayList;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class FragmentContainerView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f2718a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f2719b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public View.OnApplyWindowInsetsListener f2720c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2721d;

    public FragmentContainerView(Context context, AttributeSet attributeSet) {
        String str;
        super(context, attributeSet, 0);
        this.f2718a = new ArrayList();
        this.f2719b = new ArrayList();
        this.f2721d = true;
        if (attributeSet != null) {
            String classAttribute = attributeSet.getClassAttribute();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i1.a.f24183b, 0, 0);
            if (classAttribute == null) {
                classAttribute = typedArrayObtainStyledAttributes.getString(0);
                str = "android:name";
            } else {
                str = "class";
            }
            typedArrayObtainStyledAttributes.recycle();
            if (classAttribute == null || isInEditMode()) {
                return;
            }
            throw new UnsupportedOperationException("FragmentContainerView must be within a FragmentActivity to use " + str + "=\"" + classAttribute + '\"');
        }
    }

    public FragmentContainerView(Context context, AttributeSet attributeSet, FragmentManager fragmentManager) {
        View view;
        super(context, attributeSet);
        this.f2718a = new ArrayList();
        this.f2719b = new ArrayList();
        this.f2721d = true;
        String classAttribute = attributeSet.getClassAttribute();
        int i10 = 0;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i1.a.f24183b, 0, 0);
        classAttribute = classAttribute == null ? typedArrayObtainStyledAttributes.getString(0) : classAttribute;
        String string = typedArrayObtainStyledAttributes.getString(1);
        typedArrayObtainStyledAttributes.recycle();
        int id2 = getId();
        c cVarD = fragmentManager.D(id2);
        if (classAttribute != null && cVarD == null) {
            if (id2 == -1) {
                throw new IllegalStateException(a0.a.b("FragmentContainerView must have an android:id to add Fragment ", classAttribute, string != null ? " with tag ".concat(string) : ""));
            }
            e eVarI = fragmentManager.I();
            context.getClassLoader();
            c cVarA = eVarI.a(classAttribute);
            cVarA.f2825x = id2;
            cVarA.f2826y = id2;
            cVarA.f2827z = string;
            cVarA.f2822t = fragmentManager;
            j1.h<?> hVar = fragmentManager.f2741v;
            cVarA.u = hVar;
            cVarA.E = true;
            if ((hVar == null ? null : hVar.f25460a) != null) {
                cVarA.E = true;
            }
            a aVar = new a(fragmentManager);
            aVar.f2868o = true;
            cVarA.F = this;
            cVarA.f2818p = true;
            aVar.c(getId(), cVarA, string, 1);
            if (aVar.f2861g) {
                throw new IllegalStateException("This transaction is already being added to the back stack");
            }
            aVar.f2783q.B(aVar, true);
        }
        ArrayList arrayListD = fragmentManager.f2724c.d();
        int size = arrayListD.size();
        while (i10 < size) {
            Object obj = arrayListD.get(i10);
            i10++;
            f fVar = (f) obj;
            c cVar = fVar.f2851c;
            if (cVar.f2826y == getId() && (view = cVar.G) != null && view.getParent() == null) {
                cVar.F = this;
                fVar.b();
                fVar.k();
            }
        }
    }

    public final void a(View view) {
        if (this.f2719b.contains(view)) {
            this.f2718a.add(view);
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        Object tag = view.getTag(R.id.fragment_container_view_tag);
        if ((tag instanceof c ? (c) tag : null) != null) {
            super.addView(view, i10, layoutParams);
            return;
        }
        throw new IllegalStateException(("Views added to a FragmentContainerView must be associated with a Fragment. View " + view + " is not associated with a Fragment.").toString());
    }

    @Override // android.view.ViewGroup, android.view.View
    public final WindowInsets dispatchApplyWindowInsets(WindowInsets windowInsets) {
        x0 x0VarG;
        x0 x0VarG2 = x0.g(null, windowInsets);
        View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = this.f2720c;
        if (onApplyWindowInsetsListener != null) {
            x0VarG = x0.g(null, onApplyWindowInsetsListener.onApplyWindowInsets(this, windowInsets));
        } else {
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            WindowInsets windowInsetsF = x0VarG2.f();
            if (windowInsetsF != null) {
                WindowInsets windowInsetsB = i0.c.b(this, windowInsetsF);
                if (!windowInsetsB.equals(windowInsetsF)) {
                    x0VarG2 = x0.g(this, windowInsetsB);
                }
            }
            x0VarG = x0VarG2;
        }
        if (!x0VarG.f33986a.n()) {
            int childCount = getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                i0.b(getChildAt(i10), x0VarG);
            }
        }
        return windowInsets;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        if (this.f2721d) {
            ArrayList arrayList = this.f2718a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                super.drawChild(canvas, (View) obj, getDrawingTime());
            }
        }
        super.dispatchDraw(canvas);
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j) {
        if (this.f2721d) {
            ArrayList arrayList = this.f2718a;
            if (!arrayList.isEmpty() && arrayList.contains(view)) {
                return false;
            }
        }
        return super.drawChild(canvas, view, j);
    }

    @Override // android.view.ViewGroup
    public final void endViewTransition(View view) {
        this.f2719b.remove(view);
        if (this.f2718a.remove(view)) {
            this.f2721d = true;
        }
        super.endViewTransition(view);
    }

    public final <F extends c> F getFragment() {
        FragmentActivity fragmentActivity;
        c cVar;
        FragmentManager fragmentManagerG;
        View view = this;
        while (true) {
            fragmentActivity = null;
            if (view == null) {
                cVar = null;
                break;
            }
            Object tag = view.getTag(R.id.fragment_container_view_tag);
            cVar = tag instanceof c ? (c) tag : null;
            if (cVar != null) {
                break;
            }
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        if (cVar == null) {
            for (Context context = getContext(); context instanceof ContextWrapper; context = ((ContextWrapper) context).getBaseContext()) {
                if (context instanceof FragmentActivity) {
                    fragmentActivity = (FragmentActivity) context;
                    break;
                }
            }
            if (fragmentActivity == null) {
                throw new IllegalStateException("View " + this + " is not within a subclass of FragmentActivity.");
            }
            fragmentManagerG = fragmentActivity.g();
        } else {
            if (!cVar.q()) {
                throw new IllegalStateException("The Fragment " + cVar + " that owns View " + this + " has already been destroyed. Nested fragments should always use the child FragmentManager.");
            }
            fragmentManagerG = cVar.i();
        }
        return (F) fragmentManagerG.D(getId());
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        return windowInsets;
    }

    @Override // android.view.ViewGroup
    public final void removeAllViewsInLayout() {
        int childCount = getChildCount();
        while (true) {
            childCount--;
            if (-1 >= childCount) {
                super.removeAllViewsInLayout();
                return;
            }
            a(getChildAt(childCount));
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        a(view);
        super.removeView(view);
    }

    @Override // android.view.ViewGroup
    public final void removeViewAt(int i10) {
        a(getChildAt(i10));
        super.removeViewAt(i10);
    }

    @Override // android.view.ViewGroup
    public final void removeViewInLayout(View view) {
        a(view);
        super.removeViewInLayout(view);
    }

    @Override // android.view.ViewGroup
    public final void removeViews(int i10, int i11) {
        int i12 = i10 + i11;
        for (int i13 = i10; i13 < i12; i13++) {
            a(getChildAt(i13));
        }
        super.removeViews(i10, i11);
    }

    @Override // android.view.ViewGroup
    public final void removeViewsInLayout(int i10, int i11) {
        int i12 = i10 + i11;
        for (int i13 = i10; i13 < i12; i13++) {
            a(getChildAt(i13));
        }
        super.removeViewsInLayout(i10, i11);
    }

    public final void setDrawDisappearingViewsLast(boolean z10) {
        this.f2721d = z10;
    }

    @Override // android.view.ViewGroup
    public void setLayoutTransition(LayoutTransition layoutTransition) {
        throw new UnsupportedOperationException("FragmentContainerView does not support Layout Transitions or animateLayoutChanges=\"true\".");
    }

    @Override // android.view.View
    public void setOnApplyWindowInsetsListener(View.OnApplyWindowInsetsListener onApplyWindowInsetsListener) {
        this.f2720c = onApplyWindowInsetsListener;
    }

    @Override // android.view.ViewGroup
    public final void startViewTransition(View view) {
        if (view.getParent() == this) {
            this.f2719b.add(view);
        }
        super.startViewTransition(view);
    }
}
