package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.util.Xml;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.app.r;
import androidx.appcompat.widget.y;
import androidx.constraintlayout.motion.widget.MotionLayout;
import androidx.mediarouter.media.x;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f2408d = {0, 4, 8};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final SparseIntArray f2409e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final SparseIntArray f2410f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap<String, androidx.constraintlayout.widget.a> f2411a = new HashMap<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f2412b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap<Integer, a> f2413c = new HashMap<>();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2414a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d f2415b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c f2416c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final C0019b f2417d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final e f2418e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public HashMap<String, androidx.constraintlayout.widget.a> f2419f;

        /* JADX INFO: renamed from: androidx.constraintlayout.widget.b$a$a, reason: collision with other inner class name */
        public static class C0018a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int[] f2420a = new int[10];

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int[] f2421b = new int[10];

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f2422c = 0;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int[] f2423d = new int[10];

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public float[] f2424e = new float[10];

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public int f2425f = 0;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public int[] f2426g = new int[5];

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public String[] f2427h = new String[5];

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            public int f2428i = 0;
            public int[] j = new int[4];

            /* JADX INFO: renamed from: k, reason: collision with root package name */
            public boolean[] f2429k = new boolean[4];

            /* JADX INFO: renamed from: l, reason: collision with root package name */
            public int f2430l = 0;

            public final void a(int i10, float f10) {
                int i11 = this.f2425f;
                int[] iArr = this.f2423d;
                if (i11 >= iArr.length) {
                    this.f2423d = Arrays.copyOf(iArr, iArr.length * 2);
                    float[] fArr = this.f2424e;
                    this.f2424e = Arrays.copyOf(fArr, fArr.length * 2);
                }
                int[] iArr2 = this.f2423d;
                int i12 = this.f2425f;
                iArr2[i12] = i10;
                float[] fArr2 = this.f2424e;
                this.f2425f = i12 + 1;
                fArr2[i12] = f10;
            }

            public final void b(int i10, int i11) {
                int i12 = this.f2422c;
                int[] iArr = this.f2420a;
                if (i12 >= iArr.length) {
                    this.f2420a = Arrays.copyOf(iArr, iArr.length * 2);
                    int[] iArr2 = this.f2421b;
                    this.f2421b = Arrays.copyOf(iArr2, iArr2.length * 2);
                }
                int[] iArr3 = this.f2420a;
                int i13 = this.f2422c;
                iArr3[i13] = i10;
                int[] iArr4 = this.f2421b;
                this.f2422c = i13 + 1;
                iArr4[i13] = i11;
            }

            public final void c(int i10, String str) {
                int i11 = this.f2428i;
                int[] iArr = this.f2426g;
                if (i11 >= iArr.length) {
                    this.f2426g = Arrays.copyOf(iArr, iArr.length * 2);
                    String[] strArr = this.f2427h;
                    this.f2427h = (String[]) Arrays.copyOf(strArr, strArr.length * 2);
                }
                int[] iArr2 = this.f2426g;
                int i12 = this.f2428i;
                iArr2[i12] = i10;
                String[] strArr2 = this.f2427h;
                this.f2428i = i12 + 1;
                strArr2[i12] = str;
            }

            public final void d(int i10, boolean z10) {
                int i11 = this.f2430l;
                int[] iArr = this.j;
                if (i11 >= iArr.length) {
                    this.j = Arrays.copyOf(iArr, iArr.length * 2);
                    boolean[] zArr = this.f2429k;
                    this.f2429k = Arrays.copyOf(zArr, zArr.length * 2);
                }
                int[] iArr2 = this.j;
                int i12 = this.f2430l;
                iArr2[i12] = i10;
                boolean[] zArr2 = this.f2429k;
                this.f2430l = i12 + 1;
                zArr2[i12] = z10;
            }
        }

        public a() {
            d dVar = new d();
            dVar.f2479a = 0;
            dVar.f2480b = 0;
            dVar.f2481c = 1.0f;
            dVar.f2482d = Float.NaN;
            this.f2415b = dVar;
            c cVar = new c();
            cVar.f2470a = -1;
            cVar.f2471b = 0;
            cVar.f2472c = -1;
            cVar.f2473d = Float.NaN;
            cVar.f2474e = Float.NaN;
            cVar.f2475f = Float.NaN;
            cVar.f2476g = -1;
            cVar.f2477h = null;
            cVar.f2478i = -1;
            this.f2416c = cVar;
            this.f2417d = new C0019b();
            e eVar = new e();
            eVar.f2484a = 0.0f;
            eVar.f2485b = 0.0f;
            eVar.f2486c = 0.0f;
            eVar.f2487d = 1.0f;
            eVar.f2488e = 1.0f;
            eVar.f2489f = Float.NaN;
            eVar.f2490g = Float.NaN;
            eVar.f2491h = -1;
            eVar.f2492i = 0.0f;
            eVar.j = 0.0f;
            eVar.f2493k = 0.0f;
            eVar.f2494l = false;
            eVar.f2495m = 0.0f;
            this.f2418e = eVar;
            this.f2419f = new HashMap<>();
        }

        public final void a(ConstraintLayout.a aVar) {
            C0019b c0019b = this.f2417d;
            aVar.f2334e = c0019b.f2446h;
            aVar.f2336f = c0019b.f2448i;
            aVar.f2338g = c0019b.j;
            aVar.f2340h = c0019b.f2451k;
            aVar.f2342i = c0019b.f2453l;
            aVar.j = c0019b.f2455m;
            aVar.f2345k = c0019b.f2457n;
            aVar.f2347l = c0019b.f2459o;
            aVar.f2349m = c0019b.f2460p;
            aVar.f2351n = c0019b.f2461q;
            aVar.f2353o = c0019b.f2462r;
            aVar.f2359s = c0019b.f2463s;
            aVar.f2360t = c0019b.f2464t;
            aVar.u = c0019b.u;
            aVar.f2361v = c0019b.f2465v;
            ((ViewGroup.MarginLayoutParams) aVar).leftMargin = c0019b.F;
            ((ViewGroup.MarginLayoutParams) aVar).rightMargin = c0019b.G;
            ((ViewGroup.MarginLayoutParams) aVar).topMargin = c0019b.H;
            ((ViewGroup.MarginLayoutParams) aVar).bottomMargin = c0019b.I;
            aVar.A = c0019b.R;
            aVar.B = c0019b.Q;
            aVar.f2363x = c0019b.N;
            aVar.f2365z = c0019b.P;
            aVar.E = c0019b.f2466w;
            aVar.F = c0019b.f2467x;
            aVar.f2354p = c0019b.f2469z;
            aVar.f2356q = c0019b.A;
            aVar.f2358r = c0019b.B;
            aVar.G = c0019b.f2468y;
            aVar.T = c0019b.C;
            aVar.U = c0019b.D;
            aVar.I = c0019b.T;
            aVar.H = c0019b.U;
            aVar.K = c0019b.W;
            aVar.J = c0019b.V;
            aVar.W = c0019b.f2454l0;
            aVar.X = c0019b.f2456m0;
            aVar.L = c0019b.X;
            aVar.M = c0019b.Y;
            aVar.P = c0019b.Z;
            aVar.Q = c0019b.f2433a0;
            aVar.N = c0019b.f2435b0;
            aVar.O = c0019b.f2437c0;
            aVar.R = c0019b.f2439d0;
            aVar.S = c0019b.f2441e0;
            aVar.V = c0019b.E;
            aVar.f2330c = c0019b.f2442f;
            aVar.f2326a = c0019b.f2438d;
            aVar.f2328b = c0019b.f2440e;
            ((ViewGroup.MarginLayoutParams) aVar).width = c0019b.f2434b;
            ((ViewGroup.MarginLayoutParams) aVar).height = c0019b.f2436c;
            String str = c0019b.f2452k0;
            if (str != null) {
                aVar.Y = str;
            }
            aVar.Z = c0019b.o0;
            aVar.setMarginStart(c0019b.K);
            aVar.setMarginEnd(c0019b.J);
            aVar.a();
        }

        public final void b(int i10, ConstraintLayout.a aVar) {
            this.f2414a = i10;
            int i11 = aVar.f2334e;
            C0019b c0019b = this.f2417d;
            c0019b.f2446h = i11;
            c0019b.f2448i = aVar.f2336f;
            c0019b.j = aVar.f2338g;
            c0019b.f2451k = aVar.f2340h;
            c0019b.f2453l = aVar.f2342i;
            c0019b.f2455m = aVar.j;
            c0019b.f2457n = aVar.f2345k;
            c0019b.f2459o = aVar.f2347l;
            c0019b.f2460p = aVar.f2349m;
            c0019b.f2461q = aVar.f2351n;
            c0019b.f2462r = aVar.f2353o;
            c0019b.f2463s = aVar.f2359s;
            c0019b.f2464t = aVar.f2360t;
            c0019b.u = aVar.u;
            c0019b.f2465v = aVar.f2361v;
            c0019b.f2466w = aVar.E;
            c0019b.f2467x = aVar.F;
            c0019b.f2468y = aVar.G;
            c0019b.f2469z = aVar.f2354p;
            c0019b.A = aVar.f2356q;
            c0019b.B = aVar.f2358r;
            c0019b.C = aVar.T;
            c0019b.D = aVar.U;
            c0019b.E = aVar.V;
            c0019b.f2442f = aVar.f2330c;
            c0019b.f2438d = aVar.f2326a;
            c0019b.f2440e = aVar.f2328b;
            c0019b.f2434b = ((ViewGroup.MarginLayoutParams) aVar).width;
            c0019b.f2436c = ((ViewGroup.MarginLayoutParams) aVar).height;
            c0019b.F = ((ViewGroup.MarginLayoutParams) aVar).leftMargin;
            c0019b.G = ((ViewGroup.MarginLayoutParams) aVar).rightMargin;
            c0019b.H = ((ViewGroup.MarginLayoutParams) aVar).topMargin;
            c0019b.I = ((ViewGroup.MarginLayoutParams) aVar).bottomMargin;
            c0019b.L = aVar.D;
            c0019b.T = aVar.I;
            c0019b.U = aVar.H;
            c0019b.W = aVar.K;
            c0019b.V = aVar.J;
            c0019b.f2454l0 = aVar.W;
            c0019b.f2456m0 = aVar.X;
            c0019b.X = aVar.L;
            c0019b.Y = aVar.M;
            c0019b.Z = aVar.P;
            c0019b.f2433a0 = aVar.Q;
            c0019b.f2435b0 = aVar.N;
            c0019b.f2437c0 = aVar.O;
            c0019b.f2439d0 = aVar.R;
            c0019b.f2441e0 = aVar.S;
            c0019b.f2452k0 = aVar.Y;
            c0019b.N = aVar.f2363x;
            c0019b.P = aVar.f2365z;
            c0019b.M = aVar.f2362w;
            c0019b.O = aVar.f2364y;
            c0019b.R = aVar.A;
            c0019b.Q = aVar.B;
            c0019b.S = aVar.C;
            c0019b.o0 = aVar.Z;
            c0019b.J = aVar.getMarginEnd();
            c0019b.K = aVar.getMarginStart();
        }

        public final void c(int i10, Constraints.a aVar) {
            b(i10, aVar);
            this.f2415b.f2481c = aVar.f2375r0;
            float f10 = aVar.f2378u0;
            e eVar = this.f2418e;
            eVar.f2484a = f10;
            eVar.f2485b = aVar.f2379v0;
            eVar.f2486c = aVar.f2380w0;
            eVar.f2487d = aVar.f2381x0;
            eVar.f2488e = aVar.f2382y0;
            eVar.f2489f = aVar.f2383z0;
            eVar.f2490g = aVar.A0;
            eVar.f2492i = aVar.B0;
            eVar.j = aVar.C0;
            eVar.f2493k = aVar.D0;
            eVar.f2495m = aVar.f2377t0;
            eVar.f2494l = aVar.f2376s0;
        }

        public final Object clone() throws CloneNotSupportedException {
            a aVar = new a();
            C0019b c0019b = aVar.f2417d;
            c0019b.getClass();
            C0019b c0019b2 = this.f2417d;
            c0019b.f2432a = c0019b2.f2432a;
            c0019b.f2434b = c0019b2.f2434b;
            c0019b.f2436c = c0019b2.f2436c;
            c0019b.f2438d = c0019b2.f2438d;
            c0019b.f2440e = c0019b2.f2440e;
            c0019b.f2442f = c0019b2.f2442f;
            c0019b.f2444g = c0019b2.f2444g;
            c0019b.f2446h = c0019b2.f2446h;
            c0019b.f2448i = c0019b2.f2448i;
            c0019b.j = c0019b2.j;
            c0019b.f2451k = c0019b2.f2451k;
            c0019b.f2453l = c0019b2.f2453l;
            c0019b.f2455m = c0019b2.f2455m;
            c0019b.f2457n = c0019b2.f2457n;
            c0019b.f2459o = c0019b2.f2459o;
            c0019b.f2460p = c0019b2.f2460p;
            c0019b.f2461q = c0019b2.f2461q;
            c0019b.f2462r = c0019b2.f2462r;
            c0019b.f2463s = c0019b2.f2463s;
            c0019b.f2464t = c0019b2.f2464t;
            c0019b.u = c0019b2.u;
            c0019b.f2465v = c0019b2.f2465v;
            c0019b.f2466w = c0019b2.f2466w;
            c0019b.f2467x = c0019b2.f2467x;
            c0019b.f2468y = c0019b2.f2468y;
            c0019b.f2469z = c0019b2.f2469z;
            c0019b.A = c0019b2.A;
            c0019b.B = c0019b2.B;
            c0019b.C = c0019b2.C;
            c0019b.D = c0019b2.D;
            c0019b.E = c0019b2.E;
            c0019b.F = c0019b2.F;
            c0019b.G = c0019b2.G;
            c0019b.H = c0019b2.H;
            c0019b.I = c0019b2.I;
            c0019b.J = c0019b2.J;
            c0019b.K = c0019b2.K;
            c0019b.L = c0019b2.L;
            c0019b.M = c0019b2.M;
            c0019b.N = c0019b2.N;
            c0019b.O = c0019b2.O;
            c0019b.P = c0019b2.P;
            c0019b.Q = c0019b2.Q;
            c0019b.R = c0019b2.R;
            c0019b.S = c0019b2.S;
            c0019b.T = c0019b2.T;
            c0019b.U = c0019b2.U;
            c0019b.V = c0019b2.V;
            c0019b.W = c0019b2.W;
            c0019b.X = c0019b2.X;
            c0019b.Y = c0019b2.Y;
            c0019b.Z = c0019b2.Z;
            c0019b.f2433a0 = c0019b2.f2433a0;
            c0019b.f2435b0 = c0019b2.f2435b0;
            c0019b.f2437c0 = c0019b2.f2437c0;
            c0019b.f2439d0 = c0019b2.f2439d0;
            c0019b.f2441e0 = c0019b2.f2441e0;
            c0019b.f2443f0 = c0019b2.f2443f0;
            c0019b.f2445g0 = c0019b2.f2445g0;
            c0019b.f2447h0 = c0019b2.f2447h0;
            c0019b.f2452k0 = c0019b2.f2452k0;
            int[] iArr = c0019b2.f2449i0;
            if (iArr == null || c0019b2.f2450j0 != null) {
                c0019b.f2449i0 = null;
            } else {
                c0019b.f2449i0 = Arrays.copyOf(iArr, iArr.length);
            }
            c0019b.f2450j0 = c0019b2.f2450j0;
            c0019b.f2454l0 = c0019b2.f2454l0;
            c0019b.f2456m0 = c0019b2.f2456m0;
            c0019b.f2458n0 = c0019b2.f2458n0;
            c0019b.o0 = c0019b2.o0;
            c cVar = aVar.f2416c;
            cVar.getClass();
            c cVar2 = this.f2416c;
            cVar2.getClass();
            cVar.f2470a = cVar2.f2470a;
            cVar.f2472c = cVar2.f2472c;
            cVar.f2474e = cVar2.f2474e;
            cVar.f2473d = cVar2.f2473d;
            d dVar = this.f2415b;
            int i10 = dVar.f2479a;
            d dVar2 = aVar.f2415b;
            dVar2.f2479a = i10;
            dVar2.f2481c = dVar.f2481c;
            dVar2.f2482d = dVar.f2482d;
            dVar2.f2480b = dVar.f2480b;
            e eVar = aVar.f2418e;
            eVar.getClass();
            e eVar2 = this.f2418e;
            eVar2.getClass();
            eVar.f2484a = eVar2.f2484a;
            eVar.f2485b = eVar2.f2485b;
            eVar.f2486c = eVar2.f2486c;
            eVar.f2487d = eVar2.f2487d;
            eVar.f2488e = eVar2.f2488e;
            eVar.f2489f = eVar2.f2489f;
            eVar.f2490g = eVar2.f2490g;
            eVar.f2491h = eVar2.f2491h;
            eVar.f2492i = eVar2.f2492i;
            eVar.j = eVar2.j;
            eVar.f2493k = eVar2.f2493k;
            eVar.f2494l = eVar2.f2494l;
            eVar.f2495m = eVar2.f2495m;
            aVar.f2414a = this.f2414a;
            return aVar;
        }
    }

    /* JADX INFO: renamed from: androidx.constraintlayout.widget.b$b, reason: collision with other inner class name */
    public static class C0019b {

        /* JADX INFO: renamed from: p0, reason: collision with root package name */
        public static final SparseIntArray f2431p0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2434b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2436c;

        /* JADX INFO: renamed from: i0, reason: collision with root package name */
        public int[] f2449i0;

        /* JADX INFO: renamed from: j0, reason: collision with root package name */
        public String f2450j0;

        /* JADX INFO: renamed from: k0, reason: collision with root package name */
        public String f2452k0;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f2432a = false;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2438d = -1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2440e = -1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public float f2442f = -1.0f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f2444g = true;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f2446h = -1;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f2448i = -1;
        public int j = -1;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f2451k = -1;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f2453l = -1;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f2455m = -1;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f2457n = -1;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f2459o = -1;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f2460p = -1;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f2461q = -1;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f2462r = -1;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f2463s = -1;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public int f2464t = -1;
        public int u = -1;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f2465v = -1;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public float f2466w = 0.5f;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public float f2467x = 0.5f;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public String f2468y = null;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f2469z = -1;
        public int A = 0;
        public float B = 0.0f;
        public int C = -1;
        public int D = -1;
        public int E = -1;
        public int F = 0;
        public int G = 0;
        public int H = 0;
        public int I = 0;
        public int J = 0;
        public int K = 0;
        public int L = 0;
        public int M = Integer.MIN_VALUE;
        public int N = Integer.MIN_VALUE;
        public int O = Integer.MIN_VALUE;
        public int P = Integer.MIN_VALUE;
        public int Q = Integer.MIN_VALUE;
        public int R = Integer.MIN_VALUE;
        public int S = Integer.MIN_VALUE;
        public float T = -1.0f;
        public float U = -1.0f;
        public int V = 0;
        public int W = 0;
        public int X = 0;
        public int Y = 0;
        public int Z = 0;

        /* JADX INFO: renamed from: a0, reason: collision with root package name */
        public int f2433a0 = 0;

        /* JADX INFO: renamed from: b0, reason: collision with root package name */
        public int f2435b0 = 0;

        /* JADX INFO: renamed from: c0, reason: collision with root package name */
        public int f2437c0 = 0;

        /* JADX INFO: renamed from: d0, reason: collision with root package name */
        public float f2439d0 = 1.0f;

        /* JADX INFO: renamed from: e0, reason: collision with root package name */
        public float f2441e0 = 1.0f;

        /* JADX INFO: renamed from: f0, reason: collision with root package name */
        public int f2443f0 = -1;

        /* JADX INFO: renamed from: g0, reason: collision with root package name */
        public int f2445g0 = 0;

        /* JADX INFO: renamed from: h0, reason: collision with root package name */
        public int f2447h0 = -1;

        /* JADX INFO: renamed from: l0, reason: collision with root package name */
        public boolean f2454l0 = false;

        /* JADX INFO: renamed from: m0, reason: collision with root package name */
        public boolean f2456m0 = false;

        /* JADX INFO: renamed from: n0, reason: collision with root package name */
        public boolean f2458n0 = true;
        public int o0 = 0;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            f2431p0 = sparseIntArray;
            sparseIntArray.append(43, 24);
            sparseIntArray.append(44, 25);
            sparseIntArray.append(46, 28);
            sparseIntArray.append(47, 29);
            sparseIntArray.append(52, 35);
            sparseIntArray.append(51, 34);
            sparseIntArray.append(24, 4);
            sparseIntArray.append(23, 3);
            sparseIntArray.append(19, 1);
            sparseIntArray.append(61, 6);
            sparseIntArray.append(62, 7);
            sparseIntArray.append(31, 17);
            sparseIntArray.append(32, 18);
            sparseIntArray.append(33, 19);
            sparseIntArray.append(15, 90);
            sparseIntArray.append(0, 26);
            sparseIntArray.append(48, 31);
            sparseIntArray.append(49, 32);
            sparseIntArray.append(30, 10);
            sparseIntArray.append(29, 9);
            sparseIntArray.append(66, 13);
            sparseIntArray.append(69, 16);
            sparseIntArray.append(67, 14);
            sparseIntArray.append(64, 11);
            sparseIntArray.append(68, 15);
            sparseIntArray.append(65, 12);
            sparseIntArray.append(55, 38);
            sparseIntArray.append(41, 37);
            sparseIntArray.append(40, 39);
            sparseIntArray.append(54, 40);
            sparseIntArray.append(39, 20);
            sparseIntArray.append(53, 36);
            sparseIntArray.append(28, 5);
            sparseIntArray.append(42, 91);
            sparseIntArray.append(50, 91);
            sparseIntArray.append(45, 91);
            sparseIntArray.append(22, 91);
            sparseIntArray.append(18, 91);
            sparseIntArray.append(3, 23);
            sparseIntArray.append(5, 27);
            sparseIntArray.append(7, 30);
            sparseIntArray.append(8, 8);
            sparseIntArray.append(4, 33);
            sparseIntArray.append(6, 2);
            sparseIntArray.append(1, 22);
            sparseIntArray.append(2, 21);
            sparseIntArray.append(56, 41);
            sparseIntArray.append(34, 42);
            sparseIntArray.append(17, 87);
            sparseIntArray.append(16, 88);
            sparseIntArray.append(71, 76);
            sparseIntArray.append(25, 61);
            sparseIntArray.append(27, 62);
            sparseIntArray.append(26, 63);
            sparseIntArray.append(60, 69);
            sparseIntArray.append(38, 70);
            sparseIntArray.append(12, 71);
            sparseIntArray.append(10, 72);
            sparseIntArray.append(11, 73);
            sparseIntArray.append(13, 74);
            sparseIntArray.append(9, 75);
            sparseIntArray.append(58, 84);
            sparseIntArray.append(59, 86);
            sparseIntArray.append(58, 83);
            sparseIntArray.append(37, 85);
            sparseIntArray.append(56, 87);
            sparseIntArray.append(34, 88);
            sparseIntArray.append(91, 89);
            sparseIntArray.append(15, 90);
        }

        public final void a(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.d.f21242g);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                SparseIntArray sparseIntArray = f2431p0;
                int i11 = sparseIntArray.get(index);
                switch (i11) {
                    case 1:
                        this.f2460p = b.f(typedArrayObtainStyledAttributes, index, this.f2460p);
                        break;
                    case 2:
                        this.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.I);
                        break;
                    case 3:
                        this.f2459o = b.f(typedArrayObtainStyledAttributes, index, this.f2459o);
                        break;
                    case 4:
                        this.f2457n = b.f(typedArrayObtainStyledAttributes, index, this.f2457n);
                        break;
                    case 5:
                        this.f2468y = typedArrayObtainStyledAttributes.getString(index);
                        break;
                    case 6:
                        this.C = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.C);
                        break;
                    case 7:
                        this.D = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.D);
                        break;
                    case 8:
                        this.J = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.J);
                        break;
                    case 9:
                        this.f2465v = b.f(typedArrayObtainStyledAttributes, index, this.f2465v);
                        break;
                    case 10:
                        this.u = b.f(typedArrayObtainStyledAttributes, index, this.u);
                        break;
                    case 11:
                        this.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.P);
                        break;
                    case 12:
                        this.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Q);
                        break;
                    case 13:
                        this.M = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.M);
                        break;
                    case 14:
                        this.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.O);
                        break;
                    case 15:
                        this.R = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.R);
                        break;
                    case 16:
                        this.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.N);
                        break;
                    case 17:
                        this.f2438d = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2438d);
                        break;
                    case 18:
                        this.f2440e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2440e);
                        break;
                    case 19:
                        this.f2442f = typedArrayObtainStyledAttributes.getFloat(index, this.f2442f);
                        break;
                    case 20:
                        this.f2466w = typedArrayObtainStyledAttributes.getFloat(index, this.f2466w);
                        break;
                    case 21:
                        this.f2436c = typedArrayObtainStyledAttributes.getLayoutDimension(index, this.f2436c);
                        break;
                    case 22:
                        this.f2434b = typedArrayObtainStyledAttributes.getLayoutDimension(index, this.f2434b);
                        break;
                    case 23:
                        this.F = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.F);
                        break;
                    case 24:
                        this.f2446h = b.f(typedArrayObtainStyledAttributes, index, this.f2446h);
                        break;
                    case 25:
                        this.f2448i = b.f(typedArrayObtainStyledAttributes, index, this.f2448i);
                        break;
                    case 26:
                        this.E = typedArrayObtainStyledAttributes.getInt(index, this.E);
                        break;
                    case 27:
                        this.G = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.G);
                        break;
                    case 28:
                        this.j = b.f(typedArrayObtainStyledAttributes, index, this.j);
                        break;
                    case 29:
                        this.f2451k = b.f(typedArrayObtainStyledAttributes, index, this.f2451k);
                        break;
                    case 30:
                        this.K = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.K);
                        break;
                    case 31:
                        this.f2463s = b.f(typedArrayObtainStyledAttributes, index, this.f2463s);
                        break;
                    case 32:
                        this.f2464t = b.f(typedArrayObtainStyledAttributes, index, this.f2464t);
                        break;
                    case 33:
                        this.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.H);
                        break;
                    case 34:
                        this.f2455m = b.f(typedArrayObtainStyledAttributes, index, this.f2455m);
                        break;
                    case 35:
                        this.f2453l = b.f(typedArrayObtainStyledAttributes, index, this.f2453l);
                        break;
                    case 36:
                        this.f2467x = typedArrayObtainStyledAttributes.getFloat(index, this.f2467x);
                        break;
                    case 37:
                        this.U = typedArrayObtainStyledAttributes.getFloat(index, this.U);
                        break;
                    case 38:
                        this.T = typedArrayObtainStyledAttributes.getFloat(index, this.T);
                        break;
                    case 39:
                        this.V = typedArrayObtainStyledAttributes.getInt(index, this.V);
                        break;
                    case 40:
                        this.W = typedArrayObtainStyledAttributes.getInt(index, this.W);
                        break;
                    case 41:
                        b.g(this, typedArrayObtainStyledAttributes, index, 0);
                        break;
                    case 42:
                        b.g(this, typedArrayObtainStyledAttributes, index, 1);
                        break;
                    default:
                        switch (i11) {
                            case 61:
                                this.f2469z = b.f(typedArrayObtainStyledAttributes, index, this.f2469z);
                                break;
                            case 62:
                                this.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.A);
                                break;
                            case 63:
                                this.B = typedArrayObtainStyledAttributes.getFloat(index, this.B);
                                break;
                            default:
                                switch (i11) {
                                    case 69:
                                        this.f2439d0 = typedArrayObtainStyledAttributes.getFloat(index, 1.0f);
                                        break;
                                    case 70:
                                        this.f2441e0 = typedArrayObtainStyledAttributes.getFloat(index, 1.0f);
                                        break;
                                    case 71:
                                        Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                                        break;
                                    case 72:
                                        this.f2443f0 = typedArrayObtainStyledAttributes.getInt(index, this.f2443f0);
                                        break;
                                    case 73:
                                        this.f2445g0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2445g0);
                                        break;
                                    case 74:
                                        this.f2450j0 = typedArrayObtainStyledAttributes.getString(index);
                                        break;
                                    case 75:
                                        this.f2458n0 = typedArrayObtainStyledAttributes.getBoolean(index, this.f2458n0);
                                        break;
                                    case 76:
                                        this.o0 = typedArrayObtainStyledAttributes.getInt(index, this.o0);
                                        break;
                                    case 77:
                                        this.f2461q = b.f(typedArrayObtainStyledAttributes, index, this.f2461q);
                                        break;
                                    case 78:
                                        this.f2462r = b.f(typedArrayObtainStyledAttributes, index, this.f2462r);
                                        break;
                                    case 79:
                                        this.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.S);
                                        break;
                                    case 80:
                                        this.L = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.L);
                                        break;
                                    case 81:
                                        this.X = typedArrayObtainStyledAttributes.getInt(index, this.X);
                                        break;
                                    case 82:
                                        this.Y = typedArrayObtainStyledAttributes.getInt(index, this.Y);
                                        break;
                                    case 83:
                                        this.f2433a0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2433a0);
                                        break;
                                    case 84:
                                        this.Z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Z);
                                        break;
                                    case 85:
                                        this.f2437c0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2437c0);
                                        break;
                                    case 86:
                                        this.f2435b0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2435b0);
                                        break;
                                    case 87:
                                        this.f2454l0 = typedArrayObtainStyledAttributes.getBoolean(index, this.f2454l0);
                                        break;
                                    case 88:
                                        this.f2456m0 = typedArrayObtainStyledAttributes.getBoolean(index, this.f2456m0);
                                        break;
                                    case 89:
                                        this.f2452k0 = typedArrayObtainStyledAttributes.getString(index);
                                        break;
                                    case 90:
                                        this.f2444g = typedArrayObtainStyledAttributes.getBoolean(index, this.f2444g);
                                        break;
                                    case 91:
                                        Log.w("ConstraintSet", "unused attribute 0x" + Integer.toHexString(index) + "   " + sparseIntArray.get(index));
                                        break;
                                    default:
                                        Log.w("ConstraintSet", "Unknown attribute 0x" + Integer.toHexString(index) + "   " + sparseIntArray.get(index));
                                        break;
                                }
                                break;
                        }
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static class c {
        public static final SparseIntArray j;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2470a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2471b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2472c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f2473d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f2474e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public float f2475f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2476g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f2477h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f2478i;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            j = sparseIntArray;
            sparseIntArray.append(3, 1);
            sparseIntArray.append(5, 2);
            sparseIntArray.append(9, 3);
            sparseIntArray.append(2, 4);
            sparseIntArray.append(1, 5);
            sparseIntArray.append(0, 6);
            sparseIntArray.append(4, 7);
            sparseIntArray.append(8, 8);
            sparseIntArray.append(7, 9);
            sparseIntArray.append(6, 10);
        }

        public final void a(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.d.f21243h);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                switch (j.get(index)) {
                    case 1:
                        this.f2474e = typedArrayObtainStyledAttributes.getFloat(index, this.f2474e);
                        break;
                    case 2:
                        this.f2472c = typedArrayObtainStyledAttributes.getInt(index, this.f2472c);
                        break;
                    case 3:
                        if (typedArrayObtainStyledAttributes.peekValue(index).type == 3) {
                            typedArrayObtainStyledAttributes.getString(index);
                        } else {
                            String str = z.a.f37222b[typedArrayObtainStyledAttributes.getInteger(index, 0)];
                        }
                        break;
                    case 4:
                        typedArrayObtainStyledAttributes.getInt(index, 0);
                        break;
                    case 5:
                        this.f2470a = b.f(typedArrayObtainStyledAttributes, index, this.f2470a);
                        break;
                    case 6:
                        this.f2471b = typedArrayObtainStyledAttributes.getInteger(index, this.f2471b);
                        break;
                    case 7:
                        this.f2473d = typedArrayObtainStyledAttributes.getFloat(index, this.f2473d);
                        break;
                    case 8:
                        this.f2476g = typedArrayObtainStyledAttributes.getInteger(index, this.f2476g);
                        break;
                    case 9:
                        this.f2475f = typedArrayObtainStyledAttributes.getFloat(index, this.f2475f);
                        break;
                    case 10:
                        int i11 = typedArrayObtainStyledAttributes.peekValue(index).type;
                        if (i11 == 1) {
                            this.f2478i = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                        } else if (i11 == 3) {
                            String string = typedArrayObtainStyledAttributes.getString(index);
                            this.f2477h = string;
                            if (string.indexOf("/") > 0) {
                                this.f2478i = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                            }
                        } else {
                            typedArrayObtainStyledAttributes.getInteger(index, this.f2478i);
                        }
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2479a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2480b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f2481c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f2482d;

        public final void a(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.d.j);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 1) {
                    this.f2481c = typedArrayObtainStyledAttributes.getFloat(index, this.f2481c);
                } else if (index == 0) {
                    int i11 = typedArrayObtainStyledAttributes.getInt(index, this.f2479a);
                    this.f2479a = i11;
                    this.f2479a = b.f2408d[i11];
                } else if (index == 4) {
                    this.f2480b = typedArrayObtainStyledAttributes.getInt(index, this.f2480b);
                } else if (index == 3) {
                    this.f2482d = typedArrayObtainStyledAttributes.getFloat(index, this.f2482d);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static class e {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final SparseIntArray f2483n;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f2484a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f2485b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f2486c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f2487d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f2488e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public float f2489f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public float f2490g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f2491h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f2492i;
        public float j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public float f2493k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f2494l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public float f2495m;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            f2483n = sparseIntArray;
            sparseIntArray.append(6, 1);
            sparseIntArray.append(7, 2);
            sparseIntArray.append(8, 3);
            sparseIntArray.append(4, 4);
            sparseIntArray.append(5, 5);
            sparseIntArray.append(0, 6);
            sparseIntArray.append(1, 7);
            sparseIntArray.append(2, 8);
            sparseIntArray.append(3, 9);
            sparseIntArray.append(9, 10);
            sparseIntArray.append(10, 11);
            sparseIntArray.append(11, 12);
        }

        public final void a(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.d.f21246l);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                switch (f2483n.get(index)) {
                    case 1:
                        this.f2484a = typedArrayObtainStyledAttributes.getFloat(index, this.f2484a);
                        break;
                    case 2:
                        this.f2485b = typedArrayObtainStyledAttributes.getFloat(index, this.f2485b);
                        break;
                    case 3:
                        this.f2486c = typedArrayObtainStyledAttributes.getFloat(index, this.f2486c);
                        break;
                    case 4:
                        this.f2487d = typedArrayObtainStyledAttributes.getFloat(index, this.f2487d);
                        break;
                    case 5:
                        this.f2488e = typedArrayObtainStyledAttributes.getFloat(index, this.f2488e);
                        break;
                    case 6:
                        this.f2489f = typedArrayObtainStyledAttributes.getDimension(index, this.f2489f);
                        break;
                    case 7:
                        this.f2490g = typedArrayObtainStyledAttributes.getDimension(index, this.f2490g);
                        break;
                    case 8:
                        this.f2492i = typedArrayObtainStyledAttributes.getDimension(index, this.f2492i);
                        break;
                    case 9:
                        this.j = typedArrayObtainStyledAttributes.getDimension(index, this.j);
                        break;
                    case 10:
                        this.f2493k = typedArrayObtainStyledAttributes.getDimension(index, this.f2493k);
                        break;
                    case 11:
                        this.f2494l = true;
                        this.f2495m = typedArrayObtainStyledAttributes.getDimension(index, this.f2495m);
                        break;
                    case 12:
                        this.f2491h = b.f(typedArrayObtainStyledAttributes, index, this.f2491h);
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f2409e = sparseIntArray;
        SparseIntArray sparseIntArray2 = new SparseIntArray();
        f2410f = sparseIntArray2;
        sparseIntArray.append(82, 25);
        sparseIntArray.append(83, 26);
        sparseIntArray.append(85, 29);
        sparseIntArray.append(86, 30);
        sparseIntArray.append(92, 36);
        sparseIntArray.append(91, 35);
        sparseIntArray.append(63, 4);
        sparseIntArray.append(62, 3);
        sparseIntArray.append(58, 1);
        sparseIntArray.append(60, 91);
        sparseIntArray.append(59, 92);
        sparseIntArray.append(101, 6);
        sparseIntArray.append(102, 7);
        sparseIntArray.append(70, 17);
        sparseIntArray.append(71, 18);
        sparseIntArray.append(72, 19);
        sparseIntArray.append(54, 99);
        sparseIntArray.append(0, 27);
        sparseIntArray.append(87, 32);
        sparseIntArray.append(88, 33);
        sparseIntArray.append(69, 10);
        sparseIntArray.append(68, 9);
        sparseIntArray.append(106, 13);
        sparseIntArray.append(109, 16);
        sparseIntArray.append(107, 14);
        sparseIntArray.append(104, 11);
        sparseIntArray.append(108, 15);
        sparseIntArray.append(105, 12);
        sparseIntArray.append(95, 40);
        sparseIntArray.append(80, 39);
        sparseIntArray.append(79, 41);
        sparseIntArray.append(94, 42);
        sparseIntArray.append(78, 20);
        sparseIntArray.append(93, 37);
        sparseIntArray.append(67, 5);
        sparseIntArray.append(81, 87);
        sparseIntArray.append(90, 87);
        sparseIntArray.append(84, 87);
        sparseIntArray.append(61, 87);
        sparseIntArray.append(57, 87);
        sparseIntArray.append(5, 24);
        sparseIntArray.append(7, 28);
        sparseIntArray.append(23, 31);
        sparseIntArray.append(24, 8);
        sparseIntArray.append(6, 34);
        sparseIntArray.append(8, 2);
        sparseIntArray.append(3, 23);
        sparseIntArray.append(4, 21);
        sparseIntArray.append(96, 95);
        sparseIntArray.append(73, 96);
        sparseIntArray.append(2, 22);
        sparseIntArray.append(13, 43);
        sparseIntArray.append(26, 44);
        sparseIntArray.append(21, 45);
        sparseIntArray.append(22, 46);
        sparseIntArray.append(20, 60);
        sparseIntArray.append(18, 47);
        sparseIntArray.append(19, 48);
        sparseIntArray.append(14, 49);
        sparseIntArray.append(15, 50);
        sparseIntArray.append(16, 51);
        sparseIntArray.append(17, 52);
        sparseIntArray.append(25, 53);
        sparseIntArray.append(97, 54);
        sparseIntArray.append(74, 55);
        sparseIntArray.append(98, 56);
        sparseIntArray.append(75, 57);
        sparseIntArray.append(99, 58);
        sparseIntArray.append(76, 59);
        sparseIntArray.append(64, 61);
        sparseIntArray.append(66, 62);
        sparseIntArray.append(65, 63);
        sparseIntArray.append(28, 64);
        sparseIntArray.append(121, 65);
        sparseIntArray.append(35, 66);
        sparseIntArray.append(122, 67);
        sparseIntArray.append(113, 79);
        sparseIntArray.append(1, 38);
        sparseIntArray.append(112, 68);
        sparseIntArray.append(100, 69);
        sparseIntArray.append(77, 70);
        sparseIntArray.append(111, 97);
        sparseIntArray.append(32, 71);
        sparseIntArray.append(30, 72);
        sparseIntArray.append(31, 73);
        sparseIntArray.append(33, 74);
        sparseIntArray.append(29, 75);
        sparseIntArray.append(114, 76);
        sparseIntArray.append(89, 77);
        sparseIntArray.append(123, 78);
        sparseIntArray.append(56, 80);
        sparseIntArray.append(55, 81);
        sparseIntArray.append(116, 82);
        sparseIntArray.append(120, 83);
        sparseIntArray.append(119, 84);
        sparseIntArray.append(118, 85);
        sparseIntArray.append(117, 86);
        sparseIntArray2.append(85, 6);
        sparseIntArray2.append(85, 7);
        sparseIntArray2.append(0, 27);
        sparseIntArray2.append(89, 13);
        sparseIntArray2.append(92, 16);
        sparseIntArray2.append(90, 14);
        sparseIntArray2.append(87, 11);
        sparseIntArray2.append(91, 15);
        sparseIntArray2.append(88, 12);
        sparseIntArray2.append(78, 40);
        sparseIntArray2.append(71, 39);
        sparseIntArray2.append(70, 41);
        sparseIntArray2.append(77, 42);
        sparseIntArray2.append(69, 20);
        sparseIntArray2.append(76, 37);
        sparseIntArray2.append(60, 5);
        sparseIntArray2.append(72, 87);
        sparseIntArray2.append(75, 87);
        sparseIntArray2.append(73, 87);
        sparseIntArray2.append(57, 87);
        sparseIntArray2.append(56, 87);
        sparseIntArray2.append(5, 24);
        sparseIntArray2.append(7, 28);
        sparseIntArray2.append(23, 31);
        sparseIntArray2.append(24, 8);
        sparseIntArray2.append(6, 34);
        sparseIntArray2.append(8, 2);
        sparseIntArray2.append(3, 23);
        sparseIntArray2.append(4, 21);
        sparseIntArray2.append(79, 95);
        sparseIntArray2.append(64, 96);
        sparseIntArray2.append(2, 22);
        sparseIntArray2.append(13, 43);
        sparseIntArray2.append(26, 44);
        sparseIntArray2.append(21, 45);
        sparseIntArray2.append(22, 46);
        sparseIntArray2.append(20, 60);
        sparseIntArray2.append(18, 47);
        sparseIntArray2.append(19, 48);
        sparseIntArray2.append(14, 49);
        sparseIntArray2.append(15, 50);
        sparseIntArray2.append(16, 51);
        sparseIntArray2.append(17, 52);
        sparseIntArray2.append(25, 53);
        sparseIntArray2.append(80, 54);
        sparseIntArray2.append(65, 55);
        sparseIntArray2.append(81, 56);
        sparseIntArray2.append(66, 57);
        sparseIntArray2.append(82, 58);
        sparseIntArray2.append(67, 59);
        sparseIntArray2.append(59, 62);
        sparseIntArray2.append(58, 63);
        sparseIntArray2.append(28, 64);
        sparseIntArray2.append(105, 65);
        sparseIntArray2.append(34, 66);
        sparseIntArray2.append(106, 67);
        sparseIntArray2.append(96, 79);
        sparseIntArray2.append(1, 38);
        sparseIntArray2.append(97, 98);
        sparseIntArray2.append(95, 68);
        sparseIntArray2.append(83, 69);
        sparseIntArray2.append(68, 70);
        sparseIntArray2.append(32, 71);
        sparseIntArray2.append(30, 72);
        sparseIntArray2.append(31, 73);
        sparseIntArray2.append(33, 74);
        sparseIntArray2.append(29, 75);
        sparseIntArray2.append(98, 76);
        sparseIntArray2.append(74, 77);
        sparseIntArray2.append(107, 78);
        sparseIntArray2.append(55, 80);
        sparseIntArray2.append(54, 81);
        sparseIntArray2.append(100, 82);
        sparseIntArray2.append(104, 83);
        sparseIntArray2.append(103, 84);
        sparseIntArray2.append(102, 85);
        sparseIntArray2.append(101, 86);
        sparseIntArray2.append(94, 97);
    }

    public static int[] c(Barrier barrier, String str) {
        int iIntValue;
        String[] strArrSplit = str.split(",");
        Context context = barrier.getContext();
        int[] iArr = new int[strArrSplit.length];
        int i10 = 0;
        int i11 = 0;
        while (i10 < strArrSplit.length) {
            String strTrim = strArrSplit[i10].trim();
            Integer num = null;
            try {
                iIntValue = d0.c.class.getField(strTrim).getInt(null);
            } catch (Exception unused) {
                iIntValue = 0;
            }
            if (iIntValue == 0) {
                iIntValue = context.getResources().getIdentifier(strTrim, "id", context.getPackageName());
            }
            if (iIntValue == 0 && barrier.isInEditMode() && (barrier.getParent() instanceof ConstraintLayout)) {
                ConstraintLayout constraintLayout = (ConstraintLayout) barrier.getParent();
                if (x.e(strTrim)) {
                    HashMap<String, Integer> map = constraintLayout.f2323m;
                    if (map != null && map.containsKey(strTrim)) {
                        num = constraintLayout.f2323m.get(strTrim);
                    }
                } else {
                    constraintLayout.getClass();
                }
                if (num != null && (num instanceof Integer)) {
                    iIntValue = num.intValue();
                }
            }
            iArr[i11] = iIntValue;
            i10++;
            i11++;
        }
        return i11 != strArrSplit.length ? Arrays.copyOf(iArr, i11) : iArr;
    }

    public static a d(Context context, AttributeSet attributeSet, boolean z10) {
        int i10;
        String str;
        a aVar = new a();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, z10 ? d0.d.f21238c : d0.d.f21236a);
        d dVar = aVar.f2415b;
        e eVar = aVar.f2418e;
        c cVar = aVar.f2416c;
        C0019b c0019b = aVar.f2417d;
        int[] iArr = f2408d;
        String[] strArr = z.a.f37222b;
        String str2 = "Unknown attribute 0x";
        SparseIntArray sparseIntArray = f2409e;
        if (z10) {
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            a.C0018a c0018a = new a.C0018a();
            cVar.getClass();
            c0019b.getClass();
            eVar.getClass();
            int i11 = 0;
            while (i11 < indexCount) {
                int i12 = indexCount;
                int index = typedArrayObtainStyledAttributes.getIndex(i11);
                int i13 = i11;
                switch (f2410f.get(index)) {
                    case 2:
                        str = str2;
                        c0018a.b(2, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.I));
                        break;
                    case 3:
                    case 4:
                    case 9:
                    case 10:
                    case 25:
                    case 26:
                    case 29:
                    case 30:
                    case 32:
                    case 33:
                    case 35:
                    case 36:
                    case 61:
                    case 88:
                    case 89:
                    case 90:
                    case 91:
                    case 92:
                    default:
                        StringBuilder sb2 = new StringBuilder(str2);
                        str = str2;
                        sb2.append(Integer.toHexString(index));
                        sb2.append("   ");
                        sb2.append(sparseIntArray.get(index));
                        Log.w("ConstraintSet", sb2.toString());
                        break;
                    case 5:
                        str = str2;
                        c0018a.c(5, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 6:
                        str = str2;
                        c0018a.b(6, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, c0019b.C));
                        break;
                    case 7:
                        str = str2;
                        c0018a.b(7, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, c0019b.D));
                        break;
                    case 8:
                        str = str2;
                        c0018a.b(8, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.J));
                        break;
                    case 11:
                        str = str2;
                        c0018a.b(11, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.P));
                        break;
                    case 12:
                        str = str2;
                        c0018a.b(12, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.Q));
                        break;
                    case 13:
                        str = str2;
                        c0018a.b(13, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.M));
                        break;
                    case 14:
                        str = str2;
                        c0018a.b(14, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.O));
                        break;
                    case 15:
                        str = str2;
                        c0018a.b(15, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.R));
                        break;
                    case 16:
                        str = str2;
                        c0018a.b(16, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.N));
                        break;
                    case 17:
                        str = str2;
                        c0018a.b(17, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, c0019b.f2438d));
                        break;
                    case 18:
                        str = str2;
                        c0018a.b(18, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, c0019b.f2440e));
                        break;
                    case 19:
                        str = str2;
                        c0018a.a(19, typedArrayObtainStyledAttributes.getFloat(index, c0019b.f2442f));
                        break;
                    case 20:
                        str = str2;
                        c0018a.a(20, typedArrayObtainStyledAttributes.getFloat(index, c0019b.f2466w));
                        break;
                    case 21:
                        str = str2;
                        c0018a.b(21, typedArrayObtainStyledAttributes.getLayoutDimension(index, c0019b.f2436c));
                        break;
                    case 22:
                        str = str2;
                        c0018a.b(22, iArr[typedArrayObtainStyledAttributes.getInt(index, dVar.f2479a)]);
                        break;
                    case 23:
                        str = str2;
                        c0018a.b(23, typedArrayObtainStyledAttributes.getLayoutDimension(index, c0019b.f2434b));
                        break;
                    case 24:
                        str = str2;
                        c0018a.b(24, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.F));
                        break;
                    case 27:
                        str = str2;
                        c0018a.b(27, typedArrayObtainStyledAttributes.getInt(index, c0019b.E));
                        break;
                    case 28:
                        str = str2;
                        c0018a.b(28, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.G));
                        break;
                    case 31:
                        str = str2;
                        c0018a.b(31, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.K));
                        break;
                    case 34:
                        str = str2;
                        c0018a.b(34, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.H));
                        break;
                    case 37:
                        str = str2;
                        c0018a.a(37, typedArrayObtainStyledAttributes.getFloat(index, c0019b.f2467x));
                        break;
                    case 38:
                        str = str2;
                        int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, aVar.f2414a);
                        aVar.f2414a = resourceId;
                        c0018a.b(38, resourceId);
                        break;
                    case 39:
                        str = str2;
                        c0018a.a(39, typedArrayObtainStyledAttributes.getFloat(index, c0019b.U));
                        break;
                    case 40:
                        str = str2;
                        c0018a.a(40, typedArrayObtainStyledAttributes.getFloat(index, c0019b.T));
                        break;
                    case 41:
                        str = str2;
                        c0018a.b(41, typedArrayObtainStyledAttributes.getInt(index, c0019b.V));
                        break;
                    case 42:
                        str = str2;
                        c0018a.b(42, typedArrayObtainStyledAttributes.getInt(index, c0019b.W));
                        break;
                    case 43:
                        str = str2;
                        c0018a.a(43, typedArrayObtainStyledAttributes.getFloat(index, dVar.f2481c));
                        break;
                    case 44:
                        str = str2;
                        c0018a.d(44, true);
                        c0018a.a(44, typedArrayObtainStyledAttributes.getDimension(index, eVar.f2495m));
                        break;
                    case 45:
                        str = str2;
                        c0018a.a(45, typedArrayObtainStyledAttributes.getFloat(index, eVar.f2485b));
                        break;
                    case 46:
                        str = str2;
                        c0018a.a(46, typedArrayObtainStyledAttributes.getFloat(index, eVar.f2486c));
                        break;
                    case 47:
                        str = str2;
                        c0018a.a(47, typedArrayObtainStyledAttributes.getFloat(index, eVar.f2487d));
                        break;
                    case 48:
                        str = str2;
                        c0018a.a(48, typedArrayObtainStyledAttributes.getFloat(index, eVar.f2488e));
                        break;
                    case 49:
                        str = str2;
                        c0018a.a(49, typedArrayObtainStyledAttributes.getDimension(index, eVar.f2489f));
                        break;
                    case 50:
                        str = str2;
                        c0018a.a(50, typedArrayObtainStyledAttributes.getDimension(index, eVar.f2490g));
                        break;
                    case 51:
                        str = str2;
                        c0018a.a(51, typedArrayObtainStyledAttributes.getDimension(index, eVar.f2492i));
                        break;
                    case 52:
                        str = str2;
                        c0018a.a(52, typedArrayObtainStyledAttributes.getDimension(index, eVar.j));
                        break;
                    case 53:
                        str = str2;
                        c0018a.a(53, typedArrayObtainStyledAttributes.getDimension(index, eVar.f2493k));
                        break;
                    case 54:
                        str = str2;
                        c0018a.b(54, typedArrayObtainStyledAttributes.getInt(index, c0019b.X));
                        break;
                    case 55:
                        str = str2;
                        c0018a.b(55, typedArrayObtainStyledAttributes.getInt(index, c0019b.Y));
                        break;
                    case 56:
                        str = str2;
                        c0018a.b(56, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.Z));
                        break;
                    case 57:
                        str = str2;
                        c0018a.b(57, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.f2433a0));
                        break;
                    case 58:
                        str = str2;
                        c0018a.b(58, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.f2435b0));
                        break;
                    case 59:
                        str = str2;
                        c0018a.b(59, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.f2437c0));
                        break;
                    case 60:
                        str = str2;
                        c0018a.a(60, typedArrayObtainStyledAttributes.getFloat(index, eVar.f2484a));
                        break;
                    case 62:
                        str = str2;
                        c0018a.b(62, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.A));
                        break;
                    case 63:
                        str = str2;
                        c0018a.a(63, typedArrayObtainStyledAttributes.getFloat(index, c0019b.B));
                        break;
                    case 64:
                        str = str2;
                        c0018a.b(64, f(typedArrayObtainStyledAttributes, index, cVar.f2470a));
                        break;
                    case 65:
                        str = str2;
                        if (typedArrayObtainStyledAttributes.peekValue(index).type == 3) {
                            c0018a.c(65, typedArrayObtainStyledAttributes.getString(index));
                        } else {
                            c0018a.c(65, strArr[typedArrayObtainStyledAttributes.getInteger(index, 0)]);
                        }
                        break;
                    case 66:
                        str = str2;
                        c0018a.b(66, typedArrayObtainStyledAttributes.getInt(index, 0));
                        break;
                    case 67:
                        str = str2;
                        c0018a.a(67, typedArrayObtainStyledAttributes.getFloat(index, cVar.f2474e));
                        break;
                    case 68:
                        str = str2;
                        c0018a.a(68, typedArrayObtainStyledAttributes.getFloat(index, dVar.f2482d));
                        break;
                    case 69:
                        str = str2;
                        c0018a.a(69, typedArrayObtainStyledAttributes.getFloat(index, 1.0f));
                        break;
                    case 70:
                        str = str2;
                        c0018a.a(70, typedArrayObtainStyledAttributes.getFloat(index, 1.0f));
                        break;
                    case 71:
                        str = str2;
                        Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                        break;
                    case 72:
                        str = str2;
                        c0018a.b(72, typedArrayObtainStyledAttributes.getInt(index, c0019b.f2443f0));
                        break;
                    case 73:
                        str = str2;
                        c0018a.b(73, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.f2445g0));
                        break;
                    case 74:
                        str = str2;
                        c0018a.c(74, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 75:
                        str = str2;
                        c0018a.d(75, typedArrayObtainStyledAttributes.getBoolean(index, c0019b.f2458n0));
                        break;
                    case 76:
                        str = str2;
                        c0018a.b(76, typedArrayObtainStyledAttributes.getInt(index, cVar.f2472c));
                        break;
                    case 77:
                        str = str2;
                        c0018a.c(77, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 78:
                        str = str2;
                        c0018a.b(78, typedArrayObtainStyledAttributes.getInt(index, dVar.f2480b));
                        break;
                    case 79:
                        str = str2;
                        c0018a.a(79, typedArrayObtainStyledAttributes.getFloat(index, cVar.f2473d));
                        break;
                    case 80:
                        str = str2;
                        c0018a.d(80, typedArrayObtainStyledAttributes.getBoolean(index, c0019b.f2454l0));
                        break;
                    case 81:
                        str = str2;
                        c0018a.d(81, typedArrayObtainStyledAttributes.getBoolean(index, c0019b.f2456m0));
                        break;
                    case 82:
                        str = str2;
                        c0018a.b(82, typedArrayObtainStyledAttributes.getInteger(index, cVar.f2471b));
                        break;
                    case 83:
                        str = str2;
                        c0018a.b(83, f(typedArrayObtainStyledAttributes, index, eVar.f2491h));
                        break;
                    case 84:
                        str = str2;
                        c0018a.b(84, typedArrayObtainStyledAttributes.getInteger(index, cVar.f2476g));
                        break;
                    case 85:
                        str = str2;
                        c0018a.a(85, typedArrayObtainStyledAttributes.getFloat(index, cVar.f2475f));
                        break;
                    case 86:
                        str = str2;
                        int i14 = typedArrayObtainStyledAttributes.peekValue(index).type;
                        if (i14 == 1) {
                            int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                            cVar.f2478i = resourceId2;
                            c0018a.b(89, resourceId2);
                            if (cVar.f2478i != -1) {
                                c0018a.b(88, -2);
                            }
                        } else if (i14 == 3) {
                            String string = typedArrayObtainStyledAttributes.getString(index);
                            cVar.f2477h = string;
                            c0018a.c(90, string);
                            if (cVar.f2477h.indexOf("/") > 0) {
                                int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                                cVar.f2478i = resourceId3;
                                c0018a.b(89, resourceId3);
                                c0018a.b(88, -2);
                            } else {
                                c0018a.b(88, -1);
                            }
                        } else {
                            c0018a.b(88, typedArrayObtainStyledAttributes.getInteger(index, cVar.f2478i));
                        }
                        break;
                    case 87:
                        str = str2;
                        Log.w("ConstraintSet", "unused attribute 0x" + Integer.toHexString(index) + "   " + sparseIntArray.get(index));
                        break;
                    case 93:
                        str = str2;
                        c0018a.b(93, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.L));
                        break;
                    case 94:
                        str = str2;
                        c0018a.b(94, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, c0019b.S));
                        break;
                    case 95:
                        str = str2;
                        g(c0018a, typedArrayObtainStyledAttributes, index, 0);
                        break;
                    case 96:
                        str = str2;
                        g(c0018a, typedArrayObtainStyledAttributes, index, 1);
                        break;
                    case 97:
                        str = str2;
                        c0018a.b(97, typedArrayObtainStyledAttributes.getInt(index, c0019b.o0));
                        break;
                    case 98:
                        str = str2;
                        int i15 = MotionLayout.F;
                        if (typedArrayObtainStyledAttributes.peekValue(index).type == 3) {
                            typedArrayObtainStyledAttributes.getString(index);
                        } else {
                            aVar.f2414a = typedArrayObtainStyledAttributes.getResourceId(index, aVar.f2414a);
                        }
                        break;
                    case 99:
                        str = str2;
                        c0018a.d(99, typedArrayObtainStyledAttributes.getBoolean(index, c0019b.f2444g));
                        break;
                }
                i11 = i13 + 1;
                indexCount = i12;
                str2 = str;
            }
        } else {
            int i16 = 0;
            for (int indexCount2 = typedArrayObtainStyledAttributes.getIndexCount(); i16 < indexCount2; indexCount2 = i10) {
                int index2 = typedArrayObtainStyledAttributes.getIndex(i16);
                if (index2 != 1 && 23 != index2) {
                    if (24 != index2) {
                        cVar.getClass();
                        c0019b.getClass();
                        eVar.getClass();
                    }
                }
                switch (sparseIntArray.get(index2)) {
                    case 1:
                        i10 = indexCount2;
                        c0019b.f2460p = f(typedArrayObtainStyledAttributes, index2, c0019b.f2460p);
                        continue;
                        i16++;
                        break;
                    case 2:
                        i10 = indexCount2;
                        c0019b.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.I);
                        continue;
                        i16++;
                        break;
                    case 3:
                        i10 = indexCount2;
                        c0019b.f2459o = f(typedArrayObtainStyledAttributes, index2, c0019b.f2459o);
                        continue;
                        i16++;
                        break;
                    case 4:
                        i10 = indexCount2;
                        c0019b.f2457n = f(typedArrayObtainStyledAttributes, index2, c0019b.f2457n);
                        continue;
                        i16++;
                        break;
                    case 5:
                        i10 = indexCount2;
                        c0019b.f2468y = typedArrayObtainStyledAttributes.getString(index2);
                        continue;
                        i16++;
                        break;
                    case 6:
                        i10 = indexCount2;
                        c0019b.C = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, c0019b.C);
                        continue;
                        i16++;
                        break;
                    case 7:
                        i10 = indexCount2;
                        c0019b.D = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, c0019b.D);
                        continue;
                        i16++;
                        break;
                    case 8:
                        i10 = indexCount2;
                        c0019b.J = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.J);
                        continue;
                        i16++;
                        break;
                    case 9:
                        i10 = indexCount2;
                        c0019b.f2465v = f(typedArrayObtainStyledAttributes, index2, c0019b.f2465v);
                        continue;
                        i16++;
                        break;
                    case 10:
                        i10 = indexCount2;
                        c0019b.u = f(typedArrayObtainStyledAttributes, index2, c0019b.u);
                        continue;
                        i16++;
                        break;
                    case 11:
                        i10 = indexCount2;
                        c0019b.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.P);
                        continue;
                        i16++;
                        break;
                    case 12:
                        i10 = indexCount2;
                        c0019b.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.Q);
                        continue;
                        i16++;
                        break;
                    case 13:
                        i10 = indexCount2;
                        c0019b.M = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.M);
                        continue;
                        i16++;
                        break;
                    case 14:
                        i10 = indexCount2;
                        c0019b.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.O);
                        continue;
                        i16++;
                        break;
                    case 15:
                        i10 = indexCount2;
                        c0019b.R = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.R);
                        continue;
                        i16++;
                        break;
                    case 16:
                        i10 = indexCount2;
                        c0019b.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.N);
                        continue;
                        i16++;
                        break;
                    case 17:
                        i10 = indexCount2;
                        c0019b.f2438d = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, c0019b.f2438d);
                        continue;
                        i16++;
                        break;
                    case 18:
                        i10 = indexCount2;
                        c0019b.f2440e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, c0019b.f2440e);
                        continue;
                        i16++;
                        break;
                    case 19:
                        i10 = indexCount2;
                        c0019b.f2442f = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.f2442f);
                        continue;
                        i16++;
                        break;
                    case 20:
                        i10 = indexCount2;
                        c0019b.f2466w = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.f2466w);
                        continue;
                        i16++;
                        break;
                    case 21:
                        i10 = indexCount2;
                        c0019b.f2436c = typedArrayObtainStyledAttributes.getLayoutDimension(index2, c0019b.f2436c);
                        continue;
                        i16++;
                        break;
                    case 22:
                        i10 = indexCount2;
                        int i17 = typedArrayObtainStyledAttributes.getInt(index2, dVar.f2479a);
                        dVar.f2479a = i17;
                        dVar.f2479a = iArr[i17];
                        continue;
                        i16++;
                        break;
                    case 23:
                        i10 = indexCount2;
                        c0019b.f2434b = typedArrayObtainStyledAttributes.getLayoutDimension(index2, c0019b.f2434b);
                        continue;
                        i16++;
                        break;
                    case 24:
                        i10 = indexCount2;
                        c0019b.F = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.F);
                        continue;
                        i16++;
                        break;
                    case 25:
                        i10 = indexCount2;
                        c0019b.f2446h = f(typedArrayObtainStyledAttributes, index2, c0019b.f2446h);
                        continue;
                        i16++;
                        break;
                    case 26:
                        i10 = indexCount2;
                        c0019b.f2448i = f(typedArrayObtainStyledAttributes, index2, c0019b.f2448i);
                        continue;
                        i16++;
                        break;
                    case 27:
                        i10 = indexCount2;
                        c0019b.E = typedArrayObtainStyledAttributes.getInt(index2, c0019b.E);
                        continue;
                        i16++;
                        break;
                    case 28:
                        i10 = indexCount2;
                        c0019b.G = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.G);
                        continue;
                        i16++;
                        break;
                    case 29:
                        i10 = indexCount2;
                        c0019b.j = f(typedArrayObtainStyledAttributes, index2, c0019b.j);
                        continue;
                        i16++;
                        break;
                    case 30:
                        i10 = indexCount2;
                        c0019b.f2451k = f(typedArrayObtainStyledAttributes, index2, c0019b.f2451k);
                        continue;
                        i16++;
                        break;
                    case 31:
                        i10 = indexCount2;
                        c0019b.K = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.K);
                        continue;
                        i16++;
                        break;
                    case 32:
                        i10 = indexCount2;
                        c0019b.f2463s = f(typedArrayObtainStyledAttributes, index2, c0019b.f2463s);
                        continue;
                        i16++;
                        break;
                    case 33:
                        i10 = indexCount2;
                        c0019b.f2464t = f(typedArrayObtainStyledAttributes, index2, c0019b.f2464t);
                        continue;
                        i16++;
                        break;
                    case 34:
                        i10 = indexCount2;
                        c0019b.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.H);
                        continue;
                        i16++;
                        break;
                    case 35:
                        i10 = indexCount2;
                        c0019b.f2455m = f(typedArrayObtainStyledAttributes, index2, c0019b.f2455m);
                        continue;
                        i16++;
                        break;
                    case 36:
                        i10 = indexCount2;
                        c0019b.f2453l = f(typedArrayObtainStyledAttributes, index2, c0019b.f2453l);
                        continue;
                        i16++;
                        break;
                    case 37:
                        i10 = indexCount2;
                        c0019b.f2467x = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.f2467x);
                        continue;
                        i16++;
                        break;
                    case 38:
                        i10 = indexCount2;
                        aVar.f2414a = typedArrayObtainStyledAttributes.getResourceId(index2, aVar.f2414a);
                        continue;
                        i16++;
                        break;
                    case 39:
                        i10 = indexCount2;
                        c0019b.U = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.U);
                        continue;
                        i16++;
                        break;
                    case 40:
                        i10 = indexCount2;
                        c0019b.T = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.T);
                        continue;
                        i16++;
                        break;
                    case 41:
                        i10 = indexCount2;
                        c0019b.V = typedArrayObtainStyledAttributes.getInt(index2, c0019b.V);
                        continue;
                        i16++;
                        break;
                    case 42:
                        i10 = indexCount2;
                        c0019b.W = typedArrayObtainStyledAttributes.getInt(index2, c0019b.W);
                        continue;
                        i16++;
                        break;
                    case 43:
                        i10 = indexCount2;
                        dVar.f2481c = typedArrayObtainStyledAttributes.getFloat(index2, dVar.f2481c);
                        continue;
                        i16++;
                        break;
                    case 44:
                        i10 = indexCount2;
                        eVar.f2494l = true;
                        eVar.f2495m = typedArrayObtainStyledAttributes.getDimension(index2, eVar.f2495m);
                        continue;
                        i16++;
                        break;
                    case 45:
                        i10 = indexCount2;
                        eVar.f2485b = typedArrayObtainStyledAttributes.getFloat(index2, eVar.f2485b);
                        continue;
                        i16++;
                        break;
                    case 46:
                        i10 = indexCount2;
                        eVar.f2486c = typedArrayObtainStyledAttributes.getFloat(index2, eVar.f2486c);
                        continue;
                        i16++;
                        break;
                    case 47:
                        i10 = indexCount2;
                        eVar.f2487d = typedArrayObtainStyledAttributes.getFloat(index2, eVar.f2487d);
                        continue;
                        i16++;
                        break;
                    case 48:
                        i10 = indexCount2;
                        eVar.f2488e = typedArrayObtainStyledAttributes.getFloat(index2, eVar.f2488e);
                        continue;
                        i16++;
                        break;
                    case 49:
                        i10 = indexCount2;
                        eVar.f2489f = typedArrayObtainStyledAttributes.getDimension(index2, eVar.f2489f);
                        continue;
                        i16++;
                        break;
                    case 50:
                        i10 = indexCount2;
                        eVar.f2490g = typedArrayObtainStyledAttributes.getDimension(index2, eVar.f2490g);
                        continue;
                        i16++;
                        break;
                    case 51:
                        i10 = indexCount2;
                        eVar.f2492i = typedArrayObtainStyledAttributes.getDimension(index2, eVar.f2492i);
                        continue;
                        i16++;
                        break;
                    case 52:
                        i10 = indexCount2;
                        eVar.j = typedArrayObtainStyledAttributes.getDimension(index2, eVar.j);
                        continue;
                        i16++;
                        break;
                    case 53:
                        i10 = indexCount2;
                        eVar.f2493k = typedArrayObtainStyledAttributes.getDimension(index2, eVar.f2493k);
                        continue;
                        i16++;
                        break;
                    case 54:
                        i10 = indexCount2;
                        c0019b.X = typedArrayObtainStyledAttributes.getInt(index2, c0019b.X);
                        continue;
                        i16++;
                        break;
                    case 55:
                        i10 = indexCount2;
                        c0019b.Y = typedArrayObtainStyledAttributes.getInt(index2, c0019b.Y);
                        continue;
                        i16++;
                        break;
                    case 56:
                        i10 = indexCount2;
                        c0019b.Z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.Z);
                        continue;
                        i16++;
                        break;
                    case 57:
                        i10 = indexCount2;
                        c0019b.f2433a0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.f2433a0);
                        continue;
                        i16++;
                        break;
                    case 58:
                        i10 = indexCount2;
                        c0019b.f2435b0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.f2435b0);
                        continue;
                        i16++;
                        break;
                    case 59:
                        i10 = indexCount2;
                        c0019b.f2437c0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.f2437c0);
                        continue;
                        i16++;
                        break;
                    case 60:
                        i10 = indexCount2;
                        eVar.f2484a = typedArrayObtainStyledAttributes.getFloat(index2, eVar.f2484a);
                        continue;
                        i16++;
                        break;
                    case 61:
                        i10 = indexCount2;
                        c0019b.f2469z = f(typedArrayObtainStyledAttributes, index2, c0019b.f2469z);
                        continue;
                        i16++;
                        break;
                    case 62:
                        i10 = indexCount2;
                        c0019b.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.A);
                        continue;
                        i16++;
                        break;
                    case 63:
                        i10 = indexCount2;
                        c0019b.B = typedArrayObtainStyledAttributes.getFloat(index2, c0019b.B);
                        continue;
                        i16++;
                        break;
                    case 64:
                        i10 = indexCount2;
                        cVar.f2470a = f(typedArrayObtainStyledAttributes, index2, cVar.f2470a);
                        continue;
                        i16++;
                        break;
                    case 65:
                        i10 = indexCount2;
                        if (typedArrayObtainStyledAttributes.peekValue(index2).type == 3) {
                            typedArrayObtainStyledAttributes.getString(index2);
                            cVar.getClass();
                        } else {
                            String str3 = strArr[typedArrayObtainStyledAttributes.getInteger(index2, 0)];
                            cVar.getClass();
                        }
                        i16++;
                        break;
                    case 66:
                        i10 = indexCount2;
                        typedArrayObtainStyledAttributes.getInt(index2, 0);
                        cVar.getClass();
                        break;
                    case 67:
                        i10 = indexCount2;
                        cVar.f2474e = typedArrayObtainStyledAttributes.getFloat(index2, cVar.f2474e);
                        break;
                    case 68:
                        i10 = indexCount2;
                        dVar.f2482d = typedArrayObtainStyledAttributes.getFloat(index2, dVar.f2482d);
                        break;
                    case 69:
                        i10 = indexCount2;
                        c0019b.f2439d0 = typedArrayObtainStyledAttributes.getFloat(index2, 1.0f);
                        break;
                    case 70:
                        i10 = indexCount2;
                        c0019b.f2441e0 = typedArrayObtainStyledAttributes.getFloat(index2, 1.0f);
                        break;
                    case 71:
                        i10 = indexCount2;
                        Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                        break;
                    case 72:
                        i10 = indexCount2;
                        c0019b.f2443f0 = typedArrayObtainStyledAttributes.getInt(index2, c0019b.f2443f0);
                        break;
                    case 73:
                        i10 = indexCount2;
                        c0019b.f2445g0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.f2445g0);
                        break;
                    case 74:
                        i10 = indexCount2;
                        c0019b.f2450j0 = typedArrayObtainStyledAttributes.getString(index2);
                        break;
                    case 75:
                        i10 = indexCount2;
                        c0019b.f2458n0 = typedArrayObtainStyledAttributes.getBoolean(index2, c0019b.f2458n0);
                        break;
                    case 76:
                        i10 = indexCount2;
                        cVar.f2472c = typedArrayObtainStyledAttributes.getInt(index2, cVar.f2472c);
                        break;
                    case 77:
                        i10 = indexCount2;
                        c0019b.f2452k0 = typedArrayObtainStyledAttributes.getString(index2);
                        break;
                    case 78:
                        i10 = indexCount2;
                        dVar.f2480b = typedArrayObtainStyledAttributes.getInt(index2, dVar.f2480b);
                        break;
                    case 79:
                        i10 = indexCount2;
                        cVar.f2473d = typedArrayObtainStyledAttributes.getFloat(index2, cVar.f2473d);
                        break;
                    case 80:
                        i10 = indexCount2;
                        c0019b.f2454l0 = typedArrayObtainStyledAttributes.getBoolean(index2, c0019b.f2454l0);
                        break;
                    case 81:
                        i10 = indexCount2;
                        c0019b.f2456m0 = typedArrayObtainStyledAttributes.getBoolean(index2, c0019b.f2456m0);
                        break;
                    case 82:
                        i10 = indexCount2;
                        cVar.f2471b = typedArrayObtainStyledAttributes.getInteger(index2, cVar.f2471b);
                        break;
                    case 83:
                        i10 = indexCount2;
                        eVar.f2491h = f(typedArrayObtainStyledAttributes, index2, eVar.f2491h);
                        break;
                    case 84:
                        i10 = indexCount2;
                        cVar.f2476g = typedArrayObtainStyledAttributes.getInteger(index2, cVar.f2476g);
                        break;
                    case 85:
                        i10 = indexCount2;
                        cVar.f2475f = typedArrayObtainStyledAttributes.getFloat(index2, cVar.f2475f);
                        break;
                    case 86:
                        i10 = indexCount2;
                        int i18 = typedArrayObtainStyledAttributes.peekValue(index2).type;
                        if (i18 == 1) {
                            cVar.f2478i = typedArrayObtainStyledAttributes.getResourceId(index2, -1);
                        } else if (i18 == 3) {
                            String string2 = typedArrayObtainStyledAttributes.getString(index2);
                            cVar.f2477h = string2;
                            if (string2.indexOf("/") > 0) {
                                cVar.f2478i = typedArrayObtainStyledAttributes.getResourceId(index2, -1);
                            }
                        } else {
                            typedArrayObtainStyledAttributes.getInteger(index2, cVar.f2478i);
                        }
                        break;
                    case 87:
                        i10 = indexCount2;
                        Log.w("ConstraintSet", "unused attribute 0x" + Integer.toHexString(index2) + "   " + sparseIntArray.get(index2));
                        break;
                    case 88:
                    case 89:
                    case 90:
                    default:
                        i10 = indexCount2;
                        Log.w("ConstraintSet", "Unknown attribute 0x" + Integer.toHexString(index2) + "   " + sparseIntArray.get(index2));
                        break;
                    case 91:
                        i10 = indexCount2;
                        c0019b.f2461q = f(typedArrayObtainStyledAttributes, index2, c0019b.f2461q);
                        break;
                    case 92:
                        i10 = indexCount2;
                        c0019b.f2462r = f(typedArrayObtainStyledAttributes, index2, c0019b.f2462r);
                        break;
                    case 93:
                        i10 = indexCount2;
                        c0019b.L = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.L);
                        break;
                    case 94:
                        i10 = indexCount2;
                        c0019b.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, c0019b.S);
                        break;
                    case 95:
                        i10 = indexCount2;
                        g(c0019b, typedArrayObtainStyledAttributes, index2, 0);
                        break;
                    case 96:
                        i10 = indexCount2;
                        g(c0019b, typedArrayObtainStyledAttributes, index2, 1);
                        break;
                    case 97:
                        i10 = indexCount2;
                        c0019b.o0 = typedArrayObtainStyledAttributes.getInt(index2, c0019b.o0);
                        break;
                }
                i16++;
            }
            if (c0019b.f2450j0 != null) {
                c0019b.f2449i0 = null;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    public static int f(TypedArray typedArray, int i10, int i11) {
        int resourceId = typedArray.getResourceId(i10, i11);
        return resourceId == -1 ? typedArray.getInt(i10, -1) : resourceId;
    }

    /* JADX WARN: Code duplicated, block: B:123:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:20:0x0035  */
    /* JADX WARN: Code duplicated, block: B:22:0x0039  */
    /* JADX WARN: Code duplicated, block: B:24:0x003e  */
    /* JADX WARN: Code duplicated, block: B:26:0x0043  */
    /* JADX WARN: Code duplicated, block: B:28:0x0047  */
    /* JADX WARN: Code duplicated, block: B:30:0x004b  */
    /* JADX WARN: Code duplicated, block: B:32:0x0050  */
    /* JADX WARN: Code duplicated, block: B:34:0x0055  */
    /* JADX WARN: Code duplicated, block: B:36:0x0059  */
    /* JADX WARN: Code duplicated, block: B:38:0x005d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0066  */
    public static void g(Object obj, TypedArray typedArray, int i10, int i11) {
        int dimensionPixelSize;
        a.C0018a c0018a;
        C0019b c0019b;
        ConstraintLayout.a aVar;
        if (obj == null) {
            return;
        }
        int i12 = typedArray.peekValue(i10).type;
        boolean z10 = true;
        int i13 = 0;
        if (i12 != 3) {
            if (i12 != 5) {
                dimensionPixelSize = typedArray.getInt(i10, 0);
                if (dimensionPixelSize != -4) {
                    if (dimensionPixelSize != -3 && (dimensionPixelSize == -2 || dimensionPixelSize == -1)) {
                    }
                    z10 = false;
                } else {
                    i13 = -2;
                }
                if (obj instanceof ConstraintLayout.a) {
                    aVar = (ConstraintLayout.a) obj;
                    if (i11 == 0) {
                        ((ViewGroup.MarginLayoutParams) aVar).width = i13;
                        aVar.W = z10;
                        return;
                    } else {
                        ((ViewGroup.MarginLayoutParams) aVar).height = i13;
                        aVar.X = z10;
                        return;
                    }
                }
                if (obj instanceof C0019b) {
                    c0019b = (C0019b) obj;
                    if (i11 == 0) {
                        c0019b.f2434b = i13;
                        c0019b.f2454l0 = z10;
                        return;
                    } else {
                        c0019b.f2436c = i13;
                        c0019b.f2456m0 = z10;
                        return;
                    }
                }
                if (obj instanceof a.C0018a) {
                    c0018a = (a.C0018a) obj;
                    if (i11 == 0) {
                        c0018a.b(23, i13);
                        c0018a.d(80, z10);
                        return;
                    } else {
                        c0018a.b(21, i13);
                        c0018a.d(81, z10);
                        return;
                    }
                }
                return;
            }
            dimensionPixelSize = typedArray.getDimensionPixelSize(i10, 0);
            i13 = dimensionPixelSize;
            z10 = false;
            if (obj instanceof ConstraintLayout.a) {
                aVar = (ConstraintLayout.a) obj;
                if (i11 == 0) {
                    ((ViewGroup.MarginLayoutParams) aVar).width = i13;
                    aVar.W = z10;
                    return;
                } else {
                    ((ViewGroup.MarginLayoutParams) aVar).height = i13;
                    aVar.X = z10;
                    return;
                }
            }
            if (obj instanceof C0019b) {
                c0019b = (C0019b) obj;
                if (i11 == 0) {
                    c0019b.f2434b = i13;
                    c0019b.f2454l0 = z10;
                    return;
                } else {
                    c0019b.f2436c = i13;
                    c0019b.f2456m0 = z10;
                    return;
                }
            }
            if (obj instanceof a.C0018a) {
                c0018a = (a.C0018a) obj;
                if (i11 == 0) {
                    c0018a.b(23, i13);
                    c0018a.d(80, z10);
                    return;
                } else {
                    c0018a.b(21, i13);
                    c0018a.d(81, z10);
                    return;
                }
            }
            return;
        }
        String string = typedArray.getString(i10);
        if (string == null) {
            return;
        }
        int iIndexOf = string.indexOf(61);
        int length = string.length();
        if (iIndexOf <= 0 || iIndexOf >= length - 1) {
            return;
        }
        String strSubstring = string.substring(0, iIndexOf);
        String strSubstring2 = string.substring(iIndexOf + 1);
        if (strSubstring2.length() > 0) {
            String strTrim = strSubstring.trim();
            String strTrim2 = strSubstring2.trim();
            if ("ratio".equalsIgnoreCase(strTrim)) {
                if (obj instanceof ConstraintLayout.a) {
                    ConstraintLayout.a aVar2 = (ConstraintLayout.a) obj;
                    if (i11 == 0) {
                        ((ViewGroup.MarginLayoutParams) aVar2).width = 0;
                    } else {
                        ((ViewGroup.MarginLayoutParams) aVar2).height = 0;
                    }
                    h(aVar2, strTrim2);
                    return;
                }
                if (obj instanceof C0019b) {
                    ((C0019b) obj).f2468y = strTrim2;
                    return;
                } else {
                    if (obj instanceof a.C0018a) {
                        ((a.C0018a) obj).c(5, strTrim2);
                        return;
                    }
                    return;
                }
            }
            try {
                if ("weight".equalsIgnoreCase(strTrim)) {
                    float f10 = Float.parseFloat(strTrim2);
                    if (obj instanceof ConstraintLayout.a) {
                        ConstraintLayout.a aVar3 = (ConstraintLayout.a) obj;
                        if (i11 == 0) {
                            ((ViewGroup.MarginLayoutParams) aVar3).width = 0;
                            aVar3.H = f10;
                            return;
                        } else {
                            ((ViewGroup.MarginLayoutParams) aVar3).height = 0;
                            aVar3.I = f10;
                            return;
                        }
                    }
                    if (obj instanceof C0019b) {
                        C0019b c0019b2 = (C0019b) obj;
                        if (i11 == 0) {
                            c0019b2.f2434b = 0;
                            c0019b2.U = f10;
                            return;
                        } else {
                            c0019b2.f2436c = 0;
                            c0019b2.T = f10;
                            return;
                        }
                    }
                    if (obj instanceof a.C0018a) {
                        a.C0018a c0018a2 = (a.C0018a) obj;
                        if (i11 == 0) {
                            c0018a2.b(23, 0);
                            c0018a2.a(39, f10);
                            return;
                        } else {
                            c0018a2.b(21, 0);
                            c0018a2.a(40, f10);
                            return;
                        }
                    }
                    return;
                }
                if ("parent".equalsIgnoreCase(strTrim)) {
                    float fMax = Math.max(0.0f, Math.min(1.0f, Float.parseFloat(strTrim2)));
                    if (obj instanceof ConstraintLayout.a) {
                        ConstraintLayout.a aVar4 = (ConstraintLayout.a) obj;
                        if (i11 == 0) {
                            ((ViewGroup.MarginLayoutParams) aVar4).width = 0;
                            aVar4.R = fMax;
                            aVar4.L = 2;
                            return;
                        } else {
                            ((ViewGroup.MarginLayoutParams) aVar4).height = 0;
                            aVar4.S = fMax;
                            aVar4.M = 2;
                            return;
                        }
                    }
                    if (obj instanceof C0019b) {
                        C0019b c0019b3 = (C0019b) obj;
                        if (i11 == 0) {
                            c0019b3.f2434b = 0;
                            c0019b3.f2439d0 = fMax;
                            c0019b3.X = 2;
                            return;
                        } else {
                            c0019b3.f2436c = 0;
                            c0019b3.f2441e0 = fMax;
                            c0019b3.Y = 2;
                            return;
                        }
                    }
                    if (obj instanceof a.C0018a) {
                        a.C0018a c0018a3 = (a.C0018a) obj;
                        if (i11 == 0) {
                            c0018a3.b(23, 0);
                            c0018a3.b(54, 2);
                        } else {
                            c0018a3.b(21, 0);
                            c0018a3.b(55, 2);
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
    }

    public static void h(ConstraintLayout.a aVar, String str) {
        if (str != null) {
            int length = str.length();
            int iIndexOf = str.indexOf(44);
            int i10 = 0;
            int i11 = -1;
            if (iIndexOf > 0 && iIndexOf < length - 1) {
                String strSubstring = str.substring(0, iIndexOf);
                if (!strSubstring.equalsIgnoreCase("W")) {
                    i10 = strSubstring.equalsIgnoreCase("H") ? 1 : -1;
                }
                i11 = i10;
                i10 = iIndexOf + 1;
            }
            int iIndexOf2 = str.indexOf(58);
            try {
                if (iIndexOf2 < 0 || iIndexOf2 >= length - 1) {
                    String strSubstring2 = str.substring(i10);
                    if (strSubstring2.length() > 0) {
                        Float.parseFloat(strSubstring2);
                    }
                } else {
                    String strSubstring3 = str.substring(i10, iIndexOf2);
                    String strSubstring4 = str.substring(iIndexOf2 + 1);
                    if (strSubstring3.length() > 0 && strSubstring4.length() > 0) {
                        float f10 = Float.parseFloat(strSubstring3);
                        float f11 = Float.parseFloat(strSubstring4);
                        if (f10 > 0.0f && f11 > 0.0f) {
                            if (i11 == 1) {
                                Math.abs(f11 / f10);
                            } else {
                                Math.abs(f10 / f11);
                            }
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
        aVar.G = str;
    }

    public final void a(ConstraintLayout constraintLayout) {
        HashSet hashSet;
        int i10;
        HashMap<String, androidx.constraintlayout.widget.a> map;
        String resourceEntryName;
        b bVar = this;
        int childCount = constraintLayout.getChildCount();
        HashMap<Integer, a> map2 = bVar.f2413c;
        HashSet<Integer> hashSet2 = new HashSet(map2.keySet());
        int i11 = 0;
        while (i11 < childCount) {
            View childAt = constraintLayout.getChildAt(i11);
            int id2 = childAt.getId();
            if (!map2.containsKey(Integer.valueOf(id2))) {
                StringBuilder sb2 = new StringBuilder("id unknown ");
                try {
                    resourceEntryName = childAt.getContext().getResources().getResourceEntryName(childAt.getId());
                } catch (Exception unused) {
                    resourceEntryName = "UNKNOWN";
                }
                sb2.append(resourceEntryName);
                Log.w("ConstraintSet", sb2.toString());
            } else {
                if (bVar.f2412b && id2 == -1) {
                    throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
                }
                if (id2 != -1) {
                    if (map2.containsKey(Integer.valueOf(id2))) {
                        hashSet2.remove(Integer.valueOf(id2));
                        a aVar = map2.get(Integer.valueOf(id2));
                        if (aVar != null) {
                            d dVar = aVar.f2415b;
                            C0019b c0019b = aVar.f2417d;
                            e eVar = aVar.f2418e;
                            if (childAt instanceof Barrier) {
                                c0019b.f2447h0 = 1;
                                Barrier barrier = (Barrier) childAt;
                                barrier.setId(id2);
                                barrier.setType(c0019b.f2443f0);
                                barrier.setMargin(c0019b.f2445g0);
                                barrier.setAllowsGoneWidget(c0019b.f2458n0);
                                int[] iArr = c0019b.f2449i0;
                                if (iArr != null) {
                                    barrier.setReferencedIds(iArr);
                                } else {
                                    String str = c0019b.f2450j0;
                                    if (str != null) {
                                        int[] iArrC = c(barrier, str);
                                        c0019b.f2449i0 = iArrC;
                                        barrier.setReferencedIds(iArrC);
                                    }
                                }
                            }
                            ConstraintLayout.a aVar2 = (ConstraintLayout.a) childAt.getLayoutParams();
                            aVar2.a();
                            aVar.a(aVar2);
                            HashMap<String, androidx.constraintlayout.widget.a> map3 = aVar.f2419f;
                            Class<?> cls = childAt.getClass();
                            for (String str2 : map3.keySet()) {
                                androidx.constraintlayout.widget.a aVar3 = map3.get(str2);
                                HashSet hashSet3 = hashSet2;
                                String strE = !aVar3.f2391a ? y.e("set", str2) : str2;
                                int i12 = i11;
                                try {
                                    int iOrdinal = aVar3.f2393c.ordinal();
                                    Class<?> cls2 = Float.TYPE;
                                    Class<?> cls3 = Integer.TYPE;
                                    switch (iOrdinal) {
                                        case 0:
                                            map = map3;
                                            cls.getMethod(strE, cls3).invoke(childAt, Integer.valueOf(aVar3.f2394d));
                                            break;
                                        case 1:
                                            map = map3;
                                            cls.getMethod(strE, cls2).invoke(childAt, Float.valueOf(aVar3.f2395e));
                                            break;
                                        case 2:
                                            map = map3;
                                            cls.getMethod(strE, cls3).invoke(childAt, Integer.valueOf(aVar3.f2398h));
                                            break;
                                        case 3:
                                            map = map3;
                                            Method method = cls.getMethod(strE, Drawable.class);
                                            ColorDrawable colorDrawable = new ColorDrawable();
                                            colorDrawable.setColor(aVar3.f2398h);
                                            method.invoke(childAt, colorDrawable);
                                            break;
                                        case 4:
                                            map = map3;
                                            cls.getMethod(strE, CharSequence.class).invoke(childAt, aVar3.f2396f);
                                            break;
                                        case 5:
                                            map = map3;
                                            cls.getMethod(strE, Boolean.TYPE).invoke(childAt, Boolean.valueOf(aVar3.f2397g));
                                            break;
                                        case 6:
                                            map = map3;
                                            cls.getMethod(strE, cls2).invoke(childAt, Float.valueOf(aVar3.f2395e));
                                            break;
                                        case 7:
                                            map = map3;
                                            try {
                                                cls.getMethod(strE, cls3).invoke(childAt, Integer.valueOf(aVar3.f2394d));
                                            } catch (IllegalAccessException e10) {
                                                e = e10;
                                                StringBuilder sbB = r.b(" Custom Attribute \"", str2, "\" not found on ");
                                                sbB.append(cls.getName());
                                                Log.e("TransitionLayout", sbB.toString(), e);
                                            } catch (NoSuchMethodException e11) {
                                                e = e11;
                                                Log.e("TransitionLayout", cls.getName() + " must have a method " + strE, e);
                                            } catch (InvocationTargetException e12) {
                                                e = e12;
                                                StringBuilder sbB2 = r.b(" Custom Attribute \"", str2, "\" not found on ");
                                                sbB2.append(cls.getName());
                                                Log.e("TransitionLayout", sbB2.toString(), e);
                                            }
                                            break;
                                        default:
                                            map = map3;
                                            break;
                                    }
                                } catch (IllegalAccessException e13) {
                                    e = e13;
                                    map = map3;
                                } catch (NoSuchMethodException e14) {
                                    e = e14;
                                    map = map3;
                                } catch (InvocationTargetException e15) {
                                    e = e15;
                                    map = map3;
                                }
                                hashSet2 = hashSet3;
                                i11 = i12;
                                map3 = map;
                            }
                            hashSet = hashSet2;
                            i10 = i11;
                            childAt.setLayoutParams(aVar2);
                            if (dVar.f2480b == 0) {
                                childAt.setVisibility(dVar.f2479a);
                            }
                            childAt.setAlpha(dVar.f2481c);
                            childAt.setRotation(eVar.f2484a);
                            childAt.setRotationX(eVar.f2485b);
                            childAt.setRotationY(eVar.f2486c);
                            childAt.setScaleX(eVar.f2487d);
                            childAt.setScaleY(eVar.f2488e);
                            if (eVar.f2491h != -1) {
                                View viewFindViewById = ((View) childAt.getParent()).findViewById(eVar.f2491h);
                                if (viewFindViewById != null) {
                                    float bottom = (viewFindViewById.getBottom() + viewFindViewById.getTop()) / 2.0f;
                                    float right = (viewFindViewById.getRight() + viewFindViewById.getLeft()) / 2.0f;
                                    if (childAt.getRight() - childAt.getLeft() > 0 && childAt.getBottom() - childAt.getTop() > 0) {
                                        float left = right - childAt.getLeft();
                                        float top = bottom - childAt.getTop();
                                        childAt.setPivotX(left);
                                        childAt.setPivotY(top);
                                    }
                                }
                            } else {
                                if (!Float.isNaN(eVar.f2489f)) {
                                    childAt.setPivotX(eVar.f2489f);
                                }
                                if (!Float.isNaN(eVar.f2490g)) {
                                    childAt.setPivotY(eVar.f2490g);
                                }
                            }
                            childAt.setTranslationX(eVar.f2492i);
                            childAt.setTranslationY(eVar.j);
                            childAt.setTranslationZ(eVar.f2493k);
                            if (eVar.f2494l) {
                                childAt.setElevation(eVar.f2495m);
                            }
                        }
                    } else {
                        hashSet = hashSet2;
                        i10 = i11;
                        Log.v("ConstraintSet", "WARNING NO CONSTRAINTS for view " + id2);
                    }
                }
                i11 = i10 + 1;
                bVar = this;
                hashSet2 = hashSet;
            }
            hashSet = hashSet2;
            i10 = i11;
            i11 = i10 + 1;
            bVar = this;
            hashSet2 = hashSet;
        }
        for (Integer num : hashSet2) {
            a aVar4 = map2.get(num);
            if (aVar4 != null) {
                C0019b c0019b2 = aVar4.f2417d;
                if (c0019b2.f2447h0 == 1) {
                    Barrier barrier2 = new Barrier(constraintLayout.getContext());
                    barrier2.setId(num.intValue());
                    int[] iArr2 = c0019b2.f2449i0;
                    if (iArr2 != null) {
                        barrier2.setReferencedIds(iArr2);
                    } else {
                        String str3 = c0019b2.f2450j0;
                        if (str3 != null) {
                            int[] iArrC2 = c(barrier2, str3);
                            c0019b2.f2449i0 = iArrC2;
                            barrier2.setReferencedIds(iArrC2);
                        }
                    }
                    barrier2.setType(c0019b2.f2443f0);
                    barrier2.setMargin(c0019b2.f2445g0);
                    androidx.constraintlayout.widget.c cVar = ConstraintLayout.f2311p;
                    ConstraintLayout.a aVar5 = new ConstraintLayout.a(-2, -2);
                    barrier2.m();
                    aVar4.a(aVar5);
                    constraintLayout.addView(barrier2, aVar5);
                }
                if (c0019b2.f2432a) {
                    View guideline = new Guideline(constraintLayout.getContext());
                    guideline.setId(num.intValue());
                    androidx.constraintlayout.widget.c cVar2 = ConstraintLayout.f2311p;
                    ConstraintLayout.a aVar6 = new ConstraintLayout.a(-2, -2);
                    aVar4.a(aVar6);
                    constraintLayout.addView(guideline, aVar6);
                }
            }
        }
        for (int i13 = 0; i13 < childCount; i13++) {
            View childAt2 = constraintLayout.getChildAt(i13);
            if (childAt2 instanceof ConstraintHelper) {
                ((ConstraintHelper) childAt2).f(constraintLayout);
            }
        }
    }

    public final void b(ConstraintLayout constraintLayout) {
        int i10;
        HashMap<Integer, a> map;
        int i11;
        b bVar = this;
        int childCount = constraintLayout.getChildCount();
        HashMap<Integer, a> map2 = bVar.f2413c;
        map2.clear();
        int i12 = 0;
        while (i12 < childCount) {
            View childAt = constraintLayout.getChildAt(i12);
            ConstraintLayout.a aVar = (ConstraintLayout.a) childAt.getLayoutParams();
            int id2 = childAt.getId();
            if (bVar.f2412b && id2 == -1) {
                throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
            }
            if (!map2.containsKey(Integer.valueOf(id2))) {
                map2.put(Integer.valueOf(id2), new a());
            }
            a aVar2 = map2.get(Integer.valueOf(id2));
            if (aVar2 == null) {
                i10 = childCount;
                map = map2;
                i11 = i12;
            } else {
                d dVar = aVar2.f2415b;
                C0019b c0019b = aVar2.f2417d;
                e eVar = aVar2.f2418e;
                i10 = childCount;
                HashMap<String, androidx.constraintlayout.widget.a> map3 = new HashMap<>();
                map = map2;
                Class<?> cls = childAt.getClass();
                i11 = i12;
                HashMap<String, androidx.constraintlayout.widget.a> map4 = bVar.f2411a;
                for (String str : map4.keySet()) {
                    androidx.constraintlayout.widget.a aVar3 = map4.get(str);
                    HashMap<String, androidx.constraintlayout.widget.a> map5 = map4;
                    try {
                        if (str.equals("BackgroundColor")) {
                            map3.put(str, new androidx.constraintlayout.widget.a(aVar3, Integer.valueOf(((ColorDrawable) childAt.getBackground()).getColor())));
                        } else {
                            map3.put(str, new androidx.constraintlayout.widget.a(aVar3, cls.getMethod("getMap" + str, null).invoke(childAt, null)));
                        }
                    } catch (IllegalAccessException e10) {
                        StringBuilder sbB = r.b(" Custom Attribute \"", str, "\" not found on ");
                        sbB.append(cls.getName());
                        Log.e("TransitionLayout", sbB.toString(), e10);
                    } catch (NoSuchMethodException e11) {
                        Log.e("TransitionLayout", cls.getName() + " must have a method " + str, e11);
                    } catch (InvocationTargetException e12) {
                        StringBuilder sbB2 = r.b(" Custom Attribute \"", str, "\" not found on ");
                        sbB2.append(cls.getName());
                        Log.e("TransitionLayout", sbB2.toString(), e12);
                    }
                    map4 = map5;
                }
                aVar2.f2419f = map3;
                aVar2.b(id2, aVar);
                dVar.f2479a = childAt.getVisibility();
                dVar.f2481c = childAt.getAlpha();
                eVar.f2484a = childAt.getRotation();
                eVar.f2485b = childAt.getRotationX();
                eVar.f2486c = childAt.getRotationY();
                eVar.f2487d = childAt.getScaleX();
                eVar.f2488e = childAt.getScaleY();
                float pivotX = childAt.getPivotX();
                float pivotY = childAt.getPivotY();
                if (pivotX != 0.0d || pivotY != 0.0d) {
                    eVar.f2489f = pivotX;
                    eVar.f2490g = pivotY;
                }
                eVar.f2492i = childAt.getTranslationX();
                eVar.j = childAt.getTranslationY();
                eVar.f2493k = childAt.getTranslationZ();
                if (eVar.f2494l) {
                    eVar.f2495m = childAt.getElevation();
                }
                if (childAt instanceof Barrier) {
                    Barrier barrier = (Barrier) childAt;
                    c0019b.f2458n0 = barrier.getAllowsGoneWidget();
                    c0019b.f2449i0 = barrier.getReferencedIds();
                    c0019b.f2443f0 = barrier.getType();
                    c0019b.f2445g0 = barrier.getMargin();
                }
            }
            i12 = i11 + 1;
            bVar = this;
            childCount = i10;
            map2 = map;
        }
    }

    public final void e(int i10, Context context) {
        XmlResourceParser xml = context.getResources().getXml(i10);
        try {
            for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                if (eventType == 2) {
                    String name = xml.getName();
                    a aVarD = d(context, Xml.asAttributeSet(xml), false);
                    if (name.equalsIgnoreCase("Guideline")) {
                        aVarD.f2417d.f2432a = true;
                    }
                    this.f2413c.put(Integer.valueOf(aVarD.f2414a), aVarD);
                }
            }
        } catch (IOException e10) {
            Log.e("ConstraintSet", "Error parsing resource: " + i10, e10);
        } catch (XmlPullParserException e11) {
            Log.e("ConstraintSet", "Error parsing resource: " + i10, e11);
        }
    }
}
