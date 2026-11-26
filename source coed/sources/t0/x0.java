package t0;

import android.annotation.SuppressLint;
import android.graphics.Rect;
import android.os.Build;
import android.util.Log;
import android.view.DisplayCutout;
import android.view.View;
import android.view.WindowInsets;
import j$.util.Objects;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class x0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final x0 f33985b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f33986a;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Field f33987a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Field f33988b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Field f33989c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final boolean f33990d;

        static {
            try {
                Field declaredField = View.class.getDeclaredField("mAttachInfo");
                f33987a = declaredField;
                declaredField.setAccessible(true);
                Class<?> cls = Class.forName("android.view.View$AttachInfo");
                Field declaredField2 = cls.getDeclaredField("mStableInsets");
                f33988b = declaredField2;
                declaredField2.setAccessible(true);
                Field declaredField3 = cls.getDeclaredField("mContentInsets");
                f33989c = declaredField3;
                declaredField3.setAccessible(true);
                f33990d = true;
            } catch (ReflectiveOperationException e10) {
                Log.w("WindowInsetsCompat", "Failed to get visible insets from AttachInfo " + e10.getMessage(), e10);
            }
        }
    }

    public static class b extends g {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static Field f33991e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static boolean f33992f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static Constructor<WindowInsets> f33993g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static boolean f33994h;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public WindowInsets f33995c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public l0.b f33996d;

        public b() {
            this.f33995c = i();
        }

        public b(x0 x0Var) {
            super(x0Var);
            this.f33995c = x0Var.f();
        }

        private static WindowInsets i() {
            if (!f33992f) {
                try {
                    f33991e = WindowInsets.class.getDeclaredField("CONSUMED");
                } catch (ReflectiveOperationException e10) {
                    Log.i("WindowInsetsCompat", "Could not retrieve WindowInsets.CONSUMED field", e10);
                }
                f33992f = true;
            }
            Field field = f33991e;
            if (field != null) {
                try {
                    WindowInsets windowInsets = (WindowInsets) field.get(null);
                    if (windowInsets != null) {
                        return new WindowInsets(windowInsets);
                    }
                } catch (ReflectiveOperationException e11) {
                    Log.i("WindowInsetsCompat", "Could not get value from WindowInsets.CONSUMED field", e11);
                }
            }
            if (!f33994h) {
                try {
                    f33993g = WindowInsets.class.getConstructor(Rect.class);
                } catch (ReflectiveOperationException e12) {
                    Log.i("WindowInsetsCompat", "Could not retrieve WindowInsets(Rect) constructor", e12);
                }
                f33994h = true;
            }
            Constructor<WindowInsets> constructor = f33993g;
            if (constructor != null) {
                try {
                    return constructor.newInstance(new Rect());
                } catch (ReflectiveOperationException e13) {
                    Log.i("WindowInsetsCompat", "Could not invoke WindowInsets(Rect) constructor", e13);
                }
            }
            return null;
        }

        @Override // t0.x0.g
        public x0 b() {
            a();
            x0 x0VarG = x0.g(null, this.f33995c);
            l0.b[] bVarArr = this.f33999b;
            o oVar = x0VarG.f33986a;
            oVar.p(bVarArr);
            oVar.r(this.f33996d);
            return x0VarG;
        }

        @Override // t0.x0.g
        public void e(l0.b bVar) {
            this.f33996d = bVar;
        }

        @Override // t0.x0.g
        public void g(l0.b bVar) {
            WindowInsets windowInsets = this.f33995c;
            if (windowInsets != null) {
                this.f33995c = windowInsets.replaceSystemWindowInsets(bVar.f27036a, bVar.f27037b, bVar.f27038c, bVar.f27039d);
            }
        }
    }

    public static class c extends g {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final WindowInsets.Builder f33997c;

        public c() {
            this.f33997c = y0.a();
        }

        public c(x0 x0Var) {
            super(x0Var);
            WindowInsets windowInsetsF = x0Var.f();
            this.f33997c = windowInsetsF != null ? z0.a(windowInsetsF) : y0.a();
        }

        @Override // t0.x0.g
        public x0 b() {
            a();
            x0 x0VarG = x0.g(null, this.f33997c.build());
            x0VarG.f33986a.p(this.f33999b);
            return x0VarG;
        }

        @Override // t0.x0.g
        public void d(l0.b bVar) {
            this.f33997c.setMandatorySystemGestureInsets(bVar.e());
        }

        @Override // t0.x0.g
        public void e(l0.b bVar) {
            this.f33997c.setStableInsets(bVar.e());
        }

        @Override // t0.x0.g
        public void f(l0.b bVar) {
            this.f33997c.setSystemGestureInsets(bVar.e());
        }

        @Override // t0.x0.g
        public void g(l0.b bVar) {
            this.f33997c.setSystemWindowInsets(bVar.e());
        }

        @Override // t0.x0.g
        public void h(l0.b bVar) {
            this.f33997c.setTappableElementInsets(bVar.e());
        }
    }

    public static class d extends c {
        public d() {
        }

        public d(x0 x0Var) {
            super(x0Var);
        }

        @Override // t0.x0.g
        public void c(int i10, l0.b bVar) {
            this.f33997c.setInsets(q.a(i10), bVar.e());
        }
    }

    public static class e extends d {
        public e() {
        }

        public e(x0 x0Var) {
            super(x0Var);
        }
    }

    public static class f extends e {
        public f() {
        }

        public f(x0 x0Var) {
            super(x0Var);
        }

        @Override // t0.x0.d, t0.x0.g
        public void c(int i10, l0.b bVar) {
            this.f33997c.setInsets(r.a(i10), bVar.e());
        }
    }

    public static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final x0 f33998a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public l0.b[] f33999b;

        public g() {
            this(new x0());
        }

        public g(x0 x0Var) {
            this.f33998a = x0Var;
        }

        public final void a() {
            l0.b[] bVarArr = this.f33999b;
            if (bVarArr != null) {
                l0.b bVarF = bVarArr[0];
                l0.b bVarF2 = bVarArr[1];
                x0 x0Var = this.f33998a;
                if (bVarF2 == null) {
                    bVarF2 = x0Var.f33986a.f(2);
                }
                if (bVarF == null) {
                    bVarF = x0Var.f33986a.f(1);
                }
                g(l0.b.a(bVarF, bVarF2));
                l0.b bVar = this.f33999b[p.a(16)];
                if (bVar != null) {
                    f(bVar);
                }
                l0.b bVar2 = this.f33999b[p.a(32)];
                if (bVar2 != null) {
                    d(bVar2);
                }
                l0.b bVar3 = this.f33999b[p.a(64)];
                if (bVar3 != null) {
                    h(bVar3);
                }
            }
        }

        public x0 b() {
            throw null;
        }

        public void c(int i10, l0.b bVar) {
            if (this.f33999b == null) {
                this.f33999b = new l0.b[10];
            }
            for (int i11 = 1; i11 <= 512; i11 <<= 1) {
                if ((i10 & i11) != 0) {
                    this.f33999b[p.a(i11)] = bVar;
                }
            }
        }

        public void d(l0.b bVar) {
        }

        public void e(l0.b bVar) {
            throw null;
        }

        public void f(l0.b bVar) {
        }

        public void g(l0.b bVar) {
            throw null;
        }

        public void h(l0.b bVar) {
        }
    }

    public static class h extends o {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static boolean f34000i;
        public static Method j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static Class<?> f34001k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static Field f34002l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static Field f34003m;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final WindowInsets f34004c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public l0.b[] f34005d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public l0.b f34006e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public x0 f34007f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public l0.b f34008g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f34009h;

        public h(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var);
            this.f34006e = null;
            this.f34004c = windowInsets;
        }

        @SuppressLint({"WrongConstant"})
        private l0.b t(int i10, boolean z10) {
            l0.b bVarA = l0.b.f27035e;
            for (int i11 = 1; i11 <= 512; i11 <<= 1) {
                if ((i10 & i11) != 0) {
                    bVarA = l0.b.a(bVarA, u(i11, z10));
                }
            }
            return bVarA;
        }

        private l0.b v() {
            x0 x0Var = this.f34007f;
            return x0Var != null ? x0Var.f33986a.i() : l0.b.f27035e;
        }

        private l0.b w(View view) {
            if (Build.VERSION.SDK_INT >= 30) {
                throw new UnsupportedOperationException("getVisibleInsets() should not be called on API >= 30. Use WindowInsets.isVisible() instead.");
            }
            if (!f34000i) {
                x();
            }
            Method method = j;
            if (method != null && f34001k != null && f34002l != null) {
                try {
                    Object objInvoke = method.invoke(view, null);
                    if (objInvoke == null) {
                        Log.w("WindowInsetsCompat", "Failed to get visible insets. getViewRootImpl() returned null from the provided view. This means that the view is either not attached or the method has been overridden", new NullPointerException());
                        return null;
                    }
                    Rect rect = (Rect) f34002l.get(f34003m.get(objInvoke));
                    if (rect != null) {
                        return l0.b.c(rect.left, rect.top, rect.right, rect.bottom);
                    }
                } catch (ReflectiveOperationException e10) {
                    Log.e("WindowInsetsCompat", "Failed to get visible insets. (Reflection error). " + e10.getMessage(), e10);
                }
            }
            return null;
        }

        @SuppressLint({"PrivateApi"})
        private static void x() {
            try {
                j = View.class.getDeclaredMethod("getViewRootImpl", null);
                Class<?> cls = Class.forName("android.view.View$AttachInfo");
                f34001k = cls;
                f34002l = cls.getDeclaredField("mVisibleInsets");
                f34003m = Class.forName("android.view.ViewRootImpl").getDeclaredField("mAttachInfo");
                f34002l.setAccessible(true);
                f34003m.setAccessible(true);
            } catch (ReflectiveOperationException e10) {
                Log.e("WindowInsetsCompat", "Failed to get visible insets. (Reflection error). " + e10.getMessage(), e10);
            }
            f34000i = true;
        }

        public static boolean z(int i10, int i11) {
            return (i10 & 6) == (i11 & 6);
        }

        @Override // t0.x0.o
        public void d(View view) {
            l0.b bVarW = w(view);
            if (bVarW == null) {
                bVarW = l0.b.f27035e;
            }
            y(bVarW);
        }

        @Override // t0.x0.o
        public boolean equals(Object obj) {
            if (!super.equals(obj)) {
                return false;
            }
            h hVar = (h) obj;
            return Objects.equals(this.f34008g, hVar.f34008g) && z(this.f34009h, hVar.f34009h);
        }

        @Override // t0.x0.o
        public l0.b f(int i10) {
            return t(i10, false);
        }

        @Override // t0.x0.o
        public l0.b g(int i10) {
            return t(i10, true);
        }

        @Override // t0.x0.o
        public final l0.b k() {
            if (this.f34006e == null) {
                WindowInsets windowInsets = this.f34004c;
                this.f34006e = l0.b.c(windowInsets.getSystemWindowInsetLeft(), windowInsets.getSystemWindowInsetTop(), windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
            }
            return this.f34006e;
        }

        @Override // t0.x0.o
        public x0 m(int i10, int i11, int i12, int i13) {
            g cVar;
            x0 x0VarG = x0.g(null, this.f34004c);
            int i14 = Build.VERSION.SDK_INT;
            if (i14 >= 34) {
                cVar = new f(x0VarG);
            } else if (i14 >= 31) {
                cVar = new e(x0VarG);
            } else if (i14 >= 30) {
                cVar = new d(x0VarG);
            } else {
                cVar = i14 >= 29 ? new c(x0VarG) : new b(x0VarG);
            }
            cVar.g(x0.e(k(), i10, i11, i12, i13));
            cVar.e(x0.e(i(), i10, i11, i12, i13));
            return cVar.b();
        }

        @Override // t0.x0.o
        public boolean o() {
            return this.f34004c.isRound();
        }

        @Override // t0.x0.o
        public void p(l0.b[] bVarArr) {
            this.f34005d = bVarArr;
        }

        @Override // t0.x0.o
        public void q(x0 x0Var) {
            this.f34007f = x0Var;
        }

        @Override // t0.x0.o
        public void s(int i10) {
            this.f34009h = i10;
        }

        public l0.b u(int i10, boolean z10) {
            l0.b bVarI;
            int i11;
            l0.b bVar = l0.b.f27035e;
            if (i10 != 1) {
                if (i10 != 2) {
                    if (i10 == 8) {
                        l0.b[] bVarArr = this.f34005d;
                        bVarI = bVarArr != null ? bVarArr[p.a(8)] : null;
                        if (bVarI != null) {
                            return bVarI;
                        }
                        l0.b bVarK = k();
                        l0.b bVarV = v();
                        int i12 = bVarK.f27039d;
                        if (i12 > bVarV.f27039d) {
                            return l0.b.c(0, 0, 0, i12);
                        }
                        l0.b bVar2 = this.f34008g;
                        if (bVar2 != null && !bVar2.equals(bVar) && (i11 = this.f34008g.f27039d) > bVarV.f27039d) {
                            return l0.b.c(0, 0, 0, i11);
                        }
                    } else {
                        if (i10 == 16) {
                            return j();
                        }
                        if (i10 == 32) {
                            return h();
                        }
                        if (i10 == 64) {
                            return l();
                        }
                        if (i10 == 128) {
                            x0 x0Var = this.f34007f;
                            t0.g gVarE = x0Var != null ? x0Var.f33986a.e() : e();
                            if (gVarE != null) {
                                int i13 = Build.VERSION.SDK_INT;
                                return l0.b.c(i13 >= 28 ? t0.g.a.b(gVarE.f33899a) : 0, i13 >= 28 ? t0.g.a.d(gVarE.f33899a) : 0, i13 >= 28 ? t0.g.a.c(gVarE.f33899a) : 0, i13 >= 28 ? t0.g.a.a(gVarE.f33899a) : 0);
                            }
                        }
                    }
                } else {
                    if (z10) {
                        l0.b bVarV2 = v();
                        l0.b bVarI2 = i();
                        return l0.b.c(Math.max(bVarV2.f27036a, bVarI2.f27036a), 0, Math.max(bVarV2.f27038c, bVarI2.f27038c), Math.max(bVarV2.f27039d, bVarI2.f27039d));
                    }
                    if ((this.f34009h & 2) == 0) {
                        l0.b bVarK2 = k();
                        x0 x0Var2 = this.f34007f;
                        bVarI = x0Var2 != null ? x0Var2.f33986a.i() : null;
                        int iMin = bVarK2.f27039d;
                        if (bVarI != null) {
                            iMin = Math.min(iMin, bVarI.f27039d);
                        }
                        return l0.b.c(bVarK2.f27036a, 0, bVarK2.f27038c, iMin);
                    }
                }
            } else {
                if (z10) {
                    return l0.b.c(0, Math.max(v().f27037b, k().f27037b), 0, 0);
                }
                if ((this.f34009h & 4) == 0) {
                    return l0.b.c(0, k().f27037b, 0, 0);
                }
            }
            return bVar;
        }

        public void y(l0.b bVar) {
            this.f34008g = bVar;
        }
    }

    public static class i extends h {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public l0.b f34010n;

        public i(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
            this.f34010n = null;
        }

        @Override // t0.x0.o
        public x0 b() {
            return x0.g(null, this.f34004c.consumeStableInsets());
        }

        @Override // t0.x0.o
        public x0 c() {
            return x0.g(null, this.f34004c.consumeSystemWindowInsets());
        }

        @Override // t0.x0.o
        public final l0.b i() {
            if (this.f34010n == null) {
                WindowInsets windowInsets = this.f34004c;
                this.f34010n = l0.b.c(windowInsets.getStableInsetLeft(), windowInsets.getStableInsetTop(), windowInsets.getStableInsetRight(), windowInsets.getStableInsetBottom());
            }
            return this.f34010n;
        }

        @Override // t0.x0.o
        public boolean n() {
            return this.f34004c.isConsumed();
        }

        @Override // t0.x0.o
        public void r(l0.b bVar) {
            this.f34010n = bVar;
        }
    }

    public static class j extends i {
        public j(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
        }

        @Override // t0.x0.o
        public x0 a() {
            return x0.g(null, this.f34004c.consumeDisplayCutout());
        }

        @Override // t0.x0.o
        public t0.g e() {
            DisplayCutout displayCutout = this.f34004c.getDisplayCutout();
            if (displayCutout == null) {
                return null;
            }
            return new t0.g(displayCutout);
        }

        @Override // t0.x0.h, t0.x0.o
        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof j)) {
                return false;
            }
            j jVar = (j) obj;
            return Objects.equals(this.f34004c, jVar.f34004c) && Objects.equals(this.f34008g, jVar.f34008g) && h.z(this.f34009h, jVar.f34009h);
        }

        @Override // t0.x0.o
        public int hashCode() {
            return this.f34004c.hashCode();
        }
    }

    public static class k extends j {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public l0.b f34011o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public l0.b f34012p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public l0.b f34013q;

        public k(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
            this.f34011o = null;
            this.f34012p = null;
            this.f34013q = null;
        }

        @Override // t0.x0.o
        public l0.b h() {
            if (this.f34012p == null) {
                this.f34012p = l0.b.d(this.f34004c.getMandatorySystemGestureInsets());
            }
            return this.f34012p;
        }

        @Override // t0.x0.o
        public l0.b j() {
            if (this.f34011o == null) {
                this.f34011o = l0.b.d(this.f34004c.getSystemGestureInsets());
            }
            return this.f34011o;
        }

        @Override // t0.x0.o
        public l0.b l() {
            if (this.f34013q == null) {
                this.f34013q = l0.b.d(this.f34004c.getTappableElementInsets());
            }
            return this.f34013q;
        }

        @Override // t0.x0.h, t0.x0.o
        public x0 m(int i10, int i11, int i12, int i13) {
            return x0.g(null, this.f34004c.inset(i10, i11, i12, i13));
        }

        @Override // t0.x0.i, t0.x0.o
        public void r(l0.b bVar) {
        }
    }

    public static class l extends k {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public static final x0 f34014r = x0.g(null, WindowInsets.CONSUMED);

        public l(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
        }

        @Override // t0.x0.h, t0.x0.o
        public final void d(View view) {
        }

        @Override // t0.x0.h, t0.x0.o
        public l0.b f(int i10) {
            return l0.b.d(this.f34004c.getInsets(q.a(i10)));
        }

        @Override // t0.x0.h, t0.x0.o
        public l0.b g(int i10) {
            return l0.b.d(this.f34004c.getInsetsIgnoringVisibility(q.a(i10)));
        }
    }

    public static class m extends l {
        public m(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
        }
    }

    public static class n extends m {

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final x0 f34015s = x0.g(null, WindowInsets.CONSUMED);

        public n(x0 x0Var, WindowInsets windowInsets) {
            super(x0Var, windowInsets);
        }

        @Override // t0.x0.l, t0.x0.h, t0.x0.o
        public l0.b f(int i10) {
            return l0.b.d(this.f34004c.getInsets(r.a(i10)));
        }

        @Override // t0.x0.l, t0.x0.h, t0.x0.o
        public l0.b g(int i10) {
            return l0.b.d(this.f34004c.getInsetsIgnoringVisibility(r.a(i10)));
        }
    }

    public static class o {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final x0 f34016b;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final x0 f34017a;

        static {
            g cVar;
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 34) {
                cVar = new f();
            } else if (i10 >= 31) {
                cVar = new e();
            } else if (i10 >= 30) {
                cVar = new d();
            } else {
                cVar = i10 >= 29 ? new c() : new b();
            }
            f34016b = cVar.b().f33986a.a().f33986a.b().f33986a.c();
        }

        public o(x0 x0Var) {
            this.f34017a = x0Var;
        }

        public x0 a() {
            return this.f34017a;
        }

        public x0 b() {
            return this.f34017a;
        }

        public x0 c() {
            return this.f34017a;
        }

        public void d(View view) {
        }

        public t0.g e() {
            return null;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof o)) {
                return false;
            }
            o oVar = (o) obj;
            return o() == oVar.o() && n() == oVar.n() && Objects.equals(k(), oVar.k()) && Objects.equals(i(), oVar.i()) && Objects.equals(e(), oVar.e());
        }

        public l0.b f(int i10) {
            return l0.b.f27035e;
        }

        public l0.b g(int i10) {
            if ((i10 & 8) == 0) {
                return l0.b.f27035e;
            }
            throw new IllegalArgumentException("Unable to query the maximum insets for IME");
        }

        public l0.b h() {
            return k();
        }

        public int hashCode() {
            return Objects.hash(Boolean.valueOf(o()), Boolean.valueOf(n()), k(), i(), e());
        }

        public l0.b i() {
            return l0.b.f27035e;
        }

        public l0.b j() {
            return k();
        }

        public l0.b k() {
            return l0.b.f27035e;
        }

        public l0.b l() {
            return k();
        }

        public x0 m(int i10, int i11, int i12, int i13) {
            return f34016b;
        }

        public boolean n() {
            return false;
        }

        public boolean o() {
            return false;
        }

        public void p(l0.b[] bVarArr) {
        }

        public void q(x0 x0Var) {
        }

        public void r(l0.b bVar) {
        }

        public void s(int i10) {
        }
    }

    public static final class p {
        public static int a(int i10) {
            if (i10 == 1) {
                return 0;
            }
            if (i10 == 2) {
                return 1;
            }
            if (i10 == 4) {
                return 2;
            }
            if (i10 == 8) {
                return 3;
            }
            if (i10 == 16) {
                return 4;
            }
            if (i10 == 32) {
                return 5;
            }
            if (i10 == 64) {
                return 6;
            }
            if (i10 == 128) {
                return 7;
            }
            if (i10 == 256) {
                return 8;
            }
            if (i10 == 512) {
                return 9;
            }
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "type needs to be >= FIRST and <= LAST, type="));
        }
    }

    public static final class q {
        public static int a(int i10) {
            int iStatusBars;
            int i11 = 0;
            for (int i12 = 1; i12 <= 512; i12 <<= 1) {
                if ((i10 & i12) != 0) {
                    if (i12 == 1) {
                        iStatusBars = WindowInsets.Type.statusBars();
                    } else if (i12 == 2) {
                        iStatusBars = WindowInsets.Type.navigationBars();
                    } else if (i12 == 4) {
                        iStatusBars = WindowInsets.Type.captionBar();
                    } else if (i12 == 8) {
                        iStatusBars = WindowInsets.Type.ime();
                    } else if (i12 == 16) {
                        iStatusBars = WindowInsets.Type.systemGestures();
                    } else if (i12 == 32) {
                        iStatusBars = WindowInsets.Type.mandatorySystemGestures();
                    } else if (i12 == 64) {
                        iStatusBars = WindowInsets.Type.tappableElement();
                    } else if (i12 == 128) {
                        iStatusBars = WindowInsets.Type.displayCutout();
                    }
                    i11 |= iStatusBars;
                }
            }
            return i11;
        }
    }

    public static final class r {
        public static int a(int i10) {
            int iStatusBars;
            int i11 = 0;
            for (int i12 = 1; i12 <= 512; i12 <<= 1) {
                if ((i10 & i12) != 0) {
                    if (i12 == 1) {
                        iStatusBars = WindowInsets.Type.statusBars();
                    } else if (i12 == 2) {
                        iStatusBars = WindowInsets.Type.navigationBars();
                    } else if (i12 == 4) {
                        iStatusBars = WindowInsets.Type.captionBar();
                    } else if (i12 == 8) {
                        iStatusBars = WindowInsets.Type.ime();
                    } else if (i12 == 16) {
                        iStatusBars = WindowInsets.Type.systemGestures();
                    } else if (i12 == 32) {
                        iStatusBars = WindowInsets.Type.mandatorySystemGestures();
                    } else if (i12 == 64) {
                        iStatusBars = WindowInsets.Type.tappableElement();
                    } else if (i12 == 128) {
                        iStatusBars = WindowInsets.Type.displayCutout();
                    } else if (i12 == 512) {
                        iStatusBars = WindowInsets.Type.systemOverlays();
                    }
                    i11 |= iStatusBars;
                }
            }
            return i11;
        }
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 34) {
            f33985b = n.f34015s;
        } else if (i10 >= 30) {
            f33985b = l.f34014r;
        } else {
            f33985b = o.f34016b;
        }
    }

    public x0() {
        this.f33986a = new o(this);
    }

    public x0(WindowInsets windowInsets) {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 34) {
            this.f33986a = new n(this, windowInsets);
            return;
        }
        if (i10 >= 31) {
            this.f33986a = new m(this, windowInsets);
            return;
        }
        if (i10 >= 30) {
            this.f33986a = new l(this, windowInsets);
            return;
        }
        if (i10 >= 29) {
            this.f33986a = new k(this, windowInsets);
        } else if (i10 >= 28) {
            this.f33986a = new j(this, windowInsets);
        } else {
            this.f33986a = new i(this, windowInsets);
        }
    }

    public static l0.b e(l0.b bVar, int i10, int i11, int i12, int i13) {
        int iMax = Math.max(0, bVar.f27036a - i10);
        int iMax2 = Math.max(0, bVar.f27037b - i11);
        int iMax3 = Math.max(0, bVar.f27038c - i12);
        int iMax4 = Math.max(0, bVar.f27039d - i13);
        return (iMax == i10 && iMax2 == i11 && iMax3 == i12 && iMax4 == i13) ? bVar : l0.b.c(iMax, iMax2, iMax3, iMax4);
    }

    public static x0 g(View view, WindowInsets windowInsets) {
        windowInsets.getClass();
        x0 x0Var = new x0(windowInsets);
        if (view != null && view.isAttachedToWindow()) {
            x0 x0VarI = i0.i(view);
            o oVar = x0Var.f33986a;
            oVar.q(x0VarI);
            oVar.d(view.getRootView());
            oVar.s(view.getWindowSystemUiVisibility());
        }
        return x0Var;
    }

    @Deprecated
    public final int a() {
        return this.f33986a.k().f27039d;
    }

    @Deprecated
    public final int b() {
        return this.f33986a.k().f27036a;
    }

    @Deprecated
    public final int c() {
        return this.f33986a.k().f27038c;
    }

    @Deprecated
    public final int d() {
        return this.f33986a.k().f27037b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof x0) {
            return Objects.equals(this.f33986a, ((x0) obj).f33986a);
        }
        return false;
    }

    public final WindowInsets f() {
        o oVar = this.f33986a;
        if (oVar instanceof h) {
            return ((h) oVar).f34004c;
        }
        return null;
    }

    public final int hashCode() {
        o oVar = this.f33986a;
        if (oVar == null) {
            return 0;
        }
        return oVar.hashCode();
    }
}
