package t0;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsAnimation;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public e f33951a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final l0.b f33952a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final l0.b f33953b;

        public a(WindowInsetsAnimation.Bounds bounds) {
            this.f33952a = d.g(bounds);
            this.f33953b = d.f(bounds);
        }

        public a(l0.b bVar, l0.b bVar2) {
            this.f33952a = bVar;
            this.f33953b = bVar2;
        }

        public final String toString() {
            return "Bounds{lower=" + this.f33952a + " upper=" + this.f33953b + "}";
        }
    }

    public static abstract class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public x0 f33954a;

        public abstract void a(t0 t0Var);

        public abstract void b(t0 t0Var);

        public abstract x0 c(x0 x0Var, List<t0> list);

        public abstract a d(t0 t0Var, a aVar);
    }

    public static class c extends e {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final PathInterpolator f33955e = new PathInterpolator(0.0f, 1.1f, 0.0f, 1.0f);

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final l1.a f33956f = new l1.a();

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final DecelerateInterpolator f33957g = new DecelerateInterpolator(1.5f);

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final AccelerateInterpolator f33958h = new AccelerateInterpolator(1.5f);

        public static class a implements View.OnApplyWindowInsetsListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final b f33959a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public x0 f33960b;

            /* JADX INFO: renamed from: t0.t0$c$a$a, reason: collision with other inner class name */
            public class C0357a implements ValueAnimator.AnimatorUpdateListener {

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public final /* synthetic */ t0 f33961a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ x0 f33962b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                public final /* synthetic */ x0 f33963c;

                /* JADX INFO: renamed from: d, reason: collision with root package name */
                public final /* synthetic */ int f33964d;

                /* JADX INFO: renamed from: e, reason: collision with root package name */
                public final /* synthetic */ View f33965e;

                public C0357a(t0 t0Var, x0 x0Var, x0 x0Var2, int i10, View view) {
                    this.f33961a = t0Var;
                    this.f33962b = x0Var;
                    this.f33963c = x0Var2;
                    this.f33964d = i10;
                    this.f33965e = view;
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    x0.g cVar;
                    float animatedFraction = valueAnimator.getAnimatedFraction();
                    t0 t0Var = this.f33961a;
                    e eVar = t0Var.f33951a;
                    eVar.e(animatedFraction);
                    x0 x0Var = this.f33962b;
                    x0.o oVar = x0Var.f33986a;
                    float fC = eVar.c();
                    PathInterpolator pathInterpolator = c.f33955e;
                    int i10 = Build.VERSION.SDK_INT;
                    if (i10 >= 34) {
                        cVar = new x0.f(x0Var);
                    } else if (i10 >= 31) {
                        cVar = new x0.e(x0Var);
                    } else if (i10 >= 30) {
                        cVar = new x0.d(x0Var);
                    } else {
                        cVar = i10 >= 29 ? new x0.c(x0Var) : new x0.b(x0Var);
                    }
                    for (int i11 = 1; i11 <= 512; i11 <<= 1) {
                        if ((this.f33964d & i11) == 0) {
                            cVar.c(i11, oVar.f(i11));
                        } else {
                            l0.b bVarF = oVar.f(i11);
                            l0.b bVarF2 = this.f33963c.f33986a.f(i11);
                            float f10 = 1.0f - fC;
                            cVar.c(i11, x0.e(bVarF, (int) (((double) ((bVarF.f27036a - bVarF2.f27036a) * f10)) + 0.5d), (int) (((double) ((bVarF.f27037b - bVarF2.f27037b) * f10)) + 0.5d), (int) (((double) ((bVarF.f27038c - bVarF2.f27038c) * f10)) + 0.5d), (int) (((double) ((bVarF.f27039d - bVarF2.f27039d) * f10)) + 0.5d)));
                        }
                    }
                    c.h(this.f33965e, cVar.b(), Collections.singletonList(t0Var));
                }
            }

            public class b extends AnimatorListenerAdapter {

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public final /* synthetic */ t0 f33966a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ View f33967b;

                public b(View view, t0 t0Var) {
                    this.f33966a = t0Var;
                    this.f33967b = view;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public final void onAnimationEnd(Animator animator) {
                    t0 t0Var = this.f33966a;
                    t0Var.f33951a.e(1.0f);
                    c.f(this.f33967b, t0Var);
                }
            }

            /* JADX INFO: renamed from: t0.t0$c$a$c, reason: collision with other inner class name */
            public class RunnableC0358c implements Runnable {

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public final /* synthetic */ View f33968a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ t0 f33969b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                public final /* synthetic */ a f33970c;

                /* JADX INFO: renamed from: d, reason: collision with root package name */
                public final /* synthetic */ ValueAnimator f33971d;

                public RunnableC0358c(View view, t0 t0Var, a aVar, ValueAnimator valueAnimator) {
                    this.f33968a = view;
                    this.f33969b = t0Var;
                    this.f33970c = aVar;
                    this.f33971d = valueAnimator;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    c.i(this.f33968a, this.f33969b, this.f33970c);
                    this.f33971d.start();
                }
            }

            public a(View view, b bVar) {
                x0 x0VarB;
                this.f33959a = bVar;
                x0 x0VarI = i0.i(view);
                if (x0VarI != null) {
                    int i10 = Build.VERSION.SDK_INT;
                    x0VarB = (i10 >= 34 ? new x0.f(x0VarI) : i10 >= 31 ? new x0.e(x0VarI) : i10 >= 30 ? new x0.d(x0VarI) : i10 >= 29 ? new x0.c(x0VarI) : new x0.b(x0VarI)).b();
                } else {
                    x0VarB = null;
                }
                this.f33960b = x0VarB;
            }

            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                Interpolator interpolator;
                if (!view.isLaidOut()) {
                    this.f33960b = x0.g(view, windowInsets);
                    return c.j(view, windowInsets);
                }
                x0 x0VarG = x0.g(view, windowInsets);
                x0.o oVar = x0VarG.f33986a;
                if (this.f33960b == null) {
                    this.f33960b = i0.i(view);
                }
                if (this.f33960b == null) {
                    this.f33960b = x0VarG;
                    return c.j(view, windowInsets);
                }
                b bVarK = c.k(view);
                if (bVarK != null && Objects.equals(bVarK.f33954a, x0VarG)) {
                    return c.j(view, windowInsets);
                }
                int[] iArr = new int[1];
                int[] iArr2 = new int[1];
                x0 x0Var = this.f33960b;
                int i10 = 1;
                while (i10 <= 512) {
                    l0.b bVarF = oVar.f(i10);
                    l0.b bVarF2 = x0Var.f33986a.f(i10);
                    int i11 = bVarF.f27036a;
                    int i12 = bVarF.f27039d;
                    int i13 = bVarF.f27038c;
                    int i14 = bVarF.f27037b;
                    int i15 = bVarF2.f27036a;
                    int i16 = bVarF2.f27039d;
                    int i17 = bVarF2.f27038c;
                    int i18 = bVarF2.f27037b;
                    boolean z10 = i11 > i15 || i14 > i18 || i13 > i17 || i12 > i16;
                    if (z10 != (i11 < i15 || i14 < i18 || i13 < i17 || i12 < i16)) {
                        if (z10) {
                            iArr[0] = iArr[0] | i10;
                        } else {
                            iArr2[0] = iArr2[0] | i10;
                        }
                    }
                    i10 <<= 1;
                    iArr = iArr;
                }
                int i19 = iArr[0];
                int i20 = iArr2[0];
                int i21 = i19 | i20;
                if (i21 == 0) {
                    this.f33960b = x0VarG;
                    return c.j(view, windowInsets);
                }
                x0 x0Var2 = this.f33960b;
                if ((i19 & 8) != 0) {
                    interpolator = c.f33955e;
                } else if ((i20 & 8) != 0) {
                    interpolator = c.f33956f;
                } else if ((i19 & 519) != 0) {
                    interpolator = c.f33957g;
                } else {
                    interpolator = (i20 & 519) != 0 ? c.f33958h : null;
                }
                t0 t0Var = new t0(i21, interpolator, (i21 & 8) != 0 ? 160L : 250L);
                t0Var.f33951a.e(0.0f);
                ValueAnimator duration = ValueAnimator.ofFloat(0.0f, 1.0f).setDuration(t0Var.f33951a.b());
                l0.b bVarF3 = oVar.f(i21);
                l0.b bVarF4 = x0Var2.f33986a.f(i21);
                int iMin = Math.min(bVarF3.f27036a, bVarF4.f27036a);
                int i22 = bVarF3.f27037b;
                int i23 = bVarF4.f27037b;
                int iMin2 = Math.min(i22, i23);
                int i24 = bVarF3.f27038c;
                int i25 = bVarF4.f27038c;
                int iMin3 = Math.min(i24, i25);
                int i26 = bVarF3.f27039d;
                int i27 = bVarF4.f27039d;
                a aVar = new a(l0.b.c(iMin, iMin2, iMin3, Math.min(i26, i27)), l0.b.c(Math.max(bVarF3.f27036a, bVarF4.f27036a), Math.max(i22, i23), Math.max(i24, i25), Math.max(i26, i27)));
                c.g(view, t0Var, x0VarG, false);
                duration.addUpdateListener(new C0357a(t0Var, x0VarG, x0Var2, i21, view));
                duration.addListener(new b(view, t0Var));
                w.a(view, new RunnableC0358c(view, t0Var, aVar, duration));
                this.f33960b = x0VarG;
                return c.j(view, windowInsets);
            }
        }

        public static void f(View view, t0 t0Var) {
            b bVarK = k(view);
            if (bVarK != null) {
                bVarK.a(t0Var);
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                    f(viewGroup.getChildAt(i10), t0Var);
                }
            }
        }

        public static void g(View view, t0 t0Var, x0 x0Var, boolean z10) {
            b bVarK = k(view);
            if (bVarK != null) {
                bVarK.f33954a = x0Var;
                if (!z10) {
                    bVarK.b(t0Var);
                    z10 = true;
                }
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                    g(viewGroup.getChildAt(i10), t0Var, x0Var, z10);
                }
            }
        }

        public static void h(View view, x0 x0Var, List<t0> list) {
            b bVarK = k(view);
            if (bVarK != null) {
                bVarK.c(x0Var, list);
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                    h(viewGroup.getChildAt(i10), x0Var, list);
                }
            }
        }

        public static void i(View view, t0 t0Var, a aVar) {
            b bVarK = k(view);
            if (bVarK != null) {
                bVarK.d(t0Var, aVar);
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                    i(viewGroup.getChildAt(i10), t0Var, aVar);
                }
            }
        }

        public static WindowInsets j(View view, WindowInsets windowInsets) {
            return view.getTag(R.id.tag_on_apply_window_listener) != null ? windowInsets : view.onApplyWindowInsets(windowInsets);
        }

        public static b k(View view) {
            Object tag = view.getTag(R.id.tag_window_insets_animation_callback);
            if (tag instanceof a) {
                return ((a) tag).f33959a;
            }
            return null;
        }
    }

    public static class d extends e {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final WindowInsetsAnimation f33972e;

        public static class a extends WindowInsetsAnimation.Callback {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final b f33973a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public List<t0> f33974b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public ArrayList<t0> f33975c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final HashMap<WindowInsetsAnimation, t0> f33976d;

            public a(b bVar) {
                super(0);
                this.f33976d = new HashMap<>();
                this.f33973a = bVar;
            }

            public final t0 a(WindowInsetsAnimation windowInsetsAnimation) {
                t0 t0Var = this.f33976d.get(windowInsetsAnimation);
                if (t0Var == null) {
                    t0Var = new t0(0, null, 0L);
                    if (Build.VERSION.SDK_INT >= 30) {
                        t0Var.f33951a = new d(windowInsetsAnimation);
                    }
                    this.f33976d.put(windowInsetsAnimation, t0Var);
                }
                return t0Var;
            }

            @Override // android.view.WindowInsetsAnimation.Callback
            public final void onEnd(WindowInsetsAnimation windowInsetsAnimation) {
                this.f33973a.a(a(windowInsetsAnimation));
                this.f33976d.remove(windowInsetsAnimation);
            }

            @Override // android.view.WindowInsetsAnimation.Callback
            public final void onPrepare(WindowInsetsAnimation windowInsetsAnimation) {
                this.f33973a.b(a(windowInsetsAnimation));
            }

            @Override // android.view.WindowInsetsAnimation.Callback
            public final WindowInsets onProgress(WindowInsets windowInsets, List<WindowInsetsAnimation> list) {
                ArrayList<t0> arrayList = this.f33975c;
                if (arrayList == null) {
                    ArrayList<t0> arrayList2 = new ArrayList<>(list.size());
                    this.f33975c = arrayList2;
                    this.f33974b = DesugarCollections.unmodifiableList(arrayList2);
                } else {
                    arrayList.clear();
                }
                for (int size = list.size() - 1; size >= 0; size--) {
                    WindowInsetsAnimation windowInsetsAnimation = list.get(size);
                    t0 t0VarA = a(windowInsetsAnimation);
                    t0VarA.f33951a.e(windowInsetsAnimation.getFraction());
                    this.f33975c.add(t0VarA);
                }
                return this.f33973a.c(x0.g(null, windowInsets), this.f33974b).f();
            }

            @Override // android.view.WindowInsetsAnimation.Callback
            public final WindowInsetsAnimation.Bounds onStart(WindowInsetsAnimation windowInsetsAnimation, WindowInsetsAnimation.Bounds bounds) {
                a aVarD = this.f33973a.d(a(windowInsetsAnimation), new a(bounds));
                aVarD.getClass();
                w0.a();
                return v0.a(aVarD.f33952a.e(), aVarD.f33953b.e());
            }
        }

        public d(WindowInsetsAnimation windowInsetsAnimation) {
            super(0, null, 0L);
            this.f33972e = windowInsetsAnimation;
        }

        public static l0.b f(WindowInsetsAnimation.Bounds bounds) {
            return l0.b.d(bounds.getUpperBound());
        }

        public static l0.b g(WindowInsetsAnimation.Bounds bounds) {
            return l0.b.d(bounds.getLowerBound());
        }

        public static void h(View view, b bVar) {
            view.setWindowInsetsAnimationCallback(new a(bVar));
        }

        @Override // t0.t0.e
        public final float a() {
            return this.f33972e.getAlpha();
        }

        @Override // t0.t0.e
        public final long b() {
            return this.f33972e.getDurationMillis();
        }

        @Override // t0.t0.e
        public final float c() {
            return this.f33972e.getInterpolatedFraction();
        }

        @Override // t0.t0.e
        public final int d() {
            return this.f33972e.getTypeMask();
        }

        @Override // t0.t0.e
        public final void e(float f10) {
            this.f33972e.setFraction(f10);
        }
    }

    public static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f33977a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f33978b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Interpolator f33979c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f33980d;

        public e(int i10, Interpolator interpolator, long j) {
            this.f33977a = i10;
            this.f33979c = interpolator;
            this.f33980d = j;
        }

        public float a() {
            return 1.0f;
        }

        public long b() {
            return this.f33980d;
        }

        public float c() {
            Interpolator interpolator = this.f33979c;
            return interpolator != null ? interpolator.getInterpolation(this.f33978b) : this.f33978b;
        }

        public int d() {
            return this.f33977a;
        }

        public void e(float f10) {
            this.f33978b = f10;
        }
    }

    public t0(int i10, Interpolator interpolator, long j) {
        if (Build.VERSION.SDK_INT >= 30) {
            this.f33951a = new d(u0.a(i10, interpolator, j));
        } else {
            this.f33951a = new c(i10, interpolator, j);
        }
    }
}
