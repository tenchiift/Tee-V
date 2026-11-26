package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.PopupWindow;
import com.huawei.hms.framework.common.NetworkUtil;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class f0 implements androidx.appcompat.view.menu.p {
    public static final Method A;
    public static final Method B;
    public static final Method C;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f2035a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ListAdapter f2036b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public DropDownListView f2037c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2040f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2041g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f2043i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2044k;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d f2047n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f2048o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public AdapterView.OnItemClickListener f2049p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public AdapterView.OnItemSelectedListener f2050q;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Handler f2054v;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Rect f2056x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f2057y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final k f2058z;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f2038d = -2;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2039e = -2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2042h = 1002;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2045l = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f2046m = NetworkUtil.UNAVAILABLE;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final g f2051r = new g();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final f f2052s = new f();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final e f2053t = new e();
    public final c u = new c();

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final Rect f2055w = new Rect();

    public static class a {
        public static int a(PopupWindow popupWindow, View view, int i10, boolean z10) {
            return popupWindow.getMaxAvailableHeight(view, i10, z10);
        }
    }

    public static class b {
        public static void a(PopupWindow popupWindow, Rect rect) {
            popupWindow.setEpicenterBounds(rect);
        }

        public static void b(PopupWindow popupWindow, boolean z10) {
            popupWindow.setIsClippedToScreen(z10);
        }
    }

    public class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            DropDownListView dropDownListView = f0.this.f2037c;
            if (dropDownListView != null) {
                dropDownListView.setListSelectionHidden(true);
                dropDownListView.requestLayout();
            }
        }
    }

    public class d extends DataSetObserver {
        public d() {
        }

        @Override // android.database.DataSetObserver
        public final void onChanged() {
            f0 f0Var = f0.this;
            if (f0Var.f2058z.isShowing()) {
                f0Var.show();
            }
        }

        @Override // android.database.DataSetObserver
        public final void onInvalidated() {
            f0.this.dismiss();
        }
    }

    public class e implements AbsListView.OnScrollListener {
        public e() {
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public final void onScroll(AbsListView absListView, int i10, int i11, int i12) {
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public final void onScrollStateChanged(AbsListView absListView, int i10) {
            f0 f0Var = f0.this;
            g gVar = f0Var.f2051r;
            k kVar = f0Var.f2058z;
            if (i10 != 1 || kVar.getInputMethodMode() == 2 || kVar.getContentView() == null) {
                return;
            }
            f0Var.f2054v.removeCallbacks(gVar);
            gVar.run();
        }
    }

    public class f implements View.OnTouchListener {
        public f() {
        }

        @Override // android.view.View.OnTouchListener
        public final boolean onTouch(View view, MotionEvent motionEvent) {
            f0 f0Var = f0.this;
            g gVar = f0Var.f2051r;
            Handler handler = f0Var.f2054v;
            k kVar = f0Var.f2058z;
            int action = motionEvent.getAction();
            int x2 = (int) motionEvent.getX();
            int y8 = (int) motionEvent.getY();
            if (action == 0 && kVar != null && kVar.isShowing() && x2 >= 0 && x2 < kVar.getWidth() && y8 >= 0 && y8 < kVar.getHeight()) {
                handler.postDelayed(gVar, 250L);
                return false;
            }
            if (action != 1) {
                return false;
            }
            handler.removeCallbacks(gVar);
            return false;
        }
    }

    public class g implements Runnable {
        public g() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            f0 f0Var = f0.this;
            DropDownListView dropDownListView = f0Var.f2037c;
            if (dropDownListView == null || !dropDownListView.isAttachedToWindow() || f0Var.f2037c.getCount() <= f0Var.f2037c.getChildCount() || f0Var.f2037c.getChildCount() > f0Var.f2046m) {
                return;
            }
            f0Var.f2058z.setInputMethodMode(2);
            f0Var.show();
        }
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        Class cls = Boolean.TYPE;
        if (i10 <= 28) {
            try {
                A = PopupWindow.class.getDeclaredMethod("setClipToScreenEnabled", cls);
            } catch (NoSuchMethodException unused) {
                Log.i("ListPopupWindow", "Could not find method setClipToScreenEnabled() on PopupWindow. Oh well.");
            }
            try {
                C = PopupWindow.class.getDeclaredMethod("setEpicenterBounds", Rect.class);
            } catch (NoSuchMethodException unused2) {
                Log.i("ListPopupWindow", "Could not find method setEpicenterBounds(Rect) on PopupWindow. Oh well.");
            }
        }
        if (Build.VERSION.SDK_INT <= 23) {
            try {
                B = PopupWindow.class.getDeclaredMethod("getMaxAvailableHeight", View.class, Integer.TYPE, cls);
            } catch (NoSuchMethodException unused3) {
                Log.i("ListPopupWindow", "Could not find method getMaxAvailableHeight(View, int, boolean) on PopupWindow. Oh well.");
            }
        }
    }

    public f0(Context context, AttributeSet attributeSet, int i10, int i11) {
        int resourceId;
        this.f2035a = context;
        this.f2054v = new Handler(context.getMainLooper());
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24170o, i10, 0);
        this.f2040f = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 0);
        int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, 0);
        this.f2041g = dimensionPixelOffset;
        if (dimensionPixelOffset != 0) {
            this.f2043i = true;
        }
        typedArrayObtainStyledAttributes.recycle();
        k kVar = new k(context, attributeSet, i10, 0);
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, i.a.f24174s, i10, 0);
        if (typedArrayObtainStyledAttributes2.hasValue(2)) {
            w0.e.a(kVar, typedArrayObtainStyledAttributes2.getBoolean(2, false));
        }
        kVar.setBackgroundDrawable((!typedArrayObtainStyledAttributes2.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes2.getResourceId(0, 0)) == 0) ? typedArrayObtainStyledAttributes2.getDrawable(0) : cc.f.d(resourceId, context));
        typedArrayObtainStyledAttributes2.recycle();
        this.f2058z = kVar;
        kVar.setInputMethodMode(1);
    }

    @Override // androidx.appcompat.view.menu.p
    public final boolean a() {
        return this.f2058z.isShowing();
    }

    public final int b() {
        return this.f2040f;
    }

    public final void d(int i10) {
        this.f2040f = i10;
    }

    @Override // androidx.appcompat.view.menu.p
    public final void dismiss() {
        k kVar = this.f2058z;
        kVar.dismiss();
        kVar.setContentView(null);
        this.f2037c = null;
        this.f2054v.removeCallbacks(this.f2051r);
    }

    public final Drawable f() {
        return this.f2058z.getBackground();
    }

    public final void h(int i10) {
        this.f2041g = i10;
        this.f2043i = true;
    }

    public final int k() {
        if (this.f2043i) {
            return this.f2041g;
        }
        return 0;
    }

    public void l(ListAdapter listAdapter) {
        d dVar = this.f2047n;
        if (dVar == null) {
            this.f2047n = new d();
        } else {
            ListAdapter listAdapter2 = this.f2036b;
            if (listAdapter2 != null) {
                listAdapter2.unregisterDataSetObserver(dVar);
            }
        }
        this.f2036b = listAdapter;
        if (listAdapter != null) {
            listAdapter.registerDataSetObserver(this.f2047n);
        }
        DropDownListView dropDownListView = this.f2037c;
        if (dropDownListView != null) {
            dropDownListView.setAdapter(this.f2036b);
        }
    }

    @Override // androidx.appcompat.view.menu.p
    public final ListView n() {
        return this.f2037c;
    }

    public final void o(Drawable drawable) {
        this.f2058z.setBackgroundDrawable(drawable);
    }

    public DropDownListView p(Context context, boolean z10) {
        return new DropDownListView(context, z10);
    }

    public final void q(int i10) {
        Drawable background = this.f2058z.getBackground();
        if (background == null) {
            this.f2039e = i10;
            return;
        }
        Rect rect = this.f2055w;
        background.getPadding(rect);
        this.f2039e = rect.left + rect.right + i10;
    }

    @Override // androidx.appcompat.view.menu.p
    public final void show() {
        int i10;
        int iA;
        int iMakeMeasureSpec;
        int paddingBottom;
        DropDownListView dropDownListView;
        DropDownListView dropDownListView2 = this.f2037c;
        Context context = this.f2035a;
        k kVar = this.f2058z;
        if (dropDownListView2 == null) {
            DropDownListView dropDownListViewP = p(context, !this.f2057y);
            this.f2037c = dropDownListViewP;
            dropDownListViewP.setAdapter(this.f2036b);
            this.f2037c.setOnItemClickListener(this.f2049p);
            this.f2037c.setFocusable(true);
            this.f2037c.setFocusableInTouchMode(true);
            this.f2037c.setOnItemSelectedListener(new e0(this));
            this.f2037c.setOnScrollListener(this.f2053t);
            AdapterView.OnItemSelectedListener onItemSelectedListener = this.f2050q;
            if (onItemSelectedListener != null) {
                this.f2037c.setOnItemSelectedListener(onItemSelectedListener);
            }
            kVar.setContentView(this.f2037c);
        }
        Drawable background = kVar.getBackground();
        Rect rect = this.f2055w;
        if (background != null) {
            background.getPadding(rect);
            int i11 = rect.top;
            i10 = rect.bottom + i11;
            if (!this.f2043i) {
                this.f2041g = -i11;
            }
        } else {
            rect.setEmpty();
            i10 = 0;
        }
        boolean z10 = kVar.getInputMethodMode() == 2;
        View view = this.f2048o;
        int i12 = this.f2041g;
        if (Build.VERSION.SDK_INT <= 23) {
            Method method = B;
            if (method != null) {
                try {
                    iA = ((Integer) method.invoke(kVar, view, Integer.valueOf(i12), Boolean.valueOf(z10))).intValue();
                } catch (Exception unused) {
                    Log.i("ListPopupWindow", "Could not call getMaxAvailableHeightMethod(View, int, boolean) on PopupWindow. Using the public version.");
                    iA = kVar.getMaxAvailableHeight(view, i12);
                }
            } else {
                iA = kVar.getMaxAvailableHeight(view, i12);
            }
        } else {
            iA = a.a(kVar, view, i12, z10);
        }
        int i13 = this.f2038d;
        if (i13 == -1) {
            paddingBottom = iA + i10;
        } else {
            int i14 = this.f2039e;
            if (i14 != -2) {
                iMakeMeasureSpec = i14 != -1 ? View.MeasureSpec.makeMeasureSpec(i14, 1073741824) : View.MeasureSpec.makeMeasureSpec(context.getResources().getDisplayMetrics().widthPixels - (rect.left + rect.right), 1073741824);
            } else {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(context.getResources().getDisplayMetrics().widthPixels - (rect.left + rect.right), Integer.MIN_VALUE);
            }
            int iA2 = this.f2037c.a(iMakeMeasureSpec, iA);
            paddingBottom = iA2 + (iA2 > 0 ? this.f2037c.getPaddingBottom() + this.f2037c.getPaddingTop() + i10 : 0);
        }
        boolean z11 = kVar.getInputMethodMode() == 2;
        w0.e.b(kVar, this.f2042h);
        if (kVar.isShowing()) {
            if (this.f2048o.isAttachedToWindow()) {
                int width = this.f2039e;
                if (width == -1) {
                    width = -1;
                } else if (width == -2) {
                    width = this.f2048o.getWidth();
                }
                if (i13 == -1) {
                    i13 = z11 ? paddingBottom : -1;
                    if (z11) {
                        kVar.setWidth(this.f2039e == -1 ? -1 : 0);
                        kVar.setHeight(0);
                    } else {
                        kVar.setWidth(this.f2039e == -1 ? -1 : 0);
                        kVar.setHeight(-1);
                    }
                } else if (i13 == -2) {
                    i13 = paddingBottom;
                }
                kVar.setOutsideTouchable(true);
                int i15 = width;
                View view2 = this.f2048o;
                int i16 = this.f2040f;
                int i17 = this.f2041g;
                int i18 = i15 < 0 ? -1 : i15;
                if (i13 < 0) {
                    i13 = -1;
                }
                kVar.update(view2, i16, i17, i18, i13);
                return;
            }
            return;
        }
        int width2 = this.f2039e;
        if (width2 == -1) {
            width2 = -1;
        } else if (width2 == -2) {
            width2 = this.f2048o.getWidth();
        }
        if (i13 == -1) {
            i13 = -1;
        } else if (i13 == -2) {
            i13 = paddingBottom;
        }
        kVar.setWidth(width2);
        kVar.setHeight(i13);
        if (Build.VERSION.SDK_INT <= 28) {
            Method method2 = A;
            if (method2 != null) {
                try {
                    method2.invoke(kVar, Boolean.TRUE);
                } catch (Exception unused2) {
                    Log.i("ListPopupWindow", "Could not call setClipToScreenEnabled() on PopupWindow. Oh well.");
                }
            }
        } else {
            b.b(kVar, true);
        }
        kVar.setOutsideTouchable(true);
        kVar.setTouchInterceptor(this.f2052s);
        if (this.f2044k) {
            w0.e.a(kVar, this.j);
        }
        if (Build.VERSION.SDK_INT <= 28) {
            Method method3 = C;
            if (method3 != null) {
                try {
                    method3.invoke(kVar, this.f2056x);
                } catch (Exception e10) {
                    Log.e("ListPopupWindow", "Could not invoke setEpicenterBounds on PopupWindow", e10);
                }
            }
        } else {
            b.a(kVar, this.f2056x);
        }
        kVar.showAsDropDown(this.f2048o, this.f2040f, this.f2041g, this.f2045l);
        this.f2037c.setSelection(-1);
        if ((!this.f2057y || this.f2037c.isInTouchMode()) && (dropDownListView = this.f2037c) != null) {
            dropDownListView.setListSelectionHidden(true);
            dropDownListView.requestLayout();
        }
        if (this.f2057y) {
            return;
        }
        this.f2054v.post(this.u);
    }
}
