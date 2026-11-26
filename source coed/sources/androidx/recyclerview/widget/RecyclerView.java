package androidx.recyclerview.widget;

import android.R;
import android.animation.LayoutTransition;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.Observable;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.os.Trace;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.Display;
import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Interpolator;
import android.widget.EdgeEffect;
import android.widget.OverScroller;
import androidx.customview.view.AbsSavedState;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;
import t0.i0;
import t0.j0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public class RecyclerView extends ViewGroup implements t0.o {
    public static boolean E0;
    public static boolean F0;
    public static final int[] G0 = {R.attr.nestedScrollingEnabled};
    public static final float H0 = (float) (Math.log(0.78d) / Math.log(0.9d));
    public static final boolean I0;
    public static final boolean J0;
    public static final Class<?>[] K0;
    public static final c L0;
    public static final a0 M0;
    public int A;
    public int A0;
    public boolean B;
    public final boolean B0;
    public final AccessibilityManager C;
    public final d C0;
    public ArrayList D;
    public final t0.e D0;
    public boolean E;
    public boolean F;
    public int G;
    public int H;
    public k I;
    public EdgeEffect J;
    public EdgeEffect K;
    public EdgeEffect L;
    public EdgeEffect M;
    public l N;
    public int O;
    public int P;
    public VelocityTracker Q;
    public int R;
    public int S;
    public int T;
    public int U;
    public int V;
    public r W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f3706a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final int f3707a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f3708b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final int f3709b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v f3710c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final float f3711c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public SavedState f3712d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final float f3713d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final androidx.recyclerview.widget.a f3714e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f3715e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final androidx.recyclerview.widget.d f3716f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public final c0 f3717f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final androidx.recyclerview.widget.c0 f3718g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public androidx.recyclerview.widget.m f3719g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3720h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final androidx.recyclerview.widget.m.b f3721h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f3722i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final z f3723i0;
    public final Rect j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public t f3724j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Rect f3725k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public ArrayList f3726k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RectF f3727l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f3728l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public f f3729m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f3730m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public o f3731n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final m f3732n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public w f3733o;
    public boolean o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f3734p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public androidx.recyclerview.widget.x f3735p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList<n> f3736q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public j f3737q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList<s> f3738r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final int[] f3739r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public s f3740s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public t0.p f3741s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f3742t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final int[] f3743t0;
    public boolean u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final int[] f3744u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f3745v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final int[] f3746v0;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f3747w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final ArrayList f3748w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f3749x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final b f3750x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f3751y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public boolean f3752y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3753z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f3754z0;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Parcelable f3755c;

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
            this.f3755c = parcel.readParcelable(classLoader == null ? o.class.getClassLoader() : classLoader);
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeParcelable(this.f3755c, 0);
        }
    }

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            RecyclerView recyclerView = RecyclerView.this;
            if (!recyclerView.f3745v || recyclerView.isLayoutRequested()) {
                return;
            }
            if (!recyclerView.f3742t) {
                recyclerView.requestLayout();
            } else if (recyclerView.f3751y) {
                recyclerView.f3749x = true;
            } else {
                recyclerView.p();
            }
        }
    }

    public static class a0 extends k {
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            RecyclerView recyclerView = RecyclerView.this;
            l lVar = recyclerView.N;
            if (lVar != null) {
                lVar.g();
            }
            recyclerView.o0 = false;
        }
    }

    public static abstract class b0 {
    }

    public class c implements Interpolator {
        @Override // android.animation.TimeInterpolator
        public final float getInterpolation(float f10) {
            float f11 = f10 - 1.0f;
            return (f11 * f11 * f11 * f11 * f11) + 1.0f;
        }
    }

    public class c0 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3758a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3759b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public OverScroller f3760c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Interpolator f3761d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f3762e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f3763f;

        public c0() {
            c cVar = RecyclerView.L0;
            this.f3761d = cVar;
            this.f3762e = false;
            this.f3763f = false;
            this.f3760c = new OverScroller(RecyclerView.this.getContext(), cVar);
        }

        public final void a(int i10, int i11) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.setScrollState(2);
            this.f3759b = 0;
            this.f3758a = 0;
            Interpolator interpolator = this.f3761d;
            c cVar = RecyclerView.L0;
            if (interpolator != cVar) {
                this.f3761d = cVar;
                this.f3760c = new OverScroller(recyclerView.getContext(), cVar);
            }
            this.f3760c.fling(0, 0, i10, i11, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
            b();
        }

        public final void b() {
            if (this.f3762e) {
                this.f3763f = true;
                return;
            }
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.removeCallbacks(this);
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            recyclerView.postOnAnimation(this);
        }

        public final void c(int i10, int i11, int i12, Interpolator interpolator) {
            RecyclerView recyclerView = RecyclerView.this;
            if (i12 == Integer.MIN_VALUE) {
                int iAbs = Math.abs(i10);
                int iAbs2 = Math.abs(i11);
                boolean z10 = iAbs > iAbs2;
                int width = z10 ? recyclerView.getWidth() : recyclerView.getHeight();
                if (!z10) {
                    iAbs = iAbs2;
                }
                i12 = Math.min((int) (((iAbs / width) + 1.0f) * 300.0f), 2000);
            }
            int i13 = i12;
            if (interpolator == null) {
                interpolator = RecyclerView.L0;
            }
            if (this.f3761d != interpolator) {
                this.f3761d = interpolator;
                this.f3760c = new OverScroller(recyclerView.getContext(), interpolator);
            }
            this.f3759b = 0;
            this.f3758a = 0;
            recyclerView.setScrollState(2);
            this.f3760c.startScroll(0, 0, i10, i11, i13);
            if (Build.VERSION.SDK_INT < 23) {
                this.f3760c.computeScrollOffset();
            }
            b();
        }

        @Override // java.lang.Runnable
        public final void run() {
            int i10;
            int i11;
            int i12;
            int i13;
            int i14;
            RecyclerView recyclerView = RecyclerView.this;
            int[] iArr = recyclerView.f3746v0;
            if (recyclerView.f3731n == null) {
                recyclerView.removeCallbacks(this);
                this.f3760c.abortAnimation();
                return;
            }
            this.f3763f = false;
            this.f3762e = true;
            recyclerView.p();
            OverScroller overScroller = this.f3760c;
            if (overScroller.computeScrollOffset()) {
                int currX = overScroller.getCurrX();
                int currY = overScroller.getCurrY();
                int i15 = currX - this.f3758a;
                int i16 = currY - this.f3759b;
                this.f3758a = currX;
                this.f3759b = currY;
                int iO = RecyclerView.o(i15, recyclerView.J, recyclerView.L, recyclerView.getWidth());
                int iO2 = RecyclerView.o(i16, recyclerView.K, recyclerView.M, recyclerView.getHeight());
                int[] iArr2 = recyclerView.f3746v0;
                iArr2[0] = 0;
                iArr2[1] = 0;
                if (recyclerView.v(iO, iO2, 1, iArr2, null)) {
                    iO -= iArr[0];
                    iO2 -= iArr[1];
                }
                if (recyclerView.getOverScrollMode() != 2) {
                    recyclerView.n(iO, iO2);
                }
                if (recyclerView.f3729m != null) {
                    iArr[0] = 0;
                    iArr[1] = 0;
                    recyclerView.j0(iArr, iO, iO2);
                    int i17 = iArr[0];
                    int i18 = iArr[1];
                    int i19 = iO - i17;
                    int i20 = iO2 - i18;
                    y yVar = recyclerView.f3731n.f3782e;
                    if (yVar != null && !yVar.f3821d && yVar.f3822e) {
                        int iB = recyclerView.f3723i0.b();
                        if (iB == 0) {
                            yVar.f();
                        } else if (yVar.f3818a >= iB) {
                            yVar.f3818a = iB - 1;
                            yVar.b(i17, i18);
                        } else {
                            yVar.b(i17, i18);
                        }
                    }
                    i10 = i19;
                    i12 = i17;
                    i11 = i20;
                    i13 = i18;
                } else {
                    i10 = iO;
                    i11 = iO2;
                    i12 = 0;
                    i13 = 0;
                }
                if (!recyclerView.f3736q.isEmpty()) {
                    recyclerView.invalidate();
                }
                int[] iArr3 = recyclerView.f3746v0;
                iArr3[0] = 0;
                iArr3[1] = 0;
                recyclerView.w(i12, i13, i10, i11, null, 1, iArr3);
                int i21 = i10 - iArr[0];
                int i22 = i11 - iArr[1];
                if (i12 != 0 || i13 != 0) {
                    recyclerView.x(i12, i13);
                }
                if (!recyclerView.awakenScrollBars()) {
                    recyclerView.invalidate();
                }
                boolean z10 = overScroller.isFinished() || (((overScroller.getCurrX() == overScroller.getFinalX()) || i21 != 0) && ((overScroller.getCurrY() == overScroller.getFinalY()) || i22 != 0));
                y yVar2 = recyclerView.f3731n.f3782e;
                if ((yVar2 == null || !yVar2.f3821d) && z10) {
                    if (recyclerView.getOverScrollMode() != 2) {
                        int currVelocity = (int) overScroller.getCurrVelocity();
                        if (i21 < 0) {
                            i14 = -currVelocity;
                        } else {
                            i14 = i21 > 0 ? currVelocity : 0;
                        }
                        if (i22 < 0) {
                            currVelocity = -currVelocity;
                        } else if (i22 <= 0) {
                            currVelocity = 0;
                        }
                        if (i14 < 0) {
                            recyclerView.z();
                            if (recyclerView.J.isFinished()) {
                                recyclerView.J.onAbsorb(-i14);
                            }
                        } else if (i14 > 0) {
                            recyclerView.A();
                            if (recyclerView.L.isFinished()) {
                                recyclerView.L.onAbsorb(i14);
                            }
                        }
                        if (currVelocity < 0) {
                            recyclerView.B();
                            if (recyclerView.K.isFinished()) {
                                recyclerView.K.onAbsorb(-currVelocity);
                            }
                        } else if (currVelocity > 0) {
                            recyclerView.y();
                            if (recyclerView.M.isFinished()) {
                                recyclerView.M.onAbsorb(currVelocity);
                            }
                        }
                        if (i14 != 0 || currVelocity != 0) {
                            recyclerView.postInvalidateOnAnimation();
                        }
                    }
                    if (RecyclerView.J0) {
                        androidx.recyclerview.widget.m.b bVar = recyclerView.f3721h0;
                        int[] iArr4 = bVar.f4036c;
                        if (iArr4 != null) {
                            Arrays.fill(iArr4, -1);
                        }
                        bVar.f4037d = 0;
                    }
                } else {
                    b();
                    androidx.recyclerview.widget.m mVar = recyclerView.f3719g0;
                    if (mVar != null) {
                        mVar.a(recyclerView, i12, i13);
                    }
                }
                if (Build.VERSION.SDK_INT >= 35) {
                    i.a(recyclerView, Math.abs(overScroller.getCurrVelocity()));
                }
            }
            y yVar3 = recyclerView.f3731n.f3782e;
            if (yVar3 != null && yVar3.f3821d) {
                yVar3.b(0, 0);
            }
            this.f3762e = false;
            if (!this.f3763f) {
                recyclerView.setScrollState(0);
                recyclerView.u0(1);
            } else {
                recyclerView.removeCallbacks(this);
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                recyclerView.postOnAnimation(this);
            }
        }
    }

    public class d {
        public d() {
        }

        /* JADX WARN: Code duplicated, block: B:9:0x001d  */
        public final void a(d0 d0Var, l.b bVar, l.b bVar2) {
            boolean zJ;
            d0Var.setIsRecyclable(false);
            RecyclerView recyclerView = RecyclerView.this;
            androidx.recyclerview.widget.z zVar = (androidx.recyclerview.widget.z) recyclerView.N;
            if (bVar != null) {
                zVar.getClass();
                int i10 = bVar.f3775a;
                int i11 = bVar2.f3775a;
                if (i10 == i11 && bVar.f3776b == bVar2.f3776b) {
                    zVar.h(d0Var);
                    zJ = true;
                } else {
                    zJ = zVar.j(d0Var, i10, bVar.f3776b, i11, bVar2.f3776b);
                }
            } else {
                zVar.h(d0Var);
                zJ = true;
            }
            if (zJ) {
                recyclerView.Z();
            }
        }

        public final void b(d0 d0Var, l.b bVar, l.b bVar2) {
            boolean zJ;
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.f3710c.m(d0Var);
            recyclerView.h(d0Var);
            d0Var.setIsRecyclable(false);
            androidx.recyclerview.widget.z zVar = (androidx.recyclerview.widget.z) recyclerView.N;
            zVar.getClass();
            int i10 = bVar.f3775a;
            int i11 = bVar.f3776b;
            View view = d0Var.itemView;
            int left = bVar2 == null ? view.getLeft() : bVar2.f3775a;
            int top = bVar2 == null ? view.getTop() : bVar2.f3776b;
            if (d0Var.isRemoved() || (i10 == left && i11 == top)) {
                zVar.k(d0Var);
                zJ = true;
            } else {
                view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
                zJ = zVar.j(d0Var, i10, i11, left, top);
            }
            if (zJ) {
                recyclerView.Z();
            }
        }
    }

    public static abstract class d0 {
        static final int FLAG_ADAPTER_FULLUPDATE = 1024;
        static final int FLAG_ADAPTER_POSITION_UNKNOWN = 512;
        static final int FLAG_APPEARED_IN_PRE_LAYOUT = 4096;
        static final int FLAG_BOUNCED_FROM_HIDDEN_LIST = 8192;
        static final int FLAG_BOUND = 1;
        static final int FLAG_IGNORE = 128;
        static final int FLAG_INVALID = 4;
        static final int FLAG_MOVED = 2048;
        static final int FLAG_NOT_RECYCLABLE = 16;
        static final int FLAG_REMOVED = 8;
        static final int FLAG_RETURNED_FROM_SCRAP = 32;
        static final int FLAG_TMP_DETACHED = 256;
        static final int FLAG_UPDATE = 2;
        private static final List<Object> FULLUPDATE_PAYLOADS = Collections.EMPTY_LIST;
        static final int PENDING_ACCESSIBILITY_STATE_NOT_SET = -1;
        public final View itemView;
        f<? extends d0> mBindingAdapter;
        int mFlags;
        WeakReference<RecyclerView> mNestedRecyclerView;
        RecyclerView mOwnerRecyclerView;
        int mPosition = -1;
        int mOldPosition = -1;
        long mItemId = -1;
        int mItemViewType = -1;
        int mPreLayoutPosition = -1;
        d0 mShadowedHolder = null;
        d0 mShadowingHolder = null;
        List<Object> mPayloads = null;
        List<Object> mUnmodifiedPayloads = null;
        private int mIsRecyclableCount = 0;
        v mScrapContainer = null;
        boolean mInChangeScrap = false;
        private int mWasImportantForAccessibilityBeforeHidden = 0;
        int mPendingAccessibilityState = -1;

        public d0(View view) {
            if (view == null) {
                throw new IllegalArgumentException("itemView may not be null");
            }
            this.itemView = view;
        }

        private void createPayloadsIfNeeded() {
            if (this.mPayloads == null) {
                ArrayList arrayList = new ArrayList();
                this.mPayloads = arrayList;
                this.mUnmodifiedPayloads = DesugarCollections.unmodifiableList(arrayList);
            }
        }

        public void addChangePayload(Object obj) {
            if (obj == null) {
                addFlags(1024);
            } else if ((1024 & this.mFlags) == 0) {
                createPayloadsIfNeeded();
                this.mPayloads.add(obj);
            }
        }

        public void addFlags(int i10) {
            this.mFlags = i10 | this.mFlags;
        }

        public void clearOldPosition() {
            this.mOldPosition = -1;
            this.mPreLayoutPosition = -1;
        }

        public void clearPayload() {
            List<Object> list = this.mPayloads;
            if (list != null) {
                list.clear();
            }
            this.mFlags &= -1025;
        }

        public void clearReturnedFromScrapFlag() {
            this.mFlags &= -33;
        }

        public void clearTmpDetachFlag() {
            this.mFlags &= -257;
        }

        public boolean doesTransientStatePreventRecycling() {
            if ((this.mFlags & 16) != 0) {
                return false;
            }
            View view = this.itemView;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            return view.hasTransientState();
        }

        public void flagRemovedAndOffsetPosition(int i10, int i11, boolean z10) {
            addFlags(8);
            offsetPosition(i11, z10);
            this.mPosition = i10;
        }

        public final int getAbsoluteAdapterPosition() {
            RecyclerView recyclerView = this.mOwnerRecyclerView;
            if (recyclerView == null) {
                return -1;
            }
            return recyclerView.L(this);
        }

        @Deprecated
        public final int getAdapterPosition() {
            return getBindingAdapterPosition();
        }

        public final f<? extends d0> getBindingAdapter() {
            return this.mBindingAdapter;
        }

        public final int getBindingAdapterPosition() {
            RecyclerView recyclerView;
            f adapter;
            int iL;
            if (this.mBindingAdapter == null || (recyclerView = this.mOwnerRecyclerView) == null || (adapter = recyclerView.getAdapter()) == null || (iL = this.mOwnerRecyclerView.L(this)) == -1) {
                return -1;
            }
            return adapter.findRelativeAdapterPositionIn(this.mBindingAdapter, this, iL);
        }

        public final long getItemId() {
            return this.mItemId;
        }

        public final int getItemViewType() {
            return this.mItemViewType;
        }

        public final int getLayoutPosition() {
            int i10 = this.mPreLayoutPosition;
            return i10 == -1 ? this.mPosition : i10;
        }

        public final int getOldPosition() {
            return this.mOldPosition;
        }

        @Deprecated
        public final int getPosition() {
            int i10 = this.mPreLayoutPosition;
            return i10 == -1 ? this.mPosition : i10;
        }

        public List<Object> getUnmodifiedPayloads() {
            if ((this.mFlags & 1024) != 0) {
                return FULLUPDATE_PAYLOADS;
            }
            List<Object> list = this.mPayloads;
            return (list == null || list.size() == 0) ? FULLUPDATE_PAYLOADS : this.mUnmodifiedPayloads;
        }

        public boolean hasAnyOfTheFlags(int i10) {
            return (i10 & this.mFlags) != 0;
        }

        public boolean isAdapterPositionUnknown() {
            return (this.mFlags & 512) != 0 || isInvalid();
        }

        public boolean isAttachedToTransitionOverlay() {
            return (this.itemView.getParent() == null || this.itemView.getParent() == this.mOwnerRecyclerView) ? false : true;
        }

        public boolean isBound() {
            return (this.mFlags & 1) != 0;
        }

        public boolean isInvalid() {
            return (this.mFlags & 4) != 0;
        }

        public final boolean isRecyclable() {
            if ((this.mFlags & 16) != 0) {
                return false;
            }
            View view = this.itemView;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            return !view.hasTransientState();
        }

        public boolean isRemoved() {
            return (this.mFlags & 8) != 0;
        }

        public boolean isScrap() {
            return this.mScrapContainer != null;
        }

        public boolean isTmpDetached() {
            return (this.mFlags & 256) != 0;
        }

        public boolean isUpdated() {
            return (this.mFlags & 2) != 0;
        }

        public boolean needsUpdate() {
            return (this.mFlags & 2) != 0;
        }

        public void offsetPosition(int i10, boolean z10) {
            if (this.mOldPosition == -1) {
                this.mOldPosition = this.mPosition;
            }
            if (this.mPreLayoutPosition == -1) {
                this.mPreLayoutPosition = this.mPosition;
            }
            if (z10) {
                this.mPreLayoutPosition += i10;
            }
            this.mPosition += i10;
            if (this.itemView.getLayoutParams() != null) {
                ((p) this.itemView.getLayoutParams()).f3800c = true;
            }
        }

        public void onEnteredHiddenState(RecyclerView recyclerView) {
            int i10 = this.mPendingAccessibilityState;
            if (i10 != -1) {
                this.mWasImportantForAccessibilityBeforeHidden = i10;
            } else {
                this.mWasImportantForAccessibilityBeforeHidden = this.itemView.getImportantForAccessibility();
            }
            if (!recyclerView.R()) {
                this.itemView.setImportantForAccessibility(4);
            } else {
                this.mPendingAccessibilityState = 4;
                recyclerView.f3748w0.add(this);
            }
        }

        public void onLeftHiddenState(RecyclerView recyclerView) {
            int i10 = this.mWasImportantForAccessibilityBeforeHidden;
            if (recyclerView.R()) {
                this.mPendingAccessibilityState = i10;
                recyclerView.f3748w0.add(this);
            } else {
                this.itemView.setImportantForAccessibility(i10);
            }
            this.mWasImportantForAccessibilityBeforeHidden = 0;
        }

        public void resetInternal() {
            if (RecyclerView.E0 && isTmpDetached()) {
                throw new IllegalStateException("Attempting to reset temp-detached ViewHolder: " + this + ". ViewHolders should be fully detached before resetting.");
            }
            this.mFlags = 0;
            this.mPosition = -1;
            this.mOldPosition = -1;
            this.mItemId = -1L;
            this.mPreLayoutPosition = -1;
            this.mIsRecyclableCount = 0;
            this.mShadowedHolder = null;
            this.mShadowingHolder = null;
            clearPayload();
            this.mWasImportantForAccessibilityBeforeHidden = 0;
            this.mPendingAccessibilityState = -1;
            RecyclerView.l(this);
        }

        public void saveOldPosition() {
            if (this.mOldPosition == -1) {
                this.mOldPosition = this.mPosition;
            }
        }

        public void setFlags(int i10, int i11) {
            this.mFlags = (i10 & i11) | (this.mFlags & (~i11));
        }

        public final void setIsRecyclable(boolean z10) {
            int i10 = this.mIsRecyclableCount;
            int i11 = z10 ? i10 - 1 : i10 + 1;
            this.mIsRecyclableCount = i11;
            if (i11 < 0) {
                this.mIsRecyclableCount = 0;
                if (RecyclerView.E0) {
                    throw new RuntimeException("isRecyclable decremented below 0: unmatched pair of setIsRecyable() calls for " + this);
                }
                Log.e("View", "isRecyclable decremented below 0: unmatched pair of setIsRecyable() calls for " + this);
            } else if (!z10 && i11 == 1) {
                this.mFlags |= 16;
            } else if (z10 && i11 == 0) {
                this.mFlags &= -17;
            }
            if (RecyclerView.F0) {
                toString();
            }
        }

        public void setScrapContainer(v vVar, boolean z10) {
            this.mScrapContainer = vVar;
            this.mInChangeScrap = z10;
        }

        public boolean shouldBeKeptAsChild() {
            return (this.mFlags & 16) != 0;
        }

        public boolean shouldIgnore() {
            return (this.mFlags & 128) != 0;
        }

        public void stopIgnoring() {
            this.mFlags &= -129;
        }

        public String toString() {
            StringBuilder sbF = androidx.appcompat.app.t.f(getClass().isAnonymousClass() ? "ViewHolder" : getClass().getSimpleName(), "{");
            sbF.append(Integer.toHexString(hashCode()));
            sbF.append(" position=");
            sbF.append(this.mPosition);
            sbF.append(" id=");
            sbF.append(this.mItemId);
            sbF.append(", oldPos=");
            sbF.append(this.mOldPosition);
            sbF.append(", pLpos:");
            sbF.append(this.mPreLayoutPosition);
            StringBuilder sb2 = new StringBuilder(sbF.toString());
            if (isScrap()) {
                sb2.append(" scrap ");
                sb2.append(this.mInChangeScrap ? "[changeScrap]" : "[attachedScrap]");
            }
            if (isInvalid()) {
                sb2.append(" invalid");
            }
            if (!isBound()) {
                sb2.append(" unbound");
            }
            if (needsUpdate()) {
                sb2.append(" update");
            }
            if (isRemoved()) {
                sb2.append(" removed");
            }
            if (shouldIgnore()) {
                sb2.append(" ignored");
            }
            if (isTmpDetached()) {
                sb2.append(" tmpDetached");
            }
            if (!isRecyclable()) {
                sb2.append(" not recyclable(" + this.mIsRecyclableCount + ")");
            }
            if (isAdapterPositionUnknown()) {
                sb2.append(" undefined adapter position");
            }
            if (this.itemView.getParent() == null) {
                sb2.append(" no parent");
            }
            sb2.append("}");
            return sb2.toString();
        }

        public void unScrap() {
            this.mScrapContainer.m(this);
        }

        public boolean wasReturnedFromScrap() {
            return (this.mFlags & 32) != 0;
        }
    }

    public class e implements t0.f {
        public e() {
        }

        @Override // t0.f
        public final boolean a(float f10) {
            int i10;
            int i11;
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.f3731n.f()) {
                i11 = (int) f10;
                i10 = 0;
            } else {
                i10 = recyclerView.f3731n.e() ? (int) f10 : 0;
                i11 = 0;
            }
            if (i10 == 0 && i11 == 0) {
                return false;
            }
            recyclerView.v0();
            return recyclerView.K(i10, i11, 0, NetworkUtil.UNAVAILABLE);
        }

        @Override // t0.f
        public final float b() {
            float f10;
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.f3731n.f()) {
                f10 = recyclerView.f3713d0;
            } else {
                if (!recyclerView.f3731n.e()) {
                    return 0.0f;
                }
                f10 = recyclerView.f3711c0;
            }
            return -f10;
        }

        @Override // t0.f
        public final void c() {
            RecyclerView.this.v0();
        }
    }

    public static abstract class f<VH extends d0> {
        private final g mObservable = new g();
        private boolean mHasStableIds = false;
        private a mStateRestorationPolicy = a.f3767a;

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final a f3767a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final /* synthetic */ a[] f3768b;

            static {
                a aVar = new a("ALLOW", 0);
                f3767a = aVar;
                f3768b = new a[]{aVar, new a("PREVENT_WHEN_EMPTY", 1), new a("PREVENT", 2)};
            }

            public a() {
                throw null;
            }

            public static a valueOf(String str) {
                return (a) Enum.valueOf(a.class, str);
            }

            public static a[] values() {
                return (a[]) f3768b.clone();
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final void bindViewHolder(VH vh2, int i10) {
            boolean z10 = vh2.mBindingAdapter == null;
            if (z10) {
                vh2.mPosition = i10;
                if (hasStableIds()) {
                    vh2.mItemId = getItemId(i10);
                }
                vh2.setFlags(1, 519);
                if (p0.j.a()) {
                    Trace.beginSection(String.format("RV onBindViewHolder type=0x%X", Integer.valueOf(vh2.mItemViewType)));
                }
            }
            vh2.mBindingAdapter = this;
            if (RecyclerView.E0) {
                if (vh2.itemView.getParent() == null && vh2.itemView.isAttachedToWindow() != vh2.isTmpDetached()) {
                    throw new IllegalStateException("Temp-detached state out of sync with reality. holder.isTmpDetached(): " + vh2.isTmpDetached() + ", attached to window: " + vh2.itemView.isAttachedToWindow() + ", holder: " + vh2);
                }
                if (vh2.itemView.getParent() == null && vh2.itemView.isAttachedToWindow()) {
                    throw new IllegalStateException("Attempting to bind attached holder with no parent (AKA temp detached): " + vh2);
                }
            }
            onBindViewHolder(vh2, i10, vh2.getUnmodifiedPayloads());
            if (z10) {
                vh2.clearPayload();
                ViewGroup.LayoutParams layoutParams = vh2.itemView.getLayoutParams();
                if (layoutParams instanceof p) {
                    ((p) layoutParams).f3800c = true;
                }
                Trace.endSection();
            }
        }

        public boolean canRestoreState() {
            int iOrdinal = this.mStateRestorationPolicy.ordinal();
            if (iOrdinal != 1) {
                if (iOrdinal == 2) {
                    return false;
                }
            } else if (getItemCount() <= 0) {
                return false;
            }
            return true;
        }

        public final VH createViewHolder(ViewGroup viewGroup, int i10) {
            try {
                if (p0.j.a()) {
                    Trace.beginSection(String.format("RV onCreateViewHolder type=0x%X", Integer.valueOf(i10)));
                }
                VH vh2 = (VH) onCreateViewHolder(viewGroup, i10);
                if (vh2.itemView.getParent() != null) {
                    throw new IllegalStateException("ViewHolder views must not be attached when created. Ensure that you are not passing 'true' to the attachToRoot parameter of LayoutInflater.inflate(..., boolean attachToRoot)");
                }
                vh2.mItemViewType = i10;
                Trace.endSection();
                return vh2;
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
            }
        }

        public int findRelativeAdapterPositionIn(f<? extends d0> fVar, d0 d0Var, int i10) {
            if (fVar == this) {
                return i10;
            }
            return -1;
        }

        public abstract int getItemCount();

        public long getItemId(int i10) {
            return -1L;
        }

        public int getItemViewType(int i10) {
            return 0;
        }

        public final a getStateRestorationPolicy() {
            return this.mStateRestorationPolicy;
        }

        public final boolean hasObservers() {
            return this.mObservable.a();
        }

        public final boolean hasStableIds() {
            return this.mHasStableIds;
        }

        public final void notifyDataSetChanged() {
            this.mObservable.b();
        }

        public final void notifyItemChanged(int i10) {
            this.mObservable.d(i10, 1, null);
        }

        public final void notifyItemChanged(int i10, Object obj) {
            this.mObservable.d(i10, 1, obj);
        }

        public final void notifyItemInserted(int i10) {
            this.mObservable.e(i10, 1);
        }

        public final void notifyItemMoved(int i10, int i11) {
            this.mObservable.c(i10, i11);
        }

        public final void notifyItemRangeChanged(int i10, int i11) {
            this.mObservable.d(i10, i11, null);
        }

        public final void notifyItemRangeChanged(int i10, int i11, Object obj) {
            this.mObservable.d(i10, i11, obj);
        }

        public final void notifyItemRangeInserted(int i10, int i11) {
            this.mObservable.e(i10, i11);
        }

        public final void notifyItemRangeRemoved(int i10, int i11) {
            this.mObservable.f(i10, i11);
        }

        public final void notifyItemRemoved(int i10) {
            this.mObservable.f(i10, 1);
        }

        public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        }

        public abstract void onBindViewHolder(VH vh2, int i10);

        public void onBindViewHolder(VH vh2, int i10, List<Object> list) {
            onBindViewHolder(vh2, i10);
        }

        public abstract VH onCreateViewHolder(ViewGroup viewGroup, int i10);

        public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        }

        public boolean onFailedToRecycleView(VH vh2) {
            return false;
        }

        public void onViewAttachedToWindow(VH vh2) {
        }

        public void onViewDetachedFromWindow(VH vh2) {
        }

        public void onViewRecycled(VH vh2) {
        }

        public void registerAdapterDataObserver(h hVar) {
            this.mObservable.registerObserver(hVar);
        }

        public void setHasStableIds(boolean z10) {
            if (hasObservers()) {
                throw new IllegalStateException("Cannot change whether this adapter has stable IDs while the adapter has registered observers.");
            }
            this.mHasStableIds = z10;
        }

        public void setStateRestorationPolicy(a aVar) {
            this.mStateRestorationPolicy = aVar;
            this.mObservable.g();
        }

        public void unregisterAdapterDataObserver(h hVar) {
            this.mObservable.unregisterObserver(hVar);
        }
    }

    public static class g extends Observable<h> {
        public final boolean a() {
            return !((Observable) this).mObservers.isEmpty();
        }

        public final void b() {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onChanged();
            }
        }

        public final void c(int i10, int i11) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onItemRangeMoved(i10, i11, 1);
            }
        }

        public final void d(int i10, int i11, Object obj) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onItemRangeChanged(i10, i11, obj);
            }
        }

        public final void e(int i10, int i11) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onItemRangeInserted(i10, i11);
            }
        }

        public final void f(int i10, int i11) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onItemRangeRemoved(i10, i11);
            }
        }

        public final void g() {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((h) ((Observable) this).mObservers.get(size)).onStateRestorationPolicyChanged();
            }
        }
    }

    public static abstract class h {
        public void onChanged() {
        }

        public void onItemRangeChanged(int i10, int i11) {
        }

        public void onItemRangeChanged(int i10, int i11, Object obj) {
            onItemRangeChanged(i10, i11);
        }

        public void onItemRangeInserted(int i10, int i11) {
        }

        public void onItemRangeMoved(int i10, int i11, int i12) {
        }

        public void onItemRangeRemoved(int i10, int i11) {
        }

        public void onStateRestorationPolicyChanged() {
        }
    }

    public static final class i {
        public static void a(View view, float f10) {
            try {
                view.setFrameContentVelocity(f10);
            } catch (LinkageError unused) {
            }
        }
    }

    public interface j {
        int a(int i10, int i11);
    }

    public static class k {
    }

    public static abstract class l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public m f3769a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList<a> f3770b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f3771c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f3772d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f3773e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f3774f;

        public interface a {
            void a();
        }

        public static class b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f3775a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f3776b;

            public final void a(d0 d0Var) {
                View view = d0Var.itemView;
                this.f3775a = view.getLeft();
                this.f3776b = view.getTop();
                view.getRight();
                view.getBottom();
            }
        }

        public static void a(d0 d0Var) {
            int i10 = d0Var.mFlags;
            if (!d0Var.isInvalid() && (i10 & 4) == 0) {
                d0Var.getOldPosition();
                d0Var.getAbsoluteAdapterPosition();
            }
        }

        public boolean b(d0 d0Var, List<Object> list) {
            return !((androidx.recyclerview.widget.z) this).f4074g || d0Var.isInvalid();
        }

        /* JADX WARN: Code duplicated, block: B:32:0x0068  */
        /* JADX WARN: Code duplicated, block: B:34:0x0076  */
        public final void c(d0 d0Var) {
            m mVar = this.f3769a;
            if (mVar != null) {
                RecyclerView recyclerView = RecyclerView.this;
                boolean z10 = true;
                d0Var.setIsRecyclable(true);
                if (d0Var.mShadowedHolder != null && d0Var.mShadowingHolder == null) {
                    d0Var.mShadowedHolder = null;
                }
                d0Var.mShadowingHolder = null;
                if (d0Var.shouldBeKeptAsChild()) {
                    return;
                }
                View view = d0Var.itemView;
                v vVar = recyclerView.f3710c;
                recyclerView.q0();
                androidx.recyclerview.widget.d dVar = recyclerView.f3716f;
                androidx.recyclerview.widget.d.a aVar = dVar.f3922b;
                androidx.recyclerview.widget.v vVar2 = dVar.f3921a;
                int i10 = dVar.f3924d;
                if (i10 != 1) {
                    if (i10 == 2) {
                        throw new IllegalStateException("Cannot call removeViewIfHidden within removeViewIfHidden");
                    }
                    try {
                        dVar.f3924d = 2;
                        int iIndexOfChild = vVar2.f4068a.indexOfChild(view);
                        if (iIndexOfChild == -1) {
                            dVar.k(view);
                        } else if (aVar.d(iIndexOfChild)) {
                            aVar.f(iIndexOfChild);
                            dVar.k(view);
                            vVar2.a(iIndexOfChild);
                        } else {
                            dVar.f3924d = 0;
                        }
                        dVar.f3924d = 0;
                        if (z10) {
                            d0 d0VarO = RecyclerView.O(view);
                            vVar.m(d0VarO);
                            vVar.j(d0VarO);
                            if (RecyclerView.F0) {
                                Objects.toString(view);
                                recyclerView.toString();
                            }
                        }
                        recyclerView.t0(!z10);
                        if (z10 && d0Var.isTmpDetached()) {
                            recyclerView.removeDetachedView(d0Var.itemView, false);
                            return;
                        }
                    } catch (Throwable th2) {
                        dVar.f3924d = 0;
                        throw th2;
                    }
                }
                if (dVar.f3925e != view) {
                    throw new IllegalStateException("Cannot call removeViewIfHidden within removeView(At) for a different view");
                }
                z10 = false;
                if (z10) {
                    d0 d0VarO2 = RecyclerView.O(view);
                    vVar.m(d0VarO2);
                    vVar.j(d0VarO2);
                    if (RecyclerView.F0) {
                        Objects.toString(view);
                        recyclerView.toString();
                    }
                }
                recyclerView.t0(!z10);
                if (z10) {
                }
            }
        }

        public abstract void d(d0 d0Var);

        public abstract void e();

        public abstract boolean f();

        public abstract void g();
    }

    public class m {
        public m() {
        }
    }

    public static abstract class n {
        public void c(Rect rect, View view, RecyclerView recyclerView, z zVar) {
            ((p) view.getLayoutParams()).f3798a.getLayoutPosition();
            rect.set(0, 0, 0, 0);
        }

        public void d(Canvas canvas, RecyclerView recyclerView) {
        }

        public void e(Canvas canvas, RecyclerView recyclerView) {
        }
    }

    public static abstract class o {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public androidx.recyclerview.widget.d f3778a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public RecyclerView f3779b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final androidx.recyclerview.widget.b0 f3780c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final androidx.recyclerview.widget.b0 f3781d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public y f3782e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f3783f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f3784g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final boolean f3785h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3786i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f3787k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f3788l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f3789m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f3790n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f3791o;

        public class a implements androidx.recyclerview.widget.b0.b {
            public a() {
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int a(View view) {
                return o.B(view) - ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).leftMargin;
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int b() {
                return o.this.I();
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int c() {
                o oVar = o.this;
                return oVar.f3790n - oVar.J();
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final View d(int i10) {
                return o.this.v(i10);
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int e(View view) {
                return o.E(view) + ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).rightMargin;
            }
        }

        public class b implements androidx.recyclerview.widget.b0.b {
            public b() {
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int a(View view) {
                return o.F(view) - ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).topMargin;
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int b() {
                return o.this.K();
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int c() {
                o oVar = o.this;
                return oVar.f3791o - oVar.H();
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final View d(int i10) {
                return o.this.v(i10);
            }

            @Override // androidx.recyclerview.widget.b0.b
            public final int e(View view) {
                return o.z(view) + ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).bottomMargin;
            }
        }

        public static class c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f3794a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f3795b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public boolean f3796c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public boolean f3797d;
        }

        public o() {
            a aVar = new a();
            b bVar = new b();
            this.f3780c = new androidx.recyclerview.widget.b0(aVar);
            this.f3781d = new androidx.recyclerview.widget.b0(bVar);
            this.f3783f = false;
            this.f3784g = false;
            this.f3785h = true;
            this.f3786i = true;
        }

        public static int B(View view) {
            return view.getLeft() - ((p) view.getLayoutParams()).f3799b.left;
        }

        public static int C(View view) {
            Rect rect = ((p) view.getLayoutParams()).f3799b;
            return view.getMeasuredHeight() + rect.top + rect.bottom;
        }

        public static int D(View view) {
            Rect rect = ((p) view.getLayoutParams()).f3799b;
            return view.getMeasuredWidth() + rect.left + rect.right;
        }

        public static int E(View view) {
            return view.getRight() + ((p) view.getLayoutParams()).f3799b.right;
        }

        public static int F(View view) {
            return view.getTop() - ((p) view.getLayoutParams()).f3799b.top;
        }

        public static int L(View view) {
            return ((p) view.getLayoutParams()).f3798a.getLayoutPosition();
        }

        public static c M(Context context, AttributeSet attributeSet, int i10, int i11) {
            c cVar = new c();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, u1.a.f34560a, i10, i11);
            cVar.f3794a = typedArrayObtainStyledAttributes.getInt(0, 1);
            cVar.f3795b = typedArrayObtainStyledAttributes.getInt(10, 1);
            cVar.f3796c = typedArrayObtainStyledAttributes.getBoolean(9, false);
            cVar.f3797d = typedArrayObtainStyledAttributes.getBoolean(11, false);
            typedArrayObtainStyledAttributes.recycle();
            return cVar;
        }

        public static boolean S(int i10, int i11, int i12) {
            int mode = View.MeasureSpec.getMode(i11);
            int size = View.MeasureSpec.getSize(i11);
            if (i12 > 0 && i10 != i12) {
                return false;
            }
            if (mode == Integer.MIN_VALUE) {
                return size >= i10;
            }
            if (mode != 0) {
                return mode == 1073741824 && size == i10;
            }
            return true;
        }

        public static void U(View view, int i10, int i11, int i12, int i13) {
            p pVar = (p) view.getLayoutParams();
            Rect rect = pVar.f3799b;
            view.layout(i10 + rect.left + ((ViewGroup.MarginLayoutParams) pVar).leftMargin, i11 + rect.top + ((ViewGroup.MarginLayoutParams) pVar).topMargin, (i12 - rect.right) - ((ViewGroup.MarginLayoutParams) pVar).rightMargin, (i13 - rect.bottom) - ((ViewGroup.MarginLayoutParams) pVar).bottomMargin);
        }

        public static int h(int i10, int i11, int i12) {
            int mode = View.MeasureSpec.getMode(i10);
            int size = View.MeasureSpec.getSize(i10);
            if (mode != Integer.MIN_VALUE) {
                return mode != 1073741824 ? Math.max(i11, i12) : size;
            }
            return Math.min(size, Math.max(i11, i12));
        }

        /* JADX WARN: Code duplicated, block: B:10:0x001b  */
        /* JADX WARN: Code duplicated, block: B:5:0x0010  */
        public static int x(int i10, int i11, int i12, int i13, boolean z10) {
            int iMax = Math.max(0, i10 - i12);
            if (z10) {
                if (i13 >= 0) {
                    i11 = 1073741824;
                } else if (i13 != -1 || (i11 != Integer.MIN_VALUE && (i11 == 0 || i11 != 1073741824))) {
                    i11 = 0;
                    i13 = 0;
                } else {
                    i13 = iMax;
                }
            } else if (i13 >= 0) {
                i11 = 1073741824;
            } else {
                if (i13 != -1) {
                    if (i13 == -2) {
                        i11 = (i11 == Integer.MIN_VALUE || i11 == 1073741824) ? Integer.MIN_VALUE : 0;
                    } else {
                        i11 = 0;
                        i13 = 0;
                    }
                }
                i13 = iMax;
            }
            return View.MeasureSpec.makeMeasureSpec(i13, i11);
        }

        public static int z(View view) {
            return view.getBottom() + ((p) view.getLayoutParams()).f3799b.bottom;
        }

        public void A(Rect rect, View view) {
            boolean z10 = RecyclerView.E0;
            p pVar = (p) view.getLayoutParams();
            Rect rect2 = pVar.f3799b;
            rect.set((view.getLeft() - rect2.left) - ((ViewGroup.MarginLayoutParams) pVar).leftMargin, (view.getTop() - rect2.top) - ((ViewGroup.MarginLayoutParams) pVar).topMargin, view.getRight() + rect2.right + ((ViewGroup.MarginLayoutParams) pVar).rightMargin, view.getBottom() + rect2.bottom + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin);
        }

        public final void A0() {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                recyclerView.requestLayout();
            }
        }

        @SuppressLint({"UnknownNullness"})
        public int B0(int i10, v vVar, z zVar) {
            return 0;
        }

        public void C0(int i10) {
            if (RecyclerView.F0) {
                Log.e("RecyclerView", "You MUST implement scrollToPosition. It will soon become abstract");
            }
        }

        @SuppressLint({"UnknownNullness"})
        public int D0(int i10, v vVar, z zVar) {
            return 0;
        }

        public final void E0(RecyclerView recyclerView) {
            F0(View.MeasureSpec.makeMeasureSpec(recyclerView.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(recyclerView.getHeight(), 1073741824));
        }

        public final void F0(int i10, int i11) {
            this.f3790n = View.MeasureSpec.getSize(i10);
            int mode = View.MeasureSpec.getMode(i10);
            this.f3788l = mode;
            if (mode == 0 && !RecyclerView.I0) {
                this.f3790n = 0;
            }
            this.f3791o = View.MeasureSpec.getSize(i11);
            int mode2 = View.MeasureSpec.getMode(i11);
            this.f3789m = mode2;
            if (mode2 != 0 || RecyclerView.I0) {
                return;
            }
            this.f3791o = 0;
        }

        public final int G() {
            RecyclerView recyclerView = this.f3779b;
            f adapter = recyclerView != null ? recyclerView.getAdapter() : null;
            if (adapter != null) {
                return adapter.getItemCount();
            }
            return 0;
        }

        public void G0(Rect rect, int i10, int i11) {
            int iJ = J() + I() + rect.width();
            int iH = H() + K() + rect.height();
            RecyclerView recyclerView = this.f3779b;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            this.f3779b.setMeasuredDimension(h(i10, iJ, recyclerView.getMinimumWidth()), h(i11, iH, this.f3779b.getMinimumHeight()));
        }

        public final int H() {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                return recyclerView.getPaddingBottom();
            }
            return 0;
        }

        public final void H0(int i10, int i11) {
            int iW = w();
            if (iW == 0) {
                this.f3779b.q(i10, i11);
                return;
            }
            int i12 = Integer.MIN_VALUE;
            int i13 = Integer.MIN_VALUE;
            int i14 = NetworkUtil.UNAVAILABLE;
            int i15 = NetworkUtil.UNAVAILABLE;
            for (int i16 = 0; i16 < iW; i16++) {
                View viewV = v(i16);
                Rect rect = this.f3779b.j;
                A(rect, viewV);
                int i17 = rect.left;
                if (i17 < i14) {
                    i14 = i17;
                }
                int i18 = rect.right;
                if (i18 > i12) {
                    i12 = i18;
                }
                int i19 = rect.top;
                if (i19 < i15) {
                    i15 = i19;
                }
                int i20 = rect.bottom;
                if (i20 > i13) {
                    i13 = i20;
                }
            }
            this.f3779b.j.set(i14, i15, i12, i13);
            G0(this.f3779b.j, i10, i11);
        }

        public final int I() {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                return recyclerView.getPaddingLeft();
            }
            return 0;
        }

        public final void I0(RecyclerView recyclerView) {
            if (recyclerView == null) {
                this.f3779b = null;
                this.f3778a = null;
                this.f3790n = 0;
                this.f3791o = 0;
            } else {
                this.f3779b = recyclerView;
                this.f3778a = recyclerView.f3716f;
                this.f3790n = recyclerView.getWidth();
                this.f3791o = recyclerView.getHeight();
            }
            this.f3788l = 1073741824;
            this.f3789m = 1073741824;
        }

        public final int J() {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                return recyclerView.getPaddingRight();
            }
            return 0;
        }

        public final boolean J0(View view, int i10, int i11, p pVar) {
            return (!view.isLayoutRequested() && this.f3785h && S(view.getWidth(), i10, ((ViewGroup.MarginLayoutParams) pVar).width) && S(view.getHeight(), i11, ((ViewGroup.MarginLayoutParams) pVar).height)) ? false : true;
        }

        public final int K() {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                return recyclerView.getPaddingTop();
            }
            return 0;
        }

        public boolean K0() {
            return false;
        }

        public final boolean L0(View view, int i10, int i11, p pVar) {
            return (this.f3785h && S(view.getMeasuredWidth(), i10, ((ViewGroup.MarginLayoutParams) pVar).width) && S(view.getMeasuredHeight(), i11, ((ViewGroup.MarginLayoutParams) pVar).height)) ? false : true;
        }

        @SuppressLint({"UnknownNullness"})
        public void M0(RecyclerView recyclerView, int i10) {
            Log.e("RecyclerView", "You must override smoothScrollToPosition to support smooth scrolling");
        }

        public int N(v vVar, z zVar) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView == null || recyclerView.f3729m == null || !f()) {
                return 1;
            }
            return this.f3779b.f3729m.getItemCount();
        }

        @SuppressLint({"UnknownNullness"})
        public void N0(y yVar) {
            y yVar2 = this.f3782e;
            if (yVar2 != null && yVar != yVar2 && yVar2.f3822e) {
                yVar2.f();
            }
            this.f3782e = yVar;
            RecyclerView recyclerView = this.f3779b;
            c0 c0Var = recyclerView.f3717f0;
            RecyclerView.this.removeCallbacks(c0Var);
            c0Var.f3760c.abortAnimation();
            if (yVar.f3825h) {
                Log.w("RecyclerView", "An instance of " + yVar.getClass().getSimpleName() + " was started more than once. Each instance of" + yVar.getClass().getSimpleName() + " is intended to only be used once. You should create a new instance for each use.");
            }
            yVar.f3819b = recyclerView;
            yVar.f3820c = this;
            int i10 = yVar.f3818a;
            if (i10 == -1) {
                throw new IllegalArgumentException("Invalid target position");
            }
            recyclerView.f3723i0.f3833a = i10;
            yVar.f3822e = true;
            yVar.f3821d = true;
            yVar.f3823f = recyclerView.f3731n.r(i10);
            yVar.f3819b.f3717f0.b();
            yVar.f3825h = true;
        }

        public final void O(Rect rect, View view) {
            Matrix matrix;
            Rect rect2 = ((p) view.getLayoutParams()).f3799b;
            rect.set(-rect2.left, -rect2.top, view.getWidth() + rect2.right, view.getHeight() + rect2.bottom);
            if (this.f3779b != null && (matrix = view.getMatrix()) != null && !matrix.isIdentity()) {
                RectF rectF = this.f3779b.f3727l;
                rectF.set(rect);
                matrix.mapRect(rectF);
                rect.set((int) Math.floor(rectF.left), (int) Math.floor(rectF.top), (int) Math.ceil(rectF.right), (int) Math.ceil(rectF.bottom));
            }
            rect.offset(view.getLeft(), view.getTop());
        }

        public boolean O0() {
            return false;
        }

        public final boolean P() {
            RecyclerView recyclerView = this.f3779b;
            return recyclerView != null && recyclerView.hasFocus();
        }

        public boolean Q() {
            return false;
        }

        public boolean R() {
            return false;
        }

        public final boolean T() {
            y yVar = this.f3782e;
            return yVar != null && yVar.f3822e;
        }

        public void V(View view) {
            p pVar = (p) view.getLayoutParams();
            Rect rectP = this.f3779b.P(view);
            int i10 = rectP.left + rectP.right;
            int i11 = rectP.top + rectP.bottom;
            int iX = x(this.f3790n, this.f3788l, J() + I() + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin + i10, ((ViewGroup.MarginLayoutParams) pVar).width, e());
            int iX2 = x(this.f3791o, this.f3789m, H() + K() + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin + i11, ((ViewGroup.MarginLayoutParams) pVar).height, f());
            if (J0(view, iX, iX2, pVar)) {
                view.measure(iX, iX2);
            }
        }

        public void W(int i10) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                int iE = recyclerView.f3716f.e();
                for (int i11 = 0; i11 < iE; i11++) {
                    recyclerView.f3716f.d(i11).offsetLeftAndRight(i10);
                }
            }
        }

        public void X(int i10) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                int iE = recyclerView.f3716f.e();
                for (int i11 = 0; i11 < iE; i11++) {
                    recyclerView.f3716f.d(i11).offsetTopAndBottom(i10);
                }
            }
        }

        public void Y(f fVar) {
        }

        public boolean Z(RecyclerView recyclerView, ArrayList<View> arrayList, int i10, int i11) {
            return false;
        }

        public void a0(RecyclerView recyclerView) {
        }

        public final void b(View view, int i10, boolean z10) {
            d0 d0VarO = RecyclerView.O(view);
            if (z10 || d0VarO.isRemoved()) {
                v.g<d0, androidx.recyclerview.widget.c0.a> gVar = this.f3779b.f3718g.f3915a;
                androidx.recyclerview.widget.c0.a aVarA = (androidx.recyclerview.widget.c0.a) gVar.get(d0VarO);
                if (aVarA == null) {
                    aVarA = androidx.recyclerview.widget.c0.a.a();
                    gVar.put(d0VarO, aVarA);
                }
                aVarA.f3918a |= 1;
            } else {
                this.f3779b.f3718g.c(d0VarO);
            }
            p pVar = (p) view.getLayoutParams();
            if (d0VarO.wasReturnedFromScrap() || d0VarO.isScrap()) {
                if (d0VarO.isScrap()) {
                    d0VarO.unScrap();
                } else {
                    d0VarO.clearReturnedFromScrapFlag();
                }
                this.f3778a.b(view, i10, view.getLayoutParams(), false);
            } else {
                if (view.getParent() == this.f3779b) {
                    androidx.recyclerview.widget.d dVar = this.f3778a;
                    androidx.recyclerview.widget.d.a aVar = dVar.f3922b;
                    int iIndexOfChild = dVar.f3921a.f4068a.indexOfChild(view);
                    int iB = (iIndexOfChild == -1 || aVar.d(iIndexOfChild)) ? -1 : iIndexOfChild - aVar.b(iIndexOfChild);
                    if (i10 == -1) {
                        i10 = this.f3778a.e();
                    }
                    if (iB == -1) {
                        StringBuilder sb2 = new StringBuilder("Added View has RecyclerView as parent but view is not a real child. Unfiltered index:");
                        sb2.append(this.f3779b.indexOfChild(view));
                        throw new IllegalStateException(androidx.appcompat.widget.y.d(this.f3779b, sb2));
                    }
                    if (iB != i10) {
                        o oVar = this.f3779b.f3731n;
                        View viewV = oVar.v(iB);
                        if (viewV == null) {
                            throw new IllegalArgumentException("Cannot move a child from non-existing index:" + iB + oVar.f3779b.toString());
                        }
                        oVar.v(iB);
                        oVar.f3778a.c(iB);
                        p pVar2 = (p) viewV.getLayoutParams();
                        d0 d0VarO2 = RecyclerView.O(viewV);
                        if (d0VarO2.isRemoved()) {
                            v.g<d0, androidx.recyclerview.widget.c0.a> gVar2 = oVar.f3779b.f3718g.f3915a;
                            androidx.recyclerview.widget.c0.a aVarA2 = (androidx.recyclerview.widget.c0.a) gVar2.get(d0VarO2);
                            if (aVarA2 == null) {
                                aVarA2 = androidx.recyclerview.widget.c0.a.a();
                                gVar2.put(d0VarO2, aVarA2);
                            }
                            aVarA2.f3918a = 1 | aVarA2.f3918a;
                        } else {
                            oVar.f3779b.f3718g.c(d0VarO2);
                        }
                        oVar.f3778a.b(viewV, i10, pVar2, d0VarO2.isRemoved());
                    }
                } else {
                    this.f3778a.a(view, i10, false);
                    pVar.f3800c = true;
                    y yVar = this.f3782e;
                    if (yVar != null && yVar.f3822e) {
                        yVar.f3819b.getClass();
                        d0 d0VarO3 = RecyclerView.O(view);
                        if ((d0VarO3 != null ? d0VarO3.getLayoutPosition() : -1) == yVar.f3818a) {
                            yVar.f3823f = view;
                        }
                    }
                }
            }
            if (pVar.f3801d) {
                if (RecyclerView.F0) {
                    Objects.toString(pVar.f3798a);
                }
                d0VarO.itemView.invalidate();
                pVar.f3801d = false;
            }
        }

        @SuppressLint({"UnknownNullness"})
        public void b0(RecyclerView recyclerView, v vVar) {
        }

        @SuppressLint({"UnknownNullness"})
        public void c(String str) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                recyclerView.k(str);
            }
        }

        public View c0(View view, int i10, v vVar, z zVar) {
            return null;
        }

        public final void d(Rect rect, View view) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView == null) {
                rect.set(0, 0, 0, 0);
            } else {
                rect.set(recyclerView.P(view));
            }
        }

        public void d0(AccessibilityEvent accessibilityEvent) {
            RecyclerView recyclerView = this.f3779b;
            v vVar = recyclerView.f3710c;
            if (accessibilityEvent == null) {
                return;
            }
            boolean z10 = true;
            if (!recyclerView.canScrollVertically(1) && !this.f3779b.canScrollVertically(-1) && !this.f3779b.canScrollHorizontally(-1) && !this.f3779b.canScrollHorizontally(1)) {
                z10 = false;
            }
            accessibilityEvent.setScrollable(z10);
            f fVar = this.f3779b.f3729m;
            if (fVar != null) {
                accessibilityEvent.setItemCount(fVar.getItemCount());
            }
        }

        public boolean e() {
            return false;
        }

        public void e0(v vVar, z zVar, u0.b bVar) {
            if (this.f3779b.canScrollVertically(-1) || this.f3779b.canScrollHorizontally(-1)) {
                bVar.a(8192);
                bVar.q(true);
                bVar.i(67108864, true);
            }
            if (this.f3779b.canScrollVertically(1) || this.f3779b.canScrollHorizontally(1)) {
                bVar.a(4096);
                bVar.q(true);
                bVar.i(67108864, true);
            }
            bVar.k(u0.b.f.a(N(vVar, zVar), y(vVar, zVar), 0));
        }

        public boolean f() {
            return false;
        }

        public final void f0(View view, u0.b bVar) {
            d0 d0VarO = RecyclerView.O(view);
            if (d0VarO == null || d0VarO.isRemoved()) {
                return;
            }
            androidx.recyclerview.widget.d dVar = this.f3778a;
            if (dVar.f3923c.contains(d0VarO.itemView)) {
                return;
            }
            RecyclerView recyclerView = this.f3779b;
            g0(recyclerView.f3710c, recyclerView.f3723i0, view, bVar);
        }

        public boolean g(p pVar) {
            return pVar != null;
        }

        public void g0(v vVar, z zVar, View view, u0.b bVar) {
            bVar.l(u0.b.g.a(f() ? L(view) : 0, 1, e() ? L(view) : 0, 1, false));
        }

        public View h0(int i10, View view) {
            return null;
        }

        @SuppressLint({"UnknownNullness"})
        public void i(int i10, int i11, z zVar, androidx.recyclerview.widget.m.b bVar) {
        }

        public void i0(int i10, int i11) {
        }

        @SuppressLint({"UnknownNullness"})
        public void j(int i10, androidx.recyclerview.widget.m.b bVar) {
        }

        public void j0() {
        }

        public int k(z zVar) {
            return 0;
        }

        public void k0(int i10, int i11) {
        }

        public int l(z zVar) {
            return 0;
        }

        public void l0(int i10, int i11) {
        }

        public int m(z zVar) {
            return 0;
        }

        public void m0(int i10, int i11) {
        }

        public int n(z zVar) {
            return 0;
        }

        @SuppressLint({"UnknownNullness"})
        public void n0(v vVar, z zVar) {
            Log.e("RecyclerView", "You must override onLayoutChildren(Recycler recycler, State state) ");
        }

        public int o(z zVar) {
            return 0;
        }

        @SuppressLint({"UnknownNullness"})
        public void o0(z zVar) {
        }

        public int p(z zVar) {
            return 0;
        }

        public boolean p0(RecyclerView recyclerView, View view, View view2) {
            return T() || recyclerView.R();
        }

        public final void q(v vVar) {
            for (int iW = w() - 1; iW >= 0; iW--) {
                View viewV = v(iW);
                d0 d0VarO = RecyclerView.O(viewV);
                if (d0VarO.shouldIgnore()) {
                    if (RecyclerView.F0) {
                        d0VarO.toString();
                    }
                } else if (!d0VarO.isInvalid() || d0VarO.isRemoved() || this.f3779b.f3729m.hasStableIds()) {
                    v(iW);
                    this.f3778a.c(iW);
                    vVar.k(viewV);
                    this.f3779b.f3718g.c(d0VarO);
                } else {
                    if (v(iW) != null) {
                        this.f3778a.j(iW);
                    }
                    vVar.j(d0VarO);
                }
            }
        }

        @SuppressLint({"UnknownNullness"})
        public void q0(Parcelable parcelable) {
        }

        public View r(int i10) {
            int iW = w();
            for (int i11 = 0; i11 < iW; i11++) {
                View viewV = v(i11);
                d0 d0VarO = RecyclerView.O(viewV);
                if (d0VarO != null && d0VarO.getLayoutPosition() == i10 && !d0VarO.shouldIgnore() && (this.f3779b.f3723i0.f3839g || !d0VarO.isRemoved())) {
                    return viewV;
                }
            }
            return null;
        }

        public Parcelable r0() {
            return null;
        }

        @SuppressLint({"UnknownNullness"})
        public abstract p s();

        public void s0(int i10) {
        }

        @SuppressLint({"UnknownNullness"})
        public p t(Context context, AttributeSet attributeSet) {
            return new p(context, attributeSet);
        }

        public boolean t0(int i10, Bundle bundle) {
            RecyclerView recyclerView = this.f3779b;
            v vVar = recyclerView.f3710c;
            return u0(recyclerView.f3723i0, i10, bundle);
        }

        @SuppressLint({"UnknownNullness"})
        public p u(ViewGroup.LayoutParams layoutParams) {
            if (layoutParams instanceof p) {
                return new p((p) layoutParams);
            }
            return layoutParams instanceof ViewGroup.MarginLayoutParams ? new p((ViewGroup.MarginLayoutParams) layoutParams) : new p(layoutParams);
        }

        public boolean u0(z zVar, int i10, Bundle bundle) {
            int iK;
            int I;
            float f10;
            if (this.f3779b != null) {
                int iHeight = this.f3791o;
                int iWidth = this.f3790n;
                Rect rect = new Rect();
                if (this.f3779b.getMatrix().isIdentity() && this.f3779b.getGlobalVisibleRect(rect)) {
                    iHeight = rect.height();
                    iWidth = rect.width();
                }
                if (i10 != 4096) {
                    if (i10 != 8192) {
                        iK = 0;
                    } else {
                        iK = this.f3779b.canScrollVertically(-1) ? -((iHeight - K()) - H()) : 0;
                        if (this.f3779b.canScrollHorizontally(-1)) {
                            I = -((iWidth - I()) - J());
                        }
                    }
                } else {
                    iK = this.f3779b.canScrollVertically(1) ? (iHeight - K()) - H() : 0;
                    I = this.f3779b.canScrollHorizontally(1) ? (iWidth - I()) - J() : 0;
                }
                if (iK != 0 || I != 0) {
                    if (bundle != null) {
                        f10 = bundle.getFloat("androidx.core.view.accessibility.action.ARGUMENT_SCROLL_AMOUNT_FLOAT", 1.0f);
                        if (f10 < 0.0f) {
                            if (RecyclerView.E0) {
                                throw new IllegalArgumentException("attempting to use ACTION_ARGUMENT_SCROLL_AMOUNT_FLOAT with a negative value (" + f10 + ")");
                            }
                        }
                    } else {
                        f10 = 1.0f;
                    }
                    if (Float.compare(f10, Float.POSITIVE_INFINITY) != 0) {
                        if (Float.compare(1.0f, f10) != 0 && Float.compare(0.0f, f10) != 0) {
                            I = (int) (I * f10);
                            iK = (int) (iK * f10);
                        }
                        this.f3779b.o0(I, iK, true);
                        return true;
                    }
                    RecyclerView recyclerView = this.f3779b;
                    f fVar = recyclerView.f3729m;
                    if (fVar != null) {
                        if (i10 == 4096) {
                            recyclerView.p0(fVar.getItemCount() - 1);
                            return true;
                        }
                        if (i10 != 8192) {
                            return true;
                        }
                        recyclerView.p0(0);
                        return true;
                    }
                }
            }
            return false;
        }

        public final View v(int i10) {
            androidx.recyclerview.widget.d dVar = this.f3778a;
            if (dVar != null) {
                return dVar.d(i10);
            }
            return null;
        }

        public final void v0(v vVar) {
            for (int iW = w() - 1; iW >= 0; iW--) {
                if (!RecyclerView.O(v(iW)).shouldIgnore()) {
                    View viewV = v(iW);
                    if (v(iW) != null) {
                        this.f3778a.j(iW);
                    }
                    vVar.i(viewV);
                }
            }
        }

        public final int w() {
            androidx.recyclerview.widget.d dVar = this.f3778a;
            if (dVar != null) {
                return dVar.e();
            }
            return 0;
        }

        public final void w0(v vVar) {
            ArrayList<d0> arrayList = vVar.f3809a;
            int size = arrayList.size();
            for (int i10 = size - 1; i10 >= 0; i10--) {
                View view = arrayList.get(i10).itemView;
                d0 d0VarO = RecyclerView.O(view);
                if (!d0VarO.shouldIgnore()) {
                    d0VarO.setIsRecyclable(false);
                    if (d0VarO.isTmpDetached()) {
                        this.f3779b.removeDetachedView(view, false);
                    }
                    l lVar = this.f3779b.N;
                    if (lVar != null) {
                        lVar.d(d0VarO);
                    }
                    d0VarO.setIsRecyclable(true);
                    d0 d0VarO2 = RecyclerView.O(view);
                    d0VarO2.mScrapContainer = null;
                    d0VarO2.mInChangeScrap = false;
                    d0VarO2.clearReturnedFromScrapFlag();
                    vVar.j(d0VarO2);
                }
            }
            arrayList.clear();
            ArrayList<d0> arrayList2 = vVar.f3810b;
            if (arrayList2 != null) {
                arrayList2.clear();
            }
            if (size > 0) {
                this.f3779b.invalidate();
            }
        }

        public final void x0(View view, v vVar) {
            androidx.recyclerview.widget.d dVar = this.f3778a;
            androidx.recyclerview.widget.v vVar2 = dVar.f3921a;
            int i10 = dVar.f3924d;
            if (i10 == 1) {
                throw new IllegalStateException("Cannot call removeView(At) within removeView(At)");
            }
            if (i10 == 2) {
                throw new IllegalStateException("Cannot call removeView(At) within removeViewIfHidden");
            }
            try {
                dVar.f3924d = 1;
                dVar.f3925e = view;
                int iIndexOfChild = vVar2.f4068a.indexOfChild(view);
                if (iIndexOfChild >= 0) {
                    if (dVar.f3922b.f(iIndexOfChild)) {
                        dVar.k(view);
                    }
                    vVar2.a(iIndexOfChild);
                }
                dVar.f3924d = 0;
                dVar.f3925e = null;
                vVar.i(view);
            } catch (Throwable th2) {
                dVar.f3924d = 0;
                dVar.f3925e = null;
                throw th2;
            }
        }

        public int y(v vVar, z zVar) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView == null || recyclerView.f3729m == null || !e()) {
                return 1;
            }
            return this.f3779b.f3729m.getItemCount();
        }

        public boolean y0(RecyclerView recyclerView, View view, Rect rect, boolean z10) {
            return z0(recyclerView, view, rect, z10, false);
        }

        /* JADX WARN: Code duplicated, block: B:28:0x00b0  */
        /* JADX WARN: Code duplicated, block: B:33:0x00b8  */
        /* JADX WARN: Code duplicated, block: B:35:0x00bc  */
        public boolean z0(RecyclerView recyclerView, View view, Rect rect, boolean z10, boolean z11) {
            int I = I();
            int iK = K();
            int iJ = this.f3790n - J();
            int iH = this.f3791o - H();
            int left = (view.getLeft() + rect.left) - view.getScrollX();
            int top = (view.getTop() + rect.top) - view.getScrollY();
            int iWidth = rect.width() + left;
            int iHeight = rect.height() + top;
            int i10 = left - I;
            int iMin = Math.min(0, i10);
            int i11 = top - iK;
            int iMin2 = Math.min(0, i11);
            int i12 = iWidth - iJ;
            int iMax = Math.max(0, i12);
            int iMax2 = Math.max(0, iHeight - iH);
            if (this.f3779b.getLayoutDirection() != 1) {
                if (iMin == 0) {
                    iMin = Math.min(i10, iMax);
                }
                iMax = iMin;
            } else if (iMax == 0) {
                iMax = Math.max(iMin, i12);
            }
            if (iMin2 == 0) {
                iMin2 = Math.min(i11, iMax2);
            }
            int[] iArr = {iMax, iMin2};
            int i13 = iArr[0];
            int i14 = iArr[1];
            if (z11) {
                View focusedChild = recyclerView.getFocusedChild();
                if (focusedChild != null) {
                    int I2 = I();
                    int iK2 = K();
                    int iJ2 = this.f3790n - J();
                    int iH2 = this.f3791o - H();
                    Rect rect2 = this.f3779b.j;
                    A(rect2, focusedChild);
                    if (rect2.left - i13 < iJ2 && rect2.right - i13 > I2 && rect2.top - i14 < iH2 && rect2.bottom - i14 > iK2) {
                        if (i13 == 0) {
                        }
                        if (z10) {
                            recyclerView.scrollBy(i13, i14);
                            return true;
                        }
                        recyclerView.m0(i13, i14);
                        return true;
                    }
                }
            } else if (i13 == 0 || i14 != 0) {
                if (z10) {
                    recyclerView.scrollBy(i13, i14);
                    return true;
                }
                recyclerView.m0(i13, i14);
                return true;
            }
            return false;
        }
    }

    public static class p extends ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public d0 f3798a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Rect f3799b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f3800c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f3801d;

        public p(int i10, int i11) {
            super(i10, i11);
            this.f3799b = new Rect();
            this.f3800c = true;
            this.f3801d = false;
        }

        public p(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f3799b = new Rect();
            this.f3800c = true;
            this.f3801d = false;
        }

        public p(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f3799b = new Rect();
            this.f3800c = true;
            this.f3801d = false;
        }

        public p(ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f3799b = new Rect();
            this.f3800c = true;
            this.f3801d = false;
        }

        public p(p pVar) {
            super((ViewGroup.LayoutParams) pVar);
            this.f3799b = new Rect();
            this.f3800c = true;
            this.f3801d = false;
        }
    }

    public interface q {
        void a(View view);

        void b(View view);
    }

    public static abstract class r {
    }

    public interface s {
        boolean a(RecyclerView recyclerView, MotionEvent motionEvent);

        void b(MotionEvent motionEvent);
    }

    public static abstract class t {
        public void a(int i10) {
        }

        public void b(RecyclerView recyclerView, int i10, int i11) {
        }
    }

    public static class u {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public SparseArray<a> f3802a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3803b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Set<f<?>> f3804c;

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final ArrayList<d0> f3805a = new ArrayList<>();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f3806b = 5;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public long f3807c = 0;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public long f3808d = 0;
        }

        public final a a(int i10) {
            SparseArray<a> sparseArray = this.f3802a;
            a aVar = sparseArray.get(i10);
            if (aVar != null) {
                return aVar;
            }
            a aVar2 = new a();
            sparseArray.put(i10, aVar2);
            return aVar2;
        }
    }

    public final class v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList<d0> f3809a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList<d0> f3810b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList<d0> f3811c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final List<d0> f3812d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3813e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f3814f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public u f3815g;

        public v() {
            ArrayList<d0> arrayList = new ArrayList<>();
            this.f3809a = arrayList;
            this.f3810b = null;
            this.f3811c = new ArrayList<>();
            this.f3812d = DesugarCollections.unmodifiableList(arrayList);
            this.f3813e = 2;
            this.f3814f = 2;
        }

        public final void a(d0 d0Var, boolean z10) {
            RecyclerView.l(d0Var);
            View view = d0Var.itemView;
            RecyclerView recyclerView = RecyclerView.this;
            androidx.recyclerview.widget.x xVar = recyclerView.f3735p0;
            if (xVar != null) {
                androidx.recyclerview.widget.x.a aVar = xVar.f4071e;
                i0.q(view, aVar != null ? (t0.a) aVar.f4073e.remove(view) : null);
            }
            if (z10) {
                w wVar = recyclerView.f3733o;
                ArrayList arrayList = recyclerView.f3734p;
                if (wVar != null) {
                    wVar.a(d0Var);
                }
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    ((w) arrayList.get(i10)).a(d0Var);
                }
                f fVar = recyclerView.f3729m;
                if (fVar != null) {
                    fVar.onViewRecycled(d0Var);
                }
                if (recyclerView.f3723i0 != null) {
                    recyclerView.f3718g.d(d0Var);
                }
                if (RecyclerView.F0) {
                    Objects.toString(d0Var);
                }
            }
            d0Var.mBindingAdapter = null;
            d0Var.mOwnerRecyclerView = null;
            u uVarC = c();
            uVarC.getClass();
            int itemViewType = d0Var.getItemViewType();
            ArrayList<d0> arrayList2 = uVarC.a(itemViewType).f3805a;
            if (uVarC.f3802a.get(itemViewType).f3806b <= arrayList2.size()) {
                cd.f.d(d0Var.itemView);
            } else {
                if (RecyclerView.E0 && arrayList2.contains(d0Var)) {
                    throw new IllegalArgumentException("this scrap item already exists");
                }
                d0Var.resetInternal();
                arrayList2.add(d0Var);
            }
        }

        public final int b(int i10) {
            RecyclerView recyclerView = RecyclerView.this;
            if (i10 >= 0 && i10 < recyclerView.f3723i0.b()) {
                return !recyclerView.f3723i0.f3839g ? i10 : recyclerView.f3714e.f(i10, 0);
            }
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "invalid position ", ". State item count is ");
            sbB.append(recyclerView.f3723i0.b());
            sbB.append(recyclerView.C());
            throw new IndexOutOfBoundsException(sbB.toString());
        }

        public final u c() {
            if (this.f3815g == null) {
                u uVar = new u();
                uVar.f3802a = new SparseArray<>();
                uVar.f3803b = 0;
                uVar.f3804c = Collections.newSetFromMap(new IdentityHashMap());
                this.f3815g = uVar;
                e();
            }
            return this.f3815g;
        }

        public final View d(int i10) {
            return l(i10, Long.MAX_VALUE).itemView;
        }

        public final void e() {
            RecyclerView recyclerView;
            f<?> fVar;
            u uVar = this.f3815g;
            if (uVar == null || (fVar = (recyclerView = RecyclerView.this).f3729m) == null || !recyclerView.f3742t) {
                return;
            }
            uVar.f3804c.add(fVar);
        }

        public final void f(f<?> fVar, boolean z10) {
            u uVar = this.f3815g;
            if (uVar != null) {
                SparseArray<u.a> sparseArray = uVar.f3802a;
                Set<f<?>> set = uVar.f3804c;
                set.remove(fVar);
                if (set.size() != 0 || z10) {
                    return;
                }
                for (int i10 = 0; i10 < sparseArray.size(); i10++) {
                    ArrayList<d0> arrayList = sparseArray.get(sparseArray.keyAt(i10)).f3805a;
                    for (int i11 = 0; i11 < arrayList.size(); i11++) {
                        cd.f.d(arrayList.get(i11).itemView);
                    }
                }
            }
        }

        public final void g() {
            ArrayList<d0> arrayList = this.f3811c;
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                h(size);
            }
            arrayList.clear();
            if (RecyclerView.J0) {
                androidx.recyclerview.widget.m.b bVar = RecyclerView.this.f3721h0;
                int[] iArr = bVar.f4036c;
                if (iArr != null) {
                    Arrays.fill(iArr, -1);
                }
                bVar.f4037d = 0;
            }
        }

        public final void h(int i10) {
            boolean z10 = RecyclerView.E0;
            ArrayList<d0> arrayList = this.f3811c;
            d0 d0Var = arrayList.get(i10);
            if (RecyclerView.F0) {
                Objects.toString(d0Var);
            }
            a(d0Var, true);
            arrayList.remove(i10);
        }

        public final void i(View view) {
            d0 d0VarO = RecyclerView.O(view);
            boolean zIsTmpDetached = d0VarO.isTmpDetached();
            RecyclerView recyclerView = RecyclerView.this;
            if (zIsTmpDetached) {
                recyclerView.removeDetachedView(view, false);
            }
            if (d0VarO.isScrap()) {
                d0VarO.unScrap();
            } else if (d0VarO.wasReturnedFromScrap()) {
                d0VarO.clearReturnedFromScrapFlag();
            }
            j(d0VarO);
            if (recyclerView.N == null || d0VarO.isRecyclable()) {
                return;
            }
            recyclerView.N.d(d0VarO);
        }

        /* JADX WARN: Code duplicated, block: B:54:0x00a5  */
        /* JADX WARN: Code duplicated, block: B:56:0x00b1  */
        /* JADX WARN: Code duplicated, block: B:58:0x00b8  */
        /* JADX WARN: Code duplicated, block: B:61:0x00c1 A[LOOP:2: B:57:0x00b6->B:61:0x00c1, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:86:0x00c4 A[EDGE_INSN: B:86:0x00c4->B:62:0x00c4 BREAK  A[LOOP:1: B:53:0x00a3->B:60:0x00be], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:87:0x00c4 A[EDGE_INSN: B:87:0x00c4->B:62:0x00c4 BREAK  A[LOOP:1: B:53:0x00a3->B:60:0x00be, LOOP_LABEL: LOOP:1: B:53:0x00a3->B:60:0x00be], SYNTHETIC] */
        public final void j(d0 d0Var) {
            boolean z10;
            int i10;
            int i11;
            int i12;
            int i13;
            RecyclerView recyclerView = RecyclerView.this;
            androidx.recyclerview.widget.m.b bVar = recyclerView.f3721h0;
            boolean z11 = false;
            boolean z12 = true;
            if (d0Var.isScrap() || d0Var.itemView.getParent() != null) {
                StringBuilder sb2 = new StringBuilder("Scrapped or attached views may not be recycled. isScrap:");
                sb2.append(d0Var.isScrap());
                sb2.append(" isAttached:");
                sb2.append(d0Var.itemView.getParent() != null);
                sb2.append(recyclerView.C());
                throw new IllegalArgumentException(sb2.toString());
            }
            if (d0Var.isTmpDetached()) {
                StringBuilder sb3 = new StringBuilder("Tmp detached view should be removed from RecyclerView before it can be recycled: ");
                sb3.append(d0Var);
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb3));
            }
            if (d0Var.shouldIgnore()) {
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, new StringBuilder("Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle.")));
            }
            boolean zDoesTransientStatePreventRecycling = d0Var.doesTransientStatePreventRecycling();
            f fVar = recyclerView.f3729m;
            boolean z13 = fVar != null && zDoesTransientStatePreventRecycling && fVar.onFailedToRecycleView(d0Var);
            boolean z14 = RecyclerView.E0;
            ArrayList<d0> arrayList = this.f3811c;
            if (z14 && arrayList.contains(d0Var)) {
                StringBuilder sb4 = new StringBuilder("cached view received recycle internal? ");
                sb4.append(d0Var);
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb4));
            }
            if (z13 || d0Var.isRecyclable()) {
                if (this.f3814f <= 0 || d0Var.hasAnyOfTheFlags(526)) {
                    z10 = false;
                } else {
                    int size = arrayList.size();
                    if (size >= this.f3814f && size > 0) {
                        h(0);
                        size--;
                    }
                    if (RecyclerView.J0 && size > 0) {
                        int i14 = d0Var.mPosition;
                        if (bVar.f4036c != null) {
                            int i15 = bVar.f4037d * 2;
                            int i16 = 0;
                            while (true) {
                                if (i16 >= i15) {
                                    i10 = size - 1;
                                    loop1: while (i10 >= 0) {
                                        i11 = arrayList.get(i10).mPosition;
                                        if (bVar.f4036c != null) {
                                            break;
                                        }
                                        i12 = bVar.f4037d * 2;
                                        i13 = 0;
                                        while (true) {
                                            if (i13 < i12) {
                                                break loop1;
                                            } else if (bVar.f4036c[i13] == i11) {
                                                break;
                                            } else {
                                                i13 += 2;
                                            }
                                        }
                                        i10--;
                                    }
                                    size = i10 + 1;
                                } else if (bVar.f4036c[i16] != i14) {
                                    i16 += 2;
                                }
                            }
                        } else {
                            i10 = size - 1;
                            loop1: while (i10 >= 0) {
                                i11 = arrayList.get(i10).mPosition;
                                if (bVar.f4036c != null) {
                                    break;
                                    break;
                                }
                                i12 = bVar.f4037d * 2;
                                i13 = 0;
                                while (true) {
                                    if (i13 < i12) {
                                        break loop1;
                                        break loop1;
                                    } else if (bVar.f4036c[i13] == i11) {
                                        break;
                                    } else {
                                        i13 += 2;
                                    }
                                }
                                i10--;
                            }
                            size = i10 + 1;
                        }
                    }
                    arrayList.add(size, d0Var);
                    z10 = true;
                }
                if (z10) {
                    z11 = z10;
                } else {
                    a(d0Var, true);
                    z11 = z10;
                }
                recyclerView.f3718g.d(d0Var);
                if (z11 && !z12 && zDoesTransientStatePreventRecycling) {
                    cd.f.d(d0Var.itemView);
                    d0Var.mBindingAdapter = null;
                    d0Var.mOwnerRecyclerView = null;
                    return;
                }
                return;
            }
            if (RecyclerView.F0) {
                recyclerView.C();
            }
            z12 = false;
            recyclerView.f3718g.d(d0Var);
            if (z11) {
            }
        }

        public final void k(View view) {
            l lVar;
            d0 d0VarO = RecyclerView.O(view);
            boolean zHasAnyOfTheFlags = d0VarO.hasAnyOfTheFlags(12);
            RecyclerView recyclerView = RecyclerView.this;
            if (!zHasAnyOfTheFlags && d0VarO.isUpdated() && (lVar = recyclerView.N) != null && !lVar.b(d0VarO, d0VarO.getUnmodifiedPayloads())) {
                if (this.f3810b == null) {
                    this.f3810b = new ArrayList<>();
                }
                d0VarO.setScrapContainer(this, true);
                this.f3810b.add(d0VarO);
                return;
            }
            if (d0VarO.isInvalid() && !d0VarO.isRemoved() && !recyclerView.f3729m.hasStableIds()) {
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, new StringBuilder("Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool.")));
            }
            d0VarO.setScrapContainer(this, false);
            this.f3809a.add(d0VarO);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x01ac  */
        /* JADX WARN: Code duplicated, block: B:104:0x01b2  */
        /* JADX WARN: Code duplicated, block: B:112:0x01cf  */
        /* JADX WARN: Code duplicated, block: B:127:0x020a  */
        /* JADX WARN: Code duplicated, block: B:129:0x0214  */
        /* JADX WARN: Code duplicated, block: B:130:0x021d  */
        /* JADX WARN: Code duplicated, block: B:132:0x0223  */
        /* JADX WARN: Code duplicated, block: B:134:0x022b  */
        /* JADX WARN: Code duplicated, block: B:137:0x0241  */
        /* JADX WARN: Code duplicated, block: B:140:0x024c  */
        /* JADX WARN: Code duplicated, block: B:142:0x0254  */
        /* JADX WARN: Code duplicated, block: B:144:0x025e  */
        /* JADX WARN: Code duplicated, block: B:146:0x026c  */
        /* JADX WARN: Code duplicated, block: B:148:0x027a  */
        /* JADX WARN: Code duplicated, block: B:161:0x02c4  */
        /* JADX WARN: Code duplicated, block: B:165:0x02d3  */
        /* JADX WARN: Code duplicated, block: B:176:0x02fc  */
        /* JADX WARN: Code duplicated, block: B:177:0x0300  */
        /* JADX WARN: Code duplicated, block: B:179:0x0304  */
        /* JADX WARN: Code duplicated, block: B:181:0x0314  */
        /* JADX WARN: Code duplicated, block: B:183:0x031c  */
        /* JADX WARN: Code duplicated, block: B:185:0x0324  */
        /* JADX WARN: Code duplicated, block: B:188:0x0337 A[LOOP:3: B:184:0x0322->B:188:0x0337, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:189:0x033a A[EDGE_INSN: B:189:0x033a->B:190:0x033b BREAK  A[LOOP:3: B:184:0x0322->B:188:0x0337]] */
        /* JADX WARN: Code duplicated, block: B:191:0x033d  */
        /* JADX WARN: Code duplicated, block: B:194:0x0345  */
        /* JADX WARN: Code duplicated, block: B:196:0x034d  */
        /* JADX WARN: Code duplicated, block: B:202:0x0361  */
        /* JADX WARN: Code duplicated, block: B:204:0x0364 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:213:0x0390  */
        /* JADX WARN: Code duplicated, block: B:217:0x03bd  */
        /* JADX WARN: Code duplicated, block: B:225:0x03d6  */
        /* JADX WARN: Code duplicated, block: B:231:0x03f9  */
        /* JADX WARN: Code duplicated, block: B:233:0x03ff  */
        /* JADX WARN: Code duplicated, block: B:239:0x0410  */
        /* JADX WARN: Code duplicated, block: B:241:0x0414  */
        /* JADX WARN: Code duplicated, block: B:248:0x0445  */
        /* JADX WARN: Code duplicated, block: B:250:0x0451  */
        /* JADX WARN: Code duplicated, block: B:254:0x045c  */
        /* JADX WARN: Code duplicated, block: B:255:0x046d  */
        /* JADX WARN: Code duplicated, block: B:258:0x0475  */
        /* JADX WARN: Code duplicated, block: B:262:0x0490  */
        /* JADX WARN: Code duplicated, block: B:265:0x049d  */
        /* JADX WARN: Code duplicated, block: B:268:0x04a5  */
        /* JADX WARN: Code duplicated, block: B:270:0x04a8  */
        /* JADX WARN: Code duplicated, block: B:272:0x04b0  */
        /* JADX WARN: Code duplicated, block: B:273:0x04b5  */
        /* JADX WARN: Code duplicated, block: B:277:0x04bb  */
        /* JADX WARN: Code duplicated, block: B:279:0x04bf  */
        /* JADX WARN: Code duplicated, block: B:280:0x04c1  */
        /* JADX WARN: Code duplicated, block: B:282:0x04c4  */
        /* JADX WARN: Code duplicated, block: B:285:0x04cb  */
        /* JADX WARN: Code duplicated, block: B:287:0x04cf  */
        /* JADX WARN: Code duplicated, block: B:288:0x04d4  */
        /* JADX WARN: Code duplicated, block: B:290:0x04db A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:293:0x04e6  */
        /* JADX WARN: Code duplicated, block: B:296:0x04eb  */
        /* JADX WARN: Code duplicated, block: B:300:0x04f6  */
        /* JADX WARN: Code duplicated, block: B:301:0x0502  */
        /* JADX WARN: Code duplicated, block: B:303:0x0508  */
        /* JADX WARN: Code duplicated, block: B:304:0x0514  */
        /* JADX WARN: Code duplicated, block: B:307:0x051b A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:309:0x051e  */
        /* JADX WARN: Code duplicated, block: B:320:0x00c1 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:325:0x02c9 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:329:0x033a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:330:0x0330 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:331:0x02f5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:335:0x00ee A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:340:0x01a9 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:35:0x0080 A[EDGE_INSN: B:35:0x0080->B:36:0x0081 BREAK  A[LOOP:0: B:14:0x0024->B:20:0x003e]] */
        /* JADX WARN: Code duplicated, block: B:42:0x008d  */
        /* JADX WARN: Code duplicated, block: B:44:0x0094  */
        /* JADX WARN: Code duplicated, block: B:58:0x00cc  */
        /* JADX WARN: Code duplicated, block: B:68:0x00f3  */
        /* JADX WARN: Code duplicated, block: B:70:0x0105  */
        /* JADX WARN: Code duplicated, block: B:72:0x010b  */
        /* JADX WARN: Code duplicated, block: B:77:0x0127  */
        /* JADX WARN: Code duplicated, block: B:80:0x0130 A[EDGE_INSN: B:80:0x0130->B:101:0x01aa BREAK  A[LOOP:1: B:43:0x0092->B:55:0x00be]] */
        /* JADX WARN: Code duplicated, block: B:81:0x013f  */
        /* JADX WARN: Code duplicated, block: B:83:0x0153  */
        /* JADX WARN: Code duplicated, block: B:85:0x0167  */
        /* JADX WARN: Code duplicated, block: B:87:0x017b  */
        /* JADX WARN: Code duplicated, block: B:89:0x0182  */
        /* JADX WARN: Instruction removed from duplicated block: B:83:0x0153, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:85:0x0167, please report this as an issue */
        public final d0 l(int i10, long j) {
            d0 d0Var;
            boolean z10;
            ArrayList<d0> arrayList;
            ArrayList<d0> arrayList2;
            long j10;
            long j11;
            int itemViewType;
            boolean z11;
            long nanoTime;
            long j12;
            AccessibilityManager accessibilityManager;
            boolean z12;
            boolean z13;
            boolean z14;
            View view;
            androidx.recyclerview.widget.x xVar;
            androidx.recyclerview.widget.x.a aVar;
            boolean z15;
            View.AccessibilityDelegate accessibilityDelegateD;
            long j13;
            ViewGroup.LayoutParams layoutParams;
            p pVar;
            int iF;
            int itemViewType2;
            d0 d0VarCreateViewHolder;
            long nanoTime2;
            long j14;
            RecyclerView recyclerViewH;
            long j15;
            boolean z16;
            u.a aVar2;
            d0 d0VarRemove;
            ArrayList<d0> arrayList3;
            int size;
            long itemId;
            int size2;
            int size3;
            d0 d0Var2;
            d0 d0Var3;
            int size4;
            int i11;
            ArrayList arrayList4;
            int size5;
            int i12;
            View view2;
            int size6;
            int i13;
            d0 d0Var4;
            d0 d0VarO;
            androidx.recyclerview.widget.d dVar;
            androidx.recyclerview.widget.d.a aVar3;
            int iIndexOfChild;
            androidx.recyclerview.widget.d.a aVar4;
            int iIndexOfChild2;
            int iB;
            d0 d0VarO2;
            int i14;
            boolean z17;
            d0 d0Var5;
            int size7;
            int iF2;
            RecyclerView recyclerView = RecyclerView.this;
            z zVar = recyclerView.f3723i0;
            if (i10 < 0 || i10 >= zVar.b()) {
                StringBuilder sbF = androidx.appcompat.widget.z.f("Invalid item position ", i10, "(", i10, "). Item count:");
                sbF.append(zVar.b());
                sbF.append(recyclerView.C());
                throw new IndexOutOfBoundsException(sbF.toString());
            }
            t0.a aVar5 = null;
            if (zVar.f3839g) {
                ArrayList<d0> arrayList5 = this.f3810b;
                if (arrayList5 != null && (size7 = arrayList5.size()) != 0) {
                    int i15 = 0;
                    while (true) {
                        if (i15 >= size7) {
                            if (recyclerView.f3729m.hasStableIds() && (iF2 = recyclerView.f3714e.f(i10, 0)) > 0 && iF2 < recyclerView.f3729m.getItemCount()) {
                                long itemId2 = recyclerView.f3729m.getItemId(iF2);
                                int i16 = 0;
                                while (true) {
                                    if (i16 >= size7) {
                                        d0Var = null;
                                        break;
                                    }
                                    d0 d0Var6 = this.f3810b.get(i16);
                                    if (!d0Var6.wasReturnedFromScrap() && d0Var6.getItemId() == itemId2) {
                                        d0Var6.addFlags(32);
                                        d0Var = d0Var6;
                                        break;
                                    }
                                    i16++;
                                }
                            } else {
                                d0Var = null;
                                break;
                            }
                        } else {
                            d0Var = this.f3810b.get(i15);
                            if (!d0Var.wasReturnedFromScrap() && d0Var.getLayoutPosition() == i10) {
                                d0Var.addFlags(32);
                                break;
                            }
                            i15++;
                        }
                    }
                } else {
                    d0Var = null;
                    break;
                }
                z10 = d0Var != null;
                arrayList = this.f3809a;
                arrayList2 = this.f3811c;
                if (d0Var == null) {
                    size4 = arrayList.size();
                    i11 = 0;
                    while (true) {
                        if (i11 < size4) {
                            arrayList4 = recyclerView.f3716f.f3923c;
                            size5 = arrayList4.size();
                            i12 = 0;
                            while (true) {
                                if (i12 < size5) {
                                    view2 = null;
                                    break;
                                }
                                view2 = (View) arrayList4.get(i12);
                                d0VarO2 = RecyclerView.O(view2);
                                if (d0VarO2.getLayoutPosition() != i10 && !d0VarO2.isInvalid() && !d0VarO2.isRemoved()) {
                                    break;
                                }
                                i12++;
                            }
                            if (view2 != null) {
                                size6 = arrayList2.size();
                                i13 = 0;
                                while (true) {
                                    if (i13 < size6) {
                                        d0Var = null;
                                        break;
                                    }
                                    d0Var4 = arrayList2.get(i13);
                                    if (d0Var4.isInvalid() && d0Var4.getLayoutPosition() == i10 && !d0Var4.isAttachedToTransitionOverlay()) {
                                        arrayList2.remove(i13);
                                        if (RecyclerView.F0) {
                                            d0Var4.toString();
                                        }
                                        d0Var = d0Var4;
                                        break;
                                    }
                                    i13++;
                                }
                            } else {
                                d0VarO = RecyclerView.O(view2);
                                dVar = recyclerView.f3716f;
                                aVar3 = dVar.f3922b;
                                iIndexOfChild = dVar.f3921a.f4068a.indexOfChild(view2);
                                if (iIndexOfChild >= 0) {
                                    throw new IllegalArgumentException("view is not a child, cannot hide " + view2);
                                }
                                if (aVar3.d(iIndexOfChild)) {
                                    throw new RuntimeException("trying to unhide a view that was not hidden" + view2);
                                }
                                aVar3.a(iIndexOfChild);
                                dVar.k(view2);
                                androidx.recyclerview.widget.d dVar2 = recyclerView.f3716f;
                                aVar4 = dVar2.f3922b;
                                iIndexOfChild2 = dVar2.f3921a.f4068a.indexOfChild(view2);
                                if (iIndexOfChild2 == -1 && !aVar4.d(iIndexOfChild2)) {
                                    iB = iIndexOfChild2 - aVar4.b(iIndexOfChild2);
                                } else {
                                    iB = -1;
                                }
                                if (iB != -1) {
                                    StringBuilder sb2 = new StringBuilder("layout index should not be -1 after unhiding a view:");
                                    sb2.append(d0VarO);
                                    throw new IllegalStateException(androidx.appcompat.widget.y.d(recyclerView, sb2));
                                }
                                recyclerView.f3716f.c(iB);
                                k(view2);
                                d0VarO.addFlags(8224);
                                d0Var = d0VarO;
                                break;
                            }
                        } else {
                            d0Var5 = arrayList.get(i11);
                            if (d0Var5.wasReturnedFromScrap() && d0Var5.getLayoutPosition() == i10 && !d0Var5.isInvalid() && (zVar.f3839g || !d0Var5.isRemoved())) {
                                d0Var5.addFlags(32);
                                d0Var = d0Var5;
                                break;
                            }
                            i11++;
                        }
                    }
                    if (d0Var != null) {
                        if (d0Var.isRemoved()) {
                            i14 = d0Var.mPosition;
                            if (i14 >= 0 || i14 >= recyclerView.f3729m.getItemCount()) {
                                StringBuilder sb3 = new StringBuilder("Inconsistency detected. Invalid view holder adapter position");
                                sb3.append(d0Var);
                                throw new IndexOutOfBoundsException(androidx.appcompat.widget.y.d(recyclerView, sb3));
                            }
                            z17 = (zVar.f3839g || recyclerView.f3729m.getItemViewType(d0Var.mPosition) == d0Var.getItemViewType()) && (!recyclerView.f3729m.hasStableIds() || d0Var.getItemId() == recyclerView.f3729m.getItemId(d0Var.mPosition));
                        } else {
                            if (!RecyclerView.E0 && !zVar.f3839g) {
                                throw new IllegalStateException(androidx.appcompat.widget.y.d(recyclerView, new StringBuilder("should not receive a removed view unless it is pre layout")));
                            }
                            z17 = zVar.f3839g;
                        }
                        if (z17) {
                            z10 = true;
                        } else {
                            d0Var.addFlags(4);
                            if (d0Var.isScrap()) {
                                recyclerView.removeDetachedView(d0Var.itemView, false);
                                d0Var.unScrap();
                            } else if (d0Var.wasReturnedFromScrap()) {
                                d0Var.clearReturnedFromScrapFlag();
                            }
                            j(d0Var);
                            d0Var = null;
                        }
                    }
                }
                if (d0Var == null) {
                    iF = recyclerView.f3714e.f(i10, 0);
                    if (iF >= 0) {
                        j10 = 3;
                        if (iF < recyclerView.f3729m.getItemCount()) {
                            itemViewType2 = recyclerView.f3729m.getItemViewType(iF);
                            if (recyclerView.f3729m.hasStableIds()) {
                                itemId = recyclerView.f3729m.getItemId(iF);
                                size2 = arrayList.size() - 1;
                                while (true) {
                                    if (size2 >= 0) {
                                        j11 = 4;
                                        size3 = arrayList2.size() - 1;
                                        while (true) {
                                            if (size3 >= 0) {
                                                d0Var2 = arrayList2.get(size3);
                                                if (d0Var2.getItemId() == itemId || d0Var2.isAttachedToTransitionOverlay()) {
                                                    size3--;
                                                } else {
                                                    if (itemViewType2 == d0Var2.getItemViewType()) {
                                                        arrayList2.remove(size3);
                                                        d0Var = d0Var2;
                                                        break;
                                                    }
                                                    h(size3);
                                                }
                                            }
                                            d0Var = null;
                                            break;
                                        }
                                    }
                                    d0Var3 = arrayList.get(size2);
                                    if (d0Var3.getItemId() != itemId && !d0Var3.wasReturnedFromScrap()) {
                                        j11 = 4;
                                        if (itemViewType2 == d0Var3.getItemViewType()) {
                                            d0Var3.addFlags(32);
                                            if (d0Var3.isRemoved() && !zVar.f3839g) {
                                                d0Var3.setFlags(2, 14);
                                            }
                                            d0Var = d0Var3;
                                            break;
                                        }
                                        arrayList.remove(size2);
                                        recyclerView.removeDetachedView(d0Var3.itemView, false);
                                        d0 d0VarO3 = RecyclerView.O(d0Var3.itemView);
                                        d0VarO3.mScrapContainer = null;
                                        d0VarO3.mInChangeScrap = false;
                                        d0VarO3.clearReturnedFromScrapFlag();
                                        j(d0VarO3);
                                    }
                                    size2--;
                                }
                                if (d0Var != null) {
                                    d0Var.mPosition = iF;
                                    z10 = true;
                                }
                            } else {
                                j11 = 4;
                            }
                            if (d0Var == null) {
                                boolean z18 = RecyclerView.E0;
                                aVar2 = c().f3802a.get(itemViewType2);
                                if (aVar2 != null) {
                                    d0VarRemove = null;
                                    break;
                                }
                                arrayList3 = aVar2.f3805a;
                                if (arrayList3.isEmpty()) {
                                    size = arrayList3.size() - 1;
                                    while (true) {
                                        if (size >= 0) {
                                            d0VarRemove = null;
                                            break;
                                        }
                                        if (!arrayList3.get(size).isAttachedToTransitionOverlay()) {
                                            d0VarRemove = arrayList3.remove(size);
                                            break;
                                        }
                                        size--;
                                    }
                                } else {
                                    d0VarRemove = null;
                                    break;
                                }
                                if (d0VarRemove != null) {
                                    d0VarRemove.resetInternal();
                                    boolean z19 = RecyclerView.E0;
                                }
                                d0Var = d0VarRemove;
                            }
                            if (d0Var == null) {
                                long nanoTime3 = recyclerView.getNanoTime();
                                if (j != Long.MAX_VALUE) {
                                    j15 = this.f3815g.a(itemViewType2).f3807c;
                                    if (j15 != 0 || j15 + nanoTime3 < j) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    if (!z16) {
                                        return null;
                                    }
                                }
                                d0VarCreateViewHolder = recyclerView.f3729m.createViewHolder(recyclerView, itemViewType2);
                                if (RecyclerView.J0 && (recyclerViewH = RecyclerView.H(d0VarCreateViewHolder.itemView)) != null) {
                                    d0VarCreateViewHolder.mNestedRecyclerView = new WeakReference<>(recyclerViewH);
                                }
                                nanoTime2 = recyclerView.getNanoTime() - nanoTime3;
                                u.a aVarA = this.f3815g.a(itemViewType2);
                                j14 = aVarA.f3807c;
                                if (j14 != 0) {
                                    nanoTime2 = (nanoTime2 / j11) + ((j14 / j11) * 3);
                                }
                                aVarA.f3807c = nanoTime2;
                                d0Var = d0VarCreateViewHolder;
                            }
                        }
                    }
                    StringBuilder sbF2 = androidx.appcompat.widget.z.f("Inconsistency detected. Invalid item position ", i10, "(offset:", iF, ").state:");
                    sbF2.append(zVar.b());
                    sbF2.append(recyclerView.C());
                    throw new IndexOutOfBoundsException(sbF2.toString());
                }
                j10 = 3;
                j11 = 4;
                if (z10 && !zVar.f3839g && d0Var.hasAnyOfTheFlags(8192)) {
                    d0Var.setFlags(0, 8192);
                    if (zVar.j) {
                        l.a(d0Var);
                        l lVar = recyclerView.N;
                        d0Var.getUnmodifiedPayloads();
                        lVar.getClass();
                        l.b bVar = new l.b();
                        bVar.a(d0Var);
                        recyclerView.c0(d0Var, bVar);
                    }
                }
                if (zVar.f3839g || !d0Var.isBound()) {
                    if (d0Var.isBound() || d0Var.needsUpdate() || d0Var.isInvalid()) {
                        if (!RecyclerView.E0 && d0Var.isRemoved()) {
                            StringBuilder sb4 = new StringBuilder("Removed holder should be bound and it should come here only in pre-layout. Holder: ");
                            sb4.append(d0Var);
                            throw new IllegalStateException(androidx.appcompat.widget.y.d(recyclerView, sb4));
                        }
                        int iF3 = recyclerView.f3714e.f(i10, 0);
                        d0Var.mBindingAdapter = null;
                        d0Var.mOwnerRecyclerView = recyclerView;
                        itemViewType = d0Var.getItemViewType();
                        long nanoTime4 = recyclerView.getNanoTime();
                        if (j != Long.MAX_VALUE) {
                            j13 = this.f3815g.a(itemViewType).f3808d;
                            if (j13 != 0 || j13 + nanoTime4 < j) {
                            }
                        }
                        if (d0Var.isTmpDetached()) {
                            recyclerView.attachViewToParent(d0Var.itemView, recyclerView.getChildCount(), d0Var.itemView.getLayoutParams());
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        recyclerView.f3729m.bindViewHolder(d0Var, iF3);
                        if (z11) {
                            recyclerView.detachViewFromParent(d0Var.itemView);
                        }
                        nanoTime = recyclerView.getNanoTime() - nanoTime4;
                        u.a aVarA2 = this.f3815g.a(d0Var.getItemViewType());
                        j12 = aVarA2.f3808d;
                        if (j12 != 0) {
                            nanoTime = (nanoTime / j11) + ((j12 / j11) * j10);
                        }
                        aVarA2.f3808d = nanoTime;
                        accessibilityManager = recyclerView.C;
                        if (accessibilityManager == null && accessibilityManager.isEnabled()) {
                            z12 = true;
                        } else {
                            z12 = false;
                        }
                        if (z12) {
                            view = d0Var.itemView;
                            if (view.getImportantForAccessibility() == 0) {
                                z13 = true;
                                view.setImportantForAccessibility(1);
                            } else {
                                z13 = true;
                            }
                            xVar = recyclerView.f3735p0;
                            if (xVar != null) {
                                aVar = xVar.f4071e;
                                if (aVar != null) {
                                    z15 = true;
                                } else {
                                    z15 = false;
                                }
                                if (z15) {
                                    accessibilityDelegateD = i0.d(view);
                                    if (accessibilityDelegateD != null) {
                                        if (accessibilityDelegateD instanceof t0.a.C0355a) {
                                            aVar5 = ((t0.a.C0355a) accessibilityDelegateD).f33864a;
                                        } else {
                                            aVar5 = new t0.a(accessibilityDelegateD);
                                        }
                                    }
                                    if (aVar5 != null && aVar5 != aVar) {
                                        aVar.f4073e.put(view, aVar5);
                                    }
                                }
                                i0.q(view, aVar);
                            }
                        } else {
                            z13 = true;
                        }
                        if (zVar.f3839g) {
                            d0Var.mPreLayoutPosition = i10;
                        }
                        z14 = true;
                    }
                    layoutParams = d0Var.itemView.getLayoutParams();
                    if (layoutParams == null) {
                        pVar = (p) recyclerView.generateDefaultLayoutParams();
                        d0Var.itemView.setLayoutParams(pVar);
                    } else if (recyclerView.checkLayoutParams(layoutParams)) {
                        pVar = (p) layoutParams;
                    } else {
                        pVar = (p) recyclerView.generateLayoutParams(layoutParams);
                        d0Var.itemView.setLayoutParams(pVar);
                    }
                    pVar.f3798a = d0Var;
                    if (z10 || !z14) {
                        z13 = false;
                    }
                    pVar.f3801d = z13;
                    return d0Var;
                }
                d0Var.mPreLayoutPosition = i10;
                z14 = false;
                z13 = true;
                layoutParams = d0Var.itemView.getLayoutParams();
                if (layoutParams == null) {
                    pVar = (p) recyclerView.generateDefaultLayoutParams();
                    d0Var.itemView.setLayoutParams(pVar);
                } else if (recyclerView.checkLayoutParams(layoutParams)) {
                    pVar = (p) recyclerView.generateLayoutParams(layoutParams);
                    d0Var.itemView.setLayoutParams(pVar);
                } else {
                    pVar = (p) layoutParams;
                }
                pVar.f3798a = d0Var;
                if (z10) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                pVar.f3801d = z13;
                return d0Var;
            }
            d0Var = null;
            arrayList = this.f3809a;
            arrayList2 = this.f3811c;
            if (d0Var == null) {
                size4 = arrayList.size();
                i11 = 0;
                while (true) {
                    if (i11 < size4) {
                        arrayList4 = recyclerView.f3716f.f3923c;
                        size5 = arrayList4.size();
                        i12 = 0;
                        while (true) {
                            if (i12 < size5) {
                                view2 = null;
                                break;
                            }
                            view2 = (View) arrayList4.get(i12);
                            d0VarO2 = RecyclerView.O(view2);
                            if (d0VarO2.getLayoutPosition() != i10) {
                            }
                            i12++;
                        }
                        if (view2 != null) {
                            size6 = arrayList2.size();
                            i13 = 0;
                            while (true) {
                                if (i13 < size6) {
                                    d0Var = null;
                                    break;
                                }
                                d0Var4 = arrayList2.get(i13);
                                if (d0Var4.isInvalid()) {
                                }
                                i13++;
                            }
                        } else {
                            d0VarO = RecyclerView.O(view2);
                            dVar = recyclerView.f3716f;
                            aVar3 = dVar.f3922b;
                            iIndexOfChild = dVar.f3921a.f4068a.indexOfChild(view2);
                            if (iIndexOfChild >= 0) {
                                throw new IllegalArgumentException("view is not a child, cannot hide " + view2);
                            }
                            if (aVar3.d(iIndexOfChild)) {
                                throw new RuntimeException("trying to unhide a view that was not hidden" + view2);
                            }
                            aVar3.a(iIndexOfChild);
                            dVar.k(view2);
                            androidx.recyclerview.widget.d dVar3 = recyclerView.f3716f;
                            aVar4 = dVar3.f3922b;
                            iIndexOfChild2 = dVar3.f3921a.f4068a.indexOfChild(view2);
                            if (iIndexOfChild2 == -1) {
                                iB = -1;
                            } else {
                                iB = iIndexOfChild2 - aVar4.b(iIndexOfChild2);
                            }
                            if (iB != -1) {
                                StringBuilder sb5 = new StringBuilder("layout index should not be -1 after unhiding a view:");
                                sb5.append(d0VarO);
                                throw new IllegalStateException(androidx.appcompat.widget.y.d(recyclerView, sb5));
                            }
                            recyclerView.f3716f.c(iB);
                            k(view2);
                            d0VarO.addFlags(8224);
                            d0Var = d0VarO;
                            break;
                        }
                    } else {
                        d0Var5 = arrayList.get(i11);
                        if (d0Var5.wasReturnedFromScrap()) {
                        }
                        i11++;
                    }
                }
                if (d0Var != null) {
                    if (d0Var.isRemoved()) {
                        i14 = d0Var.mPosition;
                        if (i14 >= 0) {
                        }
                        StringBuilder sb6 = new StringBuilder("Inconsistency detected. Invalid view holder adapter position");
                        sb6.append(d0Var);
                        throw new IndexOutOfBoundsException(androidx.appcompat.widget.y.d(recyclerView, sb6));
                    }
                    if (!RecyclerView.E0) {
                    }
                    z17 = zVar.f3839g;
                    if (z17) {
                        d0Var.addFlags(4);
                        if (d0Var.isScrap()) {
                            recyclerView.removeDetachedView(d0Var.itemView, false);
                            d0Var.unScrap();
                        } else if (d0Var.wasReturnedFromScrap()) {
                            d0Var.clearReturnedFromScrapFlag();
                        }
                        j(d0Var);
                        d0Var = null;
                    } else {
                        z10 = true;
                    }
                }
            }
            if (d0Var == null) {
                iF = recyclerView.f3714e.f(i10, 0);
                if (iF >= 0) {
                    j10 = 3;
                    if (iF < recyclerView.f3729m.getItemCount()) {
                        itemViewType2 = recyclerView.f3729m.getItemViewType(iF);
                        if (recyclerView.f3729m.hasStableIds()) {
                            itemId = recyclerView.f3729m.getItemId(iF);
                            size2 = arrayList.size() - 1;
                            while (true) {
                                if (size2 >= 0) {
                                    j11 = 4;
                                    size3 = arrayList2.size() - 1;
                                    while (true) {
                                        if (size3 >= 0) {
                                            d0Var2 = arrayList2.get(size3);
                                            if (d0Var2.getItemId() == itemId) {
                                            }
                                            size3--;
                                        }
                                        d0Var = null;
                                        break;
                                    }
                                }
                                d0Var3 = arrayList.get(size2);
                                if (d0Var3.getItemId() != itemId) {
                                }
                                size2--;
                            }
                            if (d0Var != null) {
                                d0Var.mPosition = iF;
                                z10 = true;
                            }
                        } else {
                            j11 = 4;
                        }
                        if (d0Var == null) {
                            boolean z110 = RecyclerView.E0;
                            aVar2 = c().f3802a.get(itemViewType2);
                            if (aVar2 != null) {
                                d0VarRemove = null;
                                break;
                            }
                            arrayList3 = aVar2.f3805a;
                            if (arrayList3.isEmpty()) {
                                d0VarRemove = null;
                                break;
                            }
                            size = arrayList3.size() - 1;
                            while (true) {
                                if (size >= 0) {
                                    d0VarRemove = null;
                                    break;
                                }
                                if (!arrayList3.get(size).isAttachedToTransitionOverlay()) {
                                    d0VarRemove = arrayList3.remove(size);
                                    break;
                                }
                                size--;
                            }
                            if (d0VarRemove != null) {
                                d0VarRemove.resetInternal();
                                boolean z111 = RecyclerView.E0;
                            }
                            d0Var = d0VarRemove;
                        }
                        if (d0Var == null) {
                            long nanoTime5 = recyclerView.getNanoTime();
                            if (j != Long.MAX_VALUE) {
                                j15 = this.f3815g.a(itemViewType2).f3807c;
                                if (j15 != 0) {
                                    z16 = true;
                                } else {
                                    z16 = true;
                                }
                                if (!z16) {
                                    return null;
                                }
                            }
                            d0VarCreateViewHolder = recyclerView.f3729m.createViewHolder(recyclerView, itemViewType2);
                            if (RecyclerView.J0) {
                                d0VarCreateViewHolder.mNestedRecyclerView = new WeakReference<>(recyclerViewH);
                            }
                            nanoTime2 = recyclerView.getNanoTime() - nanoTime5;
                            u.a aVarA3 = this.f3815g.a(itemViewType2);
                            j14 = aVarA3.f3807c;
                            if (j14 != 0) {
                                nanoTime2 = (nanoTime2 / j11) + ((j14 / j11) * 3);
                            }
                            aVarA3.f3807c = nanoTime2;
                            d0Var = d0VarCreateViewHolder;
                        }
                    }
                }
                StringBuilder sbF3 = androidx.appcompat.widget.z.f("Inconsistency detected. Invalid item position ", i10, "(offset:", iF, ").state:");
                sbF3.append(zVar.b());
                sbF3.append(recyclerView.C());
                throw new IndexOutOfBoundsException(sbF3.toString());
            }
            j10 = 3;
            j11 = 4;
            if (z10) {
                d0Var.setFlags(0, 8192);
                if (zVar.j) {
                    l.a(d0Var);
                    l lVar2 = recyclerView.N;
                    d0Var.getUnmodifiedPayloads();
                    lVar2.getClass();
                    l.b bVar2 = new l.b();
                    bVar2.a(d0Var);
                    recyclerView.c0(d0Var, bVar2);
                }
            }
            if (zVar.f3839g) {
                if (d0Var.isBound()) {
                    if (!RecyclerView.E0) {
                    }
                    int iF4 = recyclerView.f3714e.f(i10, 0);
                    d0Var.mBindingAdapter = null;
                    d0Var.mOwnerRecyclerView = recyclerView;
                    itemViewType = d0Var.getItemViewType();
                    long nanoTime6 = recyclerView.getNanoTime();
                    if (j != Long.MAX_VALUE) {
                        j13 = this.f3815g.a(itemViewType).f3808d;
                        if (j13 != 0) {
                        }
                    }
                    if (d0Var.isTmpDetached()) {
                        recyclerView.attachViewToParent(d0Var.itemView, recyclerView.getChildCount(), d0Var.itemView.getLayoutParams());
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    recyclerView.f3729m.bindViewHolder(d0Var, iF4);
                    if (z11) {
                        recyclerView.detachViewFromParent(d0Var.itemView);
                    }
                    nanoTime = recyclerView.getNanoTime() - nanoTime6;
                    u.a aVarA4 = this.f3815g.a(d0Var.getItemViewType());
                    j12 = aVarA4.f3808d;
                    if (j12 != 0) {
                        nanoTime = (nanoTime / j11) + ((j12 / j11) * j10);
                    }
                    aVarA4.f3808d = nanoTime;
                    accessibilityManager = recyclerView.C;
                    if (accessibilityManager == null) {
                        z12 = false;
                    } else {
                        z12 = false;
                    }
                    if (z12) {
                        view = d0Var.itemView;
                        if (view.getImportantForAccessibility() == 0) {
                            z13 = true;
                            view.setImportantForAccessibility(1);
                        } else {
                            z13 = true;
                        }
                        xVar = recyclerView.f3735p0;
                        if (xVar != null) {
                            aVar = xVar.f4071e;
                            if (aVar != null) {
                                z15 = true;
                            } else {
                                z15 = false;
                            }
                            if (z15) {
                                accessibilityDelegateD = i0.d(view);
                                if (accessibilityDelegateD != null) {
                                    if (accessibilityDelegateD instanceof t0.a.C0355a) {
                                        aVar5 = ((t0.a.C0355a) accessibilityDelegateD).f33864a;
                                    } else {
                                        aVar5 = new t0.a(accessibilityDelegateD);
                                    }
                                }
                                if (aVar5 != null) {
                                    aVar.f4073e.put(view, aVar5);
                                }
                            }
                            i0.q(view, aVar);
                        }
                    } else {
                        z13 = true;
                    }
                    if (zVar.f3839g) {
                        d0Var.mPreLayoutPosition = i10;
                    }
                    z14 = true;
                } else {
                    if (!RecyclerView.E0) {
                    }
                    int iF5 = recyclerView.f3714e.f(i10, 0);
                    d0Var.mBindingAdapter = null;
                    d0Var.mOwnerRecyclerView = recyclerView;
                    itemViewType = d0Var.getItemViewType();
                    long nanoTime7 = recyclerView.getNanoTime();
                    if (j != Long.MAX_VALUE) {
                        j13 = this.f3815g.a(itemViewType).f3808d;
                        if (j13 != 0) {
                        }
                    }
                    if (d0Var.isTmpDetached()) {
                        recyclerView.attachViewToParent(d0Var.itemView, recyclerView.getChildCount(), d0Var.itemView.getLayoutParams());
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    recyclerView.f3729m.bindViewHolder(d0Var, iF5);
                    if (z11) {
                        recyclerView.detachViewFromParent(d0Var.itemView);
                    }
                    nanoTime = recyclerView.getNanoTime() - nanoTime7;
                    u.a aVarA5 = this.f3815g.a(d0Var.getItemViewType());
                    j12 = aVarA5.f3808d;
                    if (j12 != 0) {
                        nanoTime = (nanoTime / j11) + ((j12 / j11) * j10);
                    }
                    aVarA5.f3808d = nanoTime;
                    accessibilityManager = recyclerView.C;
                    if (accessibilityManager == null) {
                        z12 = false;
                    } else {
                        z12 = false;
                    }
                    if (z12) {
                        view = d0Var.itemView;
                        if (view.getImportantForAccessibility() == 0) {
                            z13 = true;
                            view.setImportantForAccessibility(1);
                        } else {
                            z13 = true;
                        }
                        xVar = recyclerView.f3735p0;
                        if (xVar != null) {
                            aVar = xVar.f4071e;
                            if (aVar != null) {
                                z15 = true;
                            } else {
                                z15 = false;
                            }
                            if (z15) {
                                accessibilityDelegateD = i0.d(view);
                                if (accessibilityDelegateD != null) {
                                    if (accessibilityDelegateD instanceof t0.a.C0355a) {
                                        aVar5 = ((t0.a.C0355a) accessibilityDelegateD).f33864a;
                                    } else {
                                        aVar5 = new t0.a(accessibilityDelegateD);
                                    }
                                }
                                if (aVar5 != null) {
                                    aVar.f4073e.put(view, aVar5);
                                }
                            }
                            i0.q(view, aVar);
                        }
                    } else {
                        z13 = true;
                    }
                    if (zVar.f3839g) {
                        d0Var.mPreLayoutPosition = i10;
                    }
                    z14 = true;
                }
            } else if (d0Var.isBound()) {
                if (!RecyclerView.E0) {
                }
                int iF6 = recyclerView.f3714e.f(i10, 0);
                d0Var.mBindingAdapter = null;
                d0Var.mOwnerRecyclerView = recyclerView;
                itemViewType = d0Var.getItemViewType();
                long nanoTime8 = recyclerView.getNanoTime();
                if (j != Long.MAX_VALUE) {
                    j13 = this.f3815g.a(itemViewType).f3808d;
                    if (j13 != 0) {
                    }
                }
                if (d0Var.isTmpDetached()) {
                    recyclerView.attachViewToParent(d0Var.itemView, recyclerView.getChildCount(), d0Var.itemView.getLayoutParams());
                    z11 = true;
                } else {
                    z11 = false;
                }
                recyclerView.f3729m.bindViewHolder(d0Var, iF6);
                if (z11) {
                    recyclerView.detachViewFromParent(d0Var.itemView);
                }
                nanoTime = recyclerView.getNanoTime() - nanoTime8;
                u.a aVarA6 = this.f3815g.a(d0Var.getItemViewType());
                j12 = aVarA6.f3808d;
                if (j12 != 0) {
                    nanoTime = (nanoTime / j11) + ((j12 / j11) * j10);
                }
                aVarA6.f3808d = nanoTime;
                accessibilityManager = recyclerView.C;
                if (accessibilityManager == null) {
                    z12 = false;
                } else {
                    z12 = false;
                }
                if (z12) {
                    view = d0Var.itemView;
                    if (view.getImportantForAccessibility() == 0) {
                        z13 = true;
                        view.setImportantForAccessibility(1);
                    } else {
                        z13 = true;
                    }
                    xVar = recyclerView.f3735p0;
                    if (xVar != null) {
                        aVar = xVar.f4071e;
                        if (aVar != null) {
                            z15 = true;
                        } else {
                            z15 = false;
                        }
                        if (z15) {
                            accessibilityDelegateD = i0.d(view);
                            if (accessibilityDelegateD != null) {
                                if (accessibilityDelegateD instanceof t0.a.C0355a) {
                                    aVar5 = ((t0.a.C0355a) accessibilityDelegateD).f33864a;
                                } else {
                                    aVar5 = new t0.a(accessibilityDelegateD);
                                }
                            }
                            if (aVar5 != null) {
                                aVar.f4073e.put(view, aVar5);
                            }
                        }
                        i0.q(view, aVar);
                    }
                } else {
                    z13 = true;
                }
                if (zVar.f3839g) {
                    d0Var.mPreLayoutPosition = i10;
                }
                z14 = true;
            } else {
                if (!RecyclerView.E0) {
                }
                int iF7 = recyclerView.f3714e.f(i10, 0);
                d0Var.mBindingAdapter = null;
                d0Var.mOwnerRecyclerView = recyclerView;
                itemViewType = d0Var.getItemViewType();
                long nanoTime9 = recyclerView.getNanoTime();
                if (j != Long.MAX_VALUE) {
                    j13 = this.f3815g.a(itemViewType).f3808d;
                    if (j13 != 0) {
                    }
                }
                if (d0Var.isTmpDetached()) {
                    recyclerView.attachViewToParent(d0Var.itemView, recyclerView.getChildCount(), d0Var.itemView.getLayoutParams());
                    z11 = true;
                } else {
                    z11 = false;
                }
                recyclerView.f3729m.bindViewHolder(d0Var, iF7);
                if (z11) {
                    recyclerView.detachViewFromParent(d0Var.itemView);
                }
                nanoTime = recyclerView.getNanoTime() - nanoTime9;
                u.a aVarA7 = this.f3815g.a(d0Var.getItemViewType());
                j12 = aVarA7.f3808d;
                if (j12 != 0) {
                    nanoTime = (nanoTime / j11) + ((j12 / j11) * j10);
                }
                aVarA7.f3808d = nanoTime;
                accessibilityManager = recyclerView.C;
                if (accessibilityManager == null) {
                    z12 = false;
                } else {
                    z12 = false;
                }
                if (z12) {
                    view = d0Var.itemView;
                    if (view.getImportantForAccessibility() == 0) {
                        z13 = true;
                        view.setImportantForAccessibility(1);
                    } else {
                        z13 = true;
                    }
                    xVar = recyclerView.f3735p0;
                    if (xVar != null) {
                        aVar = xVar.f4071e;
                        if (aVar != null) {
                            z15 = true;
                        } else {
                            z15 = false;
                        }
                        if (z15) {
                            accessibilityDelegateD = i0.d(view);
                            if (accessibilityDelegateD != null) {
                                if (accessibilityDelegateD instanceof t0.a.C0355a) {
                                    aVar5 = ((t0.a.C0355a) accessibilityDelegateD).f33864a;
                                } else {
                                    aVar5 = new t0.a(accessibilityDelegateD);
                                }
                            }
                            if (aVar5 != null) {
                                aVar.f4073e.put(view, aVar5);
                            }
                        }
                        i0.q(view, aVar);
                    }
                } else {
                    z13 = true;
                }
                if (zVar.f3839g) {
                    d0Var.mPreLayoutPosition = i10;
                }
                z14 = true;
            }
            layoutParams = d0Var.itemView.getLayoutParams();
            if (layoutParams == null) {
                pVar = (p) recyclerView.generateDefaultLayoutParams();
                d0Var.itemView.setLayoutParams(pVar);
            } else if (recyclerView.checkLayoutParams(layoutParams)) {
                pVar = (p) recyclerView.generateLayoutParams(layoutParams);
                d0Var.itemView.setLayoutParams(pVar);
            } else {
                pVar = (p) layoutParams;
            }
            pVar.f3798a = d0Var;
            if (z10) {
                z13 = false;
            } else {
                z13 = false;
            }
            pVar.f3801d = z13;
            return d0Var;
        }

        public final void m(d0 d0Var) {
            if (d0Var.mInChangeScrap) {
                this.f3810b.remove(d0Var);
            } else {
                this.f3809a.remove(d0Var);
            }
            d0Var.mScrapContainer = null;
            d0Var.mInChangeScrap = false;
            d0Var.clearReturnedFromScrapFlag();
        }

        public final void n() {
            o oVar = RecyclerView.this.f3731n;
            this.f3814f = this.f3813e + (oVar != null ? oVar.j : 0);
            ArrayList<d0> arrayList = this.f3811c;
            for (int size = arrayList.size() - 1; size >= 0 && arrayList.size() > this.f3814f; size--) {
                h(size);
            }
        }
    }

    public interface w {
        void a(d0 d0Var);
    }

    public class x extends h {
        public x() {
        }

        public final void a() {
            RecyclerView recyclerView = RecyclerView.this;
            if (!recyclerView.u || !recyclerView.f3742t) {
                recyclerView.B = true;
                recyclerView.requestLayout();
            } else {
                a aVar = recyclerView.f3722i;
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                recyclerView.postOnAnimation(aVar);
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onChanged() {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.k(null);
            recyclerView.f3723i0.f3838f = true;
            recyclerView.b0(true);
            if (recyclerView.f3714e.g()) {
                return;
            }
            recyclerView.requestLayout();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeChanged(int i10, int i11, Object obj) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.k(null);
            androidx.recyclerview.widget.a aVar = recyclerView.f3714e;
            ArrayList<androidx.recyclerview.widget.a.C0037a> arrayList = aVar.f3889b;
            if (i11 < 1) {
                return;
            }
            arrayList.add(aVar.h(obj, 4, i10, i11));
            aVar.f3893f |= 4;
            if (arrayList.size() == 1) {
                a();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeInserted(int i10, int i11) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.k(null);
            androidx.recyclerview.widget.a aVar = recyclerView.f3714e;
            ArrayList<androidx.recyclerview.widget.a.C0037a> arrayList = aVar.f3889b;
            if (i11 < 1) {
                return;
            }
            arrayList.add(aVar.h(null, 1, i10, i11));
            aVar.f3893f |= 1;
            if (arrayList.size() == 1) {
                a();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeMoved(int i10, int i11, int i12) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.k(null);
            androidx.recyclerview.widget.a aVar = recyclerView.f3714e;
            ArrayList<androidx.recyclerview.widget.a.C0037a> arrayList = aVar.f3889b;
            if (i10 == i11) {
                return;
            }
            if (i12 != 1) {
                throw new IllegalArgumentException("Moving more than 1 item is not supported yet");
            }
            arrayList.add(aVar.h(null, 8, i10, i11));
            aVar.f3893f |= 8;
            if (arrayList.size() == 1) {
                a();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onItemRangeRemoved(int i10, int i11) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.k(null);
            androidx.recyclerview.widget.a aVar = recyclerView.f3714e;
            ArrayList<androidx.recyclerview.widget.a.C0037a> arrayList = aVar.f3889b;
            if (i11 < 1) {
                return;
            }
            arrayList.add(aVar.h(null, 2, i10, i11));
            aVar.f3893f |= 2;
            if (arrayList.size() == 1) {
                a();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public final void onStateRestorationPolicyChanged() {
            f fVar;
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.f3712d == null || (fVar = recyclerView.f3729m) == null || !fVar.canRestoreState()) {
                return;
            }
            recyclerView.requestLayout();
        }
    }

    public static abstract class y {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3818a = -1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public RecyclerView f3819b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public o f3820c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f3821d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f3822e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public View f3823f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final a f3824g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f3825h;

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f3826a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f3827b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f3828c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f3829d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public Interpolator f3830e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public boolean f3831f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public int f3832g;

            public final void a(RecyclerView recyclerView) {
                int i10 = this.f3829d;
                if (i10 >= 0) {
                    this.f3829d = -1;
                    recyclerView.S(i10);
                    this.f3831f = false;
                    return;
                }
                if (!this.f3831f) {
                    this.f3832g = 0;
                    return;
                }
                Interpolator interpolator = this.f3830e;
                if (interpolator != null && this.f3828c < 1) {
                    throw new IllegalStateException("If you provide an interpolator, you must set a positive duration");
                }
                int i11 = this.f3828c;
                if (i11 < 1) {
                    throw new IllegalStateException("Scroll duration must be a positive number");
                }
                recyclerView.f3717f0.c(this.f3826a, this.f3827b, i11, interpolator);
                int i12 = this.f3832g + 1;
                this.f3832g = i12;
                if (i12 > 10) {
                    Log.e("RecyclerView", "Smooth Scroll action is being updated too frequently. Make sure you are not changing it unless necessary");
                }
                this.f3831f = false;
            }

            public final void b(int i10, int i11, int i12, Interpolator interpolator) {
                this.f3826a = i10;
                this.f3827b = i11;
                this.f3828c = i12;
                this.f3830e = interpolator;
                this.f3831f = true;
            }
        }

        public interface b {
            PointF a(int i10);
        }

        public y() {
            a aVar = new a();
            aVar.f3829d = -1;
            aVar.f3831f = false;
            aVar.f3832g = 0;
            aVar.f3826a = 0;
            aVar.f3827b = 0;
            aVar.f3828c = Integer.MIN_VALUE;
            aVar.f3830e = null;
            this.f3824g = aVar;
        }

        public PointF a(int i10) {
            Object obj = this.f3820c;
            if (obj instanceof b) {
                return ((b) obj).a(i10);
            }
            Log.w("RecyclerView", "You should override computeScrollVectorForPosition when the LayoutManager does not implement " + b.class.getCanonicalName());
            return null;
        }

        public final void b(int i10, int i11) {
            PointF pointFA;
            RecyclerView recyclerView = this.f3819b;
            if (this.f3818a == -1 || recyclerView == null) {
                f();
            }
            if (this.f3821d && this.f3823f == null && this.f3820c != null && (pointFA = a(this.f3818a)) != null) {
                float f10 = pointFA.x;
                if (f10 != 0.0f || pointFA.y != 0.0f) {
                    recyclerView.j0(null, (int) Math.signum(f10), (int) Math.signum(pointFA.y));
                }
            }
            this.f3821d = false;
            View view = this.f3823f;
            a aVar = this.f3824g;
            if (view != null) {
                this.f3819b.getClass();
                d0 d0VarO = RecyclerView.O(view);
                if ((d0VarO != null ? d0VarO.getLayoutPosition() : -1) == this.f3818a) {
                    View view2 = this.f3823f;
                    z zVar = recyclerView.f3723i0;
                    e(view2, aVar);
                    aVar.a(recyclerView);
                    f();
                } else {
                    Log.e("RecyclerView", "Passed over target position while smooth scrolling.");
                    this.f3823f = null;
                }
            }
            if (this.f3822e) {
                z zVar2 = recyclerView.f3723i0;
                c(i10, i11, aVar);
                boolean z10 = aVar.f3829d >= 0;
                aVar.a(recyclerView);
                if (z10 && this.f3822e) {
                    this.f3821d = true;
                    recyclerView.f3717f0.b();
                }
            }
        }

        public abstract void c(int i10, int i11, a aVar);

        public abstract void d();

        public abstract void e(View view, a aVar);

        public final void f() {
            if (this.f3822e) {
                this.f3822e = false;
                d();
                this.f3819b.f3723i0.f3833a = -1;
                this.f3823f = null;
                this.f3818a = -1;
                this.f3821d = false;
                o oVar = this.f3820c;
                if (oVar.f3782e == this) {
                    oVar.f3782e = null;
                }
                this.f3820c = null;
                this.f3819b = null;
            }
        }
    }

    public static class z {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3833a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3834b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3835c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3836d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3837e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f3838f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f3839g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f3840h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3841i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f3842k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f3843l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public long f3844m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f3845n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f3846o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f3847p;

        public final void a(int i10) {
            if ((this.f3836d & i10) != 0) {
                return;
            }
            throw new IllegalStateException("Layout state should be one of " + Integer.toBinaryString(i10) + " but it is " + Integer.toBinaryString(this.f3836d));
        }

        public final int b() {
            return this.f3839g ? this.f3834b - this.f3835c : this.f3837e;
        }

        public final String toString() {
            return "State{mTargetPosition=" + this.f3833a + ", mData=null, mItemCount=" + this.f3837e + ", mIsMeasuring=" + this.f3841i + ", mPreviousLayoutItemCount=" + this.f3834b + ", mDeletedInvisibleItemCountSincePreviousLayout=" + this.f3835c + ", mStructureChanged=" + this.f3838f + ", mInPreLayout=" + this.f3839g + ", mRunSimpleAnimations=" + this.j + ", mRunPredictiveAnimations=" + this.f3842k + '}';
        }
    }

    static {
        I0 = Build.VERSION.SDK_INT >= 23;
        J0 = true;
        Class<?> cls = Integer.TYPE;
        K0 = new Class[]{Context.class, AttributeSet.class, cls, cls};
        L0 = new c();
        M0 = new a0();
    }

    public RecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, studio.scillarium.ottnavigator.R.attr.recyclerViewStyle);
    }

    public RecyclerView(Context context, AttributeSet attributeSet, int i10) {
        float fA;
        int i11;
        char c10;
        char c11;
        char c12;
        Constructor constructor;
        Object[] objArr;
        super(context, attributeSet, i10);
        this.f3708b = new x();
        this.f3710c = new v();
        this.f3718g = new androidx.recyclerview.widget.c0();
        this.f3722i = new a();
        this.j = new Rect();
        this.f3725k = new Rect();
        this.f3727l = new RectF();
        this.f3734p = new ArrayList();
        this.f3736q = new ArrayList<>();
        this.f3738r = new ArrayList<>();
        this.f3747w = 0;
        this.E = false;
        this.F = false;
        this.G = 0;
        this.H = 0;
        this.I = M0;
        this.N = new androidx.recyclerview.widget.e();
        this.O = 0;
        this.P = -1;
        this.f3711c0 = Float.MIN_VALUE;
        this.f3713d0 = Float.MIN_VALUE;
        this.f3715e0 = true;
        this.f3717f0 = new c0();
        this.f3721h0 = J0 ? new androidx.recyclerview.widget.m.b() : null;
        z zVar = new z();
        zVar.f3833a = -1;
        zVar.f3834b = 0;
        zVar.f3835c = 0;
        zVar.f3836d = 1;
        zVar.f3837e = 0;
        zVar.f3838f = false;
        zVar.f3839g = false;
        zVar.f3840h = false;
        zVar.f3841i = false;
        zVar.j = false;
        zVar.f3842k = false;
        this.f3723i0 = zVar;
        this.f3728l0 = false;
        this.f3730m0 = false;
        m mVar = new m();
        this.f3732n0 = mVar;
        this.o0 = false;
        this.f3739r0 = new int[2];
        this.f3743t0 = new int[2];
        this.f3744u0 = new int[2];
        this.f3746v0 = new int[2];
        this.f3748w0 = new ArrayList();
        this.f3750x0 = new b();
        this.f3754z0 = 0;
        this.A0 = 0;
        this.C0 = new d();
        this.D0 = new t0.e(getContext(), new e());
        setScrollContainer(true);
        setFocusableInTouchMode(true);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.V = viewConfiguration.getScaledTouchSlop();
        int i12 = Build.VERSION.SDK_INT;
        if (i12 >= 26) {
            Method method = j0.f33926a;
            fA = j0.a.a(viewConfiguration);
        } else {
            fA = j0.a(viewConfiguration, context);
        }
        this.f3711c0 = fA;
        this.f3713d0 = i12 >= 26 ? j0.a.b(viewConfiguration) : j0.a(viewConfiguration, context);
        this.f3707a0 = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f3709b0 = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f3706a = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
        setWillNotDraw(getOverScrollMode() == 2);
        this.N.f3769a = mVar;
        this.f3714e = new androidx.recyclerview.widget.a(new androidx.recyclerview.widget.w(this));
        this.f3716f = new androidx.recyclerview.widget.d(new androidx.recyclerview.widget.v(this));
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        if ((i12 >= 26 ? i0.g.a(this) : 0) == 0 && i12 >= 26) {
            i0.g.b(this, 8);
        }
        if (getImportantForAccessibility() == 0) {
            setImportantForAccessibility(1);
        }
        this.C = (AccessibilityManager) getContext().getSystemService("accessibility");
        setAccessibilityDelegateCompat(new androidx.recyclerview.widget.x(this));
        int[] iArr = u1.a.f34560a;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i10, 0);
        i0.p(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, i10);
        String string = typedArrayObtainStyledAttributes.getString(8);
        if (typedArrayObtainStyledAttributes.getInt(2, -1) == -1) {
            setDescendantFocusability(InputConfigFlags.CFG_LAZY_PARSING);
        }
        this.f3720h = typedArrayObtainStyledAttributes.getBoolean(1, true);
        if (typedArrayObtainStyledAttributes.getBoolean(3, false)) {
            StateListDrawable stateListDrawable = (StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(6);
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(7);
            StateListDrawable stateListDrawable2 = (StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(4);
            Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(5);
            if (stateListDrawable == null || drawable == null || stateListDrawable2 == null || drawable2 == null) {
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(this, new StringBuilder("Trying to set fast scroller without both required drawables.")));
            }
            Resources resources = getContext().getResources();
            c11 = 2;
            c12 = 1;
            i11 = 4;
            c10 = 3;
            new androidx.recyclerview.widget.l(this, stateListDrawable, drawable, stateListDrawable2, drawable2, resources.getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.fastscroll_default_thickness), resources.getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.fastscroll_minimum_range), resources.getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.fastscroll_margin));
        } else {
            i11 = 4;
            c10 = 3;
            c11 = 2;
            c12 = 1;
        }
        typedArrayObtainStyledAttributes.recycle();
        this.B0 = context.getPackageManager().hasSystemFeature("android.hardware.rotaryencoder.lowres");
        if (string != null) {
            String strTrim = string.trim();
            if (!strTrim.isEmpty()) {
                if (strTrim.charAt(0) == '.') {
                    strTrim = context.getPackageName() + strTrim;
                } else if (!strTrim.contains(".")) {
                    strTrim = RecyclerView.class.getPackage().getName() + '.' + strTrim;
                }
                String str = strTrim;
                try {
                    Class<? extends U> clsAsSubclass = Class.forName(str, false, isInEditMode() ? getClass().getClassLoader() : context.getClassLoader()).asSubclass(o.class);
                    try {
                        constructor = clsAsSubclass.getConstructor(K0);
                        Object[] objArr2 = new Object[i11];
                        objArr2[0] = context;
                        objArr2[c12] = attributeSet;
                        objArr2[c11] = Integer.valueOf(i10);
                        objArr2[c10] = 0;
                        objArr = objArr2;
                    } catch (NoSuchMethodException e10) {
                        try {
                            constructor = clsAsSubclass.getConstructor(null);
                            objArr = null;
                        } catch (NoSuchMethodException e11) {
                            e11.initCause(e10);
                            throw new IllegalStateException(attributeSet.getPositionDescription() + ": Error creating LayoutManager " + str, e11);
                        }
                    }
                    constructor.setAccessible(true);
                    setLayoutManager((o) constructor.newInstance(objArr));
                } catch (ClassCastException e12) {
                    throw new IllegalStateException(attributeSet.getPositionDescription() + ": Class is not a LayoutManager " + str, e12);
                } catch (ClassNotFoundException e13) {
                    throw new IllegalStateException(attributeSet.getPositionDescription() + ": Unable to find LayoutManager " + str, e13);
                } catch (IllegalAccessException e14) {
                    throw new IllegalStateException(attributeSet.getPositionDescription() + ": Cannot access non-public constructor " + str, e14);
                } catch (InstantiationException e15) {
                    throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + str, e15);
                } catch (InvocationTargetException e16) {
                    throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + str, e16);
                }
            }
        }
        int[] iArr2 = G0;
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr2, i10, 0);
        i0.p(this, context, iArr2, attributeSet, typedArrayObtainStyledAttributes2, i10);
        boolean z10 = typedArrayObtainStyledAttributes2.getBoolean(0, true);
        typedArrayObtainStyledAttributes2.recycle();
        setNestedScrollingEnabled(z10);
        setTag(studio.scillarium.ottnavigator.R.id.is_pooling_container_tag, Boolean.TRUE);
    }

    public static RecyclerView H(View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        if (view instanceof RecyclerView) {
            return (RecyclerView) view;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            RecyclerView recyclerViewH = H(viewGroup.getChildAt(i10));
            if (recyclerViewH != null) {
                return recyclerViewH;
            }
        }
        return null;
    }

    public static d0 O(View view) {
        if (view == null) {
            return null;
        }
        return ((p) view.getLayoutParams()).f3798a;
    }

    private t0.p getScrollingChildHelper() {
        if (this.f3741s0 == null) {
            this.f3741s0 = new t0.p(this);
        }
        return this.f3741s0;
    }

    public static void l(d0 d0Var) {
        WeakReference<RecyclerView> weakReference = d0Var.mNestedRecyclerView;
        if (weakReference != null) {
            RecyclerView recyclerView = weakReference.get();
            while (recyclerView != null) {
                if (recyclerView == d0Var.itemView) {
                    return;
                }
                Object parent = recyclerView.getParent();
                recyclerView = parent instanceof View ? (View) parent : null;
            }
            d0Var.mNestedRecyclerView = null;
        }
    }

    public static int o(int i10, EdgeEffect edgeEffect, EdgeEffect edgeEffect2, int i11) {
        if (i10 > 0 && edgeEffect != null && w0.c.a(edgeEffect) != 0.0f) {
            int iRound = Math.round(w0.c.b(edgeEffect, ((-i10) * 4.0f) / i11, 0.5f) * ((-i11) / 4.0f));
            if (iRound != i10) {
                edgeEffect.finish();
            }
            return i10 - iRound;
        }
        if (i10 >= 0 || edgeEffect2 == null || w0.c.a(edgeEffect2) == 0.0f) {
            return i10;
        }
        float f10 = i11;
        int iRound2 = Math.round(w0.c.b(edgeEffect2, (i10 * 4.0f) / f10, 0.5f) * (f10 / 4.0f));
        if (iRound2 != i10) {
            edgeEffect2.finish();
        }
        return i10 - iRound2;
    }

    public static void setDebugAssertionsEnabled(boolean z10) {
        E0 = z10;
    }

    public static void setVerboseLoggingEnabled(boolean z10) {
        F0 = z10;
    }

    public final void A() {
        if (this.L != null) {
            return;
        }
        ((a0) this.I).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.L = edgeEffect;
        if (this.f3720h) {
            edgeEffect.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffect.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }

    public final void B() {
        if (this.K != null) {
            return;
        }
        ((a0) this.I).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.K = edgeEffect;
        if (this.f3720h) {
            edgeEffect.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffect.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public final String C() {
        return " " + super.toString() + ", adapter:" + this.f3729m + ", layout:" + this.f3731n + ", context:" + getContext();
    }

    public final void D(z zVar) {
        if (getScrollState() != 2) {
            zVar.f3846o = 0;
            zVar.f3847p = 0;
        } else {
            OverScroller overScroller = this.f3717f0.f3760c;
            zVar.f3846o = overScroller.getFinalX() - overScroller.getCurrX();
            zVar.f3847p = overScroller.getFinalY() - overScroller.getCurrY();
        }
    }

    public final View E(View view) {
        ViewParent parent = view.getParent();
        while (parent != null && parent != this && (parent instanceof View)) {
            view = parent;
            parent = view.getParent();
        }
        if (parent == this) {
            return view;
        }
        return null;
    }

    public final boolean F(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        ArrayList<s> arrayList = this.f3738r;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            s sVar = arrayList.get(i10);
            if (sVar.a(this, motionEvent) && action != 3) {
                this.f3740s = sVar;
                return true;
            }
        }
        return false;
    }

    public final void G(int[] iArr) {
        int iE = this.f3716f.e();
        if (iE == 0) {
            iArr[0] = -1;
            iArr[1] = -1;
            return;
        }
        int i10 = NetworkUtil.UNAVAILABLE;
        int i11 = Integer.MIN_VALUE;
        for (int i12 = 0; i12 < iE; i12++) {
            d0 d0VarO = O(this.f3716f.d(i12));
            if (!d0VarO.shouldIgnore()) {
                int layoutPosition = d0VarO.getLayoutPosition();
                if (layoutPosition < i10) {
                    i10 = layoutPosition;
                }
                if (layoutPosition > i11) {
                    i11 = layoutPosition;
                }
            }
        }
        iArr[0] = i10;
        iArr[1] = i11;
    }

    public final d0 I(int i10) {
        d0 d0Var = null;
        if (this.E) {
            return null;
        }
        int iH = this.f3716f.h();
        for (int i11 = 0; i11 < iH; i11++) {
            d0 d0VarO = O(this.f3716f.g(i11));
            if (d0VarO != null && !d0VarO.isRemoved() && L(d0VarO) == i10) {
                if (!this.f3716f.f3923c.contains(d0VarO.itemView)) {
                    return d0VarO;
                }
                d0Var = d0VarO;
            }
        }
        return d0Var;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a  */
    /* JADX WARN: Code duplicated, block: B:17:0x0036  */
    /* JADX WARN: Code duplicated, block: B:22:0x0038 A[SYNTHETIC] */
    public final d0 J(int i10, boolean z10) {
        int iH = this.f3716f.h();
        d0 d0Var = null;
        for (int i11 = 0; i11 < iH; i11++) {
            d0 d0VarO = O(this.f3716f.g(i11));
            if (d0VarO != null && !d0VarO.isRemoved()) {
                if (z10) {
                    if (d0VarO.mPosition != i10) {
                        continue;
                    } else {
                        if (this.f3716f.f3923c.contains(d0VarO.itemView)) {
                            return d0VarO;
                        }
                        d0Var = d0VarO;
                    }
                } else if (d0VarO.getLayoutPosition() != i10) {
                    continue;
                } else {
                    if (this.f3716f.f3923c.contains(d0VarO.itemView)) {
                        return d0VarO;
                    }
                    d0Var = d0VarO;
                }
            }
        }
        return d0Var;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0078  */
    /* JADX WARN: Code duplicated, block: B:57:0x00ba  */
    public final boolean K(int i10, int i11, int i12, int i13) {
        int iMax;
        int i14;
        int minFlingVelocity;
        y yVarC;
        int iE;
        o oVar = this.f3731n;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot fling without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return false;
        }
        if (!this.f3751y) {
            boolean zE = oVar.e();
            boolean zF = this.f3731n.f();
            if (!zE || Math.abs(i10) < i12) {
                i10 = 0;
            }
            if (!zF || Math.abs(i11) < i12) {
                i11 = 0;
            }
            if (i10 != 0 || i11 != 0) {
                if (i10 == 0) {
                    iMax = 0;
                } else {
                    EdgeEffect edgeEffect = this.J;
                    if (edgeEffect == null || w0.c.a(edgeEffect) == 0.0f) {
                        EdgeEffect edgeEffect2 = this.L;
                        if (edgeEffect2 == null || w0.c.a(edgeEffect2) == 0.0f) {
                            iMax = 0;
                        } else if (l0(this.L, i10, getWidth())) {
                            this.L.onAbsorb(i10);
                            i10 = 0;
                        }
                    } else {
                        int i15 = -i10;
                        if (l0(this.J, i15, getWidth())) {
                            this.J.onAbsorb(i15);
                            i10 = 0;
                        }
                    }
                    iMax = i10;
                    i10 = 0;
                }
                if (i11 == 0) {
                    i14 = i11;
                    i11 = 0;
                } else {
                    EdgeEffect edgeEffect3 = this.K;
                    if (edgeEffect3 == null || w0.c.a(edgeEffect3) == 0.0f) {
                        EdgeEffect edgeEffect4 = this.M;
                        if (edgeEffect4 == null || w0.c.a(edgeEffect4) == 0.0f) {
                            i14 = i11;
                            i11 = 0;
                        } else if (l0(this.M, i11, getHeight())) {
                            this.M.onAbsorb(i11);
                            i11 = 0;
                        }
                    } else {
                        int i16 = -i11;
                        if (l0(this.K, i16, getHeight())) {
                            this.K.onAbsorb(i16);
                            i11 = 0;
                        }
                    }
                    i14 = 0;
                }
                c0 c0Var = this.f3717f0;
                if (iMax != 0 || i11 != 0) {
                    int i17 = -i13;
                    iMax = Math.max(i17, Math.min(iMax, i13));
                    i11 = Math.max(i17, Math.min(i11, i13));
                    s0(1);
                    c0Var.a(iMax, i11);
                }
                if (i10 != 0 || i14 != 0) {
                    float f10 = i10;
                    float f11 = i14;
                    if (!dispatchNestedPreFling(f10, f11)) {
                        boolean z10 = zE || zF;
                        dispatchNestedFling(f10, f11, z10);
                        r rVar = this.W;
                        if (rVar != null) {
                            androidx.recyclerview.widget.a0 a0Var = (androidx.recyclerview.widget.a0) rVar;
                            o layoutManager = a0Var.f3898a.getLayoutManager();
                            if (layoutManager != null && a0Var.f3898a.getAdapter() != null && ((Math.abs(i14) > (minFlingVelocity = a0Var.f3898a.getMinFlingVelocity()) || Math.abs(i10) > minFlingVelocity) && (layoutManager instanceof y.b) && (yVarC = a0Var.c(layoutManager)) != null && (iE = a0Var.e(layoutManager, i10, i14)) != -1)) {
                                yVarC.f3818a = iE;
                                layoutManager.N0(yVarC);
                                return true;
                            }
                        }
                        if (z10) {
                            s0(1);
                            int i18 = -i13;
                            c0Var.a(Math.max(i18, Math.min(i10, i13)), Math.max(i18, Math.min(i14, i13)));
                            return true;
                        }
                    }
                } else if (iMax != 0 || i11 != 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public final int L(d0 d0Var) {
        if (d0Var.hasAnyOfTheFlags(524) || !d0Var.isBound()) {
            return -1;
        }
        int i10 = d0Var.mPosition;
        ArrayList<androidx.recyclerview.widget.a.C0037a> arrayList = this.f3714e.f3889b;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            androidx.recyclerview.widget.a.C0037a c0037a = arrayList.get(i11);
            int i12 = c0037a.f3894a;
            if (i12 != 1) {
                if (i12 == 2) {
                    int i13 = c0037a.f3895b;
                    if (i13 <= i10) {
                        int i14 = c0037a.f3897d;
                        if (i13 + i14 > i10) {
                            return -1;
                        }
                        i10 -= i14;
                    } else {
                        continue;
                    }
                } else if (i12 == 8) {
                    int i15 = c0037a.f3895b;
                    if (i15 == i10) {
                        i10 = c0037a.f3897d;
                    } else {
                        if (i15 < i10) {
                            i10--;
                        }
                        if (c0037a.f3897d <= i10) {
                            i10++;
                        }
                    }
                }
            } else if (c0037a.f3895b <= i10) {
                i10 += c0037a.f3897d;
            }
        }
        return i10;
    }

    public final long M(d0 d0Var) {
        return this.f3729m.hasStableIds() ? d0Var.getItemId() : d0Var.mPosition;
    }

    public final d0 N(View view) {
        ViewParent parent = view.getParent();
        if (parent == null || parent == this) {
            return O(view);
        }
        throw new IllegalArgumentException("View " + view + " is not a direct child of " + this);
    }

    public final Rect P(View view) {
        p pVar = (p) view.getLayoutParams();
        boolean z10 = pVar.f3800c;
        Rect rect = pVar.f3799b;
        if (z10) {
            z zVar = this.f3723i0;
            if (!zVar.f3839g || (!pVar.f3798a.isUpdated() && !pVar.f3798a.isInvalid())) {
                rect.set(0, 0, 0, 0);
                ArrayList<n> arrayList = this.f3736q;
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    Rect rect2 = this.j;
                    rect2.set(0, 0, 0, 0);
                    arrayList.get(i10).c(rect2, view, this, zVar);
                    rect.left += rect2.left;
                    rect.top += rect2.top;
                    rect.right += rect2.right;
                    rect.bottom += rect2.bottom;
                }
                pVar.f3800c = false;
                return rect;
            }
        }
        return rect;
    }

    public final boolean Q() {
        return !this.f3745v || this.E || this.f3714e.g();
    }

    public final boolean R() {
        return this.G > 0;
    }

    public final void S(int i10) {
        if (this.f3731n == null) {
            return;
        }
        setScrollState(2);
        this.f3731n.C0(i10);
        awakenScrollBars();
    }

    public final void T() {
        int iH = this.f3716f.h();
        for (int i10 = 0; i10 < iH; i10++) {
            ((p) this.f3716f.g(i10).getLayoutParams()).f3800c = true;
        }
        ArrayList<d0> arrayList = this.f3710c.f3811c;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            p pVar = (p) arrayList.get(i11).itemView.getLayoutParams();
            if (pVar != null) {
                pVar.f3800c = true;
            }
        }
    }

    public final void U(int i10, int i11, boolean z10) {
        int i12 = i10 + i11;
        int iH = this.f3716f.h();
        for (int i13 = 0; i13 < iH; i13++) {
            d0 d0VarO = O(this.f3716f.g(i13));
            if (d0VarO != null && !d0VarO.shouldIgnore()) {
                int i14 = d0VarO.mPosition;
                z zVar = this.f3723i0;
                if (i14 >= i12) {
                    if (F0) {
                        d0VarO.toString();
                    }
                    d0VarO.offsetPosition(-i11, z10);
                    zVar.f3838f = true;
                } else if (i14 >= i10) {
                    if (F0) {
                        d0VarO.toString();
                    }
                    d0VarO.flagRemovedAndOffsetPosition(i10 - 1, -i11, z10);
                    zVar.f3838f = true;
                }
            }
        }
        v vVar = this.f3710c;
        ArrayList<d0> arrayList = vVar.f3811c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            d0 d0Var = arrayList.get(size);
            if (d0Var != null) {
                int i15 = d0Var.mPosition;
                if (i15 >= i12) {
                    if (F0) {
                        d0Var.toString();
                    }
                    d0Var.offsetPosition(-i11, z10);
                } else if (i15 >= i10) {
                    d0Var.addFlags(8);
                    vVar.h(size);
                }
            }
        }
        requestLayout();
    }

    public final void V() {
        this.G++;
    }

    public final void W(boolean z10) {
        int i10;
        AccessibilityManager accessibilityManager;
        int i11 = this.G - 1;
        this.G = i11;
        if (i11 < 1) {
            if (E0 && i11 < 0) {
                throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("layout or scroll counter cannot go below zero.Some calls are not matching")));
            }
            this.G = 0;
            if (z10) {
                int i12 = this.A;
                this.A = 0;
                if (i12 != 0 && (accessibilityManager = this.C) != null && accessibilityManager.isEnabled()) {
                    AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain();
                    accessibilityEventObtain.setEventType(2048);
                    accessibilityEventObtain.setContentChangeTypes(i12);
                    sendAccessibilityEventUnchecked(accessibilityEventObtain);
                }
                ArrayList arrayList = this.f3748w0;
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    d0 d0Var = (d0) arrayList.get(size);
                    if (d0Var.itemView.getParent() == this && !d0Var.shouldIgnore() && (i10 = d0Var.mPendingAccessibilityState) != -1) {
                        d0Var.itemView.setImportantForAccessibility(i10);
                        d0Var.mPendingAccessibilityState = -1;
                    }
                }
                arrayList.clear();
            }
        }
    }

    public final void X(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.P) {
            int i10 = actionIndex == 0 ? 1 : 0;
            this.P = motionEvent.getPointerId(i10);
            int x2 = (int) (motionEvent.getX(i10) + 0.5f);
            this.T = x2;
            this.R = x2;
            int y8 = (int) (motionEvent.getY(i10) + 0.5f);
            this.U = y8;
            this.S = y8;
        }
    }

    public void Y(int i10) {
    }

    public final void Z() {
        if (this.o0 || !this.f3742t) {
            return;
        }
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        postOnAnimation(this.f3750x0);
        this.o0 = true;
    }

    public final void a0() {
        boolean z10;
        boolean z11 = false;
        if (this.E) {
            androidx.recyclerview.widget.a aVar = this.f3714e;
            aVar.k(aVar.f3889b);
            aVar.k(aVar.f3890c);
            aVar.f3893f = 0;
            if (this.F) {
                this.f3731n.j0();
            }
        }
        if (this.N == null || !this.f3731n.O0()) {
            this.f3714e.c();
        } else {
            this.f3714e.j();
        }
        boolean z12 = this.f3728l0 || this.f3730m0;
        boolean z13 = this.f3745v && this.N != null && ((z10 = this.E) || z12 || this.f3731n.f3783f) && (!z10 || this.f3729m.hasStableIds());
        z zVar = this.f3723i0;
        zVar.j = z13;
        if (z13 && z12 && !this.E && this.N != null && this.f3731n.O0()) {
            z11 = true;
        }
        zVar.f3842k = z11;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addFocusables(ArrayList<View> arrayList, int i10, int i11) {
        o oVar = this.f3731n;
        if (oVar == null || !oVar.Z(this, arrayList, i10, i11)) {
            super.addFocusables(arrayList, i10, i11);
        }
    }

    public final void b0(boolean z10) {
        this.F = z10 | this.F;
        this.E = true;
        int iH = this.f3716f.h();
        for (int i10 = 0; i10 < iH; i10++) {
            d0 d0VarO = O(this.f3716f.g(i10));
            if (d0VarO != null && !d0VarO.shouldIgnore()) {
                d0VarO.addFlags(6);
            }
        }
        T();
        v vVar = this.f3710c;
        ArrayList<d0> arrayList = vVar.f3811c;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            d0 d0Var = arrayList.get(i11);
            if (d0Var != null) {
                d0Var.addFlags(6);
                d0Var.addChangePayload(null);
            }
        }
        f fVar = RecyclerView.this.f3729m;
        if (fVar == null || !fVar.hasStableIds()) {
            vVar.g();
        }
    }

    public final void c0(d0 d0Var, l.b bVar) {
        d0Var.setFlags(0, 8192);
        boolean z10 = this.f3723i0.f3840h;
        androidx.recyclerview.widget.c0 c0Var = this.f3718g;
        if (z10 && d0Var.isUpdated() && !d0Var.isRemoved() && !d0Var.shouldIgnore()) {
            c0Var.f3916b.g(d0Var, M(d0Var));
        }
        v.g<d0, androidx.recyclerview.widget.c0.a> gVar = c0Var.f3915a;
        androidx.recyclerview.widget.c0.a aVarA = (androidx.recyclerview.widget.c0.a) gVar.get(d0Var);
        if (aVarA == null) {
            aVarA = androidx.recyclerview.widget.c0.a.a();
            gVar.put(d0Var, aVarA);
        }
        aVarA.f3919b = bVar;
        aVarA.f3918a |= 4;
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof p) && this.f3731n.g((p) layoutParams);
    }

    @Override // android.view.View
    public final int computeHorizontalScrollExtent() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.e()) {
            return this.f3731n.k(this.f3723i0);
        }
        return 0;
    }

    @Override // android.view.View
    public final int computeHorizontalScrollOffset() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.e()) {
            return this.f3731n.l(this.f3723i0);
        }
        return 0;
    }

    @Override // android.view.View
    public final int computeHorizontalScrollRange() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.e()) {
            return this.f3731n.m(this.f3723i0);
        }
        return 0;
    }

    @Override // android.view.View
    public final int computeVerticalScrollExtent() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.f()) {
            return this.f3731n.n(this.f3723i0);
        }
        return 0;
    }

    @Override // android.view.View
    public final int computeVerticalScrollOffset() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.f()) {
            return this.f3731n.o(this.f3723i0);
        }
        return 0;
    }

    @Override // android.view.View
    public final int computeVerticalScrollRange() {
        o oVar = this.f3731n;
        if (oVar != null && oVar.f()) {
            return this.f3731n.p(this.f3723i0);
        }
        return 0;
    }

    public final void d0() {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.J;
        if (edgeEffect != null) {
            edgeEffect.onRelease();
            zIsFinished = this.J.isFinished();
        } else {
            zIsFinished = false;
        }
        EdgeEffect edgeEffect2 = this.K;
        if (edgeEffect2 != null) {
            edgeEffect2.onRelease();
            zIsFinished |= this.K.isFinished();
        }
        EdgeEffect edgeEffect3 = this.L;
        if (edgeEffect3 != null) {
            edgeEffect3.onRelease();
            zIsFinished |= this.L.isFinished();
        }
        EdgeEffect edgeEffect4 = this.M;
        if (edgeEffect4 != null) {
            edgeEffect4.onRelease();
            zIsFinished |= this.M.isFinished();
        }
        if (zIsFinished) {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (super.dispatchKeyEvent(keyEvent)) {
            return true;
        }
        o layoutManager = getLayoutManager();
        int itemCount = 0;
        if (layoutManager != null) {
            if (layoutManager.f()) {
                int keyCode = keyEvent.getKeyCode();
                if (keyCode == 92 || keyCode == 93) {
                    int measuredHeight = getMeasuredHeight();
                    if (keyCode == 93) {
                        o0(0, measuredHeight, false);
                        return true;
                    }
                    o0(0, -measuredHeight, false);
                    return true;
                }
                if (keyCode == 122 || keyCode == 123) {
                    boolean zR = layoutManager.R();
                    if (keyCode == 122) {
                        if (zR) {
                            itemCount = getAdapter().getItemCount();
                        }
                    } else if (!zR) {
                        itemCount = getAdapter().getItemCount();
                    }
                    p0(itemCount);
                    return true;
                }
            } else if (layoutManager.e()) {
                int keyCode2 = keyEvent.getKeyCode();
                if (keyCode2 == 92 || keyCode2 == 93) {
                    int measuredWidth = getMeasuredWidth();
                    if (keyCode2 == 93) {
                        o0(measuredWidth, 0, false);
                        return true;
                    }
                    o0(-measuredWidth, 0, false);
                    return true;
                }
                if (keyCode2 == 122 || keyCode2 == 123) {
                    boolean zR2 = layoutManager.R();
                    if (keyCode2 == 122) {
                        if (zR2) {
                            itemCount = getAdapter().getItemCount();
                        }
                    } else if (!zR2) {
                        itemCount = getAdapter().getItemCount();
                    }
                    p0(itemCount);
                    return true;
                }
            }
        }
        return false;
    }

    @Override // android.view.View
    public final boolean dispatchNestedFling(float f10, float f11, boolean z10) {
        return getScrollingChildHelper().a(f10, f11, z10);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreFling(float f10, float f11) {
        return getScrollingChildHelper().b(f10, f11);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreScroll(int i10, int i11, int[] iArr, int[] iArr2) {
        return getScrollingChildHelper().c(i10, i11, 0, iArr, iArr2);
    }

    @Override // android.view.View
    public final boolean dispatchNestedScroll(int i10, int i11, int i12, int i13, int[] iArr) {
        return getScrollingChildHelper().d(i10, i11, i12, i13, iArr, 0, null);
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        onPopulateAccessibilityEvent(accessibilityEvent);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchThawSelfOnly(sparseArray);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchSaveInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchFreezeSelfOnly(sparseArray);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        boolean z10;
        super.draw(canvas);
        ArrayList<n> arrayList = this.f3736q;
        int size = arrayList.size();
        boolean z11 = false;
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).e(canvas, this);
        }
        EdgeEffect edgeEffect = this.J;
        if (edgeEffect == null || edgeEffect.isFinished()) {
            z10 = false;
        } else {
            int iSave = canvas.save();
            int paddingBottom = this.f3720h ? getPaddingBottom() : 0;
            canvas.rotate(270.0f);
            canvas.translate((-getHeight()) + paddingBottom, 0.0f);
            EdgeEffect edgeEffect2 = this.J;
            z10 = edgeEffect2 != null && edgeEffect2.draw(canvas);
            canvas.restoreToCount(iSave);
        }
        EdgeEffect edgeEffect3 = this.K;
        if (edgeEffect3 != null && !edgeEffect3.isFinished()) {
            int iSave2 = canvas.save();
            if (this.f3720h) {
                canvas.translate(getPaddingLeft(), getPaddingTop());
            }
            EdgeEffect edgeEffect4 = this.K;
            z10 |= edgeEffect4 != null && edgeEffect4.draw(canvas);
            canvas.restoreToCount(iSave2);
        }
        EdgeEffect edgeEffect5 = this.L;
        if (edgeEffect5 != null && !edgeEffect5.isFinished()) {
            int iSave3 = canvas.save();
            int width = getWidth();
            int paddingTop = this.f3720h ? getPaddingTop() : 0;
            canvas.rotate(90.0f);
            canvas.translate(paddingTop, -width);
            EdgeEffect edgeEffect6 = this.L;
            z10 |= edgeEffect6 != null && edgeEffect6.draw(canvas);
            canvas.restoreToCount(iSave3);
        }
        EdgeEffect edgeEffect7 = this.M;
        if (edgeEffect7 != null && !edgeEffect7.isFinished()) {
            int iSave4 = canvas.save();
            canvas.rotate(180.0f);
            if (this.f3720h) {
                canvas.translate(getPaddingRight() + (-getWidth()), getPaddingBottom() + (-getHeight()));
            } else {
                canvas.translate(-getWidth(), -getHeight());
            }
            EdgeEffect edgeEffect8 = this.M;
            if (edgeEffect8 != null && edgeEffect8.draw(canvas)) {
                z11 = true;
            }
            z10 |= z11;
            canvas.restoreToCount(iSave4);
        }
        if ((z10 || this.N == null || arrayList.size() <= 0 || !this.N.f()) ? z10 : true) {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j10) {
        return super.drawChild(canvas, view, j10);
    }

    public final int e0(int i10, float f10) {
        float height = f10 / getHeight();
        float width = i10 / getWidth();
        EdgeEffect edgeEffect = this.J;
        float f11 = 0.0f;
        if (edgeEffect == null || w0.c.a(edgeEffect) == 0.0f) {
            EdgeEffect edgeEffect2 = this.L;
            if (edgeEffect2 != null && w0.c.a(edgeEffect2) != 0.0f) {
                if (canScrollHorizontally(1)) {
                    this.L.onRelease();
                } else {
                    float fB = w0.c.b(this.L, width, height);
                    if (w0.c.a(this.L) == 0.0f) {
                        this.L.onRelease();
                    }
                    f11 = fB;
                }
                invalidate();
            }
        } else {
            if (canScrollHorizontally(-1)) {
                this.J.onRelease();
            } else {
                float f12 = -w0.c.b(this.J, -width, 1.0f - height);
                if (w0.c.a(this.J) == 0.0f) {
                    this.J.onRelease();
                }
                f11 = f12;
            }
            invalidate();
        }
        return Math.round(f11 * getWidth());
    }

    public final int f0(int i10, float f10) {
        float width = f10 / getWidth();
        float height = i10 / getHeight();
        EdgeEffect edgeEffect = this.K;
        float f11 = 0.0f;
        if (edgeEffect == null || w0.c.a(edgeEffect) == 0.0f) {
            EdgeEffect edgeEffect2 = this.M;
            if (edgeEffect2 != null && w0.c.a(edgeEffect2) != 0.0f) {
                if (canScrollVertically(1)) {
                    this.M.onRelease();
                } else {
                    float fB = w0.c.b(this.M, height, 1.0f - width);
                    if (w0.c.a(this.M) == 0.0f) {
                        this.M.onRelease();
                    }
                    f11 = fB;
                }
                invalidate();
            }
        } else {
            if (canScrollVertically(-1)) {
                this.K.onRelease();
            } else {
                float f12 = -w0.c.b(this.K, -height, width);
                if (w0.c.a(this.K) == 0.0f) {
                    this.K.onRelease();
                }
                f11 = f12;
            }
            invalidate();
        }
        return Math.round(f11 * getHeight());
    }

    /* JADX WARN: Code duplicated, block: B:139:0x019c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:140:0x019d  */
    /* JADX WARN: Code duplicated, block: B:27:0x0051  */
    /* JADX WARN: Code duplicated, block: B:75:0x00df  */
    @Override // android.view.ViewGroup, android.view.ViewParent
    public final View focusSearch(View view, int i10) {
        View viewC0;
        int i11;
        byte b10;
        boolean z10;
        View viewH0 = this.f3731n.h0(i10, view);
        if (viewH0 != null) {
            return viewH0;
        }
        boolean z11 = true;
        boolean z12 = (this.f3729m == null || this.f3731n == null || R() || this.f3751y) ? false : true;
        FocusFinder focusFinder = FocusFinder.getInstance();
        z zVar = this.f3723i0;
        v vVar = this.f3710c;
        if (z12 && (i10 == 2 || i10 == 1)) {
            if (this.f3731n.f()) {
                if (focusFinder.findNextFocus(this, view, i10 == 2 ? 130 : 33) == null) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            } else {
                z10 = false;
            }
            if (!z10 && this.f3731n.e()) {
                z10 = focusFinder.findNextFocus(this, view, (this.f3731n.f3779b.getLayoutDirection() == 1) ^ (i10 == 2) ? 66 : 17) == null;
            }
            if (z10) {
                p();
                if (E(view) != null) {
                    q0();
                    this.f3731n.c0(view, i10, vVar, zVar);
                    t0(false);
                }
                return null;
            }
            viewC0 = focusFinder.findNextFocus(this, view, i10);
            if (viewC0 == null) {
            }
            if (viewC0 != null) {
                z11 = false;
            } else {
                z11 = false;
            }
            if (z11) {
                return viewC0;
            }
            return super.focusSearch(view, i10);
        }
        View viewFindNextFocus = focusFinder.findNextFocus(this, view, i10);
        if (viewFindNextFocus == null && z12) {
            p();
            if (E(view) != null) {
                q0();
                viewC0 = this.f3731n.c0(view, i10, vVar, zVar);
                t0(false);
            }
            return null;
        }
        viewC0 = viewFindNextFocus;
        if (viewC0 == null && !viewC0.hasFocusable()) {
            if (getFocusedChild() == null) {
                return super.focusSearch(view, i10);
            }
            h0(viewC0, null);
            return view;
        }
        if (viewC0 != null || viewC0 == this || viewC0 == view || E(viewC0) == null) {
            z11 = false;
        } else if (view != null && E(view) != null) {
            int width = view.getWidth();
            int height = view.getHeight();
            Rect rect = this.j;
            rect.set(0, 0, width, height);
            int width2 = viewC0.getWidth();
            int height2 = viewC0.getHeight();
            Rect rect2 = this.f3725k;
            rect2.set(0, 0, width2, height2);
            offsetDescendantRectToMyCoords(view, rect);
            offsetDescendantRectToMyCoords(viewC0, rect2);
            int i12 = this.f3731n.f3779b.getLayoutDirection() == 1 ? -1 : 1;
            int i13 = rect.left;
            int i14 = rect2.left;
            if ((i13 < i14 || rect.right <= i14) && rect.right < rect2.right) {
                i11 = 1;
            } else {
                int i15 = rect.right;
                int i16 = rect2.right;
                i11 = ((i15 > i16 || i13 >= i16) && i13 > i14) ? -1 : 0;
            }
            int i17 = rect.top;
            int i18 = rect2.top;
            if ((i17 < i18 || rect.bottom <= i18) && rect.bottom < rect2.bottom) {
                b10 = 1;
            } else {
                int i19 = rect.bottom;
                int i20 = rect2.bottom;
                b10 = ((i19 > i20 || i17 >= i20) && i17 > i18) ? (byte) -1 : (byte) 0;
            }
            if (i10 != 1) {
                if (i10 != 2) {
                    if (i10 != 17) {
                        if (i10 != 33) {
                            if (i10 != 66) {
                                if (i10 != 130) {
                                    StringBuilder sb2 = new StringBuilder("Invalid direction: ");
                                    sb2.append(i10);
                                    throw new IllegalArgumentException(androidx.appcompat.widget.y.d(this, sb2));
                                }
                                if (b10 <= 0) {
                                    z11 = false;
                                }
                            } else if (i11 <= 0) {
                                z11 = false;
                            }
                        } else if (b10 >= 0) {
                            z11 = false;
                        }
                    } else if (i11 >= 0) {
                        z11 = false;
                    }
                } else if (b10 <= 0 && (b10 != 0 || i11 * i12 <= 0)) {
                    z11 = false;
                }
            } else if (b10 >= 0 && (b10 != 0 || i11 * i12 >= 0)) {
                z11 = false;
            }
        }
        if (z11) {
            return viewC0;
        }
        return super.focusSearch(view, i10);
    }

    public final void g0(n nVar) {
        o oVar = this.f3731n;
        if (oVar != null) {
            oVar.c("Cannot remove item decoration during a scroll  or layout");
        }
        ArrayList<n> arrayList = this.f3736q;
        arrayList.remove(nVar);
        if (arrayList.isEmpty()) {
            setWillNotDraw(getOverScrollMode() == 2);
        }
        T();
        requestLayout();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        o oVar = this.f3731n;
        if (oVar != null) {
            return oVar.s();
        }
        throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        o oVar = this.f3731n;
        if (oVar != null) {
            return oVar.t(getContext(), attributeSet);
        }
        throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        o oVar = this.f3731n;
        if (oVar != null) {
            return oVar.u(layoutParams);
        }
        throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    @Override // android.view.ViewGroup, android.view.View
    public CharSequence getAccessibilityClassName() {
        return "androidx.recyclerview.widget.RecyclerView";
    }

    public f getAdapter() {
        return this.f3729m;
    }

    @Override // android.view.View
    public int getBaseline() {
        o oVar = this.f3731n;
        if (oVar == null) {
            return super.getBaseline();
        }
        oVar.getClass();
        return -1;
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i10, int i11) {
        j jVar = this.f3737q0;
        return jVar == null ? super.getChildDrawingOrder(i10, i11) : jVar.a(i10, i11);
    }

    @Override // android.view.ViewGroup
    public boolean getClipToPadding() {
        return this.f3720h;
    }

    public androidx.recyclerview.widget.x getCompatAccessibilityDelegate() {
        return this.f3735p0;
    }

    public k getEdgeEffectFactory() {
        return this.I;
    }

    public l getItemAnimator() {
        return this.N;
    }

    public int getItemDecorationCount() {
        return this.f3736q.size();
    }

    public o getLayoutManager() {
        return this.f3731n;
    }

    public int getMaxFlingVelocity() {
        return this.f3709b0;
    }

    public int getMinFlingVelocity() {
        return this.f3707a0;
    }

    public long getNanoTime() {
        if (J0) {
            return System.nanoTime();
        }
        return 0L;
    }

    public r getOnFlingListener() {
        return this.W;
    }

    public boolean getPreserveFocusAfterLayout() {
        return this.f3715e0;
    }

    public u getRecycledViewPool() {
        return this.f3710c.c();
    }

    public int getScrollState() {
        return this.O;
    }

    public final void h(d0 d0Var) {
        View view = d0Var.itemView;
        boolean z10 = view.getParent() == this;
        this.f3710c.m(N(view));
        if (d0Var.isTmpDetached()) {
            this.f3716f.b(view, -1, view.getLayoutParams(), true);
            return;
        }
        if (!z10) {
            this.f3716f.a(view, -1, true);
            return;
        }
        androidx.recyclerview.widget.d dVar = this.f3716f;
        int iIndexOfChild = dVar.f3921a.f4068a.indexOfChild(view);
        if (iIndexOfChild >= 0) {
            dVar.f3922b.h(iIndexOfChild);
            dVar.i(view);
        } else {
            throw new IllegalArgumentException("view is not a child, cannot hide " + view);
        }
    }

    public final void h0(View view, View view2) {
        View view3 = view2 != null ? view2 : view;
        int width = view3.getWidth();
        int height = view3.getHeight();
        Rect rect = this.j;
        rect.set(0, 0, width, height);
        ViewGroup.LayoutParams layoutParams = view3.getLayoutParams();
        if (layoutParams instanceof p) {
            p pVar = (p) layoutParams;
            if (!pVar.f3800c) {
                Rect rect2 = pVar.f3799b;
                rect.left -= rect2.left;
                rect.right += rect2.right;
                rect.top -= rect2.top;
                rect.bottom += rect2.bottom;
            }
        }
        if (view2 != null) {
            offsetDescendantRectToMyCoords(view2, rect);
            offsetRectIntoDescendantCoords(view, rect);
        }
        this.f3731n.z0(this, view, this.j, !this.f3745v, view2 == null);
    }

    @Override // android.view.View
    public final boolean hasNestedScrollingParent() {
        return getScrollingChildHelper().f(0);
    }

    public final void i(n nVar) {
        o oVar = this.f3731n;
        if (oVar != null) {
            oVar.c("Cannot add item decoration during a scroll  or layout");
        }
        ArrayList<n> arrayList = this.f3736q;
        if (arrayList.isEmpty()) {
            setWillNotDraw(false);
        }
        arrayList.add(nVar);
        T();
        requestLayout();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:32:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:34:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:35:0x00fb A[DONT_INVERT, PHI: r7
      0x00fb: PHI (r7v9 boolean) = (r7v7 boolean), (r7v10 boolean) binds: [B:33:0x00e2, B:31:0x00de] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:36:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:40:0x0105  */
    /* JADX WARN: Code duplicated, block: B:43:0x010e  */
    public final boolean i0(int i10, int i11, MotionEvent motionEvent, int i12) {
        int i13;
        int i14;
        int i15;
        int i16;
        boolean z10;
        boolean z11;
        boolean z12;
        p();
        f fVar = this.f3729m;
        int[] iArr = this.f3746v0;
        if (fVar != null) {
            iArr[0] = 0;
            iArr[1] = 0;
            j0(iArr, i10, i11);
            i13 = iArr[0];
            i14 = iArr[1];
            i15 = i10 - i13;
            i16 = i11 - i14;
        } else {
            i13 = 0;
            i14 = 0;
            i15 = 0;
            i16 = 0;
        }
        if (!this.f3736q.isEmpty()) {
            invalidate();
        }
        iArr[0] = 0;
        iArr[1] = 0;
        w(i13, i14, i15, i16, this.f3743t0, i12, iArr);
        int i17 = iArr[0];
        int i18 = i15 - i17;
        int i19 = iArr[1];
        int i20 = i16 - i19;
        boolean z13 = (i17 == 0 && i19 == 0) ? false : true;
        int i21 = this.T;
        int[] iArr2 = this.f3743t0;
        int i22 = iArr2[0];
        this.T = i21 - i22;
        int i23 = this.U;
        int i24 = iArr2[1];
        this.U = i23 - i24;
        int[] iArr3 = this.f3744u0;
        iArr3[0] = iArr3[0] + i22;
        iArr3[1] = iArr3[1] + i24;
        if (getOverScrollMode() != 2) {
            if (motionEvent == null || a1.h.o(motionEvent, 8194)) {
                z10 = true;
                z11 = false;
            } else {
                float x2 = motionEvent.getX();
                float f10 = i18;
                float y8 = motionEvent.getY();
                float f11 = i20;
                if (f10 < 0.0f) {
                    z();
                    z10 = true;
                    z11 = false;
                    w0.c.b(this.J, (-f10) / getWidth(), 1.0f - (y8 / getHeight()));
                } else {
                    z10 = true;
                    z11 = false;
                    if (f10 > 0.0f) {
                        A();
                        w0.c.b(this.L, f10 / getWidth(), y8 / getHeight());
                    } else {
                        z12 = false;
                    }
                    if (f11 < 0.0f) {
                        B();
                        w0.c.b(this.K, (-f11) / getHeight(), x2 / getWidth());
                    } else if (f11 > 0.0f) {
                        y();
                        w0.c.b(this.M, f11 / getHeight(), 1.0f - (x2 / getWidth()));
                    } else {
                        if (z12 || f10 != 0.0f || f11 != 0.0f) {
                            postInvalidateOnAnimation();
                        }
                        if (Build.VERSION.SDK_INT >= 31 && a1.h.o(motionEvent, InputConfigFlags.CFG_XMLID_UNIQ_CHECKS)) {
                            d0();
                        }
                    }
                    z12 = true;
                    if (z12) {
                        postInvalidateOnAnimation();
                    } else {
                        postInvalidateOnAnimation();
                    }
                    if (Build.VERSION.SDK_INT >= 31) {
                        d0();
                    }
                }
                z12 = true;
                if (f11 < 0.0f) {
                    B();
                    w0.c.b(this.K, (-f11) / getHeight(), x2 / getWidth());
                } else if (f11 > 0.0f) {
                    y();
                    w0.c.b(this.M, f11 / getHeight(), 1.0f - (x2 / getWidth()));
                } else {
                    if (z12) {
                        postInvalidateOnAnimation();
                    } else {
                        postInvalidateOnAnimation();
                    }
                    if (Build.VERSION.SDK_INT >= 31) {
                        d0();
                    }
                }
                z12 = true;
                if (z12) {
                    postInvalidateOnAnimation();
                } else {
                    postInvalidateOnAnimation();
                }
                if (Build.VERSION.SDK_INT >= 31) {
                    d0();
                }
            }
            n(i10, i11);
        } else {
            z10 = true;
            z11 = false;
        }
        if (i13 != 0 || i14 != 0) {
            x(i13, i14);
        }
        if (!awakenScrollBars()) {
            invalidate();
        }
        return (!z13 && i13 == 0 && i14 == 0) ? z11 : z10;
    }

    @Override // android.view.View
    public final boolean isAttachedToWindow() {
        return this.f3742t;
    }

    @Override // android.view.ViewGroup
    public final boolean isLayoutSuppressed() {
        return this.f3751y;
    }

    @Override // android.view.View
    public final boolean isNestedScrollingEnabled() {
        return getScrollingChildHelper().f33946d;
    }

    public final void j(t tVar) {
        if (this.f3726k0 == null) {
            this.f3726k0 = new ArrayList();
        }
        this.f3726k0.add(tVar);
    }

    public final void j0(int[] iArr, int i10, int i11) {
        d0 d0Var;
        q0();
        V();
        Trace.beginSection("RV Scroll");
        z zVar = this.f3723i0;
        D(zVar);
        v vVar = this.f3710c;
        int iB0 = i10 != 0 ? this.f3731n.B0(i10, vVar, zVar) : 0;
        int iD0 = i11 != 0 ? this.f3731n.D0(i11, vVar, zVar) : 0;
        Trace.endSection();
        int iE = this.f3716f.e();
        for (int i12 = 0; i12 < iE; i12++) {
            View viewD = this.f3716f.d(i12);
            d0 d0VarN = N(viewD);
            if (d0VarN != null && (d0Var = d0VarN.mShadowingHolder) != null) {
                View view = d0Var.itemView;
                int left = viewD.getLeft();
                int top = viewD.getTop();
                if (left != view.getLeft() || top != view.getTop()) {
                    view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
                }
            }
        }
        W(true);
        t0(false);
        if (iArr != null) {
            iArr[0] = iB0;
            iArr[1] = iD0;
        }
    }

    public final void k(String str) {
        if (R()) {
            if (str != null) {
                throw new IllegalStateException(str);
            }
            throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("Cannot call this method while RecyclerView is computing a layout or scrolling")));
        }
        if (this.H > 0) {
            Log.w("RecyclerView", "Cannot call this method in a scroll callback. Scroll callbacks mightbe run during a measure & layout pass where you cannot change theRecyclerView data. Any method call that might change the structureof the RecyclerView or the adapter contents should be postponed tothe next frame.", new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder(""))));
        }
    }

    public final void k0(int i10) {
        if (this.f3751y) {
            return;
        }
        v0();
        o oVar = this.f3731n;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot scroll to position a LayoutManager set. Call setLayoutManager with a non-null argument.");
        } else {
            oVar.C0(i10);
            awakenScrollBars();
        }
    }

    public final boolean l0(EdgeEffect edgeEffect, int i10, int i11) {
        if (i10 > 0) {
            return true;
        }
        float fA = w0.c.a(edgeEffect) * i11;
        float fAbs = Math.abs(-i10) * 0.35f;
        float f10 = this.f3706a * 0.015f;
        double dLog = Math.log(fAbs / f10);
        double d10 = H0;
        return ((float) (Math.exp((d10 / (d10 - 1.0d)) * dLog) * ((double) f10))) < fA;
    }

    public final void m() {
        int iH = this.f3716f.h();
        for (int i10 = 0; i10 < iH; i10++) {
            d0 d0VarO = O(this.f3716f.g(i10));
            if (!d0VarO.shouldIgnore()) {
                d0VarO.clearOldPosition();
            }
        }
        v vVar = this.f3710c;
        ArrayList<d0> arrayList = vVar.f3809a;
        ArrayList<d0> arrayList2 = vVar.f3811c;
        int size = arrayList2.size();
        for (int i11 = 0; i11 < size; i11++) {
            arrayList2.get(i11).clearOldPosition();
        }
        int size2 = arrayList.size();
        for (int i12 = 0; i12 < size2; i12++) {
            arrayList.get(i12).clearOldPosition();
        }
        ArrayList<d0> arrayList3 = vVar.f3810b;
        if (arrayList3 != null) {
            int size3 = arrayList3.size();
            for (int i13 = 0; i13 < size3; i13++) {
                vVar.f3810b.get(i13).clearOldPosition();
            }
        }
    }

    public void m0(int i10, int i11) {
        n0(i10, i11);
    }

    public final void n(int i10, int i11) {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.J;
        if (edgeEffect == null || edgeEffect.isFinished() || i10 <= 0) {
            zIsFinished = false;
        } else {
            this.J.onRelease();
            zIsFinished = this.J.isFinished();
        }
        EdgeEffect edgeEffect2 = this.L;
        if (edgeEffect2 != null && !edgeEffect2.isFinished() && i10 < 0) {
            this.L.onRelease();
            zIsFinished |= this.L.isFinished();
        }
        EdgeEffect edgeEffect3 = this.K;
        if (edgeEffect3 != null && !edgeEffect3.isFinished() && i11 > 0) {
            this.K.onRelease();
            zIsFinished |= this.K.isFinished();
        }
        EdgeEffect edgeEffect4 = this.M;
        if (edgeEffect4 != null && !edgeEffect4.isFinished() && i11 < 0) {
            this.M.onRelease();
            zIsFinished |= this.M.isFinished();
        }
        if (zIsFinished) {
            postInvalidateOnAnimation();
        }
    }

    public void n0(int i10, int i11) {
        o0(i10, i11, false);
    }

    public final void o0(int i10, int i11, boolean z10) {
        o oVar = this.f3731n;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.f3751y) {
            return;
        }
        if (!oVar.e()) {
            i10 = 0;
        }
        if (!this.f3731n.f()) {
            i11 = 0;
        }
        if (i10 == 0 && i11 == 0) {
            return;
        }
        if (z10) {
            int i12 = i10 != 0 ? 1 : 0;
            if (i11 != 0) {
                i12 |= 2;
            }
            r0(i12, 1);
        }
        this.f3717f0.c(i10, i11, Integer.MIN_VALUE, null);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0058  */
    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        float refreshRate;
        super.onAttachedToWindow();
        this.G = 0;
        this.f3742t = true;
        this.f3745v = this.f3745v && !isLayoutRequested();
        this.f3710c.e();
        o oVar = this.f3731n;
        if (oVar != null) {
            oVar.f3784g = true;
            oVar.a0(this);
        }
        this.o0 = false;
        if (J0) {
            ThreadLocal<androidx.recyclerview.widget.m> threadLocal = androidx.recyclerview.widget.m.f4028e;
            androidx.recyclerview.widget.m mVar = threadLocal.get();
            this.f3719g0 = mVar;
            if (mVar == null) {
                this.f3719g0 = new androidx.recyclerview.widget.m();
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                Display display = getDisplay();
                if (isInEditMode() || display == null) {
                    refreshRate = 60.0f;
                } else {
                    refreshRate = display.getRefreshRate();
                    if (refreshRate < 30.0f) {
                        refreshRate = 60.0f;
                    }
                }
                androidx.recyclerview.widget.m mVar2 = this.f3719g0;
                mVar2.f4032c = (long) (1.0E9f / refreshRate);
                threadLocal.set(mVar2);
            }
            ArrayList<RecyclerView> arrayList = this.f3719g0.f4030a;
            if (E0 && arrayList.contains(this)) {
                throw new IllegalStateException("RecyclerView already present in worker list!");
            }
            arrayList.add(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        androidx.recyclerview.widget.m mVar;
        super.onDetachedFromWindow();
        l lVar = this.N;
        if (lVar != null) {
            lVar.e();
        }
        v0();
        int i10 = 0;
        this.f3742t = false;
        o oVar = this.f3731n;
        v vVar = this.f3710c;
        if (oVar != null) {
            oVar.f3784g = false;
            oVar.b0(this, vVar);
        }
        this.f3748w0.clear();
        removeCallbacks(this.f3750x0);
        this.f3718g.getClass();
        while (androidx.recyclerview.widget.c0.a.f3917d.a() != null) {
        }
        ArrayList<d0> arrayList = vVar.f3811c;
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            cd.f.d(arrayList.get(i11).itemView);
        }
        vVar.f(RecyclerView.this.f3729m, false);
        while (i10 < getChildCount()) {
            int i12 = i10 + 1;
            View childAt = getChildAt(i10);
            if (childAt == null) {
                throw new IndexOutOfBoundsException();
            }
            y0.b bVar = (y0.b) childAt.getTag(studio.scillarium.ottnavigator.R.id.pooling_container_listener_holder_tag);
            if (bVar == null) {
                bVar = new y0.b();
                childAt.setTag(studio.scillarium.ottnavigator.R.id.pooling_container_listener_holder_tag, bVar);
            }
            ArrayList<y0.a> arrayList2 = bVar.f36980a;
            for (int iH = dc.l.H(arrayList2); -1 < iH; iH--) {
                arrayList2.get(iH).a();
            }
            i10 = i12;
        }
        if (!J0 || (mVar = this.f3719g0) == null) {
            return;
        }
        boolean zRemove = mVar.f4030a.remove(this);
        if (E0 && !zRemove) {
            throw new IllegalStateException("RecyclerView removal failed!");
        }
        this.f3719g0 = null;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        ArrayList<n> arrayList = this.f3736q;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).d(canvas, this);
        }
    }

    @Override // android.view.View
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float axisValue;
        boolean z10;
        int i10;
        if (this.f3731n != null && !this.f3751y && motionEvent.getAction() == 8) {
            float f10 = 0.0f;
            if ((motionEvent.getSource() & 2) != 0) {
                float f11 = this.f3731n.f() ? -motionEvent.getAxisValue(9) : 0.0f;
                if (this.f3731n.e()) {
                    axisValue = motionEvent.getAxisValue(10);
                    i10 = 0;
                    z10 = false;
                    f10 = f11;
                } else {
                    f10 = f11;
                    axisValue = 0.0f;
                    i10 = 0;
                    z10 = false;
                }
            } else if ((motionEvent.getSource() & InputConfigFlags.CFG_XMLID_UNIQ_CHECKS) != 0) {
                axisValue = motionEvent.getAxisValue(26);
                if (this.f3731n.f()) {
                    f10 = -axisValue;
                } else {
                    if (!this.f3731n.e()) {
                    }
                    z10 = this.B0;
                    i10 = 26;
                }
                axisValue = 0.0f;
                z10 = this.B0;
                i10 = 26;
            } else {
                axisValue = 0.0f;
                i10 = 0;
                z10 = false;
            }
            int i11 = (int) (f10 * this.f3713d0);
            int i12 = (int) (axisValue * this.f3711c0);
            if (z10) {
                OverScroller overScroller = this.f3717f0.f3760c;
                o0((overScroller.getFinalX() - overScroller.getCurrX()) + i12, (overScroller.getFinalY() - overScroller.getCurrY()) + i11, true);
            } else {
                o oVar = this.f3731n;
                if (oVar == null) {
                    Log.e("RecyclerView", "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
                } else if (!this.f3751y) {
                    int[] iArr = this.f3746v0;
                    iArr[0] = 0;
                    iArr[1] = 0;
                    boolean zE = oVar.e();
                    boolean zF = this.f3731n.f();
                    int i13 = zF ? (zE ? 1 : 0) | 2 : zE ? 1 : 0;
                    float y8 = motionEvent.getY();
                    float x2 = motionEvent.getX();
                    int iE0 = i12 - e0(i12, y8);
                    int iF0 = i11 - f0(i11, x2);
                    r0(i13, 1);
                    if (v(zE ? iE0 : 0, zF ? iF0 : 0, 1, this.f3746v0, this.f3743t0)) {
                        iE0 -= iArr[0];
                        iF0 -= iArr[1];
                    }
                    i0(zE ? iE0 : 0, zF ? iF0 : 0, motionEvent, 1);
                    androidx.recyclerview.widget.m mVar = this.f3719g0;
                    if (mVar != null && (iE0 != 0 || iF0 != 0)) {
                        mVar.a(this, iE0, iF0);
                    }
                    u0(1);
                }
            }
            if (i10 != 0 && !z10) {
                this.D0.a(motionEvent, i10);
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z10;
        boolean z11;
        if (!this.f3751y) {
            this.f3740s = null;
            if (F(motionEvent)) {
                VelocityTracker velocityTracker = this.Q;
                if (velocityTracker != null) {
                    velocityTracker.clear();
                }
                u0(0);
                d0();
                setScrollState(0);
                return true;
            }
            o oVar = this.f3731n;
            if (oVar != null) {
                boolean zE = oVar.e();
                boolean zF = this.f3731n.f();
                if (this.Q == null) {
                    this.Q = VelocityTracker.obtain();
                }
                this.Q.addMovement(motionEvent);
                int actionMasked = motionEvent.getActionMasked();
                int actionIndex = motionEvent.getActionIndex();
                if (actionMasked == 0) {
                    if (this.f3753z) {
                        this.f3753z = false;
                    }
                    this.P = motionEvent.getPointerId(0);
                    int x2 = (int) (motionEvent.getX() + 0.5f);
                    this.T = x2;
                    this.R = x2;
                    int y8 = (int) (motionEvent.getY() + 0.5f);
                    this.U = y8;
                    this.S = y8;
                    EdgeEffect edgeEffect = this.J;
                    if (edgeEffect == null || w0.c.a(edgeEffect) == 0.0f || canScrollHorizontally(-1)) {
                        z10 = false;
                    } else {
                        w0.c.b(this.J, 0.0f, 1.0f - (motionEvent.getY() / getHeight()));
                        z10 = true;
                    }
                    EdgeEffect edgeEffect2 = this.L;
                    if (edgeEffect2 != null && w0.c.a(edgeEffect2) != 0.0f && !canScrollHorizontally(1)) {
                        w0.c.b(this.L, 0.0f, motionEvent.getY() / getHeight());
                        z10 = true;
                    }
                    EdgeEffect edgeEffect3 = this.K;
                    if (edgeEffect3 != null && w0.c.a(edgeEffect3) != 0.0f && !canScrollVertically(-1)) {
                        w0.c.b(this.K, 0.0f, motionEvent.getX() / getWidth());
                        z10 = true;
                    }
                    EdgeEffect edgeEffect4 = this.M;
                    if (edgeEffect4 != null && w0.c.a(edgeEffect4) != 0.0f && !canScrollVertically(1)) {
                        w0.c.b(this.M, 0.0f, 1.0f - (motionEvent.getX() / getWidth()));
                        z10 = true;
                    }
                    if (z10 || this.O == 2) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        setScrollState(1);
                        u0(1);
                    }
                    int[] iArr = this.f3744u0;
                    iArr[1] = 0;
                    iArr[0] = 0;
                    s0(0);
                } else if (actionMasked == 1) {
                    this.Q.clear();
                    u0(0);
                } else if (actionMasked == 2) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.P);
                    if (iFindPointerIndex < 0) {
                        Log.e("RecyclerView", "Error processing scroll; pointer index for id " + this.P + " not found. Did any MotionEvents get skipped?");
                        return false;
                    }
                    int x10 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
                    int y9 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
                    if (this.O != 1) {
                        int i10 = x10 - this.R;
                        int i11 = y9 - this.S;
                        if (!zE || Math.abs(i10) <= this.V) {
                            z11 = false;
                        } else {
                            this.T = x10;
                            z11 = true;
                        }
                        if (zF && Math.abs(i11) > this.V) {
                            this.U = y9;
                            z11 = true;
                        }
                        if (z11) {
                            setScrollState(1);
                        }
                    }
                } else if (actionMasked == 3) {
                    VelocityTracker velocityTracker2 = this.Q;
                    if (velocityTracker2 != null) {
                        velocityTracker2.clear();
                    }
                    u0(0);
                    d0();
                    setScrollState(0);
                } else if (actionMasked == 5) {
                    this.P = motionEvent.getPointerId(actionIndex);
                    int x11 = (int) (motionEvent.getX(actionIndex) + 0.5f);
                    this.T = x11;
                    this.R = x11;
                    int y10 = (int) (motionEvent.getY(actionIndex) + 0.5f);
                    this.U = y10;
                    this.S = y10;
                } else if (actionMasked == 6) {
                    X(motionEvent);
                }
                if (this.O == 1) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        Trace.beginSection("RV OnLayout");
        s();
        Trace.endSection();
        this.f3745v = true;
    }

    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        o oVar = this.f3731n;
        if (oVar == null) {
            q(i10, i11);
            return;
        }
        boolean zQ = oVar.Q();
        boolean z10 = false;
        z zVar = this.f3723i0;
        if (zQ) {
            int mode = View.MeasureSpec.getMode(i10);
            int mode2 = View.MeasureSpec.getMode(i11);
            this.f3731n.f3779b.q(i10, i11);
            if (mode == 1073741824 && mode2 == 1073741824) {
                z10 = true;
            }
            this.f3752y0 = z10;
            if (z10 || this.f3729m == null) {
                return;
            }
            if (zVar.f3836d == 1) {
                t();
            }
            this.f3731n.F0(i10, i11);
            zVar.f3841i = true;
            u();
            this.f3731n.H0(i10, i11);
            if (this.f3731n.K0()) {
                this.f3731n.F0(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824));
                zVar.f3841i = true;
                u();
                this.f3731n.H0(i10, i11);
            }
            this.f3754z0 = getMeasuredWidth();
            this.A0 = getMeasuredHeight();
            return;
        }
        if (this.u) {
            this.f3731n.f3779b.q(i10, i11);
            return;
        }
        if (this.B) {
            q0();
            V();
            a0();
            W(true);
            if (zVar.f3842k) {
                zVar.f3839g = true;
            } else {
                this.f3714e.c();
                zVar.f3839g = false;
            }
            this.B = false;
            t0(false);
        } else if (zVar.f3842k) {
            setMeasuredDimension(getMeasuredWidth(), getMeasuredHeight());
            return;
        }
        f fVar = this.f3729m;
        if (fVar != null) {
            zVar.f3837e = fVar.getItemCount();
        } else {
            zVar.f3837e = 0;
        }
        q0();
        this.f3731n.f3779b.q(i10, i11);
        t0(false);
        zVar.f3839g = false;
    }

    @Override // android.view.ViewGroup
    public boolean onRequestFocusInDescendants(int i10, Rect rect) {
        if (R()) {
            return false;
        }
        return super.onRequestFocusInDescendants(i10, rect);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        this.f3712d = savedState;
        super.onRestoreInstanceState(savedState.f2622a);
        requestLayout();
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        SavedState savedState2 = this.f3712d;
        if (savedState2 != null) {
            savedState.f3755c = savedState2.f3755c;
            return savedState;
        }
        o oVar = this.f3731n;
        if (oVar != null) {
            savedState.f3755c = oVar.r0();
            return savedState;
        }
        savedState.f3755c = null;
        return savedState;
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (i10 == i12 && i11 == i13) {
            return;
        }
        this.M = null;
        this.K = null;
        this.L = null;
        this.J = null;
    }

    /* JADX WARN: Code duplicated, block: B:62:0x0111 A[PHI: r1
      0x0111: PHI (r1v47 int) = (r1v31 int), (r1v51 int) binds: [B:56:0x00fa, B:60:0x010d] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean zF;
        boolean z10;
        if (!this.f3751y && !this.f3753z) {
            s sVar = this.f3740s;
            if (sVar == null) {
                zF = motionEvent.getAction() == 0 ? false : F(motionEvent);
            } else {
                sVar.b(motionEvent);
                int action = motionEvent.getAction();
                if (action == 3 || action == 1) {
                    this.f3740s = null;
                }
                zF = true;
            }
            if (zF) {
                VelocityTracker velocityTracker = this.Q;
                if (velocityTracker != null) {
                    velocityTracker.clear();
                }
                u0(0);
                d0();
                setScrollState(0);
                return true;
            }
            o oVar = this.f3731n;
            if (oVar != null) {
                boolean zE = oVar.e();
                boolean zF2 = this.f3731n.f();
                if (this.Q == null) {
                    this.Q = VelocityTracker.obtain();
                }
                int actionMasked = motionEvent.getActionMasked();
                int actionIndex = motionEvent.getActionIndex();
                int[] iArr = this.f3744u0;
                if (actionMasked == 0) {
                    iArr[1] = 0;
                    iArr[0] = 0;
                }
                MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
                motionEventObtain.offsetLocation(iArr[0], iArr[1]);
                if (actionMasked != 0) {
                    if (actionMasked == 1) {
                        this.Q.addMovement(motionEventObtain);
                        VelocityTracker velocityTracker2 = this.Q;
                        int i10 = this.f3709b0;
                        velocityTracker2.computeCurrentVelocity(1000, i10);
                        float f10 = zE ? -this.Q.getXVelocity(this.P) : 0.0f;
                        float f11 = zF2 ? -this.Q.getYVelocity(this.P) : 0.0f;
                        if ((f10 == 0.0f && f11 == 0.0f) || !K((int) f10, (int) f11, this.f3707a0, i10)) {
                            setScrollState(0);
                        }
                        VelocityTracker velocityTracker3 = this.Q;
                        if (velocityTracker3 != null) {
                            velocityTracker3.clear();
                        }
                        u0(0);
                        d0();
                    } else if (actionMasked == 2) {
                        int iFindPointerIndex = motionEvent.findPointerIndex(this.P);
                        if (iFindPointerIndex < 0) {
                            Log.e("RecyclerView", "Error processing scroll; pointer index for id " + this.P + " not found. Did any MotionEvents get skipped?");
                            return false;
                        }
                        int x2 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
                        int y8 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
                        int iMax = this.T - x2;
                        int iMax2 = this.U - y8;
                        if (this.O != 1) {
                            if (zE) {
                                iMax = iMax > 0 ? Math.max(0, iMax - this.V) : Math.min(0, iMax + this.V);
                                if (iMax != 0) {
                                    z10 = true;
                                } else {
                                    z10 = false;
                                }
                            } else {
                                z10 = false;
                            }
                            if (zF2) {
                                iMax2 = iMax2 > 0 ? Math.max(0, iMax2 - this.V) : Math.min(0, iMax2 + this.V);
                                if (iMax2 != 0) {
                                    z10 = true;
                                }
                            }
                            if (z10) {
                                setScrollState(1);
                            }
                        }
                        if (this.O == 1) {
                            int[] iArr2 = this.f3746v0;
                            iArr2[0] = 0;
                            iArr2[1] = 0;
                            int iE0 = iMax - e0(iMax, motionEvent.getY());
                            int iF0 = iMax2 - f0(iMax2, motionEvent.getX());
                            boolean zV = v(zE ? iE0 : 0, zF2 ? iF0 : 0, 0, this.f3746v0, this.f3743t0);
                            int[] iArr3 = this.f3743t0;
                            if (zV) {
                                iE0 -= iArr2[0];
                                iF0 -= iArr2[1];
                                iArr[0] = iArr[0] + iArr3[0];
                                iArr[1] = iArr[1] + iArr3[1];
                                getParent().requestDisallowInterceptTouchEvent(true);
                            }
                            int i11 = iE0;
                            int i12 = iF0;
                            this.T = x2 - iArr3[0];
                            this.U = y8 - iArr3[1];
                            if (i0(zE ? i11 : 0, zF2 ? i12 : 0, motionEvent, 0)) {
                                getParent().requestDisallowInterceptTouchEvent(true);
                            }
                            androidx.recyclerview.widget.m mVar = this.f3719g0;
                            if (mVar != null && (i11 != 0 || i12 != 0)) {
                                mVar.a(this, i11, i12);
                            }
                        }
                    } else if (actionMasked == 3) {
                        VelocityTracker velocityTracker4 = this.Q;
                        if (velocityTracker4 != null) {
                            velocityTracker4.clear();
                        }
                        u0(0);
                        d0();
                        setScrollState(0);
                    } else if (actionMasked == 5) {
                        this.P = motionEvent.getPointerId(actionIndex);
                        int x10 = (int) (motionEvent.getX(actionIndex) + 0.5f);
                        this.T = x10;
                        this.R = x10;
                        int y9 = (int) (motionEvent.getY(actionIndex) + 0.5f);
                        this.U = y9;
                        this.S = y9;
                    } else if (actionMasked == 6) {
                        X(motionEvent);
                    }
                    motionEventObtain.recycle();
                    return true;
                }
                this.P = motionEvent.getPointerId(0);
                int x11 = (int) (motionEvent.getX() + 0.5f);
                this.T = x11;
                this.R = x11;
                int y10 = (int) (motionEvent.getY() + 0.5f);
                this.U = y10;
                this.S = y10;
                s0(0);
                this.Q.addMovement(motionEventObtain);
                motionEventObtain.recycle();
                return true;
            }
        }
        return false;
    }

    public final void p() {
        if (!this.f3745v || this.E) {
            Trace.beginSection("RV FullInvalidate");
            s();
            Trace.endSection();
            return;
        }
        if (this.f3714e.g()) {
            androidx.recyclerview.widget.a aVar = this.f3714e;
            int i10 = aVar.f3893f;
            if ((i10 & 4) == 0 || (i10 & 11) != 0) {
                if (aVar.g()) {
                    Trace.beginSection("RV FullInvalidate");
                    s();
                    Trace.endSection();
                    return;
                }
                return;
            }
            Trace.beginSection("RV PartialInvalidate");
            q0();
            V();
            this.f3714e.j();
            if (!this.f3749x) {
                int iE = this.f3716f.e();
                int i11 = 0;
                while (true) {
                    if (i11 < iE) {
                        d0 d0VarO = O(this.f3716f.d(i11));
                        if (d0VarO != null && !d0VarO.shouldIgnore() && d0VarO.isUpdated()) {
                            s();
                            break;
                        }
                        i11++;
                    } else {
                        this.f3714e.b();
                        break;
                    }
                }
            }
            t0(true);
            W(true);
            Trace.endSection();
        }
    }

    public final void p0(int i10) {
        if (this.f3751y) {
            return;
        }
        o oVar = this.f3731n;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
        } else {
            oVar.M0(this, i10);
        }
    }

    public final void q(int i10, int i11) {
        int paddingRight = getPaddingRight() + getPaddingLeft();
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        setMeasuredDimension(o.h(i10, paddingRight, getMinimumWidth()), o.h(i11, getPaddingBottom() + getPaddingTop(), getMinimumHeight()));
    }

    public final void q0() {
        int i10 = this.f3747w + 1;
        this.f3747w = i10;
        if (i10 != 1 || this.f3751y) {
            return;
        }
        this.f3749x = false;
    }

    public final void r(View view) {
        d0 d0VarO = O(view);
        f fVar = this.f3729m;
        if (fVar != null && d0VarO != null) {
            fVar.onViewDetachedFromWindow(d0VarO);
        }
        ArrayList arrayList = this.D;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                ((q) this.D.get(size)).a(view);
            }
        }
    }

    public boolean r0(int i10, int i11) {
        return getScrollingChildHelper().g(i10, i11);
    }

    @Override // android.view.ViewGroup
    public final void removeDetachedView(View view, boolean z10) {
        d0 d0VarO = O(view);
        if (d0VarO != null) {
            if (d0VarO.isTmpDetached()) {
                d0VarO.clearTmpDetachFlag();
            } else if (!d0VarO.shouldIgnore()) {
                StringBuilder sb2 = new StringBuilder("Called removeDetachedView with a view which is not flagged as tmp detached.");
                sb2.append(d0VarO);
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(this, sb2));
            }
        } else if (E0) {
            StringBuilder sb3 = new StringBuilder("No ViewHolder found for child: ");
            sb3.append(view);
            throw new IllegalArgumentException(androidx.appcompat.widget.y.d(this, sb3));
        }
        view.clearAnimation();
        r(view);
        super.removeDetachedView(view, z10);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestChildFocus(View view, View view2) {
        if (!this.f3731n.p0(this, view, view2) && view2 != null) {
            h0(view, view2);
        }
        super.requestChildFocus(view, view2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z10) {
        return this.f3731n.y0(this, view, rect, z10);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestDisallowInterceptTouchEvent(boolean z10) {
        ArrayList<s> arrayList = this.f3738r;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).getClass();
        }
        super.requestDisallowInterceptTouchEvent(z10);
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        if (this.f3747w != 0 || this.f3751y) {
            this.f3749x = true;
        } else {
            super.requestLayout();
        }
    }

    /* JADX WARN: Code duplicated, block: B:176:0x0378  */
    /* JADX WARN: Code duplicated, block: B:198:0x03ca  */
    /* JADX WARN: Code duplicated, block: B:200:0x03cd  */
    /* JADX WARN: Code duplicated, block: B:206:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:208:0x03ed  */
    /* JADX WARN: Code duplicated, block: B:210:0x03f1  */
    /* JADX WARN: Code duplicated, block: B:213:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:216:0x0400  */
    /* JADX WARN: Code duplicated, block: B:219:0x040b A[LOOP:4: B:212:0x03f7->B:219:0x040b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:222:0x0418  */
    /* JADX WARN: Code duplicated, block: B:225:0x041f  */
    /* JADX WARN: Code duplicated, block: B:228:0x042a A[LOOP:5: B:221:0x0416->B:228:0x042a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:230:0x042f  */
    /* JADX WARN: Code duplicated, block: B:260:0x040e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:261:0x040e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:262:0x0408 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:263:0x0427 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:265:0x042d A[EDGE_INSN: B:265:0x042d->B:229:0x042d BREAK  A[LOOP:5: B:221:0x0416->B:228:0x042a], SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19, types: [int] */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v25 */
    /* JADX WARN: Type inference failed for: r3v26 */
    /* JADX WARN: Type inference failed for: r3v27 */
    /* JADX WARN: Type inference failed for: r3v28 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void s() {
        d0 d0Var;
        int i10;
        int iB;
        int i11;
        int iMin;
        d0 d0VarI;
        d0 d0VarI2;
        int i12;
        View viewFindViewById;
        l.b bVar;
        ?? r10;
        boolean zJ;
        int i13;
        int i14;
        int i15;
        int i16;
        if (this.f3729m == null) {
            Log.w("RecyclerView", "No adapter attached; skipping layout");
            return;
        }
        if (this.f3731n == null) {
            Log.e("RecyclerView", "No layout manager attached; skipping layout");
            return;
        }
        z zVar = this.f3723i0;
        boolean z10 = false;
        zVar.f3841i = false;
        boolean z11 = this.f3752y0 && !(this.f3754z0 == getWidth() && this.A0 == getHeight());
        this.f3754z0 = 0;
        this.A0 = 0;
        this.f3752y0 = false;
        if (zVar.f3836d == 1) {
            t();
            this.f3731n.E0(this);
            u();
        } else {
            androidx.recyclerview.widget.a aVar = this.f3714e;
            if ((aVar.f3890c.isEmpty() || aVar.f3889b.isEmpty()) && !z11 && this.f3731n.f3790n == getWidth() && this.f3731n.f3791o == getHeight()) {
                this.f3731n.E0(this);
            } else {
                this.f3731n.E0(this);
                u();
            }
        }
        zVar.a(4);
        q0();
        V();
        zVar.f3836d = 1;
        boolean z12 = zVar.j;
        v vVar = this.f3710c;
        androidx.recyclerview.widget.c0 c0Var = this.f3718g;
        if (z12) {
            for (int iE = this.f3716f.e() - 1; iE >= 0; iE--) {
                d0 d0VarO = O(this.f3716f.d(iE));
                if (!d0VarO.shouldIgnore()) {
                    long jM = M(d0VarO);
                    this.N.getClass();
                    l.b bVar2 = new l.b();
                    bVar2.a(d0VarO);
                    v.d<d0> dVar = c0Var.f3916b;
                    v.g<d0, androidx.recyclerview.widget.c0.a> gVar = c0Var.f3915a;
                    d0 d0Var2 = (d0) dVar.d(jM);
                    if (d0Var2 == null || d0Var2.shouldIgnore()) {
                        c0Var.a(d0VarO, bVar2);
                    } else {
                        androidx.recyclerview.widget.c0.a aVar2 = (androidx.recyclerview.widget.c0.a) gVar.get(d0Var2);
                        boolean z13 = (aVar2 == null || (aVar2.f3918a & 1) == 0) ? false : true;
                        androidx.recyclerview.widget.c0.a aVar3 = (androidx.recyclerview.widget.c0.a) gVar.get(d0VarO);
                        boolean z14 = (aVar3 == null || (aVar3.f3918a & 1) == 0) ? false : true;
                        if (z13 && d0Var2 == d0VarO) {
                            c0Var.a(d0VarO, bVar2);
                        } else {
                            l.b bVarB = c0Var.b(d0Var2, 4);
                            c0Var.a(d0VarO, bVar2);
                            l.b bVarB2 = c0Var.b(d0VarO, 8);
                            if (bVarB == null) {
                                int iE2 = this.f3716f.e();
                                for (int i17 = 0; i17 < iE2; i17++) {
                                    d0 d0VarO2 = O(this.f3716f.d(i17));
                                    if (d0VarO2 != d0VarO && M(d0VarO2) == jM) {
                                        f fVar = this.f3729m;
                                        if (fVar == null || !fVar.hasStableIds()) {
                                            StringBuilder sb2 = new StringBuilder("Two different ViewHolders have the same change ID. This might happen due to inconsistent Adapter update events or if the LayoutManager lays out the same View multiple times.\n ViewHolder 1:");
                                            sb2.append(d0VarO2);
                                            sb2.append(" \n View Holder 2:");
                                            sb2.append(d0VarO);
                                            throw new IllegalStateException(androidx.appcompat.widget.y.d(this, sb2));
                                        }
                                        StringBuilder sb3 = new StringBuilder("Two different ViewHolders have the same stable ID. Stable IDs in your adapter MUST BE unique and SHOULD NOT change.\n ViewHolder 1:");
                                        sb3.append(d0VarO2);
                                        sb3.append(" \n View Holder 2:");
                                        sb3.append(d0VarO);
                                        throw new IllegalStateException(androidx.appcompat.widget.y.d(this, sb3));
                                    }
                                }
                                Log.e("RecyclerView", "Problem while matching changed view holders with the newones. The pre-layout information for the change holder " + d0Var2 + " cannot be found but it is necessary for " + d0VarO + C());
                            } else {
                                d0Var2.setIsRecyclable(false);
                                if (z13) {
                                    h(d0Var2);
                                }
                                if (d0Var2 != d0VarO) {
                                    if (z14) {
                                        h(d0VarO);
                                    }
                                    d0Var2.mShadowedHolder = d0VarO;
                                    h(d0Var2);
                                    vVar.m(d0Var2);
                                    d0VarO.setIsRecyclable(false);
                                    d0VarO.mShadowingHolder = d0Var2;
                                }
                                androidx.recyclerview.widget.z zVar2 = (androidx.recyclerview.widget.z) this.N;
                                zVar2.getClass();
                                int i18 = bVarB.f3775a;
                                int i19 = bVarB.f3776b;
                                if (d0VarO.shouldIgnore()) {
                                    i15 = bVarB.f3775a;
                                    i16 = bVarB.f3776b;
                                } else {
                                    i15 = bVarB2.f3775a;
                                    i16 = bVarB2.f3776b;
                                }
                                if (zVar2.i(d0Var2, d0VarO, i18, i19, i15, i16)) {
                                    Z();
                                }
                            }
                        }
                    }
                }
            }
            v.g<d0, androidx.recyclerview.widget.c0.a> gVar2 = c0Var.f3915a;
            int i20 = gVar2.f34883c - 1;
            while (i20 >= 0) {
                d0 d0Var3 = (d0) gVar2.f(i20);
                androidx.recyclerview.widget.c0.a aVar4 = (androidx.recyclerview.widget.c0.a) gVar2.g(i20);
                int i21 = aVar4.f3918a;
                int i22 = i21 & 3;
                d dVar2 = this.C0;
                if (i22 == 3) {
                    RecyclerView recyclerView = RecyclerView.this;
                    recyclerView.f3731n.x0(d0Var3.itemView, recyclerView.f3710c);
                    r10 = z10;
                } else if ((i21 & 1) != 0) {
                    l.b bVar3 = aVar4.f3919b;
                    if (bVar3 == null) {
                        RecyclerView recyclerView2 = RecyclerView.this;
                        recyclerView2.f3731n.x0(d0Var3.itemView, recyclerView2.f3710c);
                        r10 = z10;
                    } else {
                        dVar2.b(d0Var3, bVar3, aVar4.f3920c);
                        r10 = z10;
                    }
                } else if ((i21 & 14) == 14) {
                    dVar2.a(d0Var3, aVar4.f3919b, aVar4.f3920c);
                    r10 = z10;
                } else {
                    if ((i21 & 12) == 12) {
                        l.b bVar4 = aVar4.f3919b;
                        l.b bVar5 = aVar4.f3920c;
                        dVar2.getClass();
                        d0Var3.setIsRecyclable(z10);
                        RecyclerView recyclerView3 = RecyclerView.this;
                        if (recyclerView3.E) {
                            androidx.recyclerview.widget.z zVar3 = (androidx.recyclerview.widget.z) recyclerView3.N;
                            zVar3.getClass();
                            int i23 = bVar4.f3775a;
                            int i24 = bVar4.f3776b;
                            if (d0Var3.shouldIgnore()) {
                                int i25 = bVar4.f3775a;
                                i14 = bVar4.f3776b;
                                i13 = i25;
                            } else {
                                i13 = bVar5.f3775a;
                                i14 = bVar5.f3776b;
                            }
                            if (zVar3.i(d0Var3, d0Var3, i23, i24, i13, i14)) {
                                recyclerView3.Z();
                            }
                        } else {
                            androidx.recyclerview.widget.z zVar4 = (androidx.recyclerview.widget.z) recyclerView3.N;
                            zVar4.getClass();
                            int i26 = bVar4.f3775a;
                            int i27 = bVar5.f3775a;
                            if (i26 == i27 && bVar4.f3776b == bVar5.f3776b) {
                                zVar4.c(d0Var3);
                                zJ = false;
                            } else {
                                zJ = zVar4.j(d0Var3, i26, bVar4.f3776b, i27, bVar5.f3776b);
                            }
                            if (zJ) {
                                recyclerView3.Z();
                            }
                        }
                        r10 = 0;
                    } else {
                        if ((i21 & 4) != 0) {
                            bVar = null;
                            dVar2.b(d0Var3, aVar4.f3919b, null);
                        } else {
                            bVar = null;
                            if ((i21 & 8) != 0) {
                                dVar2.a(d0Var3, aVar4.f3919b, aVar4.f3920c);
                            }
                        }
                        r10 = 0;
                    }
                    aVar4.f3918a = r10;
                    aVar4.f3919b = bVar;
                    aVar4.f3920c = bVar;
                    androidx.recyclerview.widget.c0.a.f3917d.c(aVar4);
                    i20--;
                    z10 = false;
                }
                bVar = null;
                aVar4.f3918a = r10;
                aVar4.f3919b = bVar;
                aVar4.f3920c = bVar;
                androidx.recyclerview.widget.c0.a.f3917d.c(aVar4);
                i20--;
                z10 = false;
            }
        }
        View view = null;
        this.f3731n.w0(vVar);
        zVar.f3834b = zVar.f3837e;
        this.E = false;
        this.F = false;
        zVar.j = false;
        zVar.f3842k = false;
        this.f3731n.f3783f = false;
        ArrayList<d0> arrayList = vVar.f3810b;
        if (arrayList != null) {
            arrayList.clear();
        }
        o oVar = this.f3731n;
        if (oVar.f3787k) {
            oVar.j = 0;
            oVar.f3787k = false;
            vVar.n();
        }
        this.f3731n.o0(zVar);
        W(true);
        t0(false);
        c0Var.f3915a.clear();
        c0Var.f3916b.b();
        int[] iArr = this.f3739r0;
        int i28 = iArr[0];
        int i29 = iArr[1];
        G(iArr);
        if ((iArr[0] == i28 && iArr[1] == i29) ? false : true) {
            x(0, 0);
        }
        if (this.f3715e0 && this.f3729m != null && hasFocus() && getDescendantFocusability() != 393216 && (getDescendantFocusability() != 131072 || !isFocused())) {
            if (isFocused()) {
                if (zVar.f3844m == -1) {
                    d0Var = null;
                } else {
                    d0Var = null;
                }
                if (d0Var != null) {
                    if (this.f3716f.e() > 0) {
                        int i30 = zVar.f3843l;
                        if (i30 != -1) {
                        }
                        iB = zVar.b();
                        i11 = i10;
                        while (true) {
                            if (i11 < iB) {
                                d0VarI2 = I(i11);
                                if (d0VarI2 != null) {
                                    if (d0VarI2.itemView.hasFocusable()) {
                                        view = d0VarI2.itemView;
                                    } else {
                                        i11++;
                                    }
                                }
                            }
                            for (iMin = Math.min(iB, i10) - 1; iMin >= 0; iMin--) {
                                d0VarI = I(iMin);
                                if (d0VarI == null) {
                                    break;
                                    break;
                                } else {
                                    if (d0VarI.itemView.hasFocusable()) {
                                        view = d0VarI.itemView;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                } else if (this.f3716f.f3923c.contains(d0Var.itemView)) {
                    if (this.f3716f.e() > 0) {
                        int i31 = zVar.f3843l;
                        if (i31 != -1) {
                        }
                        iB = zVar.b();
                        i11 = i10;
                        while (true) {
                            if (i11 < iB) {
                                d0VarI2 = I(i11);
                                if (d0VarI2 != null) {
                                    if (d0VarI2.itemView.hasFocusable()) {
                                        view = d0VarI2.itemView;
                                    } else {
                                        i11++;
                                    }
                                }
                            }
                            while (iMin >= 0) {
                                d0VarI = I(iMin);
                                if (d0VarI == null) {
                                    break;
                                    break;
                                } else {
                                    if (d0VarI.itemView.hasFocusable()) {
                                        view = d0VarI.itemView;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                } else if (this.f3716f.e() > 0) {
                    int i32 = zVar.f3843l;
                    if (i32 != -1) {
                    }
                    iB = zVar.b();
                    i11 = i10;
                    while (true) {
                        if (i11 < iB) {
                            d0VarI2 = I(i11);
                            if (d0VarI2 != null) {
                                if (d0VarI2.itemView.hasFocusable()) {
                                    view = d0VarI2.itemView;
                                } else {
                                    i11++;
                                }
                            }
                        }
                        while (iMin >= 0) {
                            d0VarI = I(iMin);
                            if (d0VarI == null) {
                                break;
                                break;
                            } else {
                                if (d0VarI.itemView.hasFocusable()) {
                                    view = d0VarI.itemView;
                                    break;
                                }
                            }
                        }
                    }
                }
                if (view != null) {
                    i12 = zVar.f3845n;
                    if (i12 != -1) {
                        view = viewFindViewById;
                    }
                    view.requestFocus();
                }
            } else if (this.f3716f.f3923c.contains(getFocusedChild())) {
                if (zVar.f3844m == -1 && this.f3729m.hasStableIds()) {
                    long j10 = zVar.f3844m;
                    f fVar2 = this.f3729m;
                    if (fVar2 == null || !fVar2.hasStableIds()) {
                        d0Var = null;
                    } else {
                        int iH = this.f3716f.h();
                        d0Var = null;
                        for (int i33 = 0; i33 < iH; i33++) {
                            d0 d0VarO3 = O(this.f3716f.g(i33));
                            if (d0VarO3 != null && !d0VarO3.isRemoved() && d0VarO3.getItemId() == j10) {
                                if (!this.f3716f.f3923c.contains(d0VarO3.itemView)) {
                                    d0Var = d0VarO3;
                                    break;
                                }
                                d0Var = d0VarO3;
                            }
                        }
                    }
                } else {
                    d0Var = null;
                }
                if (d0Var != null) {
                    if (this.f3716f.e() > 0) {
                        int i34 = zVar.f3843l;
                        if (i34 != -1) {
                        }
                        iB = zVar.b();
                        i11 = i10;
                        while (true) {
                            if (i11 < iB) {
                                d0VarI2 = I(i11);
                                if (d0VarI2 != null) {
                                    if (d0VarI2.itemView.hasFocusable()) {
                                        view = d0VarI2.itemView;
                                    } else {
                                        i11++;
                                    }
                                }
                            }
                            while (iMin >= 0) {
                                d0VarI = I(iMin);
                                if (d0VarI == null) {
                                    break;
                                    break;
                                } else {
                                    if (d0VarI.itemView.hasFocusable()) {
                                        view = d0VarI.itemView;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                } else if (this.f3716f.f3923c.contains(d0Var.itemView) && d0Var.itemView.hasFocusable()) {
                    view = d0Var.itemView;
                } else if (this.f3716f.e() > 0) {
                    int i35 = zVar.f3843l;
                    i10 = i35 != -1 ? i35 : 0;
                    iB = zVar.b();
                    i11 = i10;
                    while (true) {
                        if (i11 < iB) {
                            d0VarI2 = I(i11);
                            if (d0VarI2 != null) {
                                if (d0VarI2.itemView.hasFocusable()) {
                                    view = d0VarI2.itemView;
                                } else {
                                    i11++;
                                }
                            }
                        }
                        while (iMin >= 0) {
                            d0VarI = I(iMin);
                            if (d0VarI == null) {
                                break;
                            }
                            if (d0VarI.itemView.hasFocusable()) {
                                view = d0VarI.itemView;
                                break;
                            }
                        }
                    }
                }
                if (view != null) {
                    i12 = zVar.f3845n;
                    if (i12 != -1 && (viewFindViewById = view.findViewById(i12)) != null && viewFindViewById.isFocusable()) {
                        view = viewFindViewById;
                    }
                    view.requestFocus();
                }
            }
        }
        zVar.f3844m = -1L;
        zVar.f3843l = -1;
        zVar.f3845n = -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void s0(int i10) {
        boolean zE = this.f3731n.e();
        int i11 = zE;
        if (this.f3731n.f()) {
            i11 = (zE ? 1 : 0) | 2;
        }
        r0(i11, i10);
    }

    @Override // android.view.View
    public final void scrollBy(int i10, int i11) {
        o oVar = this.f3731n;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.f3751y) {
            return;
        }
        boolean zE = oVar.e();
        boolean zF = this.f3731n.f();
        if (zE || zF) {
            if (!zE) {
                i10 = 0;
            }
            if (!zF) {
                i11 = 0;
            }
            i0(i10, i11, null, 0);
        }
    }

    @Override // android.view.View
    public final void scrollTo(int i10, int i11) {
        Log.w("RecyclerView", "RecyclerView does not support scrolling to an absolute position. Use scrollToPosition instead");
    }

    @Override // android.view.View, android.view.accessibility.AccessibilityEventSource
    public final void sendAccessibilityEventUnchecked(AccessibilityEvent accessibilityEvent) {
        if (!R()) {
            super.sendAccessibilityEventUnchecked(accessibilityEvent);
        } else {
            int contentChangeTypes = accessibilityEvent != null ? accessibilityEvent.getContentChangeTypes() : 0;
            this.A |= contentChangeTypes != 0 ? contentChangeTypes : 0;
        }
    }

    public void setAccessibilityDelegateCompat(androidx.recyclerview.widget.x xVar) {
        this.f3735p0 = xVar;
        i0.q(this, xVar);
    }

    public void setAdapter(f fVar) {
        setLayoutFrozen(false);
        f fVar2 = this.f3729m;
        x xVar = this.f3708b;
        if (fVar2 != null) {
            fVar2.unregisterAdapterDataObserver(xVar);
            this.f3729m.onDetachedFromRecyclerView(this);
        }
        l lVar = this.N;
        if (lVar != null) {
            lVar.e();
        }
        o oVar = this.f3731n;
        v vVar = this.f3710c;
        if (oVar != null) {
            oVar.v0(vVar);
            this.f3731n.w0(vVar);
        }
        vVar.f3809a.clear();
        vVar.g();
        androidx.recyclerview.widget.a aVar = this.f3714e;
        aVar.k(aVar.f3889b);
        aVar.k(aVar.f3890c);
        aVar.f3893f = 0;
        f<?> fVar3 = this.f3729m;
        this.f3729m = fVar;
        if (fVar != null) {
            fVar.registerAdapterDataObserver(xVar);
            fVar.onAttachedToRecyclerView(this);
        }
        o oVar2 = this.f3731n;
        if (oVar2 != null) {
            oVar2.Y(fVar3);
        }
        f fVar4 = this.f3729m;
        vVar.f3809a.clear();
        vVar.g();
        vVar.f(fVar3, true);
        u uVarC = vVar.c();
        if (fVar3 != null) {
            uVarC.f3803b--;
        }
        if (uVarC.f3803b == 0) {
            SparseArray<u.a> sparseArray = uVarC.f3802a;
            for (int i10 = 0; i10 < sparseArray.size(); i10++) {
                u.a aVarValueAt = sparseArray.valueAt(i10);
                ArrayList<d0> arrayList = aVarValueAt.f3805a;
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    d0 d0Var = arrayList.get(i11);
                    i11++;
                    cd.f.d(d0Var.itemView);
                }
                aVarValueAt.f3805a.clear();
            }
        }
        if (fVar4 != null) {
            uVarC.f3803b++;
        }
        vVar.e();
        this.f3723i0.f3838f = true;
        b0(false);
        requestLayout();
    }

    public void setChildDrawingOrderCallback(j jVar) {
        if (jVar == this.f3737q0) {
            return;
        }
        this.f3737q0 = jVar;
        setChildrenDrawingOrderEnabled(jVar != null);
    }

    @Override // android.view.ViewGroup
    public void setClipToPadding(boolean z10) {
        if (z10 != this.f3720h) {
            this.M = null;
            this.K = null;
            this.L = null;
            this.J = null;
        }
        this.f3720h = z10;
        super.setClipToPadding(z10);
        if (this.f3745v) {
            requestLayout();
        }
    }

    public void setEdgeEffectFactory(k kVar) {
        kVar.getClass();
        this.I = kVar;
        this.M = null;
        this.K = null;
        this.L = null;
        this.J = null;
    }

    public void setHasFixedSize(boolean z10) {
        this.u = z10;
    }

    public void setItemAnimator(l lVar) {
        l lVar2 = this.N;
        if (lVar2 != null) {
            lVar2.e();
            this.N.f3769a = null;
        }
        this.N = lVar;
        if (lVar != null) {
            lVar.f3769a = this.f3732n0;
        }
    }

    public void setItemViewCacheSize(int i10) {
        v vVar = this.f3710c;
        vVar.f3813e = i10;
        vVar.n();
    }

    @Deprecated
    public void setLayoutFrozen(boolean z10) {
        suppressLayout(z10);
    }

    public void setLayoutManager(o oVar) {
        if (oVar == this.f3731n) {
            return;
        }
        v0();
        o oVar2 = this.f3731n;
        v vVar = this.f3710c;
        if (oVar2 != null) {
            l lVar = this.N;
            if (lVar != null) {
                lVar.e();
            }
            this.f3731n.v0(vVar);
            this.f3731n.w0(vVar);
            vVar.f3809a.clear();
            vVar.g();
            if (this.f3742t) {
                o oVar3 = this.f3731n;
                oVar3.f3784g = false;
                oVar3.b0(this, vVar);
            }
            this.f3731n.I0(null);
            this.f3731n = null;
        } else {
            vVar.f3809a.clear();
            vVar.g();
        }
        androidx.recyclerview.widget.d dVar = this.f3716f;
        RecyclerView recyclerView = dVar.f3921a.f4068a;
        dVar.f3922b.g();
        ArrayList arrayList = dVar.f3923c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            d0 d0VarO = O((View) arrayList.get(size));
            if (d0VarO != null) {
                d0VarO.onLeftHiddenState(recyclerView);
            }
            arrayList.remove(size);
        }
        int childCount = recyclerView.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = recyclerView.getChildAt(i10);
            recyclerView.r(childAt);
            childAt.clearAnimation();
        }
        recyclerView.removeAllViews();
        this.f3731n = oVar;
        if (oVar != null) {
            if (oVar.f3779b != null) {
                StringBuilder sb2 = new StringBuilder("LayoutManager ");
                sb2.append(oVar);
                sb2.append(" is already attached to a RecyclerView:");
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(oVar.f3779b, sb2));
            }
            oVar.I0(this);
            if (this.f3742t) {
                o oVar4 = this.f3731n;
                oVar4.f3784g = true;
                oVar4.a0(this);
            }
        }
        vVar.n();
        requestLayout();
    }

    @Override // android.view.ViewGroup
    @Deprecated
    public void setLayoutTransition(LayoutTransition layoutTransition) {
        if (layoutTransition != null) {
            throw new IllegalArgumentException("Providing a LayoutTransition into RecyclerView is not supported. Please use setItemAnimator() instead for animating changes to the items in this RecyclerView");
        }
        super.setLayoutTransition(null);
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z10) {
        t0.p scrollingChildHelper = getScrollingChildHelper();
        if (scrollingChildHelper.f33946d) {
            ViewGroup viewGroup = scrollingChildHelper.f33945c;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.d.m(viewGroup);
        }
        scrollingChildHelper.f33946d = z10;
    }

    public void setOnFlingListener(r rVar) {
        this.W = rVar;
    }

    @Deprecated
    public void setOnScrollListener(t tVar) {
        this.f3724j0 = tVar;
    }

    public void setPreserveFocusAfterLayout(boolean z10) {
        this.f3715e0 = z10;
    }

    public void setRecycledViewPool(u uVar) {
        v vVar = this.f3710c;
        RecyclerView recyclerView = RecyclerView.this;
        vVar.f(recyclerView.f3729m, false);
        u uVar2 = vVar.f3815g;
        if (uVar2 != null) {
            uVar2.f3803b--;
        }
        vVar.f3815g = uVar;
        if (uVar != null && recyclerView.getAdapter() != null) {
            vVar.f3815g.f3803b++;
        }
        vVar.e();
    }

    @Deprecated
    public void setRecyclerListener(w wVar) {
        this.f3733o = wVar;
    }

    public void setScrollState(int i10) {
        y yVar;
        if (i10 == this.O) {
            return;
        }
        if (F0) {
            new Exception();
        }
        this.O = i10;
        if (i10 != 2) {
            c0 c0Var = this.f3717f0;
            RecyclerView.this.removeCallbacks(c0Var);
            c0Var.f3760c.abortAnimation();
            o oVar = this.f3731n;
            if (oVar != null && (yVar = oVar.f3782e) != null) {
                yVar.f();
            }
        }
        o oVar2 = this.f3731n;
        if (oVar2 != null) {
            oVar2.s0(i10);
        }
        Y(i10);
        t tVar = this.f3724j0;
        if (tVar != null) {
            tVar.a(i10);
        }
        ArrayList arrayList = this.f3726k0;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                ((t) this.f3726k0.get(size)).a(i10);
            }
        }
    }

    public void setScrollingTouchSlop(int i10) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        if (i10 != 0) {
            if (i10 == 1) {
                this.V = viewConfiguration.getScaledPagingTouchSlop();
                return;
            }
            Log.w("RecyclerView", "setScrollingTouchSlop(): bad argument constant " + i10 + "; using default value");
        }
        this.V = viewConfiguration.getScaledTouchSlop();
    }

    public void setViewCacheExtension(b0 b0Var) {
        this.f3710c.getClass();
    }

    @Override // android.view.View
    public final boolean startNestedScroll(int i10) {
        return getScrollingChildHelper().g(i10, 0);
    }

    @Override // android.view.View
    public final void stopNestedScroll() {
        getScrollingChildHelper().h(0);
    }

    @Override // android.view.ViewGroup
    public final void suppressLayout(boolean z10) {
        if (z10 != this.f3751y) {
            k("Do not suppressLayout in layout or scroll");
            if (z10) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0));
                this.f3751y = true;
                this.f3753z = true;
                v0();
                return;
            }
            this.f3751y = false;
            if (this.f3749x && this.f3731n != null && this.f3729m != null) {
                requestLayout();
            }
            this.f3749x = false;
        }
    }

    public final void t() {
        androidx.recyclerview.widget.c0.a aVar;
        View viewE;
        z zVar = this.f3723i0;
        zVar.a(1);
        D(zVar);
        zVar.f3841i = false;
        q0();
        androidx.recyclerview.widget.c0 c0Var = this.f3718g;
        v.g<d0, androidx.recyclerview.widget.c0.a> gVar = c0Var.f3915a;
        v.g<d0, androidx.recyclerview.widget.c0.a> gVar2 = c0Var.f3915a;
        gVar.clear();
        v.d<d0> dVar = c0Var.f3916b;
        dVar.b();
        V();
        a0();
        d0 d0VarN = null;
        View focusedChild = (this.f3715e0 && hasFocus() && this.f3729m != null) ? getFocusedChild() : null;
        if (focusedChild != null && (viewE = E(focusedChild)) != null) {
            d0VarN = N(viewE);
        }
        if (d0VarN == null) {
            zVar.f3844m = -1L;
            zVar.f3843l = -1;
            zVar.f3845n = -1;
        } else {
            zVar.f3844m = this.f3729m.hasStableIds() ? d0VarN.getItemId() : -1L;
            zVar.f3843l = this.E ? -1 : d0VarN.isRemoved() ? d0VarN.mOldPosition : d0VarN.getAbsoluteAdapterPosition();
            View focusedChild2 = d0VarN.itemView;
            int id2 = focusedChild2.getId();
            while (!focusedChild2.isFocused() && (focusedChild2 instanceof ViewGroup) && focusedChild2.hasFocus()) {
                focusedChild2 = ((ViewGroup) focusedChild2).getFocusedChild();
                if (focusedChild2.getId() != -1) {
                    id2 = focusedChild2.getId();
                }
            }
            zVar.f3845n = id2;
        }
        zVar.f3840h = zVar.j && this.f3730m0;
        this.f3730m0 = false;
        this.f3728l0 = false;
        zVar.f3839g = zVar.f3842k;
        zVar.f3837e = this.f3729m.getItemCount();
        G(this.f3739r0);
        if (zVar.j) {
            int iE = this.f3716f.e();
            for (int i10 = 0; i10 < iE; i10++) {
                d0 d0VarO = O(this.f3716f.d(i10));
                if (!d0VarO.shouldIgnore() && (!d0VarO.isInvalid() || this.f3729m.hasStableIds())) {
                    l lVar = this.N;
                    l.a(d0VarO);
                    d0VarO.getUnmodifiedPayloads();
                    lVar.getClass();
                    l.b bVar = new l.b();
                    bVar.a(d0VarO);
                    androidx.recyclerview.widget.c0.a aVarA = (androidx.recyclerview.widget.c0.a) gVar2.get(d0VarO);
                    if (aVarA == null) {
                        aVarA = androidx.recyclerview.widget.c0.a.a();
                        gVar2.put(d0VarO, aVarA);
                    }
                    aVarA.f3919b = bVar;
                    aVarA.f3918a |= 4;
                    if (zVar.f3840h && d0VarO.isUpdated() && !d0VarO.isRemoved() && !d0VarO.shouldIgnore() && !d0VarO.isInvalid()) {
                        dVar.g(d0VarO, M(d0VarO));
                    }
                }
            }
        }
        if (zVar.f3842k) {
            int iH = this.f3716f.h();
            for (int i11 = 0; i11 < iH; i11++) {
                d0 d0VarO2 = O(this.f3716f.g(i11));
                if (E0 && d0VarO2.mPosition == -1 && !d0VarO2.isRemoved()) {
                    throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("view holder cannot have position -1 unless it is removed")));
                }
                if (!d0VarO2.shouldIgnore()) {
                    d0VarO2.saveOldPosition();
                }
            }
            boolean z10 = zVar.f3838f;
            zVar.f3838f = false;
            this.f3731n.n0(this.f3710c, zVar);
            zVar.f3838f = z10;
            for (int i12 = 0; i12 < this.f3716f.e(); i12++) {
                d0 d0VarO3 = O(this.f3716f.d(i12));
                if (!d0VarO3.shouldIgnore() && ((aVar = (androidx.recyclerview.widget.c0.a) gVar2.get(d0VarO3)) == null || (aVar.f3918a & 4) == 0)) {
                    l.a(d0VarO3);
                    boolean zHasAnyOfTheFlags = d0VarO3.hasAnyOfTheFlags(8192);
                    l lVar2 = this.N;
                    d0VarO3.getUnmodifiedPayloads();
                    lVar2.getClass();
                    l.b bVar2 = new l.b();
                    bVar2.a(d0VarO3);
                    if (zHasAnyOfTheFlags) {
                        c0(d0VarO3, bVar2);
                    } else {
                        androidx.recyclerview.widget.c0.a aVarA2 = (androidx.recyclerview.widget.c0.a) gVar2.get(d0VarO3);
                        if (aVarA2 == null) {
                            aVarA2 = androidx.recyclerview.widget.c0.a.a();
                            gVar2.put(d0VarO3, aVarA2);
                        }
                        aVarA2.f3918a |= 2;
                        aVarA2.f3919b = bVar2;
                    }
                }
            }
            m();
        } else {
            m();
        }
        W(true);
        t0(false);
        zVar.f3836d = 2;
    }

    public final void t0(boolean z10) {
        if (this.f3747w < 1) {
            if (E0) {
                throw new IllegalStateException(androidx.appcompat.widget.y.d(this, new StringBuilder("stopInterceptRequestLayout was called more times than startInterceptRequestLayout.")));
            }
            this.f3747w = 1;
        }
        if (!z10 && !this.f3751y) {
            this.f3749x = false;
        }
        if (this.f3747w == 1) {
            if (z10 && this.f3749x && !this.f3751y && this.f3731n != null && this.f3729m != null) {
                s();
            }
            if (!this.f3751y) {
                this.f3749x = false;
            }
        }
        this.f3747w--;
    }

    public final void u() {
        q0();
        V();
        z zVar = this.f3723i0;
        zVar.a(6);
        this.f3714e.c();
        zVar.f3837e = this.f3729m.getItemCount();
        zVar.f3835c = 0;
        if (this.f3712d != null && this.f3729m.canRestoreState()) {
            Parcelable parcelable = this.f3712d.f3755c;
            if (parcelable != null) {
                this.f3731n.q0(parcelable);
            }
            this.f3712d = null;
        }
        zVar.f3839g = false;
        this.f3731n.n0(this.f3710c, zVar);
        zVar.f3838f = false;
        zVar.j = zVar.j && this.N != null;
        zVar.f3836d = 4;
        W(true);
        t0(false);
    }

    public final void u0(int i10) {
        getScrollingChildHelper().h(i10);
    }

    public final boolean v(int i10, int i11, int i12, int[] iArr, int[] iArr2) {
        return getScrollingChildHelper().c(i10, i11, i12, iArr, iArr2);
    }

    public final void v0() {
        y yVar;
        setScrollState(0);
        c0 c0Var = this.f3717f0;
        RecyclerView.this.removeCallbacks(c0Var);
        c0Var.f3760c.abortAnimation();
        o oVar = this.f3731n;
        if (oVar == null || (yVar = oVar.f3782e) == null) {
            return;
        }
        yVar.f();
    }

    public final void w(int i10, int i11, int i12, int i13, int[] iArr, int i14, int[] iArr2) {
        getScrollingChildHelper().d(i10, i11, i12, i13, iArr, i14, iArr2);
    }

    public final void x(int i10, int i11) {
        this.H++;
        int scrollX = getScrollX();
        int scrollY = getScrollY();
        onScrollChanged(scrollX, scrollY, scrollX - i10, scrollY - i11);
        t tVar = this.f3724j0;
        if (tVar != null) {
            tVar.b(this, i10, i11);
        }
        ArrayList arrayList = this.f3726k0;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                ((t) this.f3726k0.get(size)).b(this, i10, i11);
            }
        }
        this.H--;
    }

    public final void y() {
        if (this.M != null) {
            return;
        }
        ((a0) this.I).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.M = edgeEffect;
        if (this.f3720h) {
            edgeEffect.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffect.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public final void z() {
        if (this.J != null) {
            return;
        }
        ((a0) this.I).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.J = edgeEffect;
        if (this.f3720h) {
            edgeEffect.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffect.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }
}
