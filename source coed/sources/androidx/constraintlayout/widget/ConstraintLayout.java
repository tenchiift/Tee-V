package androidx.constraintlayout.widget;

import a0.e;
import a0.h;
import a0.i;
import a0.k;
import a0.m;
import a0.o;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import b0.j;
import b0.l;
import b0.n;
import b0.p;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.hms.framework.common.NetworkUtil;
import d0.d;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class ConstraintLayout extends ViewGroup {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static c f2311p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseArray<View> f2312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<ConstraintHelper> f2313b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f2314c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2315d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2316e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2317f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2318g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2319h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2320i;
    public androidx.constraintlayout.widget.b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public d0.a f2321k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2322l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HashMap<String, Integer> f2323m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SparseArray<h> f2324n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final b f2325o;

    public static class a extends ViewGroup.MarginLayoutParams {
        public int A;
        public int B;
        public final int C;
        public final int D;
        public float E;
        public float F;
        public String G;
        public float H;
        public float I;
        public int J;
        public int K;
        public int L;
        public int M;
        public int N;
        public int O;
        public int P;
        public int Q;
        public float R;
        public float S;
        public int T;
        public int U;
        public int V;
        public boolean W;
        public boolean X;
        public String Y;
        public int Z;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2326a;

        /* JADX INFO: renamed from: a0, reason: collision with root package name */
        public boolean f2327a0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2328b;

        /* JADX INFO: renamed from: b0, reason: collision with root package name */
        public boolean f2329b0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f2330c;

        /* JADX INFO: renamed from: c0, reason: collision with root package name */
        public boolean f2331c0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f2332d;

        /* JADX INFO: renamed from: d0, reason: collision with root package name */
        public boolean f2333d0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2334e;

        /* JADX INFO: renamed from: e0, reason: collision with root package name */
        public boolean f2335e0;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2336f;

        /* JADX INFO: renamed from: f0, reason: collision with root package name */
        public boolean f2337f0;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2338g;

        /* JADX INFO: renamed from: g0, reason: collision with root package name */
        public int f2339g0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f2340h;

        /* JADX INFO: renamed from: h0, reason: collision with root package name */
        public int f2341h0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f2342i;

        /* JADX INFO: renamed from: i0, reason: collision with root package name */
        public int f2343i0;
        public int j;

        /* JADX INFO: renamed from: j0, reason: collision with root package name */
        public int f2344j0;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f2345k;

        /* JADX INFO: renamed from: k0, reason: collision with root package name */
        public int f2346k0;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f2347l;

        /* JADX INFO: renamed from: l0, reason: collision with root package name */
        public int f2348l0;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f2349m;

        /* JADX INFO: renamed from: m0, reason: collision with root package name */
        public float f2350m0;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f2351n;

        /* JADX INFO: renamed from: n0, reason: collision with root package name */
        public int f2352n0;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f2353o;
        public int o0;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f2354p;

        /* JADX INFO: renamed from: p0, reason: collision with root package name */
        public float f2355p0;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f2356q;

        /* JADX INFO: renamed from: q0, reason: collision with root package name */
        public h f2357q0;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public float f2358r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f2359s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public int f2360t;
        public int u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f2361v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public final int f2362w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public int f2363x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public final int f2364y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f2365z;

        /* JADX INFO: renamed from: androidx.constraintlayout.widget.ConstraintLayout$a$a, reason: collision with other inner class name */
        public static class C0016a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final SparseIntArray f2366a;

            static {
                SparseIntArray sparseIntArray = new SparseIntArray();
                f2366a = sparseIntArray;
                sparseIntArray.append(98, 64);
                sparseIntArray.append(75, 65);
                sparseIntArray.append(84, 8);
                sparseIntArray.append(85, 9);
                sparseIntArray.append(87, 10);
                sparseIntArray.append(88, 11);
                sparseIntArray.append(94, 12);
                sparseIntArray.append(93, 13);
                sparseIntArray.append(65, 14);
                sparseIntArray.append(64, 15);
                sparseIntArray.append(60, 16);
                sparseIntArray.append(62, 52);
                sparseIntArray.append(61, 53);
                sparseIntArray.append(66, 2);
                sparseIntArray.append(68, 3);
                sparseIntArray.append(67, 4);
                sparseIntArray.append(103, 49);
                sparseIntArray.append(104, 50);
                sparseIntArray.append(72, 5);
                sparseIntArray.append(73, 6);
                sparseIntArray.append(74, 7);
                sparseIntArray.append(55, 67);
                sparseIntArray.append(0, 1);
                sparseIntArray.append(89, 17);
                sparseIntArray.append(90, 18);
                sparseIntArray.append(71, 19);
                sparseIntArray.append(70, 20);
                sparseIntArray.append(108, 21);
                sparseIntArray.append(111, 22);
                sparseIntArray.append(109, 23);
                sparseIntArray.append(106, 24);
                sparseIntArray.append(110, 25);
                sparseIntArray.append(107, 26);
                sparseIntArray.append(105, 55);
                sparseIntArray.append(112, 54);
                sparseIntArray.append(80, 29);
                sparseIntArray.append(95, 30);
                sparseIntArray.append(69, 44);
                sparseIntArray.append(82, 45);
                sparseIntArray.append(97, 46);
                sparseIntArray.append(81, 47);
                sparseIntArray.append(96, 48);
                sparseIntArray.append(58, 27);
                sparseIntArray.append(57, 28);
                sparseIntArray.append(99, 31);
                sparseIntArray.append(76, 32);
                sparseIntArray.append(101, 33);
                sparseIntArray.append(100, 34);
                sparseIntArray.append(102, 35);
                sparseIntArray.append(78, 36);
                sparseIntArray.append(77, 37);
                sparseIntArray.append(79, 38);
                sparseIntArray.append(83, 39);
                sparseIntArray.append(92, 40);
                sparseIntArray.append(86, 41);
                sparseIntArray.append(63, 42);
                sparseIntArray.append(59, 43);
                sparseIntArray.append(91, 51);
                sparseIntArray.append(114, 66);
            }
        }

        public a(int i10, int i11) {
            super(i10, i11);
            this.f2326a = -1;
            this.f2328b = -1;
            this.f2330c = -1.0f;
            this.f2332d = true;
            this.f2334e = -1;
            this.f2336f = -1;
            this.f2338g = -1;
            this.f2340h = -1;
            this.f2342i = -1;
            this.j = -1;
            this.f2345k = -1;
            this.f2347l = -1;
            this.f2349m = -1;
            this.f2351n = -1;
            this.f2353o = -1;
            this.f2354p = -1;
            this.f2356q = 0;
            this.f2358r = 0.0f;
            this.f2359s = -1;
            this.f2360t = -1;
            this.u = -1;
            this.f2361v = -1;
            this.f2362w = Integer.MIN_VALUE;
            this.f2363x = Integer.MIN_VALUE;
            this.f2364y = Integer.MIN_VALUE;
            this.f2365z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = Integer.MIN_VALUE;
            this.D = 0;
            this.E = 0.5f;
            this.F = 0.5f;
            this.G = null;
            this.H = -1.0f;
            this.I = -1.0f;
            this.J = 0;
            this.K = 0;
            this.L = 0;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 1.0f;
            this.S = 1.0f;
            this.T = -1;
            this.U = -1;
            this.V = -1;
            this.W = false;
            this.X = false;
            this.Y = null;
            this.Z = 0;
            this.f2327a0 = true;
            this.f2329b0 = true;
            this.f2331c0 = false;
            this.f2333d0 = false;
            this.f2335e0 = false;
            this.f2337f0 = false;
            this.f2339g0 = -1;
            this.f2341h0 = -1;
            this.f2343i0 = -1;
            this.f2344j0 = -1;
            this.f2346k0 = Integer.MIN_VALUE;
            this.f2348l0 = Integer.MIN_VALUE;
            this.f2350m0 = 0.5f;
            this.f2357q0 = new h();
        }

        public a(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2326a = -1;
            this.f2328b = -1;
            this.f2330c = -1.0f;
            this.f2332d = true;
            this.f2334e = -1;
            this.f2336f = -1;
            this.f2338g = -1;
            this.f2340h = -1;
            this.f2342i = -1;
            this.j = -1;
            this.f2345k = -1;
            this.f2347l = -1;
            this.f2349m = -1;
            this.f2351n = -1;
            this.f2353o = -1;
            this.f2354p = -1;
            this.f2356q = 0;
            this.f2358r = 0.0f;
            this.f2359s = -1;
            this.f2360t = -1;
            this.u = -1;
            this.f2361v = -1;
            this.f2362w = Integer.MIN_VALUE;
            this.f2363x = Integer.MIN_VALUE;
            this.f2364y = Integer.MIN_VALUE;
            this.f2365z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = Integer.MIN_VALUE;
            this.D = 0;
            this.E = 0.5f;
            this.F = 0.5f;
            this.G = null;
            this.H = -1.0f;
            this.I = -1.0f;
            this.J = 0;
            this.K = 0;
            this.L = 0;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 1.0f;
            this.S = 1.0f;
            this.T = -1;
            this.U = -1;
            this.V = -1;
            this.W = false;
            this.X = false;
            this.Y = null;
            this.Z = 0;
            this.f2327a0 = true;
            this.f2329b0 = true;
            this.f2331c0 = false;
            this.f2333d0 = false;
            this.f2335e0 = false;
            this.f2337f0 = false;
            this.f2339g0 = -1;
            this.f2341h0 = -1;
            this.f2343i0 = -1;
            this.f2344j0 = -1;
            this.f2346k0 = Integer.MIN_VALUE;
            this.f2348l0 = Integer.MIN_VALUE;
            this.f2350m0 = 0.5f;
            this.f2357q0 = new h();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.f21237b);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                int i11 = C0016a.f2366a.get(index);
                switch (i11) {
                    case 1:
                        this.V = typedArrayObtainStyledAttributes.getInt(index, this.V);
                        break;
                    case 2:
                        int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, this.f2354p);
                        this.f2354p = resourceId;
                        if (resourceId == -1) {
                            this.f2354p = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 3:
                        this.f2356q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2356q);
                        break;
                    case 4:
                        float f10 = typedArrayObtainStyledAttributes.getFloat(index, this.f2358r) % 360.0f;
                        this.f2358r = f10;
                        if (f10 < 0.0f) {
                            this.f2358r = (360.0f - f10) % 360.0f;
                        }
                        break;
                    case 5:
                        this.f2326a = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2326a);
                        break;
                    case 6:
                        this.f2328b = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2328b);
                        break;
                    case 7:
                        this.f2330c = typedArrayObtainStyledAttributes.getFloat(index, this.f2330c);
                        break;
                    case 8:
                        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2334e);
                        this.f2334e = resourceId2;
                        if (resourceId2 == -1) {
                            this.f2334e = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 9:
                        int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2336f);
                        this.f2336f = resourceId3;
                        if (resourceId3 == -1) {
                            this.f2336f = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 10:
                        int resourceId4 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2338g);
                        this.f2338g = resourceId4;
                        if (resourceId4 == -1) {
                            this.f2338g = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 11:
                        int resourceId5 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2340h);
                        this.f2340h = resourceId5;
                        if (resourceId5 == -1) {
                            this.f2340h = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 12:
                        int resourceId6 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2342i);
                        this.f2342i = resourceId6;
                        if (resourceId6 == -1) {
                            this.f2342i = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 13:
                        int resourceId7 = typedArrayObtainStyledAttributes.getResourceId(index, this.j);
                        this.j = resourceId7;
                        if (resourceId7 == -1) {
                            this.j = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 14:
                        int resourceId8 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2345k);
                        this.f2345k = resourceId8;
                        if (resourceId8 == -1) {
                            this.f2345k = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 15:
                        int resourceId9 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2347l);
                        this.f2347l = resourceId9;
                        if (resourceId9 == -1) {
                            this.f2347l = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 16:
                        int resourceId10 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2349m);
                        this.f2349m = resourceId10;
                        if (resourceId10 == -1) {
                            this.f2349m = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 17:
                        int resourceId11 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2359s);
                        this.f2359s = resourceId11;
                        if (resourceId11 == -1) {
                            this.f2359s = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 18:
                        int resourceId12 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2360t);
                        this.f2360t = resourceId12;
                        if (resourceId12 == -1) {
                            this.f2360t = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 19:
                        int resourceId13 = typedArrayObtainStyledAttributes.getResourceId(index, this.u);
                        this.u = resourceId13;
                        if (resourceId13 == -1) {
                            this.u = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 20:
                        int resourceId14 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2361v);
                        this.f2361v = resourceId14;
                        if (resourceId14 == -1) {
                            this.f2361v = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 21:
                        this.f2362w = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2362w);
                        break;
                    case 22:
                        this.f2363x = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2363x);
                        break;
                    case 23:
                        this.f2364y = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2364y);
                        break;
                    case 24:
                        this.f2365z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f2365z);
                        break;
                    case 25:
                        this.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.A);
                        break;
                    case 26:
                        this.B = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.B);
                        break;
                    case 27:
                        this.W = typedArrayObtainStyledAttributes.getBoolean(index, this.W);
                        break;
                    case 28:
                        this.X = typedArrayObtainStyledAttributes.getBoolean(index, this.X);
                        break;
                    case 29:
                        this.E = typedArrayObtainStyledAttributes.getFloat(index, this.E);
                        break;
                    case 30:
                        this.F = typedArrayObtainStyledAttributes.getFloat(index, this.F);
                        break;
                    case 31:
                        int i12 = typedArrayObtainStyledAttributes.getInt(index, 0);
                        this.L = i12;
                        if (i12 == 1) {
                            Log.e("ConstraintLayout", "layout_constraintWidth_default=\"wrap\" is deprecated.\nUse layout_width=\"WRAP_CONTENT\" and layout_constrainedWidth=\"true\" instead.");
                        }
                        break;
                    case 32:
                        int i13 = typedArrayObtainStyledAttributes.getInt(index, 0);
                        this.M = i13;
                        if (i13 == 1) {
                            Log.e("ConstraintLayout", "layout_constraintHeight_default=\"wrap\" is deprecated.\nUse layout_height=\"WRAP_CONTENT\" and layout_constrainedHeight=\"true\" instead.");
                        }
                        break;
                    case 33:
                        try {
                            this.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.N);
                        } catch (Exception unused) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.N) == -2) {
                                this.N = -2;
                            }
                        }
                        break;
                    case 34:
                        try {
                            this.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.P);
                        } catch (Exception unused2) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.P) == -2) {
                                this.P = -2;
                            }
                        }
                        break;
                    case 35:
                        this.R = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.R));
                        this.L = 2;
                        break;
                    case 36:
                        try {
                            this.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.O);
                        } catch (Exception unused3) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.O) == -2) {
                                this.O = -2;
                            }
                        }
                        break;
                    case 37:
                        try {
                            this.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Q);
                        } catch (Exception unused4) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.Q) == -2) {
                                this.Q = -2;
                            }
                        }
                        break;
                    case 38:
                        this.S = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.S));
                        this.M = 2;
                        break;
                    default:
                        switch (i11) {
                            case 44:
                                androidx.constraintlayout.widget.b.h(this, typedArrayObtainStyledAttributes.getString(index));
                                break;
                            case 45:
                                this.H = typedArrayObtainStyledAttributes.getFloat(index, this.H);
                                break;
                            case 46:
                                this.I = typedArrayObtainStyledAttributes.getFloat(index, this.I);
                                break;
                            case 47:
                                this.J = typedArrayObtainStyledAttributes.getInt(index, 0);
                                break;
                            case 48:
                                this.K = typedArrayObtainStyledAttributes.getInt(index, 0);
                                break;
                            case 49:
                                this.T = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.T);
                                break;
                            case 50:
                                this.U = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.U);
                                break;
                            case 51:
                                this.Y = typedArrayObtainStyledAttributes.getString(index);
                                break;
                            case 52:
                                int resourceId15 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2351n);
                                this.f2351n = resourceId15;
                                if (resourceId15 == -1) {
                                    this.f2351n = typedArrayObtainStyledAttributes.getInt(index, -1);
                                }
                                break;
                            case 53:
                                int resourceId16 = typedArrayObtainStyledAttributes.getResourceId(index, this.f2353o);
                                this.f2353o = resourceId16;
                                if (resourceId16 == -1) {
                                    this.f2353o = typedArrayObtainStyledAttributes.getInt(index, -1);
                                }
                                break;
                            case 54:
                                this.D = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.D);
                                break;
                            case 55:
                                this.C = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.C);
                                break;
                            default:
                                switch (i11) {
                                    case 64:
                                        androidx.constraintlayout.widget.b.g(this, typedArrayObtainStyledAttributes, index, 0);
                                        break;
                                    case 65:
                                        androidx.constraintlayout.widget.b.g(this, typedArrayObtainStyledAttributes, index, 1);
                                        break;
                                    case 66:
                                        this.Z = typedArrayObtainStyledAttributes.getInt(index, this.Z);
                                        break;
                                    case 67:
                                        this.f2332d = typedArrayObtainStyledAttributes.getBoolean(index, this.f2332d);
                                        break;
                                }
                                break;
                        }
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
            a();
        }

        @SuppressLint({"ClassVerificationFailure"})
        public a(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f2326a = -1;
            this.f2328b = -1;
            this.f2330c = -1.0f;
            this.f2332d = true;
            this.f2334e = -1;
            this.f2336f = -1;
            this.f2338g = -1;
            this.f2340h = -1;
            this.f2342i = -1;
            this.j = -1;
            this.f2345k = -1;
            this.f2347l = -1;
            this.f2349m = -1;
            this.f2351n = -1;
            this.f2353o = -1;
            this.f2354p = -1;
            this.f2356q = 0;
            this.f2358r = 0.0f;
            this.f2359s = -1;
            this.f2360t = -1;
            this.u = -1;
            this.f2361v = -1;
            this.f2362w = Integer.MIN_VALUE;
            this.f2363x = Integer.MIN_VALUE;
            this.f2364y = Integer.MIN_VALUE;
            this.f2365z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = Integer.MIN_VALUE;
            this.D = 0;
            this.E = 0.5f;
            this.F = 0.5f;
            this.G = null;
            this.H = -1.0f;
            this.I = -1.0f;
            this.J = 0;
            this.K = 0;
            this.L = 0;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 1.0f;
            this.S = 1.0f;
            this.T = -1;
            this.U = -1;
            this.V = -1;
            this.W = false;
            this.X = false;
            this.Y = null;
            this.Z = 0;
            this.f2327a0 = true;
            this.f2329b0 = true;
            this.f2331c0 = false;
            this.f2333d0 = false;
            this.f2335e0 = false;
            this.f2337f0 = false;
            this.f2339g0 = -1;
            this.f2341h0 = -1;
            this.f2343i0 = -1;
            this.f2344j0 = -1;
            this.f2346k0 = Integer.MIN_VALUE;
            this.f2348l0 = Integer.MIN_VALUE;
            this.f2350m0 = 0.5f;
            this.f2357q0 = new h();
            if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                ((ViewGroup.MarginLayoutParams) this).leftMargin = marginLayoutParams.leftMargin;
                ((ViewGroup.MarginLayoutParams) this).rightMargin = marginLayoutParams.rightMargin;
                ((ViewGroup.MarginLayoutParams) this).topMargin = marginLayoutParams.topMargin;
                ((ViewGroup.MarginLayoutParams) this).bottomMargin = marginLayoutParams.bottomMargin;
                setMarginStart(marginLayoutParams.getMarginStart());
                setMarginEnd(marginLayoutParams.getMarginEnd());
            }
            if (layoutParams instanceof a) {
                a aVar = (a) layoutParams;
                this.f2326a = aVar.f2326a;
                this.f2328b = aVar.f2328b;
                this.f2330c = aVar.f2330c;
                this.f2332d = aVar.f2332d;
                this.f2334e = aVar.f2334e;
                this.f2336f = aVar.f2336f;
                this.f2338g = aVar.f2338g;
                this.f2340h = aVar.f2340h;
                this.f2342i = aVar.f2342i;
                this.j = aVar.j;
                this.f2345k = aVar.f2345k;
                this.f2347l = aVar.f2347l;
                this.f2349m = aVar.f2349m;
                this.f2351n = aVar.f2351n;
                this.f2353o = aVar.f2353o;
                this.f2354p = aVar.f2354p;
                this.f2356q = aVar.f2356q;
                this.f2358r = aVar.f2358r;
                this.f2359s = aVar.f2359s;
                this.f2360t = aVar.f2360t;
                this.u = aVar.u;
                this.f2361v = aVar.f2361v;
                this.f2362w = aVar.f2362w;
                this.f2363x = aVar.f2363x;
                this.f2364y = aVar.f2364y;
                this.f2365z = aVar.f2365z;
                this.A = aVar.A;
                this.B = aVar.B;
                this.C = aVar.C;
                this.D = aVar.D;
                this.E = aVar.E;
                this.F = aVar.F;
                this.G = aVar.G;
                this.H = aVar.H;
                this.I = aVar.I;
                this.J = aVar.J;
                this.K = aVar.K;
                this.W = aVar.W;
                this.X = aVar.X;
                this.L = aVar.L;
                this.M = aVar.M;
                this.N = aVar.N;
                this.P = aVar.P;
                this.O = aVar.O;
                this.Q = aVar.Q;
                this.R = aVar.R;
                this.S = aVar.S;
                this.T = aVar.T;
                this.U = aVar.U;
                this.V = aVar.V;
                this.f2327a0 = aVar.f2327a0;
                this.f2329b0 = aVar.f2329b0;
                this.f2331c0 = aVar.f2331c0;
                this.f2333d0 = aVar.f2333d0;
                this.f2339g0 = aVar.f2339g0;
                this.f2341h0 = aVar.f2341h0;
                this.f2343i0 = aVar.f2343i0;
                this.f2344j0 = aVar.f2344j0;
                this.f2346k0 = aVar.f2346k0;
                this.f2348l0 = aVar.f2348l0;
                this.f2350m0 = aVar.f2350m0;
                this.Y = aVar.Y;
                this.Z = aVar.Z;
                this.f2357q0 = aVar.f2357q0;
            }
        }

        public final void a() {
            this.f2333d0 = false;
            this.f2327a0 = true;
            this.f2329b0 = true;
            int i10 = ((ViewGroup.MarginLayoutParams) this).width;
            if (i10 == -2 && this.W) {
                this.f2327a0 = false;
                if (this.L == 0) {
                    this.L = 1;
                }
            }
            int i11 = ((ViewGroup.MarginLayoutParams) this).height;
            if (i11 == -2 && this.X) {
                this.f2329b0 = false;
                if (this.M == 0) {
                    this.M = 1;
                }
            }
            if (i10 == 0 || i10 == -1) {
                this.f2327a0 = false;
                if (i10 == 0 && this.L == 1) {
                    ((ViewGroup.MarginLayoutParams) this).width = -2;
                    this.W = true;
                }
            }
            if (i11 == 0 || i11 == -1) {
                this.f2329b0 = false;
                if (i11 == 0 && this.M == 1) {
                    ((ViewGroup.MarginLayoutParams) this).height = -2;
                    this.X = true;
                }
            }
            if (this.f2330c == -1.0f && this.f2326a == -1 && this.f2328b == -1) {
                return;
            }
            this.f2333d0 = true;
            this.f2327a0 = true;
            this.f2329b0 = true;
            if (!(this.f2357q0 instanceof k)) {
                this.f2357q0 = new k();
            }
            ((k) this.f2357q0).S(this.V);
        }

        /* JADX WARN: Code duplicated, block: B:17:0x004a  */
        /* JADX WARN: Code duplicated, block: B:20:0x0051  */
        /* JADX WARN: Code duplicated, block: B:23:0x0058  */
        /* JADX WARN: Code duplicated, block: B:26:0x005e  */
        /* JADX WARN: Code duplicated, block: B:29:0x0064  */
        /* JADX WARN: Code duplicated, block: B:38:0x007a  */
        /* JADX WARN: Code duplicated, block: B:39:0x0082 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:40:0x0084  */
        /* JADX WARN: Code duplicated, block: B:41:0x008b A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:42:0x008d  */
        @Override // android.view.ViewGroup.MarginLayoutParams, android.view.ViewGroup.LayoutParams
        public final void resolveLayoutDirection(int i10) {
            int i11;
            int i12;
            int i13;
            int i14;
            int i15 = ((ViewGroup.MarginLayoutParams) this).leftMargin;
            int i16 = ((ViewGroup.MarginLayoutParams) this).rightMargin;
            super.resolveLayoutDirection(i10);
            boolean z10 = false;
            boolean z11 = 1 == getLayoutDirection();
            this.f2343i0 = -1;
            this.f2344j0 = -1;
            this.f2339g0 = -1;
            this.f2341h0 = -1;
            this.f2346k0 = this.f2362w;
            this.f2348l0 = this.f2364y;
            float f10 = this.E;
            this.f2350m0 = f10;
            int i17 = this.f2326a;
            this.f2352n0 = i17;
            int i18 = this.f2328b;
            this.o0 = i18;
            float f11 = this.f2330c;
            this.f2355p0 = f11;
            if (z11) {
                int i19 = this.f2359s;
                if (i19 != -1) {
                    this.f2343i0 = i19;
                } else {
                    int i20 = this.f2360t;
                    if (i20 != -1) {
                        this.f2344j0 = i20;
                    } else {
                        i11 = this.u;
                        if (i11 != -1) {
                            this.f2341h0 = i11;
                            z10 = true;
                        }
                        i12 = this.f2361v;
                        if (i12 != -1) {
                            this.f2339g0 = i12;
                            z10 = true;
                        }
                        i13 = this.A;
                        if (i13 != Integer.MIN_VALUE) {
                            this.f2348l0 = i13;
                        }
                        i14 = this.B;
                        if (i14 != Integer.MIN_VALUE) {
                            this.f2346k0 = i14;
                        }
                        if (z10) {
                            this.f2350m0 = 1.0f - f10;
                        }
                        if (this.f2333d0 && this.V == 1 && this.f2332d) {
                            if (f11 != -1.0f) {
                                this.f2355p0 = 1.0f - f11;
                                this.f2352n0 = -1;
                                this.o0 = -1;
                            } else if (i17 != -1) {
                                this.o0 = i17;
                                this.f2352n0 = -1;
                                this.f2355p0 = -1.0f;
                            } else if (i18 != -1) {
                                this.f2352n0 = i18;
                                this.o0 = -1;
                                this.f2355p0 = -1.0f;
                            }
                        }
                    }
                }
                z10 = true;
                i11 = this.u;
                if (i11 != -1) {
                    this.f2341h0 = i11;
                    z10 = true;
                }
                i12 = this.f2361v;
                if (i12 != -1) {
                    this.f2339g0 = i12;
                    z10 = true;
                }
                i13 = this.A;
                if (i13 != Integer.MIN_VALUE) {
                    this.f2348l0 = i13;
                }
                i14 = this.B;
                if (i14 != Integer.MIN_VALUE) {
                    this.f2346k0 = i14;
                }
                if (z10) {
                    this.f2350m0 = 1.0f - f10;
                }
                if (this.f2333d0) {
                    if (f11 != -1.0f) {
                        this.f2355p0 = 1.0f - f11;
                        this.f2352n0 = -1;
                        this.o0 = -1;
                    } else if (i17 != -1) {
                        this.o0 = i17;
                        this.f2352n0 = -1;
                        this.f2355p0 = -1.0f;
                    } else if (i18 != -1) {
                        this.f2352n0 = i18;
                        this.o0 = -1;
                        this.f2355p0 = -1.0f;
                    }
                }
            } else {
                int i21 = this.f2359s;
                if (i21 != -1) {
                    this.f2341h0 = i21;
                }
                int i22 = this.f2360t;
                if (i22 != -1) {
                    this.f2339g0 = i22;
                }
                int i23 = this.u;
                if (i23 != -1) {
                    this.f2343i0 = i23;
                }
                int i24 = this.f2361v;
                if (i24 != -1) {
                    this.f2344j0 = i24;
                }
                int i25 = this.A;
                if (i25 != Integer.MIN_VALUE) {
                    this.f2346k0 = i25;
                }
                int i26 = this.B;
                if (i26 != Integer.MIN_VALUE) {
                    this.f2348l0 = i26;
                }
            }
            if (this.u == -1 && this.f2361v == -1 && this.f2360t == -1 && this.f2359s == -1) {
                int i27 = this.f2338g;
                if (i27 != -1) {
                    this.f2343i0 = i27;
                    if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i16 > 0) {
                        ((ViewGroup.MarginLayoutParams) this).rightMargin = i16;
                    }
                } else {
                    int i28 = this.f2340h;
                    if (i28 != -1) {
                        this.f2344j0 = i28;
                        if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i16 > 0) {
                            ((ViewGroup.MarginLayoutParams) this).rightMargin = i16;
                        }
                    }
                }
                int i29 = this.f2334e;
                if (i29 != -1) {
                    this.f2339g0 = i29;
                    if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i15 <= 0) {
                        return;
                    }
                    ((ViewGroup.MarginLayoutParams) this).leftMargin = i15;
                    return;
                }
                int i30 = this.f2336f;
                if (i30 != -1) {
                    this.f2341h0 = i30;
                    if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i15 <= 0) {
                        return;
                    }
                    ((ViewGroup.MarginLayoutParams) this).leftMargin = i15;
                }
            }
        }
    }

    public class b implements b0.b.InterfaceC0047b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ConstraintLayout f2367a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2368b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2369c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2370d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2371e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2372f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2373g;

        public b(ConstraintLayout constraintLayout) {
            this.f2367a = constraintLayout;
        }

        public static boolean a(int i10, int i11, int i12) {
            if (i10 == i11) {
                return true;
            }
            int mode = View.MeasureSpec.getMode(i10);
            int mode2 = View.MeasureSpec.getMode(i11);
            int size = View.MeasureSpec.getSize(i11);
            if (mode2 == 1073741824) {
                return (mode == Integer.MIN_VALUE || mode == 0) && i12 == size;
            }
            return false;
        }

        @SuppressLint({"WrongCall"})
        public final void b(h hVar, b0.b.a aVar) {
            int iMakeMeasureSpec;
            int iMakeMeasureSpec2;
            int iMax;
            int measuredWidth;
            int baseline;
            int i10;
            if (hVar == null) {
                return;
            }
            e eVar = hVar.L;
            e eVar2 = hVar.J;
            if (hVar.f64i0 == 8 && !hVar.F) {
                aVar.f4342e = 0;
                aVar.f4343f = 0;
                aVar.f4344g = 0;
                return;
            }
            if (hVar.V == null) {
                return;
            }
            c cVar = ConstraintLayout.f2311p;
            h.a aVar2 = aVar.f4338a;
            h.a aVar3 = aVar.f4339b;
            int i11 = aVar.f4340c;
            int i12 = aVar.f4341d;
            int i13 = this.f2368b + this.f2369c;
            int i14 = this.f2370d;
            View view = hVar.f62h0;
            int iOrdinal = aVar2.ordinal();
            if (iOrdinal == 0) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i11, 1073741824);
            } else if (iOrdinal == 1) {
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f2372f, i14, -2);
            } else if (iOrdinal == 2) {
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f2372f, i14, -2);
                boolean z10 = hVar.f79r == 1;
                int i15 = aVar.j;
                if (i15 == 1 || i15 == 2) {
                    boolean z11 = view.getMeasuredHeight() == hVar.k();
                    if (aVar.j == 2 || !z10 || ((z10 && z11) || (view instanceof Placeholder) || hVar.A())) {
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(hVar.q(), 1073741824);
                    }
                }
            } else if (iOrdinal != 3) {
                iMakeMeasureSpec = 0;
            } else {
                int i16 = this.f2372f;
                int i17 = eVar2 != null ? eVar2.f33g : 0;
                if (eVar != null) {
                    i17 += eVar.f33g;
                }
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(i16, i14 + i17, -1);
            }
            int iOrdinal2 = aVar3.ordinal();
            if (iOrdinal2 == 0) {
                iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i12, 1073741824);
            } else if (iOrdinal2 == 1) {
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f2373g, i13, -2);
            } else if (iOrdinal2 == 2) {
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f2373g, i13, -2);
                boolean z12 = hVar.f80s == 1;
                int i18 = aVar.j;
                if (i18 == 1 || i18 == 2) {
                    boolean z13 = view.getMeasuredWidth() == hVar.q();
                    if (aVar.j == 2 || !z12 || ((z12 && z13) || (view instanceof Placeholder) || hVar.B())) {
                        iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(hVar.k(), 1073741824);
                    }
                }
            } else if (iOrdinal2 != 3) {
                iMakeMeasureSpec2 = 0;
            } else {
                int i19 = this.f2373g;
                int i20 = eVar2 != null ? hVar.K.f33g : 0;
                if (eVar != null) {
                    i20 += hVar.M.f33g;
                }
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(i19, i13 + i20, -1);
            }
            i iVar = (i) hVar.V;
            ConstraintLayout constraintLayout = ConstraintLayout.this;
            if (iVar != null && m.b(constraintLayout.f2320i, 256) && view.getMeasuredWidth() == hVar.q() && view.getMeasuredWidth() < iVar.q() && view.getMeasuredHeight() == hVar.k() && view.getMeasuredHeight() < iVar.k() && view.getBaseline() == hVar.f52c0 && !hVar.z() && a(hVar.H, iMakeMeasureSpec, hVar.q()) && a(hVar.I, iMakeMeasureSpec2, hVar.k())) {
                aVar.f4342e = hVar.q();
                aVar.f4343f = hVar.k();
                aVar.f4344g = hVar.f52c0;
                return;
            }
            h.a aVar4 = h.a.f89c;
            boolean z14 = aVar2 == aVar4;
            boolean z15 = aVar3 == aVar4;
            h.a aVar5 = h.a.f87a;
            h.a aVar6 = h.a.f90d;
            boolean z16 = aVar3 == aVar6 || aVar3 == aVar5;
            boolean z17 = aVar2 == aVar6 || aVar2 == aVar5;
            boolean z18 = z14 && hVar.Y > 0.0f;
            boolean z19 = z15 && hVar.Y > 0.0f;
            if (view == null) {
                return;
            }
            a aVar7 = (a) view.getLayoutParams();
            int i21 = aVar.j;
            if (i21 != 1 && i21 != 2 && z14 && hVar.f79r == 0 && z15 && hVar.f80s == 0) {
                measuredWidth = 0;
                baseline = 0;
                i10 = -1;
                iMax = 0;
            } else {
                if ((view instanceof VirtualLayout) && (hVar instanceof o)) {
                    ((VirtualLayout) view).n((o) hVar, iMakeMeasureSpec, iMakeMeasureSpec2);
                } else {
                    view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                }
                hVar.H = iMakeMeasureSpec;
                hVar.I = iMakeMeasureSpec2;
                hVar.f59g = false;
                int measuredWidth2 = view.getMeasuredWidth();
                int measuredHeight = view.getMeasuredHeight();
                int baseline2 = view.getBaseline();
                int i22 = hVar.u;
                int iMax2 = i22 > 0 ? Math.max(i22, measuredWidth2) : measuredWidth2;
                int i23 = hVar.f82v;
                if (i23 > 0) {
                    iMax2 = Math.min(i23, iMax2);
                }
                int i24 = hVar.f84x;
                iMax = i24 > 0 ? Math.max(i24, measuredHeight) : measuredHeight;
                int i25 = iMakeMeasureSpec2;
                int i26 = hVar.f85y;
                if (i26 > 0) {
                    iMax = Math.min(i26, iMax);
                }
                if (!m.b(constraintLayout.f2320i, 1)) {
                    if (z18 && z16) {
                        iMax2 = (int) ((iMax * hVar.Y) + 0.5f);
                    } else if (z19 && z17) {
                        iMax = (int) ((iMax2 / hVar.Y) + 0.5f);
                    }
                }
                if (measuredWidth2 == iMax2 && measuredHeight == iMax) {
                    baseline = baseline2;
                    measuredWidth = iMax2;
                } else {
                    if (measuredWidth2 != iMax2) {
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax2, 1073741824);
                    }
                    int iMakeMeasureSpec3 = measuredHeight != iMax ? View.MeasureSpec.makeMeasureSpec(iMax, 1073741824) : i25;
                    view.measure(iMakeMeasureSpec, iMakeMeasureSpec3);
                    hVar.H = iMakeMeasureSpec;
                    hVar.I = iMakeMeasureSpec3;
                    hVar.f59g = false;
                    measuredWidth = view.getMeasuredWidth();
                    int measuredHeight2 = view.getMeasuredHeight();
                    baseline = view.getBaseline();
                    iMax = measuredHeight2;
                }
                i10 = -1;
            }
            boolean z20 = baseline != i10;
            aVar.f4346i = (measuredWidth == aVar.f4340c && iMax == aVar.f4341d) ? false : true;
            boolean z21 = aVar7.f2331c0 ? true : z20;
            if (z21 && baseline != -1 && hVar.f52c0 != baseline) {
                aVar.f4346i = true;
            }
            aVar.f4342e = measuredWidth;
            aVar.f4343f = iMax;
            aVar.f4345h = z21;
            aVar.f4344g = baseline;
        }
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f2312a = new SparseArray<>();
        this.f2313b = new ArrayList<>(4);
        this.f2314c = new i();
        this.f2315d = 0;
        this.f2316e = 0;
        this.f2317f = NetworkUtil.UNAVAILABLE;
        this.f2318g = NetworkUtil.UNAVAILABLE;
        this.f2319h = true;
        this.f2320i = 257;
        this.j = null;
        this.f2321k = null;
        this.f2322l = -1;
        this.f2323m = new HashMap<>();
        this.f2324n = new SparseArray<>();
        this.f2325o = new b(this);
        d(attributeSet, 0);
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f2312a = new SparseArray<>();
        this.f2313b = new ArrayList<>(4);
        this.f2314c = new i();
        this.f2315d = 0;
        this.f2316e = 0;
        this.f2317f = NetworkUtil.UNAVAILABLE;
        this.f2318g = NetworkUtil.UNAVAILABLE;
        this.f2319h = true;
        this.f2320i = 257;
        this.j = null;
        this.f2321k = null;
        this.f2322l = -1;
        this.f2323m = new HashMap<>();
        this.f2324n = new SparseArray<>();
        this.f2325o = new b(this);
        d(attributeSet, i10);
    }

    private int getPaddingWidth() {
        int iMax = Math.max(0, getPaddingRight()) + Math.max(0, getPaddingLeft());
        int iMax2 = Math.max(0, getPaddingEnd()) + Math.max(0, getPaddingStart());
        return iMax2 > 0 ? iMax2 : iMax;
    }

    public static c getSharedValues() {
        if (f2311p == null) {
            c cVar = new c();
            new SparseIntArray();
            cVar.f2496a = new HashMap<>();
            f2311p = cVar;
        }
        return f2311p;
    }

    public final View b(int i10) {
        return this.f2312a.get(i10);
    }

    public final h c(View view) {
        if (view == this) {
            return this.f2314c;
        }
        if (view == null) {
            return null;
        }
        if (view.getLayoutParams() instanceof a) {
            return ((a) view.getLayoutParams()).f2357q0;
        }
        view.setLayoutParams(new a(view.getLayoutParams()));
        if (view.getLayoutParams() instanceof a) {
            return ((a) view.getLayoutParams()).f2357q0;
        }
        return null;
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof a;
    }

    public final void d(AttributeSet attributeSet, int i10) {
        i iVar = this.f2314c;
        iVar.f62h0 = this;
        b bVar = this.f2325o;
        iVar.f95v0 = bVar;
        iVar.f93t0.f4354f = bVar;
        this.f2312a.put(getId(), this);
        this.j = null;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21237b, i10, 0);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i11 = 0; i11 < indexCount; i11++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i11);
                if (index == 16) {
                    this.f2315d = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2315d);
                } else if (index == 17) {
                    this.f2316e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2316e);
                } else if (index == 14) {
                    this.f2317f = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2317f);
                } else if (index == 15) {
                    this.f2318g = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f2318g);
                } else if (index == 113) {
                    this.f2320i = typedArrayObtainStyledAttributes.getInt(index, this.f2320i);
                } else if (index == 56) {
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    if (resourceId != 0) {
                        try {
                            f(resourceId);
                        } catch (Resources.NotFoundException unused) {
                            this.f2321k = null;
                        }
                    }
                } else if (index == 34) {
                    int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    try {
                        androidx.constraintlayout.widget.b bVar2 = new androidx.constraintlayout.widget.b();
                        this.j = bVar2;
                        bVar2.e(resourceId2, getContext());
                    } catch (Resources.NotFoundException unused2) {
                        this.j = null;
                    }
                    this.f2322l = resourceId2;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        iVar.E0 = this.f2320i;
        y.d.f36942q = iVar.W(512);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        Object tag;
        int size;
        ArrayList<ConstraintHelper> arrayList = this.f2313b;
        if (arrayList != null && (size = arrayList.size()) > 0) {
            for (int i10 = 0; i10 < size; i10++) {
                arrayList.get(i10).l(this);
            }
        }
        super.dispatchDraw(canvas);
        if (isInEditMode()) {
            float width = getWidth();
            float height = getHeight();
            int childCount = getChildCount();
            for (int i11 = 0; i11 < childCount; i11++) {
                View childAt = getChildAt(i11);
                if (childAt.getVisibility() != 8 && (tag = childAt.getTag()) != null && (tag instanceof String)) {
                    String[] strArrSplit = ((String) tag).split(",");
                    if (strArrSplit.length == 4) {
                        int i12 = Integer.parseInt(strArrSplit[0]);
                        int i13 = Integer.parseInt(strArrSplit[1]);
                        int i14 = Integer.parseInt(strArrSplit[2]);
                        int i15 = (int) ((i12 / 1080.0f) * width);
                        int i16 = (int) ((i13 / 1920.0f) * height);
                        int i17 = (int) ((Integer.parseInt(strArrSplit[3]) / 1920.0f) * height);
                        Paint paint = new Paint();
                        paint.setColor(-65536);
                        float f10 = i15;
                        float f11 = i16;
                        float f12 = i15 + ((int) ((i14 / 1080.0f) * width));
                        canvas.drawLine(f10, f11, f12, f11, paint);
                        float f13 = i16 + i17;
                        canvas.drawLine(f12, f11, f12, f13, paint);
                        canvas.drawLine(f12, f13, f10, f13, paint);
                        canvas.drawLine(f10, f13, f10, f11, paint);
                        paint.setColor(-16711936);
                        canvas.drawLine(f10, f11, f12, f13, paint);
                        canvas.drawLine(f10, f13, f12, f11, paint);
                    }
                }
            }
        }
    }

    public final boolean e() {
        return (getContext().getApplicationInfo().flags & InputConfigFlags.CFG_XMLID_UNIQ_CHECKS) != 0 && 1 == getLayoutDirection();
    }

    public void f(int i10) {
        this.f2321k = new d0.a(getContext(), this, i10);
    }

    @Override // android.view.View
    public final void forceLayout() {
        this.f2319h = true;
        super.forceLayout();
    }

    /* JADX WARN: Code duplicated, block: B:102:0x01dd A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:103:0x01df A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:108:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:110:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:112:0x01ff  */
    /* JADX WARN: Code duplicated, block: B:114:0x0208  */
    /* JADX WARN: Code duplicated, block: B:115:0x020a  */
    /* JADX WARN: Code duplicated, block: B:117:0x020d  */
    /* JADX WARN: Code duplicated, block: B:119:0x0213  */
    /* JADX WARN: Code duplicated, block: B:122:0x021c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:199:0x03ca  */
    /* JADX WARN: Code duplicated, block: B:201:0x03dc  */
    /* JADX WARN: Code duplicated, block: B:203:0x03e5 A[LOOP:11: B:202:0x03e3->B:203:0x03e5, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:205:0x0432  */
    /* JADX WARN: Code duplicated, block: B:208:0x044e  */
    /* JADX WARN: Code duplicated, block: B:209:0x0455  */
    /* JADX WARN: Code duplicated, block: B:211:0x0459  */
    /* JADX WARN: Code duplicated, block: B:213:0x0463 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:214:0x0465  */
    /* JADX WARN: Code duplicated, block: B:215:0x0467  */
    /* JADX WARN: Code duplicated, block: B:217:0x046a  */
    /* JADX WARN: Code duplicated, block: B:218:0x046c  */
    /* JADX WARN: Code duplicated, block: B:220:0x0471  */
    /* JADX WARN: Code duplicated, block: B:222:0x0481  */
    /* JADX WARN: Code duplicated, block: B:228:0x048a  */
    /* JADX WARN: Code duplicated, block: B:230:0x049b  */
    /* JADX WARN: Code duplicated, block: B:233:0x04a9  */
    /* JADX WARN: Code duplicated, block: B:251:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:257:0x04e4  */
    /* JADX WARN: Code duplicated, block: B:259:0x04e7  */
    /* JADX WARN: Code duplicated, block: B:264:0x04f3  */
    /* JADX WARN: Code duplicated, block: B:271:0x0502  */
    /* JADX WARN: Code duplicated, block: B:278:0x0511 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:279:0x0513  */
    /* JADX WARN: Code duplicated, block: B:27:0x00b5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:284:0x051d  */
    /* JADX WARN: Code duplicated, block: B:288:0x0532  */
    /* JADX WARN: Code duplicated, block: B:28:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:290:0x053a  */
    /* JADX WARN: Code duplicated, block: B:293:0x0541  */
    /* JADX WARN: Code duplicated, block: B:295:0x055c  */
    /* JADX WARN: Code duplicated, block: B:298:0x056d  */
    /* JADX WARN: Code duplicated, block: B:303:0x0585  */
    /* JADX WARN: Code duplicated, block: B:305:0x0588 A[LOOP:5: B:304:0x0586->B:305:0x0588, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:308:0x059e  */
    /* JADX WARN: Code duplicated, block: B:30:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:310:0x05a3  */
    /* JADX WARN: Code duplicated, block: B:312:0x05ab  */
    /* JADX WARN: Code duplicated, block: B:314:0x05af  */
    /* JADX WARN: Code duplicated, block: B:317:0x05b5  */
    /* JADX WARN: Code duplicated, block: B:318:0x05b7  */
    /* JADX WARN: Code duplicated, block: B:31:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:322:0x05d6  */
    /* JADX WARN: Code duplicated, block: B:324:0x05e6  */
    /* JADX WARN: Code duplicated, block: B:325:0x05f0  */
    /* JADX WARN: Code duplicated, block: B:327:0x0615  */
    /* JADX WARN: Code duplicated, block: B:329:0x061a  */
    /* JADX WARN: Code duplicated, block: B:32:0x00cd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:333:0x0639  */
    /* JADX WARN: Code duplicated, block: B:335:0x063d  */
    /* JADX WARN: Code duplicated, block: B:337:0x0642  */
    /* JADX WARN: Code duplicated, block: B:33:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:346:0x0685  */
    /* JADX WARN: Code duplicated, block: B:348:0x0688  */
    /* JADX WARN: Code duplicated, block: B:34:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:350:0x0692  */
    /* JADX WARN: Code duplicated, block: B:354:0x069a  */
    /* JADX WARN: Code duplicated, block: B:360:0x06a6 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:368:0x06bd  */
    /* JADX WARN: Code duplicated, block: B:36:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:371:0x06d6  */
    /* JADX WARN: Code duplicated, block: B:374:0x06eb  */
    /* JADX WARN: Code duplicated, block: B:376:0x06f0  */
    /* JADX WARN: Code duplicated, block: B:381:0x0711  */
    /* JADX WARN: Code duplicated, block: B:383:0x0716  */
    /* JADX WARN: Code duplicated, block: B:387:0x0735  */
    /* JADX WARN: Code duplicated, block: B:38:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:390:0x073b  */
    /* JADX WARN: Code duplicated, block: B:393:0x0742  */
    /* JADX WARN: Code duplicated, block: B:397:0x0753 A[LOOP:7: B:344:0x0682->B:397:0x0753, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:399:0x0761  */
    /* JADX WARN: Code duplicated, block: B:39:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:402:0x01d8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:426:0x0521 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:430:0x0521 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:433:0x057c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:434:0x057c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:436:0x0675 A[EDGE_INSN: B:436:0x0675->B:343:0x0675 BREAK  A[LOOP:6: B:320:0x05d0->B:342:0x0666], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:439:0x075e A[EDGE_INSN: B:439:0x075e->B:398:0x075e BREAK  A[LOOP:7: B:344:0x0682->B:397:0x0753], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x0107  */
    /* JADX WARN: Code duplicated, block: B:49:0x0132  */
    /* JADX WARN: Code duplicated, block: B:50:0x0135  */
    /* JADX WARN: Code duplicated, block: B:53:0x013d  */
    /* JADX WARN: Code duplicated, block: B:54:0x0140  */
    /* JADX WARN: Code duplicated, block: B:57:0x0166  */
    /* JADX WARN: Code duplicated, block: B:61:0x016f  */
    /* JADX WARN: Code duplicated, block: B:64:0x0178  */
    /* JADX WARN: Code duplicated, block: B:67:0x017d  */
    /* JADX WARN: Code duplicated, block: B:69:0x0191  */
    /* JADX WARN: Code duplicated, block: B:70:0x0194  */
    /* JADX WARN: Code duplicated, block: B:73:0x019a  */
    /* JADX WARN: Code duplicated, block: B:74:0x019c  */
    /* JADX WARN: Code duplicated, block: B:76:0x019f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:80:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:83:0x01b0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:86:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:99:0x01d6  */
    public final void g(i iVar, int i10, int i11, int i12) {
        int iMax;
        h.a aVar;
        int i13;
        int iMax2;
        h.a aVar2;
        int iQ;
        b0.e eVar;
        int[] iArr;
        int i14;
        int i15;
        b0.b bVar;
        i iVar2;
        ArrayList<h> arrayList;
        b0.b.InterfaceC0047b interfaceC0047b;
        int size;
        int iQ2;
        int iK;
        boolean zB;
        boolean z10;
        h.a aVar3;
        int i16;
        boolean z11;
        boolean z12;
        i iVar3;
        ArrayList<h> arrayList2;
        h.a aVar4;
        h.a aVar5;
        int i17;
        boolean zU;
        int i18;
        int size2;
        int i19;
        h.a[] aVarArr;
        h.a aVar6;
        boolean z13;
        boolean z14;
        int iMax3;
        int iMax4;
        int i20;
        boolean z15;
        e.a aVar7;
        e.a aVar8;
        boolean z16;
        boolean z17;
        boolean z18;
        b0.b.InterfaceC0047b interfaceC0047b2;
        ArrayList<h> arrayList3;
        int i21;
        int i22;
        int i23;
        int i24;
        h hVar;
        int iQ3;
        int iK2;
        int i25;
        int i26;
        int i27;
        int iQ4;
        boolean z19;
        int iK3;
        boolean z20;
        h hVar2;
        boolean z21;
        int iQ5;
        int iK4;
        boolean z22;
        b0.b.InterfaceC0047b interfaceC0047b3;
        boolean zA;
        int iQ6;
        int iK5;
        boolean z23;
        int size3;
        b0.b.InterfaceC0047b interfaceC0047b4;
        int i28;
        ConstraintLayout constraintLayout;
        int childCount;
        ArrayList<ConstraintHelper> arrayList4;
        int i29;
        int size4;
        int i30;
        View childAt;
        Placeholder placeholder;
        a aVar9;
        h hVar3;
        h hVar4;
        h hVar5;
        h hVar6;
        h.a aVarJ;
        h.a aVarJ2;
        boolean z24;
        l lVar;
        n nVar;
        int iMin;
        int iMin2;
        int i31;
        boolean z25;
        i iVar4;
        int i32;
        int i33;
        ArrayList<h> arrayList5;
        int size5;
        int i34;
        boolean z26;
        boolean z27;
        int i35;
        int i36;
        int i37;
        boolean z28;
        int i38;
        h hVar7;
        int i39;
        h.a[] aVarArr2;
        boolean z29;
        boolean z30;
        boolean z31;
        int mode = View.MeasureSpec.getMode(i11);
        int size6 = View.MeasureSpec.getSize(i11);
        int mode2 = View.MeasureSpec.getMode(i12);
        int size7 = View.MeasureSpec.getSize(i12);
        int iMax5 = Math.max(0, getPaddingTop());
        int iMax6 = Math.max(0, getPaddingBottom());
        int i40 = iMax5 + iMax6;
        int paddingWidth = getPaddingWidth();
        b bVar2 = this.f2325o;
        bVar2.f2368b = iMax5;
        bVar2.f2369c = iMax6;
        bVar2.f2370d = paddingWidth;
        bVar2.f2371e = i40;
        bVar2.f2372f = i11;
        bVar2.f2373g = i12;
        int iMax7 = Math.max(0, getPaddingStart());
        int iMax8 = Math.max(0, getPaddingEnd());
        if (iMax7 <= 0 && iMax8 <= 0) {
            iMax7 = Math.max(0, getPaddingLeft());
        } else if (e()) {
            iMax7 = iMax8;
        }
        int i41 = size6 - paddingWidth;
        int i42 = size7 - i40;
        int i43 = bVar2.f2371e;
        int i44 = bVar2.f2370d;
        int childCount2 = getChildCount();
        h.a aVar10 = h.a.f88b;
        h.a aVar11 = h.a.f87a;
        if (mode != Integer.MIN_VALUE) {
            if (mode != 0) {
                if (mode != 1073741824) {
                    aVar = aVar11;
                    i13 = Integer.MIN_VALUE;
                    iMax = 0;
                } else {
                    iMax = Math.min(this.f2317f - i44, i41);
                    aVar = aVar11;
                }
            } else if (childCount2 == 0) {
                aVar = aVar10;
                iMax = Math.max(0, this.f2315d);
            } else {
                aVar = aVar10;
                i13 = Integer.MIN_VALUE;
                iMax = 0;
            }
            if (mode2 != i13) {
                if (mode2 != 0) {
                    if (mode2 != 1073741824) {
                        aVar2 = aVar11;
                        iMax2 = 0;
                    } else {
                        iMax2 = Math.min(this.f2318g - i43, i42);
                        aVar2 = aVar11;
                    }
                } else if (childCount2 == 0) {
                    aVar2 = aVar10;
                    iMax2 = Math.max(0, this.f2316e);
                } else {
                    iMax2 = 0;
                }
                iQ = iVar.q();
                eVar = iVar.f93t0;
                iArr = iVar.C;
                if (iMax == iQ || iMax2 != iVar.k()) {
                    eVar.f4351c = true;
                }
                iVar.f48a0 = 0;
                iVar.f50b0 = 0;
                iArr[0] = this.f2317f - i44;
                iArr[1] = this.f2318g - i43;
                iVar.f54d0 = 0;
                iVar.f56e0 = 0;
                iVar.M(aVar);
                iVar.O(iMax);
                iVar.N(aVar2);
                iVar.L(iMax2);
                i14 = this.f2315d - i44;
                if (i14 < 0) {
                    iVar.f54d0 = 0;
                } else {
                    iVar.f54d0 = i14;
                }
                i15 = this.f2316e - i43;
                if (i15 < 0) {
                    iVar.f56e0 = 0;
                } else {
                    iVar.f56e0 = i15;
                }
                iVar.f98y0 = iMax7;
                iVar.f99z0 = iMax5;
                bVar = iVar.f92s0;
                iVar2 = bVar.f4337c;
                arrayList = bVar.f4335a;
                interfaceC0047b = iVar.f95v0;
                size = iVar.f136r0.size();
                iQ2 = iVar.q();
                iK = iVar.k();
                zB = m.b(i10, 128);
                if (!zB || m.b(i10, 64)) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                aVar3 = h.a.f89c;
                boolean z32 = z10;
                if (z10) {
                    i38 = 0;
                    while (true) {
                        i16 = size;
                        if (i38 < size) {
                            hVar7 = iVar.f136r0.get(i38);
                            i39 = i38;
                            aVarArr2 = hVar7.U;
                            if (aVarArr2[0] == aVar3) {
                                z29 = true;
                            } else {
                                z29 = false;
                            }
                            if (aVarArr2[1] == aVar3) {
                                z30 = true;
                            } else {
                                z30 = false;
                            }
                            if (z29 || !z30 || hVar7.Y <= 0.0f) {
                                z31 = false;
                            } else {
                                z31 = true;
                            }
                            if ((hVar7.x() || !z31) && !((hVar7.y() && z31) || (hVar7 instanceof o) || hVar7.x() || hVar7.y())) {
                                i38 = i39 + 1;
                                size = i16;
                            } else {
                                z11 = false;
                            }
                        }
                        z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
                        if (z12) {
                            iMin = Math.min(iArr[0], i41);
                            iMin2 = Math.min(iArr[1], i42);
                            i31 = 1073741824;
                            if (mode == 1073741824) {
                                if (iVar.q() != iMin) {
                                    iVar.O(iMin);
                                    z25 = true;
                                    eVar.f4350b = true;
                                } else {
                                    z25 = true;
                                }
                                i31 = 1073741824;
                            } else {
                                z25 = true;
                            }
                            if (mode2 == i31) {
                                if (iVar.k() != iMin2) {
                                    iVar.L(iMin2);
                                    eVar.f4350b = z25;
                                }
                                i31 = 1073741824;
                            }
                            if (mode == i31 || mode2 != i31) {
                                z12 = z12;
                                iVar3 = iVar2;
                                arrayList2 = arrayList;
                                interfaceC0047b = interfaceC0047b;
                                aVar4 = aVar11;
                                aVar5 = aVar10;
                                iVar4 = eVar.f4349a;
                                if (eVar.f4350b) {
                                    arrayList5 = iVar4.f136r0;
                                    i34 = 0;
                                    for (size5 = arrayList5.size(); i34 < size5; size5 = size5) {
                                        h hVar8 = arrayList5.get(i34);
                                        i34++;
                                        h hVar9 = hVar8;
                                        hVar9.h();
                                        hVar9.f47a = false;
                                        ArrayList<h> arrayList6 = arrayList5;
                                        l lVar2 = hVar9.f53d;
                                        lVar2.f4394e.j = false;
                                        lVar2.f4396g = false;
                                        lVar2.n();
                                        n nVar2 = hVar9.f55e;
                                        nVar2.f4394e.j = false;
                                        nVar2.f4396g = false;
                                        nVar2.m();
                                        arrayList5 = arrayList6;
                                    }
                                    i32 = 0;
                                    iVar4.h();
                                    iVar4.f47a = false;
                                    l lVar3 = iVar4.f53d;
                                    lVar3.f4394e.j = false;
                                    lVar3.f4396g = false;
                                    lVar3.n();
                                    n nVar3 = iVar4.f55e;
                                    nVar3.f4394e.j = false;
                                    nVar3.f4396g = false;
                                    nVar3.m();
                                    eVar.c();
                                } else {
                                    i32 = 0;
                                }
                                eVar.b(eVar.f4352d);
                                iVar4.f48a0 = i32;
                                iVar4.f50b0 = i32;
                                iVar4.f53d.f4397h.d(i32);
                                iVar4.f55e.f4397h.d(i32);
                                i33 = 1073741824;
                                if (mode == 1073741824) {
                                    zU = iVar.U(i32, zB);
                                    i17 = 1;
                                } else {
                                    i17 = 0;
                                    zU = true;
                                }
                                if (mode2 == 1073741824) {
                                    zU &= iVar.U(1, zB);
                                    i17++;
                                }
                            } else {
                                ArrayList<p> arrayList7 = eVar.f4353e;
                                i iVar5 = eVar.f4349a;
                                if (eVar.f4350b || eVar.f4351c) {
                                    ArrayList<h> arrayList8 = iVar5.f136r0;
                                    int size8 = arrayList8.size();
                                    int i45 = 0;
                                    while (i45 < size8) {
                                        int i46 = size8;
                                        h hVar10 = arrayList8.get(i45);
                                        hVar10.h();
                                        hVar10.f47a = false;
                                        hVar10.f53d.n();
                                        hVar10.f55e.m();
                                        i45++;
                                        size8 = i46;
                                    }
                                    iVar5.h();
                                    i35 = 0;
                                    iVar5.f47a = false;
                                    iVar5.f53d.n();
                                    iVar5.f55e.m();
                                    eVar.f4351c = false;
                                } else {
                                    i35 = 0;
                                }
                                eVar.b(eVar.f4352d);
                                iVar5.f48a0 = i35;
                                h.a[] aVarArr3 = iVar5.U;
                                iVar5.f50b0 = i35;
                                h.a aVarJ3 = iVar5.j(i35);
                                h.a aVarJ4 = iVar5.j(1);
                                if (eVar.f4350b) {
                                    eVar.c();
                                }
                                int iR = iVar5.r();
                                arrayList2 = arrayList;
                                int iS = iVar5.s();
                                iVar3 = iVar2;
                                iVar5.f53d.f4397h.d(iR);
                                iVar5.f55e.f4397h.d(iS);
                                eVar.g();
                                aVar5 = aVar10;
                                if (aVarJ3 == aVar5 || aVarJ4 == aVar5) {
                                    i36 = iS;
                                    if (zB) {
                                        int size9 = arrayList7.size();
                                        i37 = iR;
                                        int i47 = 0;
                                        while (i47 < size9) {
                                            p pVar = arrayList7.get(i47);
                                            i47++;
                                            if (!pVar.k()) {
                                                zB = false;
                                                break;
                                            }
                                        }
                                    } else {
                                        i37 = iR;
                                    }
                                    if (zB && aVarJ3 == aVar5) {
                                        aVar4 = aVar11;
                                        iVar5.M(aVar4);
                                        iVar5.O(eVar.d(iVar5, 0));
                                        iVar5.f53d.f4394e.d(iVar5.q());
                                    } else {
                                        aVar4 = aVar11;
                                    }
                                    if (zB && aVarJ4 == aVar5) {
                                        iVar5.N(aVar4);
                                        iVar5.L(eVar.d(iVar5, 1));
                                        iVar5.f55e.f4394e.d(iVar5.k());
                                    }
                                } else {
                                    i36 = iS;
                                    i37 = iR;
                                    aVar4 = aVar11;
                                }
                                h.a aVar12 = aVarArr3[0];
                                h.a aVar13 = h.a.f90d;
                                if (aVar12 == aVar4 || aVar12 == aVar13) {
                                    int iQ7 = iVar5.q() + i37;
                                    iVar5.f53d.f4398i.d(iQ7);
                                    iVar5.f53d.f4394e.d(iQ7 - i37);
                                    eVar.g();
                                    h.a aVar14 = aVarArr3[1];
                                    if (aVar14 == aVar4 || aVar14 == aVar13) {
                                        int iK6 = iVar5.k() + i36;
                                        iVar5.f55e.f4398i.d(iK6);
                                        iVar5.f55e.f4394e.d(iK6 - i36);
                                    }
                                    eVar.g();
                                    z28 = true;
                                } else {
                                    z28 = false;
                                }
                                int size10 = arrayList7.size();
                                int i48 = 0;
                                while (i48 < size10) {
                                    p pVar2 = arrayList7.get(i48);
                                    i48++;
                                    p pVar3 = pVar2;
                                    boolean z33 = z28;
                                    if (pVar3.f4391b != iVar5 || pVar3.f4396g) {
                                        pVar3.e();
                                    }
                                    z28 = z33;
                                }
                                boolean z34 = z28;
                                int size11 = arrayList7.size();
                                int i49 = 0;
                                while (true) {
                                    if (i49 >= size11) {
                                        zU = true;
                                        break;
                                    }
                                    p pVar4 = arrayList7.get(i49);
                                    i49++;
                                    p pVar5 = pVar4;
                                    if (z34 || pVar5.f4391b != iVar5) {
                                        if (!pVar5.f4397h.j || ((!pVar5.f4398i.j && !(pVar5 instanceof j)) || (!pVar5.f4394e.j && !(pVar5 instanceof b0.c) && !(pVar5 instanceof j)))) {
                                            zU = false;
                                            break;
                                        }
                                    }
                                }
                                iVar5.M(aVarJ3);
                                iVar5.N(aVarJ4);
                                i17 = 2;
                                i33 = 1073741824;
                            }
                            if (zU) {
                                if (mode == i33) {
                                    z26 = true;
                                } else {
                                    z26 = false;
                                }
                                if (mode2 == i33) {
                                    z27 = true;
                                } else {
                                    z27 = false;
                                }
                                iVar.P(z26, z27);
                            }
                        } else {
                            z12 = z12;
                            iVar3 = iVar2;
                            arrayList2 = arrayList;
                            interfaceC0047b = interfaceC0047b;
                            aVar4 = aVar11;
                            aVar5 = aVar10;
                            i17 = 0;
                            zU = false;
                        }
                        if (zU || i17 != 2) {
                            i18 = iVar.E0;
                            if (i16 > 0) {
                                size3 = iVar.f136r0.size();
                                boolean zW = iVar.W(64);
                                interfaceC0047b4 = iVar.f95v0;
                                for (i28 = 0; i28 < size3; i28++) {
                                    hVar6 = iVar.f136r0.get(i28);
                                    if (!(hVar6 instanceof k) && !(hVar6 instanceof a0.b) && !hVar6.G && (!zW || (lVar = hVar6.f53d) == null || (nVar = hVar6.f55e) == null || !lVar.f4394e.j || !nVar.f4394e.j)) {
                                        aVarJ = hVar6.j(0);
                                        aVarJ2 = hVar6.j(1);
                                        if (aVarJ == aVar3 || hVar6.f79r == 1 || aVarJ2 != aVar3 || hVar6.f80s == 1) {
                                            z24 = false;
                                        } else {
                                            z24 = true;
                                        }
                                        if (!z24 && iVar.W(1) && !(hVar6 instanceof o)) {
                                            if (aVarJ == aVar3 && hVar6.f79r == 0 && aVarJ2 != aVar3 && !hVar6.x()) {
                                                z24 = true;
                                            }
                                            if (aVarJ2 == aVar3 && hVar6.f80s == 0 && aVarJ != aVar3 && !hVar6.x()) {
                                                z24 = true;
                                            }
                                            if ((aVarJ != aVar3 || aVarJ2 == aVar3) && hVar6.Y > 0.0f) {
                                            }
                                        }
                                        if (z24) {
                                            bVar.a(0, hVar6, interfaceC0047b4);
                                        }
                                    }
                                }
                                constraintLayout = ((b) interfaceC0047b4).f2367a;
                                childCount = constraintLayout.getChildCount();
                                arrayList4 = constraintLayout.f2313b;
                                for (i29 = 0; i29 < childCount; i29++) {
                                    childAt = constraintLayout.getChildAt(i29);
                                    if (childAt instanceof Placeholder) {
                                        placeholder = (Placeholder) childAt;
                                        if (placeholder.f2386b == null) {
                                            a aVar15 = (a) placeholder.getLayoutParams();
                                            aVar9 = (a) placeholder.f2386b.getLayoutParams();
                                            hVar3 = aVar9.f2357q0;
                                            hVar3.f64i0 = 0;
                                            hVar4 = aVar15.f2357q0;
                                            if (hVar4.U[0] != aVar4) {
                                                hVar4.O(hVar3.q());
                                            }
                                            hVar5 = aVar15.f2357q0;
                                            if (hVar5.U[1] != aVar4) {
                                                hVar5.L(aVar9.f2357q0.k());
                                            }
                                            aVar9.f2357q0.f64i0 = 8;
                                        }
                                    }
                                }
                                size4 = arrayList4.size();
                                if (size4 > 0) {
                                    for (i30 = 0; i30 < size4; i30++) {
                                        arrayList4.get(i30).getClass();
                                    }
                                }
                            }
                            bVar.c(iVar);
                            size2 = arrayList2.size();
                            if (i16 > 0) {
                                bVar.b(iVar, 0, iQ2, iK);
                            }
                            if (size2 > 0) {
                                aVarArr = iVar.U;
                                aVar6 = aVar5;
                                if (aVarArr[0] == aVar6) {
                                    z13 = true;
                                } else {
                                    z13 = false;
                                }
                                if (aVarArr[1] == aVar6) {
                                    z14 = true;
                                } else {
                                    z14 = false;
                                }
                                i iVar6 = iVar3;
                                iMax3 = Math.max(iVar.q(), iVar6.f54d0);
                                iMax4 = Math.max(iVar.k(), iVar6.f56e0);
                                i20 = 0;
                                z15 = false;
                                while (true) {
                                    aVar7 = e.a.f39d;
                                    aVar8 = e.a.f38c;
                                    if (i20 < size2) {
                                        break;
                                    }
                                    ArrayList<h> arrayList9 = arrayList2;
                                    hVar2 = arrayList9.get(i20);
                                    z21 = z13;
                                    if (hVar2 instanceof o) {
                                        iQ5 = hVar2.q();
                                        iK4 = hVar2.k();
                                        z22 = z14;
                                        interfaceC0047b3 = interfaceC0047b;
                                        zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                                        iQ6 = hVar2.q();
                                        iK5 = hVar2.k();
                                        if (iQ6 != iQ5) {
                                            hVar2.O(iQ6);
                                            if (z21 && hVar2.r() + hVar2.W > iMax3) {
                                                iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                                            }
                                            z23 = true;
                                        } else {
                                            z23 = zA;
                                        }
                                        if (iK5 != iK4) {
                                            hVar2.L(iK5);
                                            if (z22 && hVar2.s() + hVar2.X > iMax4) {
                                                iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                                            }
                                            z23 = true;
                                        }
                                        z15 = ((o) hVar2).f135z0 | z23;
                                    } else {
                                        z22 = z14;
                                        interfaceC0047b3 = interfaceC0047b;
                                    }
                                    i20++;
                                    z13 = z21;
                                    interfaceC0047b = interfaceC0047b3;
                                    arrayList2 = arrayList9;
                                    z14 = z22;
                                    i18 = i18;
                                }
                                int i50 = i18;
                                z16 = z13;
                                z17 = z14;
                                z18 = z15;
                                interfaceC0047b2 = interfaceC0047b;
                                arrayList3 = arrayList2;
                                i21 = 0;
                                while (i21 < 2) {
                                    i22 = 0;
                                    while (i22 < size2) {
                                        hVar = arrayList3.get(i22);
                                        if (((hVar instanceof a0.l) || (hVar instanceof o)) && !(hVar instanceof k)) {
                                            if (hVar.f64i0 == 8 && ((!z12 || !hVar.f53d.f4394e.j || !hVar.f55e.f4394e.j) && !(hVar instanceof o))) {
                                                iQ3 = hVar.q();
                                                iK2 = hVar.k();
                                                i25 = size2;
                                                int i51 = hVar.f52c0;
                                                i26 = i22;
                                                boolean zA2 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                                i27 = i21;
                                                iQ4 = hVar.q();
                                                z19 = zA2;
                                                iK3 = hVar.k();
                                                if (iQ4 != iQ3) {
                                                    hVar.O(iQ4);
                                                    if (z16 && hVar.r() + hVar.W > iMax3) {
                                                        iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                                    }
                                                    z19 = true;
                                                }
                                                if (iK3 != iK2) {
                                                    hVar.L(iK3);
                                                    if (z17 && hVar.s() + hVar.X > iMax4) {
                                                        iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                                    }
                                                    z20 = true;
                                                } else {
                                                    z20 = z19;
                                                }
                                                if (hVar.E || i51 == hVar.f52c0) {
                                                    z18 = z20;
                                                } else {
                                                    z18 = true;
                                                }
                                            }
                                            i22 = i26 + 1;
                                            size2 = i25;
                                            i21 = i27;
                                        }
                                        i25 = size2;
                                        i27 = i21;
                                        i26 = i22;
                                        i22 = i26 + 1;
                                        size2 = i25;
                                        i21 = i27;
                                    }
                                    i23 = size2;
                                    i24 = i21;
                                    if (z18) {
                                        break;
                                    }
                                    i21 = i24 + 1;
                                    bVar.b(iVar, i21, iQ2, iK);
                                    size2 = i23;
                                    z18 = false;
                                }
                                i19 = i50;
                            } else {
                                i19 = i18;
                            }
                            iVar.E0 = i19;
                            y.d.f36942q = iVar.W(512);
                        }
                        return;
                    }
                }
                i16 = size;
                z11 = z32;
                z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
                if (z12) {
                    iMin = Math.min(iArr[0], i41);
                    iMin2 = Math.min(iArr[1], i42);
                    i31 = 1073741824;
                    if (mode == 1073741824) {
                        if (iVar.q() != iMin) {
                            iVar.O(iMin);
                            z25 = true;
                            eVar.f4350b = true;
                        } else {
                            z25 = true;
                        }
                        i31 = 1073741824;
                    } else {
                        z25 = true;
                    }
                    if (mode2 == i31) {
                        if (iVar.k() != iMin2) {
                            iVar.L(iMin2);
                            eVar.f4350b = z25;
                        }
                        i31 = 1073741824;
                    }
                    if (mode == i31) {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        iVar4 = eVar.f4349a;
                        if (eVar.f4350b) {
                            arrayList5 = iVar4.f136r0;
                            i34 = 0;
                            while (i34 < size5) {
                                h hVar11 = arrayList5.get(i34);
                                i34++;
                                h hVar12 = hVar11;
                                hVar12.h();
                                hVar12.f47a = false;
                                ArrayList<h> arrayList10 = arrayList5;
                                l lVar4 = hVar12.f53d;
                                lVar4.f4394e.j = false;
                                lVar4.f4396g = false;
                                lVar4.n();
                                n nVar4 = hVar12.f55e;
                                nVar4.f4394e.j = false;
                                nVar4.f4396g = false;
                                nVar4.m();
                                arrayList5 = arrayList10;
                            }
                            i32 = 0;
                            iVar4.h();
                            iVar4.f47a = false;
                            l lVar5 = iVar4.f53d;
                            lVar5.f4394e.j = false;
                            lVar5.f4396g = false;
                            lVar5.n();
                            n nVar5 = iVar4.f55e;
                            nVar5.f4394e.j = false;
                            nVar5.f4396g = false;
                            nVar5.m();
                            eVar.c();
                        } else {
                            i32 = 0;
                        }
                        eVar.b(eVar.f4352d);
                        iVar4.f48a0 = i32;
                        iVar4.f50b0 = i32;
                        iVar4.f53d.f4397h.d(i32);
                        iVar4.f55e.f4397h.d(i32);
                        i33 = 1073741824;
                        if (mode == 1073741824) {
                            zU = iVar.U(i32, zB);
                            i17 = 1;
                        } else {
                            i17 = 0;
                            zU = true;
                        }
                        if (mode2 == 1073741824) {
                            zU &= iVar.U(1, zB);
                            i17++;
                        }
                    } else {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        iVar4 = eVar.f4349a;
                        if (eVar.f4350b) {
                            arrayList5 = iVar4.f136r0;
                            i34 = 0;
                            while (i34 < size5) {
                                h hVar13 = arrayList5.get(i34);
                                i34++;
                                h hVar14 = hVar13;
                                hVar14.h();
                                hVar14.f47a = false;
                                ArrayList<h> arrayList11 = arrayList5;
                                l lVar6 = hVar14.f53d;
                                lVar6.f4394e.j = false;
                                lVar6.f4396g = false;
                                lVar6.n();
                                n nVar6 = hVar14.f55e;
                                nVar6.f4394e.j = false;
                                nVar6.f4396g = false;
                                nVar6.m();
                                arrayList5 = arrayList11;
                            }
                            i32 = 0;
                            iVar4.h();
                            iVar4.f47a = false;
                            l lVar7 = iVar4.f53d;
                            lVar7.f4394e.j = false;
                            lVar7.f4396g = false;
                            lVar7.n();
                            n nVar7 = iVar4.f55e;
                            nVar7.f4394e.j = false;
                            nVar7.f4396g = false;
                            nVar7.m();
                            eVar.c();
                        } else {
                            i32 = 0;
                        }
                        eVar.b(eVar.f4352d);
                        iVar4.f48a0 = i32;
                        iVar4.f50b0 = i32;
                        iVar4.f53d.f4397h.d(i32);
                        iVar4.f55e.f4397h.d(i32);
                        i33 = 1073741824;
                        if (mode == 1073741824) {
                            zU = iVar.U(i32, zB);
                            i17 = 1;
                        } else {
                            i17 = 0;
                            zU = true;
                        }
                        if (mode2 == 1073741824) {
                            zU &= iVar.U(1, zB);
                            i17++;
                        }
                    }
                    if (zU) {
                        if (mode == i33) {
                            z26 = true;
                        } else {
                            z26 = false;
                        }
                        if (mode2 == i33) {
                            z27 = true;
                        } else {
                            z27 = false;
                        }
                        iVar.P(z26, z27);
                    }
                } else {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    i17 = 0;
                    zU = false;
                }
                if (zU) {
                }
                i18 = iVar.E0;
                if (i16 > 0) {
                    size3 = iVar.f136r0.size();
                    boolean zW2 = iVar.W(64);
                    interfaceC0047b4 = iVar.f95v0;
                    while (i28 < size3) {
                        hVar6 = iVar.f136r0.get(i28);
                        if (!(hVar6 instanceof k)) {
                            aVarJ = hVar6.j(0);
                            aVarJ2 = hVar6.j(1);
                            if (aVarJ == aVar3) {
                                z24 = false;
                            } else {
                                z24 = false;
                            }
                            if (!z24) {
                                if (aVarJ == aVar3) {
                                    z24 = true;
                                }
                                if (aVarJ2 == aVar3) {
                                    z24 = true;
                                }
                                z24 = aVarJ != aVar3 ? true : true;
                            }
                            if (z24) {
                                bVar.a(0, hVar6, interfaceC0047b4);
                            }
                        }
                    }
                    constraintLayout = ((b) interfaceC0047b4).f2367a;
                    childCount = constraintLayout.getChildCount();
                    arrayList4 = constraintLayout.f2313b;
                    while (i29 < childCount) {
                        childAt = constraintLayout.getChildAt(i29);
                        if (childAt instanceof Placeholder) {
                            placeholder = (Placeholder) childAt;
                            if (placeholder.f2386b == null) {
                                a aVar16 = (a) placeholder.getLayoutParams();
                                aVar9 = (a) placeholder.f2386b.getLayoutParams();
                                hVar3 = aVar9.f2357q0;
                                hVar3.f64i0 = 0;
                                hVar4 = aVar16.f2357q0;
                                if (hVar4.U[0] != aVar4) {
                                    hVar4.O(hVar3.q());
                                }
                                hVar5 = aVar16.f2357q0;
                                if (hVar5.U[1] != aVar4) {
                                    hVar5.L(aVar9.f2357q0.k());
                                }
                                aVar9.f2357q0.f64i0 = 8;
                            }
                        }
                    }
                    size4 = arrayList4.size();
                    if (size4 > 0) {
                        while (i30 < size4) {
                            arrayList4.get(i30).getClass();
                        }
                    }
                }
                bVar.c(iVar);
                size2 = arrayList2.size();
                if (i16 > 0) {
                    bVar.b(iVar, 0, iQ2, iK);
                }
                if (size2 > 0) {
                    aVarArr = iVar.U;
                    aVar6 = aVar5;
                    if (aVarArr[0] == aVar6) {
                        z13 = true;
                    } else {
                        z13 = false;
                    }
                    if (aVarArr[1] == aVar6) {
                        z14 = true;
                    } else {
                        z14 = false;
                    }
                    i iVar7 = iVar3;
                    iMax3 = Math.max(iVar.q(), iVar7.f54d0);
                    iMax4 = Math.max(iVar.k(), iVar7.f56e0);
                    i20 = 0;
                    z15 = false;
                    while (true) {
                        aVar7 = e.a.f39d;
                        aVar8 = e.a.f38c;
                        if (i20 < size2) {
                            break;
                            break;
                        }
                        ArrayList<h> arrayList12 = arrayList2;
                        hVar2 = arrayList12.get(i20);
                        z21 = z13;
                        if (hVar2 instanceof o) {
                            z22 = z14;
                            interfaceC0047b3 = interfaceC0047b;
                        } else {
                            iQ5 = hVar2.q();
                            iK4 = hVar2.k();
                            z22 = z14;
                            interfaceC0047b3 = interfaceC0047b;
                            zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                            iQ6 = hVar2.q();
                            iK5 = hVar2.k();
                            if (iQ6 != iQ5) {
                                hVar2.O(iQ6);
                                if (z21) {
                                    iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                                }
                                z23 = true;
                            } else {
                                z23 = zA;
                            }
                            if (iK5 != iK4) {
                                hVar2.L(iK5);
                                if (z22) {
                                    iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                                }
                                z23 = true;
                            }
                            z15 = ((o) hVar2).f135z0 | z23;
                        }
                        i20++;
                        z13 = z21;
                        interfaceC0047b = interfaceC0047b3;
                        arrayList2 = arrayList12;
                        z14 = z22;
                        i18 = i18;
                    }
                    int i52 = i18;
                    z16 = z13;
                    z17 = z14;
                    z18 = z15;
                    interfaceC0047b2 = interfaceC0047b;
                    arrayList3 = arrayList2;
                    i21 = 0;
                    while (i21 < 2) {
                        i22 = 0;
                        while (i22 < size2) {
                            hVar = arrayList3.get(i22);
                            if (hVar instanceof a0.l) {
                                if (hVar.f64i0 == 8) {
                                    i25 = size2;
                                    i27 = i21;
                                    i26 = i22;
                                } else {
                                    iQ3 = hVar.q();
                                    iK2 = hVar.k();
                                    i25 = size2;
                                    int i53 = hVar.f52c0;
                                    i26 = i22;
                                    boolean zA3 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                    i27 = i21;
                                    iQ4 = hVar.q();
                                    z19 = zA3;
                                    iK3 = hVar.k();
                                    if (iQ4 != iQ3) {
                                        hVar.O(iQ4);
                                        if (z16) {
                                            iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                        }
                                        z19 = true;
                                    }
                                    if (iK3 != iK2) {
                                        hVar.L(iK3);
                                        if (z17) {
                                            iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                        }
                                        z20 = true;
                                    } else {
                                        z20 = z19;
                                    }
                                    if (hVar.E) {
                                        z18 = z20;
                                    } else {
                                        z18 = z20;
                                    }
                                }
                            } else if (hVar.f64i0 == 8) {
                                i25 = size2;
                                i27 = i21;
                                i26 = i22;
                            } else {
                                iQ3 = hVar.q();
                                iK2 = hVar.k();
                                i25 = size2;
                                int i54 = hVar.f52c0;
                                i26 = i22;
                                boolean zA4 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                i27 = i21;
                                iQ4 = hVar.q();
                                z19 = zA4;
                                iK3 = hVar.k();
                                if (iQ4 != iQ3) {
                                    hVar.O(iQ4);
                                    if (z16) {
                                        iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                    }
                                    z19 = true;
                                }
                                if (iK3 != iK2) {
                                    hVar.L(iK3);
                                    if (z17) {
                                        iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                    }
                                    z20 = true;
                                } else {
                                    z20 = z19;
                                }
                                if (hVar.E) {
                                    z18 = z20;
                                } else {
                                    z18 = z20;
                                }
                            }
                            i22 = i26 + 1;
                            size2 = i25;
                            i21 = i27;
                        }
                        i23 = size2;
                        i24 = i21;
                        if (z18) {
                            break;
                            break;
                        }
                        i21 = i24 + 1;
                        bVar.b(iVar, i21, iQ2, iK);
                        size2 = i23;
                        z18 = false;
                    }
                    i19 = i52;
                } else {
                    i19 = i18;
                }
                iVar.E0 = i19;
                y.d.f36942q = iVar.W(512);
            }
            if (childCount2 == 0) {
                iMax2 = Math.max(0, this.f2316e);
            } else {
                iMax2 = i42;
            }
            aVar2 = aVar10;
            iQ = iVar.q();
            eVar = iVar.f93t0;
            iArr = iVar.C;
            if (iMax == iQ) {
                eVar.f4351c = true;
            } else {
                eVar.f4351c = true;
            }
            iVar.f48a0 = 0;
            iVar.f50b0 = 0;
            iArr[0] = this.f2317f - i44;
            iArr[1] = this.f2318g - i43;
            iVar.f54d0 = 0;
            iVar.f56e0 = 0;
            iVar.M(aVar);
            iVar.O(iMax);
            iVar.N(aVar2);
            iVar.L(iMax2);
            i14 = this.f2315d - i44;
            if (i14 < 0) {
                iVar.f54d0 = 0;
            } else {
                iVar.f54d0 = i14;
            }
            i15 = this.f2316e - i43;
            if (i15 < 0) {
                iVar.f56e0 = 0;
            } else {
                iVar.f56e0 = i15;
            }
            iVar.f98y0 = iMax7;
            iVar.f99z0 = iMax5;
            bVar = iVar.f92s0;
            iVar2 = bVar.f4337c;
            arrayList = bVar.f4335a;
            interfaceC0047b = iVar.f95v0;
            size = iVar.f136r0.size();
            iQ2 = iVar.q();
            iK = iVar.k();
            zB = m.b(i10, 128);
            if (zB) {
                z10 = true;
            } else {
                z10 = true;
            }
            aVar3 = h.a.f89c;
            boolean z35 = z10;
            if (z10) {
                i38 = 0;
                while (true) {
                    i16 = size;
                    if (i38 < size) {
                        hVar7 = iVar.f136r0.get(i38);
                        i39 = i38;
                        aVarArr2 = hVar7.U;
                        if (aVarArr2[0] == aVar3) {
                            z29 = true;
                        } else {
                            z29 = false;
                        }
                        if (aVarArr2[1] == aVar3) {
                            z30 = true;
                        } else {
                            z30 = false;
                        }
                        if (z29) {
                            z31 = false;
                        } else {
                            z31 = false;
                        }
                        if (hVar7.x()) {
                            i38 = i39 + 1;
                            size = i16;
                        } else {
                            i38 = i39 + 1;
                            size = i16;
                        }
                        z11 = false;
                    }
                    z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
                    if (z12) {
                        iMin = Math.min(iArr[0], i41);
                        iMin2 = Math.min(iArr[1], i42);
                        i31 = 1073741824;
                        if (mode == 1073741824) {
                            if (iVar.q() != iMin) {
                                iVar.O(iMin);
                                z25 = true;
                                eVar.f4350b = true;
                            } else {
                                z25 = true;
                            }
                            i31 = 1073741824;
                        } else {
                            z25 = true;
                        }
                        if (mode2 == i31) {
                            if (iVar.k() != iMin2) {
                                iVar.L(iMin2);
                                eVar.f4350b = z25;
                            }
                            i31 = 1073741824;
                        }
                        if (mode == i31) {
                            z12 = z12;
                            iVar3 = iVar2;
                            arrayList2 = arrayList;
                            interfaceC0047b = interfaceC0047b;
                            aVar4 = aVar11;
                            aVar5 = aVar10;
                            iVar4 = eVar.f4349a;
                            if (eVar.f4350b) {
                                arrayList5 = iVar4.f136r0;
                                i34 = 0;
                                while (i34 < size5) {
                                    h hVar15 = arrayList5.get(i34);
                                    i34++;
                                    h hVar16 = hVar15;
                                    hVar16.h();
                                    hVar16.f47a = false;
                                    ArrayList<h> arrayList13 = arrayList5;
                                    l lVar8 = hVar16.f53d;
                                    lVar8.f4394e.j = false;
                                    lVar8.f4396g = false;
                                    lVar8.n();
                                    n nVar8 = hVar16.f55e;
                                    nVar8.f4394e.j = false;
                                    nVar8.f4396g = false;
                                    nVar8.m();
                                    arrayList5 = arrayList13;
                                }
                                i32 = 0;
                                iVar4.h();
                                iVar4.f47a = false;
                                l lVar9 = iVar4.f53d;
                                lVar9.f4394e.j = false;
                                lVar9.f4396g = false;
                                lVar9.n();
                                n nVar9 = iVar4.f55e;
                                nVar9.f4394e.j = false;
                                nVar9.f4396g = false;
                                nVar9.m();
                                eVar.c();
                            } else {
                                i32 = 0;
                            }
                            eVar.b(eVar.f4352d);
                            iVar4.f48a0 = i32;
                            iVar4.f50b0 = i32;
                            iVar4.f53d.f4397h.d(i32);
                            iVar4.f55e.f4397h.d(i32);
                            i33 = 1073741824;
                            if (mode == 1073741824) {
                                zU = iVar.U(i32, zB);
                                i17 = 1;
                            } else {
                                i17 = 0;
                                zU = true;
                            }
                            if (mode2 == 1073741824) {
                                zU &= iVar.U(1, zB);
                                i17++;
                            }
                        } else {
                            z12 = z12;
                            iVar3 = iVar2;
                            arrayList2 = arrayList;
                            interfaceC0047b = interfaceC0047b;
                            aVar4 = aVar11;
                            aVar5 = aVar10;
                            iVar4 = eVar.f4349a;
                            if (eVar.f4350b) {
                                arrayList5 = iVar4.f136r0;
                                i34 = 0;
                                while (i34 < size5) {
                                    h hVar17 = arrayList5.get(i34);
                                    i34++;
                                    h hVar18 = hVar17;
                                    hVar18.h();
                                    hVar18.f47a = false;
                                    ArrayList<h> arrayList14 = arrayList5;
                                    l lVar10 = hVar18.f53d;
                                    lVar10.f4394e.j = false;
                                    lVar10.f4396g = false;
                                    lVar10.n();
                                    n nVar10 = hVar18.f55e;
                                    nVar10.f4394e.j = false;
                                    nVar10.f4396g = false;
                                    nVar10.m();
                                    arrayList5 = arrayList14;
                                }
                                i32 = 0;
                                iVar4.h();
                                iVar4.f47a = false;
                                l lVar11 = iVar4.f53d;
                                lVar11.f4394e.j = false;
                                lVar11.f4396g = false;
                                lVar11.n();
                                n nVar11 = iVar4.f55e;
                                nVar11.f4394e.j = false;
                                nVar11.f4396g = false;
                                nVar11.m();
                                eVar.c();
                            } else {
                                i32 = 0;
                            }
                            eVar.b(eVar.f4352d);
                            iVar4.f48a0 = i32;
                            iVar4.f50b0 = i32;
                            iVar4.f53d.f4397h.d(i32);
                            iVar4.f55e.f4397h.d(i32);
                            i33 = 1073741824;
                            if (mode == 1073741824) {
                                zU = iVar.U(i32, zB);
                                i17 = 1;
                            } else {
                                i17 = 0;
                                zU = true;
                            }
                            if (mode2 == 1073741824) {
                                zU &= iVar.U(1, zB);
                                i17++;
                            }
                        }
                        if (zU) {
                            if (mode == i33) {
                                z26 = true;
                            } else {
                                z26 = false;
                            }
                            if (mode2 == i33) {
                                z27 = true;
                            } else {
                                z27 = false;
                            }
                            iVar.P(z26, z27);
                        }
                    } else {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        i17 = 0;
                        zU = false;
                    }
                    if (zU) {
                    }
                    i18 = iVar.E0;
                    if (i16 > 0) {
                        size3 = iVar.f136r0.size();
                        boolean zW3 = iVar.W(64);
                        interfaceC0047b4 = iVar.f95v0;
                        while (i28 < size3) {
                            hVar6 = iVar.f136r0.get(i28);
                            if (!(hVar6 instanceof k)) {
                                aVarJ = hVar6.j(0);
                                aVarJ2 = hVar6.j(1);
                                if (aVarJ == aVar3) {
                                    z24 = false;
                                } else {
                                    z24 = false;
                                }
                                if (!z24) {
                                    if (aVarJ == aVar3) {
                                        z24 = true;
                                    }
                                    if (aVarJ2 == aVar3) {
                                        z24 = true;
                                    }
                                    if (aVarJ != aVar3) {
                                    }
                                }
                                if (z24) {
                                    bVar.a(0, hVar6, interfaceC0047b4);
                                }
                            }
                        }
                        constraintLayout = ((b) interfaceC0047b4).f2367a;
                        childCount = constraintLayout.getChildCount();
                        arrayList4 = constraintLayout.f2313b;
                        while (i29 < childCount) {
                            childAt = constraintLayout.getChildAt(i29);
                            if (childAt instanceof Placeholder) {
                                placeholder = (Placeholder) childAt;
                                if (placeholder.f2386b == null) {
                                    a aVar17 = (a) placeholder.getLayoutParams();
                                    aVar9 = (a) placeholder.f2386b.getLayoutParams();
                                    hVar3 = aVar9.f2357q0;
                                    hVar3.f64i0 = 0;
                                    hVar4 = aVar17.f2357q0;
                                    if (hVar4.U[0] != aVar4) {
                                        hVar4.O(hVar3.q());
                                    }
                                    hVar5 = aVar17.f2357q0;
                                    if (hVar5.U[1] != aVar4) {
                                        hVar5.L(aVar9.f2357q0.k());
                                    }
                                    aVar9.f2357q0.f64i0 = 8;
                                }
                            }
                        }
                        size4 = arrayList4.size();
                        if (size4 > 0) {
                            while (i30 < size4) {
                                arrayList4.get(i30).getClass();
                            }
                        }
                    }
                    bVar.c(iVar);
                    size2 = arrayList2.size();
                    if (i16 > 0) {
                        bVar.b(iVar, 0, iQ2, iK);
                    }
                    if (size2 > 0) {
                        aVarArr = iVar.U;
                        aVar6 = aVar5;
                        if (aVarArr[0] == aVar6) {
                            z13 = true;
                        } else {
                            z13 = false;
                        }
                        if (aVarArr[1] == aVar6) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        i iVar8 = iVar3;
                        iMax3 = Math.max(iVar.q(), iVar8.f54d0);
                        iMax4 = Math.max(iVar.k(), iVar8.f56e0);
                        i20 = 0;
                        z15 = false;
                        while (true) {
                            aVar7 = e.a.f39d;
                            aVar8 = e.a.f38c;
                            if (i20 < size2) {
                                break;
                                break;
                            }
                            ArrayList<h> arrayList15 = arrayList2;
                            hVar2 = arrayList15.get(i20);
                            z21 = z13;
                            if (hVar2 instanceof o) {
                                z22 = z14;
                                interfaceC0047b3 = interfaceC0047b;
                            } else {
                                iQ5 = hVar2.q();
                                iK4 = hVar2.k();
                                z22 = z14;
                                interfaceC0047b3 = interfaceC0047b;
                                zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                                iQ6 = hVar2.q();
                                iK5 = hVar2.k();
                                if (iQ6 != iQ5) {
                                    hVar2.O(iQ6);
                                    if (z21) {
                                        iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                                    }
                                    z23 = true;
                                } else {
                                    z23 = zA;
                                }
                                if (iK5 != iK4) {
                                    hVar2.L(iK5);
                                    if (z22) {
                                        iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                                    }
                                    z23 = true;
                                }
                                z15 = ((o) hVar2).f135z0 | z23;
                            }
                            i20++;
                            z13 = z21;
                            interfaceC0047b = interfaceC0047b3;
                            arrayList2 = arrayList15;
                            z14 = z22;
                            i18 = i18;
                        }
                        int i55 = i18;
                        z16 = z13;
                        z17 = z14;
                        z18 = z15;
                        interfaceC0047b2 = interfaceC0047b;
                        arrayList3 = arrayList2;
                        i21 = 0;
                        while (i21 < 2) {
                            i22 = 0;
                            while (i22 < size2) {
                                hVar = arrayList3.get(i22);
                                if (hVar instanceof a0.l) {
                                    if (hVar.f64i0 == 8) {
                                        i25 = size2;
                                        i27 = i21;
                                        i26 = i22;
                                    } else {
                                        iQ3 = hVar.q();
                                        iK2 = hVar.k();
                                        i25 = size2;
                                        int i56 = hVar.f52c0;
                                        i26 = i22;
                                        boolean zA5 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                        i27 = i21;
                                        iQ4 = hVar.q();
                                        z19 = zA5;
                                        iK3 = hVar.k();
                                        if (iQ4 != iQ3) {
                                            hVar.O(iQ4);
                                            if (z16) {
                                                iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                            }
                                            z19 = true;
                                        }
                                        if (iK3 != iK2) {
                                            hVar.L(iK3);
                                            if (z17) {
                                                iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                            }
                                            z20 = true;
                                        } else {
                                            z20 = z19;
                                        }
                                        if (hVar.E) {
                                            z18 = z20;
                                        } else {
                                            z18 = z20;
                                        }
                                    }
                                } else if (hVar.f64i0 == 8) {
                                    i25 = size2;
                                    i27 = i21;
                                    i26 = i22;
                                } else {
                                    iQ3 = hVar.q();
                                    iK2 = hVar.k();
                                    i25 = size2;
                                    int i57 = hVar.f52c0;
                                    i26 = i22;
                                    boolean zA6 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                    i27 = i21;
                                    iQ4 = hVar.q();
                                    z19 = zA6;
                                    iK3 = hVar.k();
                                    if (iQ4 != iQ3) {
                                        hVar.O(iQ4);
                                        if (z16) {
                                            iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                        }
                                        z19 = true;
                                    }
                                    if (iK3 != iK2) {
                                        hVar.L(iK3);
                                        if (z17) {
                                            iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                        }
                                        z20 = true;
                                    } else {
                                        z20 = z19;
                                    }
                                    if (hVar.E) {
                                        z18 = z20;
                                    } else {
                                        z18 = z20;
                                    }
                                }
                                i22 = i26 + 1;
                                size2 = i25;
                                i21 = i27;
                            }
                            i23 = size2;
                            i24 = i21;
                            if (z18) {
                                break;
                                break;
                            }
                            i21 = i24 + 1;
                            bVar.b(iVar, i21, iQ2, iK);
                            size2 = i23;
                            z18 = false;
                        }
                        i19 = i55;
                    } else {
                        i19 = i18;
                    }
                    iVar.E0 = i19;
                    y.d.f36942q = iVar.W(512);
                }
            }
            i16 = size;
            z11 = z35;
            z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
            if (z12) {
                iMin = Math.min(iArr[0], i41);
                iMin2 = Math.min(iArr[1], i42);
                i31 = 1073741824;
                if (mode == 1073741824) {
                    if (iVar.q() != iMin) {
                        iVar.O(iMin);
                        z25 = true;
                        eVar.f4350b = true;
                    } else {
                        z25 = true;
                    }
                    i31 = 1073741824;
                } else {
                    z25 = true;
                }
                if (mode2 == i31) {
                    if (iVar.k() != iMin2) {
                        iVar.L(iMin2);
                        eVar.f4350b = z25;
                    }
                    i31 = 1073741824;
                }
                if (mode == i31) {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    iVar4 = eVar.f4349a;
                    if (eVar.f4350b) {
                        arrayList5 = iVar4.f136r0;
                        i34 = 0;
                        while (i34 < size5) {
                            h hVar19 = arrayList5.get(i34);
                            i34++;
                            h hVar110 = hVar19;
                            hVar110.h();
                            hVar110.f47a = false;
                            ArrayList<h> arrayList16 = arrayList5;
                            l lVar12 = hVar110.f53d;
                            lVar12.f4394e.j = false;
                            lVar12.f4396g = false;
                            lVar12.n();
                            n nVar12 = hVar110.f55e;
                            nVar12.f4394e.j = false;
                            nVar12.f4396g = false;
                            nVar12.m();
                            arrayList5 = arrayList16;
                        }
                        i32 = 0;
                        iVar4.h();
                        iVar4.f47a = false;
                        l lVar13 = iVar4.f53d;
                        lVar13.f4394e.j = false;
                        lVar13.f4396g = false;
                        lVar13.n();
                        n nVar13 = iVar4.f55e;
                        nVar13.f4394e.j = false;
                        nVar13.f4396g = false;
                        nVar13.m();
                        eVar.c();
                    } else {
                        i32 = 0;
                    }
                    eVar.b(eVar.f4352d);
                    iVar4.f48a0 = i32;
                    iVar4.f50b0 = i32;
                    iVar4.f53d.f4397h.d(i32);
                    iVar4.f55e.f4397h.d(i32);
                    i33 = 1073741824;
                    if (mode == 1073741824) {
                        zU = iVar.U(i32, zB);
                        i17 = 1;
                    } else {
                        i17 = 0;
                        zU = true;
                    }
                    if (mode2 == 1073741824) {
                        zU &= iVar.U(1, zB);
                        i17++;
                    }
                } else {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    iVar4 = eVar.f4349a;
                    if (eVar.f4350b) {
                        arrayList5 = iVar4.f136r0;
                        i34 = 0;
                        while (i34 < size5) {
                            h hVar111 = arrayList5.get(i34);
                            i34++;
                            h hVar112 = hVar111;
                            hVar112.h();
                            hVar112.f47a = false;
                            ArrayList<h> arrayList17 = arrayList5;
                            l lVar14 = hVar112.f53d;
                            lVar14.f4394e.j = false;
                            lVar14.f4396g = false;
                            lVar14.n();
                            n nVar14 = hVar112.f55e;
                            nVar14.f4394e.j = false;
                            nVar14.f4396g = false;
                            nVar14.m();
                            arrayList5 = arrayList17;
                        }
                        i32 = 0;
                        iVar4.h();
                        iVar4.f47a = false;
                        l lVar15 = iVar4.f53d;
                        lVar15.f4394e.j = false;
                        lVar15.f4396g = false;
                        lVar15.n();
                        n nVar15 = iVar4.f55e;
                        nVar15.f4394e.j = false;
                        nVar15.f4396g = false;
                        nVar15.m();
                        eVar.c();
                    } else {
                        i32 = 0;
                    }
                    eVar.b(eVar.f4352d);
                    iVar4.f48a0 = i32;
                    iVar4.f50b0 = i32;
                    iVar4.f53d.f4397h.d(i32);
                    iVar4.f55e.f4397h.d(i32);
                    i33 = 1073741824;
                    if (mode == 1073741824) {
                        zU = iVar.U(i32, zB);
                        i17 = 1;
                    } else {
                        i17 = 0;
                        zU = true;
                    }
                    if (mode2 == 1073741824) {
                        zU &= iVar.U(1, zB);
                        i17++;
                    }
                }
                if (zU) {
                    if (mode == i33) {
                        z26 = true;
                    } else {
                        z26 = false;
                    }
                    if (mode2 == i33) {
                        z27 = true;
                    } else {
                        z27 = false;
                    }
                    iVar.P(z26, z27);
                }
            } else {
                z12 = z12;
                iVar3 = iVar2;
                arrayList2 = arrayList;
                interfaceC0047b = interfaceC0047b;
                aVar4 = aVar11;
                aVar5 = aVar10;
                i17 = 0;
                zU = false;
            }
            if (zU) {
            }
            i18 = iVar.E0;
            if (i16 > 0) {
                size3 = iVar.f136r0.size();
                boolean zW4 = iVar.W(64);
                interfaceC0047b4 = iVar.f95v0;
                while (i28 < size3) {
                    hVar6 = iVar.f136r0.get(i28);
                    if (!(hVar6 instanceof k)) {
                        aVarJ = hVar6.j(0);
                        aVarJ2 = hVar6.j(1);
                        if (aVarJ == aVar3) {
                            z24 = false;
                        } else {
                            z24 = false;
                        }
                        if (!z24) {
                            if (aVarJ == aVar3) {
                                z24 = true;
                            }
                            if (aVarJ2 == aVar3) {
                                z24 = true;
                            }
                            if (aVarJ != aVar3) {
                            }
                        }
                        if (z24) {
                            bVar.a(0, hVar6, interfaceC0047b4);
                        }
                    }
                }
                constraintLayout = ((b) interfaceC0047b4).f2367a;
                childCount = constraintLayout.getChildCount();
                arrayList4 = constraintLayout.f2313b;
                while (i29 < childCount) {
                    childAt = constraintLayout.getChildAt(i29);
                    if (childAt instanceof Placeholder) {
                        placeholder = (Placeholder) childAt;
                        if (placeholder.f2386b == null) {
                            a aVar18 = (a) placeholder.getLayoutParams();
                            aVar9 = (a) placeholder.f2386b.getLayoutParams();
                            hVar3 = aVar9.f2357q0;
                            hVar3.f64i0 = 0;
                            hVar4 = aVar18.f2357q0;
                            if (hVar4.U[0] != aVar4) {
                                hVar4.O(hVar3.q());
                            }
                            hVar5 = aVar18.f2357q0;
                            if (hVar5.U[1] != aVar4) {
                                hVar5.L(aVar9.f2357q0.k());
                            }
                            aVar9.f2357q0.f64i0 = 8;
                        }
                    }
                }
                size4 = arrayList4.size();
                if (size4 > 0) {
                    while (i30 < size4) {
                        arrayList4.get(i30).getClass();
                    }
                }
            }
            bVar.c(iVar);
            size2 = arrayList2.size();
            if (i16 > 0) {
                bVar.b(iVar, 0, iQ2, iK);
            }
            if (size2 > 0) {
                aVarArr = iVar.U;
                aVar6 = aVar5;
                if (aVarArr[0] == aVar6) {
                    z13 = true;
                } else {
                    z13 = false;
                }
                if (aVarArr[1] == aVar6) {
                    z14 = true;
                } else {
                    z14 = false;
                }
                i iVar9 = iVar3;
                iMax3 = Math.max(iVar.q(), iVar9.f54d0);
                iMax4 = Math.max(iVar.k(), iVar9.f56e0);
                i20 = 0;
                z15 = false;
                while (true) {
                    aVar7 = e.a.f39d;
                    aVar8 = e.a.f38c;
                    if (i20 < size2) {
                        break;
                        break;
                    }
                    ArrayList<h> arrayList18 = arrayList2;
                    hVar2 = arrayList18.get(i20);
                    z21 = z13;
                    if (hVar2 instanceof o) {
                        z22 = z14;
                        interfaceC0047b3 = interfaceC0047b;
                    } else {
                        iQ5 = hVar2.q();
                        iK4 = hVar2.k();
                        z22 = z14;
                        interfaceC0047b3 = interfaceC0047b;
                        zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                        iQ6 = hVar2.q();
                        iK5 = hVar2.k();
                        if (iQ6 != iQ5) {
                            hVar2.O(iQ6);
                            if (z21) {
                                iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                            }
                            z23 = true;
                        } else {
                            z23 = zA;
                        }
                        if (iK5 != iK4) {
                            hVar2.L(iK5);
                            if (z22) {
                                iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                            }
                            z23 = true;
                        }
                        z15 = ((o) hVar2).f135z0 | z23;
                    }
                    i20++;
                    z13 = z21;
                    interfaceC0047b = interfaceC0047b3;
                    arrayList2 = arrayList18;
                    z14 = z22;
                    i18 = i18;
                }
                int i58 = i18;
                z16 = z13;
                z17 = z14;
                z18 = z15;
                interfaceC0047b2 = interfaceC0047b;
                arrayList3 = arrayList2;
                i21 = 0;
                while (i21 < 2) {
                    i22 = 0;
                    while (i22 < size2) {
                        hVar = arrayList3.get(i22);
                        if (hVar instanceof a0.l) {
                            if (hVar.f64i0 == 8) {
                                i25 = size2;
                                i27 = i21;
                                i26 = i22;
                            } else {
                                iQ3 = hVar.q();
                                iK2 = hVar.k();
                                i25 = size2;
                                int i59 = hVar.f52c0;
                                i26 = i22;
                                boolean zA7 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                i27 = i21;
                                iQ4 = hVar.q();
                                z19 = zA7;
                                iK3 = hVar.k();
                                if (iQ4 != iQ3) {
                                    hVar.O(iQ4);
                                    if (z16) {
                                        iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                    }
                                    z19 = true;
                                }
                                if (iK3 != iK2) {
                                    hVar.L(iK3);
                                    if (z17) {
                                        iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                    }
                                    z20 = true;
                                } else {
                                    z20 = z19;
                                }
                                if (hVar.E) {
                                    z18 = z20;
                                } else {
                                    z18 = z20;
                                }
                            }
                        } else if (hVar.f64i0 == 8) {
                            i25 = size2;
                            i27 = i21;
                            i26 = i22;
                        } else {
                            iQ3 = hVar.q();
                            iK2 = hVar.k();
                            i25 = size2;
                            int i510 = hVar.f52c0;
                            i26 = i22;
                            boolean zA8 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                            i27 = i21;
                            iQ4 = hVar.q();
                            z19 = zA8;
                            iK3 = hVar.k();
                            if (iQ4 != iQ3) {
                                hVar.O(iQ4);
                                if (z16) {
                                    iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                }
                                z19 = true;
                            }
                            if (iK3 != iK2) {
                                hVar.L(iK3);
                                if (z17) {
                                    iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                }
                                z20 = true;
                            } else {
                                z20 = z19;
                            }
                            if (hVar.E) {
                                z18 = z20;
                            } else {
                                z18 = z20;
                            }
                        }
                        i22 = i26 + 1;
                        size2 = i25;
                        i21 = i27;
                    }
                    i23 = size2;
                    i24 = i21;
                    if (z18) {
                        break;
                        break;
                    }
                    i21 = i24 + 1;
                    bVar.b(iVar, i21, iQ2, iK);
                    size2 = i23;
                    z18 = false;
                }
                i19 = i58;
            } else {
                i19 = i18;
            }
            iVar.E0 = i19;
            y.d.f36942q = iVar.W(512);
        }
        iMax = childCount2 == 0 ? Math.max(0, this.f2315d) : i41;
        aVar = aVar10;
        i13 = Integer.MIN_VALUE;
        if (mode2 != i13) {
            if (mode2 != 0) {
                if (mode2 != 1073741824) {
                    aVar2 = aVar11;
                    iMax2 = 0;
                } else {
                    iMax2 = Math.min(this.f2318g - i43, i42);
                    aVar2 = aVar11;
                }
            } else if (childCount2 == 0) {
                aVar2 = aVar10;
                iMax2 = Math.max(0, this.f2316e);
            } else {
                iMax2 = 0;
            }
            iQ = iVar.q();
            eVar = iVar.f93t0;
            iArr = iVar.C;
            if (iMax == iQ) {
                eVar.f4351c = true;
            } else {
                eVar.f4351c = true;
            }
            iVar.f48a0 = 0;
            iVar.f50b0 = 0;
            iArr[0] = this.f2317f - i44;
            iArr[1] = this.f2318g - i43;
            iVar.f54d0 = 0;
            iVar.f56e0 = 0;
            iVar.M(aVar);
            iVar.O(iMax);
            iVar.N(aVar2);
            iVar.L(iMax2);
            i14 = this.f2315d - i44;
            if (i14 < 0) {
                iVar.f54d0 = 0;
            } else {
                iVar.f54d0 = i14;
            }
            i15 = this.f2316e - i43;
            if (i15 < 0) {
                iVar.f56e0 = 0;
            } else {
                iVar.f56e0 = i15;
            }
            iVar.f98y0 = iMax7;
            iVar.f99z0 = iMax5;
            bVar = iVar.f92s0;
            iVar2 = bVar.f4337c;
            arrayList = bVar.f4335a;
            interfaceC0047b = iVar.f95v0;
            size = iVar.f136r0.size();
            iQ2 = iVar.q();
            iK = iVar.k();
            zB = m.b(i10, 128);
            if (zB) {
                z10 = true;
            } else {
                z10 = true;
            }
            aVar3 = h.a.f89c;
            boolean z36 = z10;
            if (z10) {
                i38 = 0;
                while (true) {
                    i16 = size;
                    if (i38 < size) {
                        hVar7 = iVar.f136r0.get(i38);
                        i39 = i38;
                        aVarArr2 = hVar7.U;
                        if (aVarArr2[0] == aVar3) {
                            z29 = true;
                        } else {
                            z29 = false;
                        }
                        if (aVarArr2[1] == aVar3) {
                            z30 = true;
                        } else {
                            z30 = false;
                        }
                        if (z29) {
                            z31 = false;
                        } else {
                            z31 = false;
                        }
                        if (hVar7.x()) {
                            i38 = i39 + 1;
                            size = i16;
                        } else {
                            i38 = i39 + 1;
                            size = i16;
                        }
                        z11 = false;
                    }
                    z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
                    if (z12) {
                        iMin = Math.min(iArr[0], i41);
                        iMin2 = Math.min(iArr[1], i42);
                        i31 = 1073741824;
                        if (mode == 1073741824) {
                            if (iVar.q() != iMin) {
                                iVar.O(iMin);
                                z25 = true;
                                eVar.f4350b = true;
                            } else {
                                z25 = true;
                            }
                            i31 = 1073741824;
                        } else {
                            z25 = true;
                        }
                        if (mode2 == i31) {
                            if (iVar.k() != iMin2) {
                                iVar.L(iMin2);
                                eVar.f4350b = z25;
                            }
                            i31 = 1073741824;
                        }
                        if (mode == i31) {
                            z12 = z12;
                            iVar3 = iVar2;
                            arrayList2 = arrayList;
                            interfaceC0047b = interfaceC0047b;
                            aVar4 = aVar11;
                            aVar5 = aVar10;
                            iVar4 = eVar.f4349a;
                            if (eVar.f4350b) {
                                arrayList5 = iVar4.f136r0;
                                i34 = 0;
                                while (i34 < size5) {
                                    h hVar113 = arrayList5.get(i34);
                                    i34++;
                                    h hVar114 = hVar113;
                                    hVar114.h();
                                    hVar114.f47a = false;
                                    ArrayList<h> arrayList19 = arrayList5;
                                    l lVar16 = hVar114.f53d;
                                    lVar16.f4394e.j = false;
                                    lVar16.f4396g = false;
                                    lVar16.n();
                                    n nVar16 = hVar114.f55e;
                                    nVar16.f4394e.j = false;
                                    nVar16.f4396g = false;
                                    nVar16.m();
                                    arrayList5 = arrayList19;
                                }
                                i32 = 0;
                                iVar4.h();
                                iVar4.f47a = false;
                                l lVar17 = iVar4.f53d;
                                lVar17.f4394e.j = false;
                                lVar17.f4396g = false;
                                lVar17.n();
                                n nVar17 = iVar4.f55e;
                                nVar17.f4394e.j = false;
                                nVar17.f4396g = false;
                                nVar17.m();
                                eVar.c();
                            } else {
                                i32 = 0;
                            }
                            eVar.b(eVar.f4352d);
                            iVar4.f48a0 = i32;
                            iVar4.f50b0 = i32;
                            iVar4.f53d.f4397h.d(i32);
                            iVar4.f55e.f4397h.d(i32);
                            i33 = 1073741824;
                            if (mode == 1073741824) {
                                zU = iVar.U(i32, zB);
                                i17 = 1;
                            } else {
                                i17 = 0;
                                zU = true;
                            }
                            if (mode2 == 1073741824) {
                                zU &= iVar.U(1, zB);
                                i17++;
                            }
                        } else {
                            z12 = z12;
                            iVar3 = iVar2;
                            arrayList2 = arrayList;
                            interfaceC0047b = interfaceC0047b;
                            aVar4 = aVar11;
                            aVar5 = aVar10;
                            iVar4 = eVar.f4349a;
                            if (eVar.f4350b) {
                                arrayList5 = iVar4.f136r0;
                                i34 = 0;
                                while (i34 < size5) {
                                    h hVar115 = arrayList5.get(i34);
                                    i34++;
                                    h hVar116 = hVar115;
                                    hVar116.h();
                                    hVar116.f47a = false;
                                    ArrayList<h> arrayList110 = arrayList5;
                                    l lVar18 = hVar116.f53d;
                                    lVar18.f4394e.j = false;
                                    lVar18.f4396g = false;
                                    lVar18.n();
                                    n nVar18 = hVar116.f55e;
                                    nVar18.f4394e.j = false;
                                    nVar18.f4396g = false;
                                    nVar18.m();
                                    arrayList5 = arrayList110;
                                }
                                i32 = 0;
                                iVar4.h();
                                iVar4.f47a = false;
                                l lVar19 = iVar4.f53d;
                                lVar19.f4394e.j = false;
                                lVar19.f4396g = false;
                                lVar19.n();
                                n nVar19 = iVar4.f55e;
                                nVar19.f4394e.j = false;
                                nVar19.f4396g = false;
                                nVar19.m();
                                eVar.c();
                            } else {
                                i32 = 0;
                            }
                            eVar.b(eVar.f4352d);
                            iVar4.f48a0 = i32;
                            iVar4.f50b0 = i32;
                            iVar4.f53d.f4397h.d(i32);
                            iVar4.f55e.f4397h.d(i32);
                            i33 = 1073741824;
                            if (mode == 1073741824) {
                                zU = iVar.U(i32, zB);
                                i17 = 1;
                            } else {
                                i17 = 0;
                                zU = true;
                            }
                            if (mode2 == 1073741824) {
                                zU &= iVar.U(1, zB);
                                i17++;
                            }
                        }
                        if (zU) {
                            if (mode == i33) {
                                z26 = true;
                            } else {
                                z26 = false;
                            }
                            if (mode2 == i33) {
                                z27 = true;
                            } else {
                                z27 = false;
                            }
                            iVar.P(z26, z27);
                        }
                    } else {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        i17 = 0;
                        zU = false;
                    }
                    if (zU) {
                    }
                    i18 = iVar.E0;
                    if (i16 > 0) {
                        size3 = iVar.f136r0.size();
                        boolean zW5 = iVar.W(64);
                        interfaceC0047b4 = iVar.f95v0;
                        while (i28 < size3) {
                            hVar6 = iVar.f136r0.get(i28);
                            if (!(hVar6 instanceof k)) {
                                aVarJ = hVar6.j(0);
                                aVarJ2 = hVar6.j(1);
                                if (aVarJ == aVar3) {
                                    z24 = false;
                                } else {
                                    z24 = false;
                                }
                                if (!z24) {
                                    if (aVarJ == aVar3) {
                                        z24 = true;
                                    }
                                    if (aVarJ2 == aVar3) {
                                        z24 = true;
                                    }
                                    if (aVarJ != aVar3) {
                                    }
                                }
                                if (z24) {
                                    bVar.a(0, hVar6, interfaceC0047b4);
                                }
                            }
                        }
                        constraintLayout = ((b) interfaceC0047b4).f2367a;
                        childCount = constraintLayout.getChildCount();
                        arrayList4 = constraintLayout.f2313b;
                        while (i29 < childCount) {
                            childAt = constraintLayout.getChildAt(i29);
                            if (childAt instanceof Placeholder) {
                                placeholder = (Placeholder) childAt;
                                if (placeholder.f2386b == null) {
                                    a aVar19 = (a) placeholder.getLayoutParams();
                                    aVar9 = (a) placeholder.f2386b.getLayoutParams();
                                    hVar3 = aVar9.f2357q0;
                                    hVar3.f64i0 = 0;
                                    hVar4 = aVar19.f2357q0;
                                    if (hVar4.U[0] != aVar4) {
                                        hVar4.O(hVar3.q());
                                    }
                                    hVar5 = aVar19.f2357q0;
                                    if (hVar5.U[1] != aVar4) {
                                        hVar5.L(aVar9.f2357q0.k());
                                    }
                                    aVar9.f2357q0.f64i0 = 8;
                                }
                            }
                        }
                        size4 = arrayList4.size();
                        if (size4 > 0) {
                            while (i30 < size4) {
                                arrayList4.get(i30).getClass();
                            }
                        }
                    }
                    bVar.c(iVar);
                    size2 = arrayList2.size();
                    if (i16 > 0) {
                        bVar.b(iVar, 0, iQ2, iK);
                    }
                    if (size2 > 0) {
                        aVarArr = iVar.U;
                        aVar6 = aVar5;
                        if (aVarArr[0] == aVar6) {
                            z13 = true;
                        } else {
                            z13 = false;
                        }
                        if (aVarArr[1] == aVar6) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        i iVar10 = iVar3;
                        iMax3 = Math.max(iVar.q(), iVar10.f54d0);
                        iMax4 = Math.max(iVar.k(), iVar10.f56e0);
                        i20 = 0;
                        z15 = false;
                        while (true) {
                            aVar7 = e.a.f39d;
                            aVar8 = e.a.f38c;
                            if (i20 < size2) {
                                break;
                                break;
                            }
                            ArrayList<h> arrayList111 = arrayList2;
                            hVar2 = arrayList111.get(i20);
                            z21 = z13;
                            if (hVar2 instanceof o) {
                                z22 = z14;
                                interfaceC0047b3 = interfaceC0047b;
                            } else {
                                iQ5 = hVar2.q();
                                iK4 = hVar2.k();
                                z22 = z14;
                                interfaceC0047b3 = interfaceC0047b;
                                zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                                iQ6 = hVar2.q();
                                iK5 = hVar2.k();
                                if (iQ6 != iQ5) {
                                    hVar2.O(iQ6);
                                    if (z21) {
                                        iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                                    }
                                    z23 = true;
                                } else {
                                    z23 = zA;
                                }
                                if (iK5 != iK4) {
                                    hVar2.L(iK5);
                                    if (z22) {
                                        iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                                    }
                                    z23 = true;
                                }
                                z15 = ((o) hVar2).f135z0 | z23;
                            }
                            i20++;
                            z13 = z21;
                            interfaceC0047b = interfaceC0047b3;
                            arrayList2 = arrayList111;
                            z14 = z22;
                            i18 = i18;
                        }
                        int i511 = i18;
                        z16 = z13;
                        z17 = z14;
                        z18 = z15;
                        interfaceC0047b2 = interfaceC0047b;
                        arrayList3 = arrayList2;
                        i21 = 0;
                        while (i21 < 2) {
                            i22 = 0;
                            while (i22 < size2) {
                                hVar = arrayList3.get(i22);
                                if (hVar instanceof a0.l) {
                                    if (hVar.f64i0 == 8) {
                                        i25 = size2;
                                        i27 = i21;
                                        i26 = i22;
                                    } else {
                                        iQ3 = hVar.q();
                                        iK2 = hVar.k();
                                        i25 = size2;
                                        int i512 = hVar.f52c0;
                                        i26 = i22;
                                        boolean zA9 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                        i27 = i21;
                                        iQ4 = hVar.q();
                                        z19 = zA9;
                                        iK3 = hVar.k();
                                        if (iQ4 != iQ3) {
                                            hVar.O(iQ4);
                                            if (z16) {
                                                iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                            }
                                            z19 = true;
                                        }
                                        if (iK3 != iK2) {
                                            hVar.L(iK3);
                                            if (z17) {
                                                iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                            }
                                            z20 = true;
                                        } else {
                                            z20 = z19;
                                        }
                                        if (hVar.E) {
                                            z18 = z20;
                                        } else {
                                            z18 = z20;
                                        }
                                    }
                                } else if (hVar.f64i0 == 8) {
                                    i25 = size2;
                                    i27 = i21;
                                    i26 = i22;
                                } else {
                                    iQ3 = hVar.q();
                                    iK2 = hVar.k();
                                    i25 = size2;
                                    int i513 = hVar.f52c0;
                                    i26 = i22;
                                    boolean zA10 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                    i27 = i21;
                                    iQ4 = hVar.q();
                                    z19 = zA10;
                                    iK3 = hVar.k();
                                    if (iQ4 != iQ3) {
                                        hVar.O(iQ4);
                                        if (z16) {
                                            iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                        }
                                        z19 = true;
                                    }
                                    if (iK3 != iK2) {
                                        hVar.L(iK3);
                                        if (z17) {
                                            iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                        }
                                        z20 = true;
                                    } else {
                                        z20 = z19;
                                    }
                                    if (hVar.E) {
                                        z18 = z20;
                                    } else {
                                        z18 = z20;
                                    }
                                }
                                i22 = i26 + 1;
                                size2 = i25;
                                i21 = i27;
                            }
                            i23 = size2;
                            i24 = i21;
                            if (z18) {
                                break;
                                break;
                            }
                            i21 = i24 + 1;
                            bVar.b(iVar, i21, iQ2, iK);
                            size2 = i23;
                            z18 = false;
                        }
                        i19 = i511;
                    } else {
                        i19 = i18;
                    }
                    iVar.E0 = i19;
                    y.d.f36942q = iVar.W(512);
                }
            }
            i16 = size;
            z11 = z36;
            z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
            if (z12) {
                iMin = Math.min(iArr[0], i41);
                iMin2 = Math.min(iArr[1], i42);
                i31 = 1073741824;
                if (mode == 1073741824) {
                    if (iVar.q() != iMin) {
                        iVar.O(iMin);
                        z25 = true;
                        eVar.f4350b = true;
                    } else {
                        z25 = true;
                    }
                    i31 = 1073741824;
                } else {
                    z25 = true;
                }
                if (mode2 == i31) {
                    if (iVar.k() != iMin2) {
                        iVar.L(iMin2);
                        eVar.f4350b = z25;
                    }
                    i31 = 1073741824;
                }
                if (mode == i31) {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    iVar4 = eVar.f4349a;
                    if (eVar.f4350b) {
                        arrayList5 = iVar4.f136r0;
                        i34 = 0;
                        while (i34 < size5) {
                            h hVar117 = arrayList5.get(i34);
                            i34++;
                            h hVar118 = hVar117;
                            hVar118.h();
                            hVar118.f47a = false;
                            ArrayList<h> arrayList112 = arrayList5;
                            l lVar110 = hVar118.f53d;
                            lVar110.f4394e.j = false;
                            lVar110.f4396g = false;
                            lVar110.n();
                            n nVar110 = hVar118.f55e;
                            nVar110.f4394e.j = false;
                            nVar110.f4396g = false;
                            nVar110.m();
                            arrayList5 = arrayList112;
                        }
                        i32 = 0;
                        iVar4.h();
                        iVar4.f47a = false;
                        l lVar111 = iVar4.f53d;
                        lVar111.f4394e.j = false;
                        lVar111.f4396g = false;
                        lVar111.n();
                        n nVar111 = iVar4.f55e;
                        nVar111.f4394e.j = false;
                        nVar111.f4396g = false;
                        nVar111.m();
                        eVar.c();
                    } else {
                        i32 = 0;
                    }
                    eVar.b(eVar.f4352d);
                    iVar4.f48a0 = i32;
                    iVar4.f50b0 = i32;
                    iVar4.f53d.f4397h.d(i32);
                    iVar4.f55e.f4397h.d(i32);
                    i33 = 1073741824;
                    if (mode == 1073741824) {
                        zU = iVar.U(i32, zB);
                        i17 = 1;
                    } else {
                        i17 = 0;
                        zU = true;
                    }
                    if (mode2 == 1073741824) {
                        zU &= iVar.U(1, zB);
                        i17++;
                    }
                } else {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    iVar4 = eVar.f4349a;
                    if (eVar.f4350b) {
                        arrayList5 = iVar4.f136r0;
                        i34 = 0;
                        while (i34 < size5) {
                            h hVar119 = arrayList5.get(i34);
                            i34++;
                            h hVar1110 = hVar119;
                            hVar1110.h();
                            hVar1110.f47a = false;
                            ArrayList<h> arrayList113 = arrayList5;
                            l lVar112 = hVar1110.f53d;
                            lVar112.f4394e.j = false;
                            lVar112.f4396g = false;
                            lVar112.n();
                            n nVar112 = hVar1110.f55e;
                            nVar112.f4394e.j = false;
                            nVar112.f4396g = false;
                            nVar112.m();
                            arrayList5 = arrayList113;
                        }
                        i32 = 0;
                        iVar4.h();
                        iVar4.f47a = false;
                        l lVar113 = iVar4.f53d;
                        lVar113.f4394e.j = false;
                        lVar113.f4396g = false;
                        lVar113.n();
                        n nVar113 = iVar4.f55e;
                        nVar113.f4394e.j = false;
                        nVar113.f4396g = false;
                        nVar113.m();
                        eVar.c();
                    } else {
                        i32 = 0;
                    }
                    eVar.b(eVar.f4352d);
                    iVar4.f48a0 = i32;
                    iVar4.f50b0 = i32;
                    iVar4.f53d.f4397h.d(i32);
                    iVar4.f55e.f4397h.d(i32);
                    i33 = 1073741824;
                    if (mode == 1073741824) {
                        zU = iVar.U(i32, zB);
                        i17 = 1;
                    } else {
                        i17 = 0;
                        zU = true;
                    }
                    if (mode2 == 1073741824) {
                        zU &= iVar.U(1, zB);
                        i17++;
                    }
                }
                if (zU) {
                    if (mode == i33) {
                        z26 = true;
                    } else {
                        z26 = false;
                    }
                    if (mode2 == i33) {
                        z27 = true;
                    } else {
                        z27 = false;
                    }
                    iVar.P(z26, z27);
                }
            } else {
                z12 = z12;
                iVar3 = iVar2;
                arrayList2 = arrayList;
                interfaceC0047b = interfaceC0047b;
                aVar4 = aVar11;
                aVar5 = aVar10;
                i17 = 0;
                zU = false;
            }
            if (zU) {
            }
            i18 = iVar.E0;
            if (i16 > 0) {
                size3 = iVar.f136r0.size();
                boolean zW6 = iVar.W(64);
                interfaceC0047b4 = iVar.f95v0;
                while (i28 < size3) {
                    hVar6 = iVar.f136r0.get(i28);
                    if (!(hVar6 instanceof k)) {
                        aVarJ = hVar6.j(0);
                        aVarJ2 = hVar6.j(1);
                        if (aVarJ == aVar3) {
                            z24 = false;
                        } else {
                            z24 = false;
                        }
                        if (!z24) {
                            if (aVarJ == aVar3) {
                                z24 = true;
                            }
                            if (aVarJ2 == aVar3) {
                                z24 = true;
                            }
                            if (aVarJ != aVar3) {
                            }
                        }
                        if (z24) {
                            bVar.a(0, hVar6, interfaceC0047b4);
                        }
                    }
                }
                constraintLayout = ((b) interfaceC0047b4).f2367a;
                childCount = constraintLayout.getChildCount();
                arrayList4 = constraintLayout.f2313b;
                while (i29 < childCount) {
                    childAt = constraintLayout.getChildAt(i29);
                    if (childAt instanceof Placeholder) {
                        placeholder = (Placeholder) childAt;
                        if (placeholder.f2386b == null) {
                            a aVar110 = (a) placeholder.getLayoutParams();
                            aVar9 = (a) placeholder.f2386b.getLayoutParams();
                            hVar3 = aVar9.f2357q0;
                            hVar3.f64i0 = 0;
                            hVar4 = aVar110.f2357q0;
                            if (hVar4.U[0] != aVar4) {
                                hVar4.O(hVar3.q());
                            }
                            hVar5 = aVar110.f2357q0;
                            if (hVar5.U[1] != aVar4) {
                                hVar5.L(aVar9.f2357q0.k());
                            }
                            aVar9.f2357q0.f64i0 = 8;
                        }
                    }
                }
                size4 = arrayList4.size();
                if (size4 > 0) {
                    while (i30 < size4) {
                        arrayList4.get(i30).getClass();
                    }
                }
            }
            bVar.c(iVar);
            size2 = arrayList2.size();
            if (i16 > 0) {
                bVar.b(iVar, 0, iQ2, iK);
            }
            if (size2 > 0) {
                aVarArr = iVar.U;
                aVar6 = aVar5;
                if (aVarArr[0] == aVar6) {
                    z13 = true;
                } else {
                    z13 = false;
                }
                if (aVarArr[1] == aVar6) {
                    z14 = true;
                } else {
                    z14 = false;
                }
                i iVar11 = iVar3;
                iMax3 = Math.max(iVar.q(), iVar11.f54d0);
                iMax4 = Math.max(iVar.k(), iVar11.f56e0);
                i20 = 0;
                z15 = false;
                while (true) {
                    aVar7 = e.a.f39d;
                    aVar8 = e.a.f38c;
                    if (i20 < size2) {
                        break;
                        break;
                    }
                    ArrayList<h> arrayList114 = arrayList2;
                    hVar2 = arrayList114.get(i20);
                    z21 = z13;
                    if (hVar2 instanceof o) {
                        z22 = z14;
                        interfaceC0047b3 = interfaceC0047b;
                    } else {
                        iQ5 = hVar2.q();
                        iK4 = hVar2.k();
                        z22 = z14;
                        interfaceC0047b3 = interfaceC0047b;
                        zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                        iQ6 = hVar2.q();
                        iK5 = hVar2.k();
                        if (iQ6 != iQ5) {
                            hVar2.O(iQ6);
                            if (z21) {
                                iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                            }
                            z23 = true;
                        } else {
                            z23 = zA;
                        }
                        if (iK5 != iK4) {
                            hVar2.L(iK5);
                            if (z22) {
                                iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                            }
                            z23 = true;
                        }
                        z15 = ((o) hVar2).f135z0 | z23;
                    }
                    i20++;
                    z13 = z21;
                    interfaceC0047b = interfaceC0047b3;
                    arrayList2 = arrayList114;
                    z14 = z22;
                    i18 = i18;
                }
                int i514 = i18;
                z16 = z13;
                z17 = z14;
                z18 = z15;
                interfaceC0047b2 = interfaceC0047b;
                arrayList3 = arrayList2;
                i21 = 0;
                while (i21 < 2) {
                    i22 = 0;
                    while (i22 < size2) {
                        hVar = arrayList3.get(i22);
                        if (hVar instanceof a0.l) {
                            if (hVar.f64i0 == 8) {
                                i25 = size2;
                                i27 = i21;
                                i26 = i22;
                            } else {
                                iQ3 = hVar.q();
                                iK2 = hVar.k();
                                i25 = size2;
                                int i515 = hVar.f52c0;
                                i26 = i22;
                                boolean zA11 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                i27 = i21;
                                iQ4 = hVar.q();
                                z19 = zA11;
                                iK3 = hVar.k();
                                if (iQ4 != iQ3) {
                                    hVar.O(iQ4);
                                    if (z16) {
                                        iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                    }
                                    z19 = true;
                                }
                                if (iK3 != iK2) {
                                    hVar.L(iK3);
                                    if (z17) {
                                        iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                    }
                                    z20 = true;
                                } else {
                                    z20 = z19;
                                }
                                if (hVar.E) {
                                    z18 = z20;
                                } else {
                                    z18 = z20;
                                }
                            }
                        } else if (hVar.f64i0 == 8) {
                            i25 = size2;
                            i27 = i21;
                            i26 = i22;
                        } else {
                            iQ3 = hVar.q();
                            iK2 = hVar.k();
                            i25 = size2;
                            int i516 = hVar.f52c0;
                            i26 = i22;
                            boolean zA12 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                            i27 = i21;
                            iQ4 = hVar.q();
                            z19 = zA12;
                            iK3 = hVar.k();
                            if (iQ4 != iQ3) {
                                hVar.O(iQ4);
                                if (z16) {
                                    iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                }
                                z19 = true;
                            }
                            if (iK3 != iK2) {
                                hVar.L(iK3);
                                if (z17) {
                                    iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                }
                                z20 = true;
                            } else {
                                z20 = z19;
                            }
                            if (hVar.E) {
                                z18 = z20;
                            } else {
                                z18 = z20;
                            }
                        }
                        i22 = i26 + 1;
                        size2 = i25;
                        i21 = i27;
                    }
                    i23 = size2;
                    i24 = i21;
                    if (z18) {
                        break;
                        break;
                    }
                    i21 = i24 + 1;
                    bVar.b(iVar, i21, iQ2, iK);
                    size2 = i23;
                    z18 = false;
                }
                i19 = i514;
            } else {
                i19 = i18;
            }
            iVar.E0 = i19;
            y.d.f36942q = iVar.W(512);
        }
        if (childCount2 == 0) {
            iMax2 = Math.max(0, this.f2316e);
        } else {
            iMax2 = i42;
        }
        aVar2 = aVar10;
        iQ = iVar.q();
        eVar = iVar.f93t0;
        iArr = iVar.C;
        if (iMax == iQ) {
            eVar.f4351c = true;
        } else {
            eVar.f4351c = true;
        }
        iVar.f48a0 = 0;
        iVar.f50b0 = 0;
        iArr[0] = this.f2317f - i44;
        iArr[1] = this.f2318g - i43;
        iVar.f54d0 = 0;
        iVar.f56e0 = 0;
        iVar.M(aVar);
        iVar.O(iMax);
        iVar.N(aVar2);
        iVar.L(iMax2);
        i14 = this.f2315d - i44;
        if (i14 < 0) {
            iVar.f54d0 = 0;
        } else {
            iVar.f54d0 = i14;
        }
        i15 = this.f2316e - i43;
        if (i15 < 0) {
            iVar.f56e0 = 0;
        } else {
            iVar.f56e0 = i15;
        }
        iVar.f98y0 = iMax7;
        iVar.f99z0 = iMax5;
        bVar = iVar.f92s0;
        iVar2 = bVar.f4337c;
        arrayList = bVar.f4335a;
        interfaceC0047b = iVar.f95v0;
        size = iVar.f136r0.size();
        iQ2 = iVar.q();
        iK = iVar.k();
        zB = m.b(i10, 128);
        if (zB) {
            z10 = true;
        } else {
            z10 = true;
        }
        aVar3 = h.a.f89c;
        boolean z37 = z10;
        if (z10) {
            i38 = 0;
            while (true) {
                i16 = size;
                if (i38 < size) {
                    hVar7 = iVar.f136r0.get(i38);
                    i39 = i38;
                    aVarArr2 = hVar7.U;
                    if (aVarArr2[0] == aVar3) {
                        z29 = true;
                    } else {
                        z29 = false;
                    }
                    if (aVarArr2[1] == aVar3) {
                        z30 = true;
                    } else {
                        z30 = false;
                    }
                    if (z29) {
                        z31 = false;
                    } else {
                        z31 = false;
                    }
                    if (hVar7.x()) {
                        i38 = i39 + 1;
                        size = i16;
                    } else {
                        i38 = i39 + 1;
                        size = i16;
                    }
                    z11 = false;
                }
                z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
                if (z12) {
                    iMin = Math.min(iArr[0], i41);
                    iMin2 = Math.min(iArr[1], i42);
                    i31 = 1073741824;
                    if (mode == 1073741824) {
                        if (iVar.q() != iMin) {
                            iVar.O(iMin);
                            z25 = true;
                            eVar.f4350b = true;
                        } else {
                            z25 = true;
                        }
                        i31 = 1073741824;
                    } else {
                        z25 = true;
                    }
                    if (mode2 == i31) {
                        if (iVar.k() != iMin2) {
                            iVar.L(iMin2);
                            eVar.f4350b = z25;
                        }
                        i31 = 1073741824;
                    }
                    if (mode == i31) {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        iVar4 = eVar.f4349a;
                        if (eVar.f4350b) {
                            arrayList5 = iVar4.f136r0;
                            i34 = 0;
                            while (i34 < size5) {
                                h hVar1111 = arrayList5.get(i34);
                                i34++;
                                h hVar1112 = hVar1111;
                                hVar1112.h();
                                hVar1112.f47a = false;
                                ArrayList<h> arrayList115 = arrayList5;
                                l lVar114 = hVar1112.f53d;
                                lVar114.f4394e.j = false;
                                lVar114.f4396g = false;
                                lVar114.n();
                                n nVar114 = hVar1112.f55e;
                                nVar114.f4394e.j = false;
                                nVar114.f4396g = false;
                                nVar114.m();
                                arrayList5 = arrayList115;
                            }
                            i32 = 0;
                            iVar4.h();
                            iVar4.f47a = false;
                            l lVar115 = iVar4.f53d;
                            lVar115.f4394e.j = false;
                            lVar115.f4396g = false;
                            lVar115.n();
                            n nVar115 = iVar4.f55e;
                            nVar115.f4394e.j = false;
                            nVar115.f4396g = false;
                            nVar115.m();
                            eVar.c();
                        } else {
                            i32 = 0;
                        }
                        eVar.b(eVar.f4352d);
                        iVar4.f48a0 = i32;
                        iVar4.f50b0 = i32;
                        iVar4.f53d.f4397h.d(i32);
                        iVar4.f55e.f4397h.d(i32);
                        i33 = 1073741824;
                        if (mode == 1073741824) {
                            zU = iVar.U(i32, zB);
                            i17 = 1;
                        } else {
                            i17 = 0;
                            zU = true;
                        }
                        if (mode2 == 1073741824) {
                            zU &= iVar.U(1, zB);
                            i17++;
                        }
                    } else {
                        z12 = z12;
                        iVar3 = iVar2;
                        arrayList2 = arrayList;
                        interfaceC0047b = interfaceC0047b;
                        aVar4 = aVar11;
                        aVar5 = aVar10;
                        iVar4 = eVar.f4349a;
                        if (eVar.f4350b) {
                            arrayList5 = iVar4.f136r0;
                            i34 = 0;
                            while (i34 < size5) {
                                h hVar1113 = arrayList5.get(i34);
                                i34++;
                                h hVar1114 = hVar1113;
                                hVar1114.h();
                                hVar1114.f47a = false;
                                ArrayList<h> arrayList116 = arrayList5;
                                l lVar116 = hVar1114.f53d;
                                lVar116.f4394e.j = false;
                                lVar116.f4396g = false;
                                lVar116.n();
                                n nVar116 = hVar1114.f55e;
                                nVar116.f4394e.j = false;
                                nVar116.f4396g = false;
                                nVar116.m();
                                arrayList5 = arrayList116;
                            }
                            i32 = 0;
                            iVar4.h();
                            iVar4.f47a = false;
                            l lVar117 = iVar4.f53d;
                            lVar117.f4394e.j = false;
                            lVar117.f4396g = false;
                            lVar117.n();
                            n nVar117 = iVar4.f55e;
                            nVar117.f4394e.j = false;
                            nVar117.f4396g = false;
                            nVar117.m();
                            eVar.c();
                        } else {
                            i32 = 0;
                        }
                        eVar.b(eVar.f4352d);
                        iVar4.f48a0 = i32;
                        iVar4.f50b0 = i32;
                        iVar4.f53d.f4397h.d(i32);
                        iVar4.f55e.f4397h.d(i32);
                        i33 = 1073741824;
                        if (mode == 1073741824) {
                            zU = iVar.U(i32, zB);
                            i17 = 1;
                        } else {
                            i17 = 0;
                            zU = true;
                        }
                        if (mode2 == 1073741824) {
                            zU &= iVar.U(1, zB);
                            i17++;
                        }
                    }
                    if (zU) {
                        if (mode == i33) {
                            z26 = true;
                        } else {
                            z26 = false;
                        }
                        if (mode2 == i33) {
                            z27 = true;
                        } else {
                            z27 = false;
                        }
                        iVar.P(z26, z27);
                    }
                } else {
                    z12 = z12;
                    iVar3 = iVar2;
                    arrayList2 = arrayList;
                    interfaceC0047b = interfaceC0047b;
                    aVar4 = aVar11;
                    aVar5 = aVar10;
                    i17 = 0;
                    zU = false;
                }
                if (zU) {
                }
                i18 = iVar.E0;
                if (i16 > 0) {
                    size3 = iVar.f136r0.size();
                    boolean zW7 = iVar.W(64);
                    interfaceC0047b4 = iVar.f95v0;
                    while (i28 < size3) {
                        hVar6 = iVar.f136r0.get(i28);
                        if (!(hVar6 instanceof k)) {
                            aVarJ = hVar6.j(0);
                            aVarJ2 = hVar6.j(1);
                            if (aVarJ == aVar3) {
                                z24 = false;
                            } else {
                                z24 = false;
                            }
                            if (!z24) {
                                if (aVarJ == aVar3) {
                                    z24 = true;
                                }
                                if (aVarJ2 == aVar3) {
                                    z24 = true;
                                }
                                if (aVarJ != aVar3) {
                                }
                            }
                            if (z24) {
                                bVar.a(0, hVar6, interfaceC0047b4);
                            }
                        }
                    }
                    constraintLayout = ((b) interfaceC0047b4).f2367a;
                    childCount = constraintLayout.getChildCount();
                    arrayList4 = constraintLayout.f2313b;
                    while (i29 < childCount) {
                        childAt = constraintLayout.getChildAt(i29);
                        if (childAt instanceof Placeholder) {
                            placeholder = (Placeholder) childAt;
                            if (placeholder.f2386b == null) {
                                a aVar111 = (a) placeholder.getLayoutParams();
                                aVar9 = (a) placeholder.f2386b.getLayoutParams();
                                hVar3 = aVar9.f2357q0;
                                hVar3.f64i0 = 0;
                                hVar4 = aVar111.f2357q0;
                                if (hVar4.U[0] != aVar4) {
                                    hVar4.O(hVar3.q());
                                }
                                hVar5 = aVar111.f2357q0;
                                if (hVar5.U[1] != aVar4) {
                                    hVar5.L(aVar9.f2357q0.k());
                                }
                                aVar9.f2357q0.f64i0 = 8;
                            }
                        }
                    }
                    size4 = arrayList4.size();
                    if (size4 > 0) {
                        while (i30 < size4) {
                            arrayList4.get(i30).getClass();
                        }
                    }
                }
                bVar.c(iVar);
                size2 = arrayList2.size();
                if (i16 > 0) {
                    bVar.b(iVar, 0, iQ2, iK);
                }
                if (size2 > 0) {
                    aVarArr = iVar.U;
                    aVar6 = aVar5;
                    if (aVarArr[0] == aVar6) {
                        z13 = true;
                    } else {
                        z13 = false;
                    }
                    if (aVarArr[1] == aVar6) {
                        z14 = true;
                    } else {
                        z14 = false;
                    }
                    i iVar12 = iVar3;
                    iMax3 = Math.max(iVar.q(), iVar12.f54d0);
                    iMax4 = Math.max(iVar.k(), iVar12.f56e0);
                    i20 = 0;
                    z15 = false;
                    while (true) {
                        aVar7 = e.a.f39d;
                        aVar8 = e.a.f38c;
                        if (i20 < size2) {
                            break;
                            break;
                        }
                        ArrayList<h> arrayList117 = arrayList2;
                        hVar2 = arrayList117.get(i20);
                        z21 = z13;
                        if (hVar2 instanceof o) {
                            z22 = z14;
                            interfaceC0047b3 = interfaceC0047b;
                        } else {
                            iQ5 = hVar2.q();
                            iK4 = hVar2.k();
                            z22 = z14;
                            interfaceC0047b3 = interfaceC0047b;
                            zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                            iQ6 = hVar2.q();
                            iK5 = hVar2.k();
                            if (iQ6 != iQ5) {
                                hVar2.O(iQ6);
                                if (z21) {
                                    iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                                }
                                z23 = true;
                            } else {
                                z23 = zA;
                            }
                            if (iK5 != iK4) {
                                hVar2.L(iK5);
                                if (z22) {
                                    iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                                }
                                z23 = true;
                            }
                            z15 = ((o) hVar2).f135z0 | z23;
                        }
                        i20++;
                        z13 = z21;
                        interfaceC0047b = interfaceC0047b3;
                        arrayList2 = arrayList117;
                        z14 = z22;
                        i18 = i18;
                    }
                    int i517 = i18;
                    z16 = z13;
                    z17 = z14;
                    z18 = z15;
                    interfaceC0047b2 = interfaceC0047b;
                    arrayList3 = arrayList2;
                    i21 = 0;
                    while (i21 < 2) {
                        i22 = 0;
                        while (i22 < size2) {
                            hVar = arrayList3.get(i22);
                            if (hVar instanceof a0.l) {
                                if (hVar.f64i0 == 8) {
                                    i25 = size2;
                                    i27 = i21;
                                    i26 = i22;
                                } else {
                                    iQ3 = hVar.q();
                                    iK2 = hVar.k();
                                    i25 = size2;
                                    int i518 = hVar.f52c0;
                                    i26 = i22;
                                    boolean zA13 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                    i27 = i21;
                                    iQ4 = hVar.q();
                                    z19 = zA13;
                                    iK3 = hVar.k();
                                    if (iQ4 != iQ3) {
                                        hVar.O(iQ4);
                                        if (z16) {
                                            iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                        }
                                        z19 = true;
                                    }
                                    if (iK3 != iK2) {
                                        hVar.L(iK3);
                                        if (z17) {
                                            iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                        }
                                        z20 = true;
                                    } else {
                                        z20 = z19;
                                    }
                                    if (hVar.E) {
                                        z18 = z20;
                                    } else {
                                        z18 = z20;
                                    }
                                }
                            } else if (hVar.f64i0 == 8) {
                                i25 = size2;
                                i27 = i21;
                                i26 = i22;
                            } else {
                                iQ3 = hVar.q();
                                iK2 = hVar.k();
                                i25 = size2;
                                int i519 = hVar.f52c0;
                                i26 = i22;
                                boolean zA14 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                                i27 = i21;
                                iQ4 = hVar.q();
                                z19 = zA14;
                                iK3 = hVar.k();
                                if (iQ4 != iQ3) {
                                    hVar.O(iQ4);
                                    if (z16) {
                                        iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                    }
                                    z19 = true;
                                }
                                if (iK3 != iK2) {
                                    hVar.L(iK3);
                                    if (z17) {
                                        iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                    }
                                    z20 = true;
                                } else {
                                    z20 = z19;
                                }
                                if (hVar.E) {
                                    z18 = z20;
                                } else {
                                    z18 = z20;
                                }
                            }
                            i22 = i26 + 1;
                            size2 = i25;
                            i21 = i27;
                        }
                        i23 = size2;
                        i24 = i21;
                        if (z18) {
                            break;
                            break;
                        }
                        i21 = i24 + 1;
                        bVar.b(iVar, i21, iQ2, iK);
                        size2 = i23;
                        z18 = false;
                    }
                    i19 = i517;
                } else {
                    i19 = i18;
                }
                iVar.E0 = i19;
                y.d.f36942q = iVar.W(512);
            }
        }
        i16 = size;
        z11 = z37;
        z12 = z11 & ((mode != 1073741824 && mode2 == 1073741824) || zB);
        if (z12) {
            iMin = Math.min(iArr[0], i41);
            iMin2 = Math.min(iArr[1], i42);
            i31 = 1073741824;
            if (mode == 1073741824) {
                if (iVar.q() != iMin) {
                    iVar.O(iMin);
                    z25 = true;
                    eVar.f4350b = true;
                } else {
                    z25 = true;
                }
                i31 = 1073741824;
            } else {
                z25 = true;
            }
            if (mode2 == i31) {
                if (iVar.k() != iMin2) {
                    iVar.L(iMin2);
                    eVar.f4350b = z25;
                }
                i31 = 1073741824;
            }
            if (mode == i31) {
                z12 = z12;
                iVar3 = iVar2;
                arrayList2 = arrayList;
                interfaceC0047b = interfaceC0047b;
                aVar4 = aVar11;
                aVar5 = aVar10;
                iVar4 = eVar.f4349a;
                if (eVar.f4350b) {
                    arrayList5 = iVar4.f136r0;
                    i34 = 0;
                    while (i34 < size5) {
                        h hVar1115 = arrayList5.get(i34);
                        i34++;
                        h hVar1116 = hVar1115;
                        hVar1116.h();
                        hVar1116.f47a = false;
                        ArrayList<h> arrayList118 = arrayList5;
                        l lVar118 = hVar1116.f53d;
                        lVar118.f4394e.j = false;
                        lVar118.f4396g = false;
                        lVar118.n();
                        n nVar118 = hVar1116.f55e;
                        nVar118.f4394e.j = false;
                        nVar118.f4396g = false;
                        nVar118.m();
                        arrayList5 = arrayList118;
                    }
                    i32 = 0;
                    iVar4.h();
                    iVar4.f47a = false;
                    l lVar119 = iVar4.f53d;
                    lVar119.f4394e.j = false;
                    lVar119.f4396g = false;
                    lVar119.n();
                    n nVar119 = iVar4.f55e;
                    nVar119.f4394e.j = false;
                    nVar119.f4396g = false;
                    nVar119.m();
                    eVar.c();
                } else {
                    i32 = 0;
                }
                eVar.b(eVar.f4352d);
                iVar4.f48a0 = i32;
                iVar4.f50b0 = i32;
                iVar4.f53d.f4397h.d(i32);
                iVar4.f55e.f4397h.d(i32);
                i33 = 1073741824;
                if (mode == 1073741824) {
                    zU = iVar.U(i32, zB);
                    i17 = 1;
                } else {
                    i17 = 0;
                    zU = true;
                }
                if (mode2 == 1073741824) {
                    zU &= iVar.U(1, zB);
                    i17++;
                }
            } else {
                z12 = z12;
                iVar3 = iVar2;
                arrayList2 = arrayList;
                interfaceC0047b = interfaceC0047b;
                aVar4 = aVar11;
                aVar5 = aVar10;
                iVar4 = eVar.f4349a;
                if (eVar.f4350b) {
                    arrayList5 = iVar4.f136r0;
                    i34 = 0;
                    while (i34 < size5) {
                        h hVar1117 = arrayList5.get(i34);
                        i34++;
                        h hVar1118 = hVar1117;
                        hVar1118.h();
                        hVar1118.f47a = false;
                        ArrayList<h> arrayList119 = arrayList5;
                        l lVar1110 = hVar1118.f53d;
                        lVar1110.f4394e.j = false;
                        lVar1110.f4396g = false;
                        lVar1110.n();
                        n nVar1110 = hVar1118.f55e;
                        nVar1110.f4394e.j = false;
                        nVar1110.f4396g = false;
                        nVar1110.m();
                        arrayList5 = arrayList119;
                    }
                    i32 = 0;
                    iVar4.h();
                    iVar4.f47a = false;
                    l lVar1111 = iVar4.f53d;
                    lVar1111.f4394e.j = false;
                    lVar1111.f4396g = false;
                    lVar1111.n();
                    n nVar1111 = iVar4.f55e;
                    nVar1111.f4394e.j = false;
                    nVar1111.f4396g = false;
                    nVar1111.m();
                    eVar.c();
                } else {
                    i32 = 0;
                }
                eVar.b(eVar.f4352d);
                iVar4.f48a0 = i32;
                iVar4.f50b0 = i32;
                iVar4.f53d.f4397h.d(i32);
                iVar4.f55e.f4397h.d(i32);
                i33 = 1073741824;
                if (mode == 1073741824) {
                    zU = iVar.U(i32, zB);
                    i17 = 1;
                } else {
                    i17 = 0;
                    zU = true;
                }
                if (mode2 == 1073741824) {
                    zU &= iVar.U(1, zB);
                    i17++;
                }
            }
            if (zU) {
                if (mode == i33) {
                    z26 = true;
                } else {
                    z26 = false;
                }
                if (mode2 == i33) {
                    z27 = true;
                } else {
                    z27 = false;
                }
                iVar.P(z26, z27);
            }
        } else {
            z12 = z12;
            iVar3 = iVar2;
            arrayList2 = arrayList;
            interfaceC0047b = interfaceC0047b;
            aVar4 = aVar11;
            aVar5 = aVar10;
            i17 = 0;
            zU = false;
        }
        if (zU) {
        }
        i18 = iVar.E0;
        if (i16 > 0) {
            size3 = iVar.f136r0.size();
            boolean zW8 = iVar.W(64);
            interfaceC0047b4 = iVar.f95v0;
            while (i28 < size3) {
                hVar6 = iVar.f136r0.get(i28);
                if (!(hVar6 instanceof k)) {
                    aVarJ = hVar6.j(0);
                    aVarJ2 = hVar6.j(1);
                    if (aVarJ == aVar3) {
                        z24 = false;
                    } else {
                        z24 = false;
                    }
                    if (!z24) {
                        if (aVarJ == aVar3) {
                            z24 = true;
                        }
                        if (aVarJ2 == aVar3) {
                            z24 = true;
                        }
                        if (aVarJ != aVar3) {
                        }
                    }
                    if (z24) {
                        bVar.a(0, hVar6, interfaceC0047b4);
                    }
                }
            }
            constraintLayout = ((b) interfaceC0047b4).f2367a;
            childCount = constraintLayout.getChildCount();
            arrayList4 = constraintLayout.f2313b;
            while (i29 < childCount) {
                childAt = constraintLayout.getChildAt(i29);
                if (childAt instanceof Placeholder) {
                    placeholder = (Placeholder) childAt;
                    if (placeholder.f2386b == null) {
                        a aVar112 = (a) placeholder.getLayoutParams();
                        aVar9 = (a) placeholder.f2386b.getLayoutParams();
                        hVar3 = aVar9.f2357q0;
                        hVar3.f64i0 = 0;
                        hVar4 = aVar112.f2357q0;
                        if (hVar4.U[0] != aVar4) {
                            hVar4.O(hVar3.q());
                        }
                        hVar5 = aVar112.f2357q0;
                        if (hVar5.U[1] != aVar4) {
                            hVar5.L(aVar9.f2357q0.k());
                        }
                        aVar9.f2357q0.f64i0 = 8;
                    }
                }
            }
            size4 = arrayList4.size();
            if (size4 > 0) {
                while (i30 < size4) {
                    arrayList4.get(i30).getClass();
                }
            }
        }
        bVar.c(iVar);
        size2 = arrayList2.size();
        if (i16 > 0) {
            bVar.b(iVar, 0, iQ2, iK);
        }
        if (size2 > 0) {
            aVarArr = iVar.U;
            aVar6 = aVar5;
            if (aVarArr[0] == aVar6) {
                z13 = true;
            } else {
                z13 = false;
            }
            if (aVarArr[1] == aVar6) {
                z14 = true;
            } else {
                z14 = false;
            }
            i iVar13 = iVar3;
            iMax3 = Math.max(iVar.q(), iVar13.f54d0);
            iMax4 = Math.max(iVar.k(), iVar13.f56e0);
            i20 = 0;
            z15 = false;
            while (true) {
                aVar7 = e.a.f39d;
                aVar8 = e.a.f38c;
                if (i20 < size2) {
                    break;
                    break;
                }
                ArrayList<h> arrayList1110 = arrayList2;
                hVar2 = arrayList1110.get(i20);
                z21 = z13;
                if (hVar2 instanceof o) {
                    z22 = z14;
                    interfaceC0047b3 = interfaceC0047b;
                } else {
                    iQ5 = hVar2.q();
                    iK4 = hVar2.k();
                    z22 = z14;
                    interfaceC0047b3 = interfaceC0047b;
                    zA = z15 | bVar.a(1, hVar2, interfaceC0047b3);
                    iQ6 = hVar2.q();
                    iK5 = hVar2.k();
                    if (iQ6 != iQ5) {
                        hVar2.O(iQ6);
                        if (z21) {
                            iMax3 = Math.max(iMax3, hVar2.i(aVar8).e() + hVar2.r() + hVar2.W);
                        }
                        z23 = true;
                    } else {
                        z23 = zA;
                    }
                    if (iK5 != iK4) {
                        hVar2.L(iK5);
                        if (z22) {
                            iMax4 = Math.max(iMax4, hVar2.i(aVar7).e() + hVar2.s() + hVar2.X);
                        }
                        z23 = true;
                    }
                    z15 = ((o) hVar2).f135z0 | z23;
                }
                i20++;
                z13 = z21;
                interfaceC0047b = interfaceC0047b3;
                arrayList2 = arrayList1110;
                z14 = z22;
                i18 = i18;
            }
            int i5110 = i18;
            z16 = z13;
            z17 = z14;
            z18 = z15;
            interfaceC0047b2 = interfaceC0047b;
            arrayList3 = arrayList2;
            i21 = 0;
            while (i21 < 2) {
                i22 = 0;
                while (i22 < size2) {
                    hVar = arrayList3.get(i22);
                    if (hVar instanceof a0.l) {
                        if (hVar.f64i0 == 8) {
                            i25 = size2;
                            i27 = i21;
                            i26 = i22;
                        } else {
                            iQ3 = hVar.q();
                            iK2 = hVar.k();
                            i25 = size2;
                            int i5111 = hVar.f52c0;
                            i26 = i22;
                            boolean zA15 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                            i27 = i21;
                            iQ4 = hVar.q();
                            z19 = zA15;
                            iK3 = hVar.k();
                            if (iQ4 != iQ3) {
                                hVar.O(iQ4);
                                if (z16) {
                                    iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                                }
                                z19 = true;
                            }
                            if (iK3 != iK2) {
                                hVar.L(iK3);
                                if (z17) {
                                    iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                                }
                                z20 = true;
                            } else {
                                z20 = z19;
                            }
                            if (hVar.E) {
                                z18 = z20;
                            } else {
                                z18 = z20;
                            }
                        }
                    } else if (hVar.f64i0 == 8) {
                        i25 = size2;
                        i27 = i21;
                        i26 = i22;
                    } else {
                        iQ3 = hVar.q();
                        iK2 = hVar.k();
                        i25 = size2;
                        int i5112 = hVar.f52c0;
                        i26 = i22;
                        boolean zA16 = z18 | bVar.a(i21 == 1 ? 2 : 1, hVar, interfaceC0047b2);
                        i27 = i21;
                        iQ4 = hVar.q();
                        z19 = zA16;
                        iK3 = hVar.k();
                        if (iQ4 != iQ3) {
                            hVar.O(iQ4);
                            if (z16) {
                                iMax3 = Math.max(iMax3, hVar.i(aVar8).e() + hVar.r() + hVar.W);
                            }
                            z19 = true;
                        }
                        if (iK3 != iK2) {
                            hVar.L(iK3);
                            if (z17) {
                                iMax4 = Math.max(iMax4, hVar.i(aVar7).e() + hVar.s() + hVar.X);
                            }
                            z20 = true;
                        } else {
                            z20 = z19;
                        }
                        if (hVar.E) {
                            z18 = z20;
                        } else {
                            z18 = z20;
                        }
                    }
                    i22 = i26 + 1;
                    size2 = i25;
                    i21 = i27;
                }
                i23 = size2;
                i24 = i21;
                if (z18) {
                    break;
                    break;
                }
                i21 = i24 + 1;
                bVar.b(iVar, i21, iQ2, iK);
                size2 = i23;
                z18 = false;
            }
            i19 = i5110;
        } else {
            i19 = i18;
        }
        iVar.E0 = i19;
        y.d.f36942q = iVar.W(512);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new a(-2, -2);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new a(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new a(layoutParams);
    }

    public int getMaxHeight() {
        return this.f2318g;
    }

    public int getMaxWidth() {
        return this.f2317f;
    }

    public int getMinHeight() {
        return this.f2316e;
    }

    public int getMinWidth() {
        return this.f2315d;
    }

    public int getOptimizationLevel() {
        return this.f2314c.E0;
    }

    public String getSceneString() {
        int id2;
        StringBuilder sb2 = new StringBuilder();
        i iVar = this.f2314c;
        if (iVar.j == null) {
            int id3 = getId();
            if (id3 != -1) {
                iVar.j = getContext().getResources().getResourceEntryName(id3);
            } else {
                iVar.j = "parent";
            }
        }
        if (iVar.f65j0 == null) {
            iVar.f65j0 = iVar.j;
            Log.v("ConstraintLayout", " setDebugName " + iVar.f65j0);
        }
        ArrayList<h> arrayList = iVar.f136r0;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            h hVar = arrayList.get(i10);
            i10++;
            h hVar2 = hVar;
            View view = hVar2.f62h0;
            if (view != null) {
                if (hVar2.j == null && (id2 = view.getId()) != -1) {
                    hVar2.j = getContext().getResources().getResourceEntryName(id2);
                }
                if (hVar2.f65j0 == null) {
                    hVar2.f65j0 = hVar2.j;
                    Log.v("ConstraintLayout", " setDebugName " + hVar2.f65j0);
                }
            }
        }
        iVar.n(sb2);
        return sb2.toString();
    }

    public final void h(h hVar, a aVar, SparseArray<h> sparseArray, int i10, e.a aVar2) {
        View view = this.f2312a.get(i10);
        h hVar2 = sparseArray.get(i10);
        if (hVar2 == null || view == null || !(view.getLayoutParams() instanceof a)) {
            return;
        }
        aVar.f2331c0 = true;
        e.a aVar3 = e.a.f40e;
        if (aVar2 == aVar3) {
            a aVar4 = (a) view.getLayoutParams();
            aVar4.f2331c0 = true;
            aVar4.f2357q0.E = true;
        }
        hVar.i(aVar3).b(hVar2.i(aVar2), aVar.D, aVar.C, true);
        hVar.E = true;
        hVar.i(e.a.f37b).j();
        hVar.i(e.a.f39d).j();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        View content;
        int childCount = getChildCount();
        boolean zIsInEditMode = isInEditMode();
        for (int i14 = 0; i14 < childCount; i14++) {
            View childAt = getChildAt(i14);
            a aVar = (a) childAt.getLayoutParams();
            h hVar = aVar.f2357q0;
            if ((childAt.getVisibility() != 8 || aVar.f2333d0 || aVar.f2335e0 || zIsInEditMode) && !aVar.f2337f0) {
                int iR = hVar.r();
                int iS = hVar.s();
                int iQ = hVar.q() + iR;
                int iK = hVar.k() + iS;
                childAt.layout(iR, iS, iQ, iK);
                if ((childAt instanceof Placeholder) && (content = ((Placeholder) childAt).getContent()) != null) {
                    content.setVisibility(0);
                    content.layout(iR, iS, iQ, iK);
                }
            }
        }
        ArrayList<ConstraintHelper> arrayList = this.f2313b;
        int size = arrayList.size();
        if (size > 0) {
            for (int i15 = 0; i15 < size; i15++) {
                arrayList.get(i15).k();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:111:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:127:0x0218  */
    /* JADX WARN: Code duplicated, block: B:177:0x0365  */
    /* JADX WARN: Code duplicated, block: B:179:0x036f  */
    /* JADX WARN: Code duplicated, block: B:182:0x037d  */
    /* JADX WARN: Code duplicated, block: B:189:0x039b  */
    /* JADX WARN: Code duplicated, block: B:191:0x03a5  */
    /* JADX WARN: Code duplicated, block: B:192:0x03b5  */
    /* JADX WARN: Code duplicated, block: B:194:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:199:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:202:0x03e8  */
    /* JADX WARN: Code duplicated, block: B:204:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:205:0x0402  */
    /* JADX WARN: Code duplicated, block: B:207:0x0405  */
    /* JADX WARN: Code duplicated, block: B:214:0x0427  */
    /* JADX WARN: Code duplicated, block: B:216:0x0433  */
    /* JADX WARN: Code duplicated, block: B:218:0x0437  */
    /* JADX WARN: Code duplicated, block: B:219:0x0440  */
    /* JADX WARN: Code duplicated, block: B:221:0x044a  */
    /* JADX WARN: Code duplicated, block: B:224:0x0451  */
    /* JADX WARN: Code duplicated, block: B:227:0x0459  */
    /* JADX WARN: Code duplicated, block: B:300:0x0588  */
    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        boolean z10;
        int i12;
        boolean z11;
        h hVar;
        e.a aVar;
        h hVar2;
        e.a aVar2;
        e.a aVar3;
        e.a aVar4;
        h hVar3;
        e.a aVar5;
        int i13;
        int i14;
        int i15;
        e.a aVar6;
        e.a aVar7;
        h hVar4;
        int i16;
        e.a aVar8;
        int i17;
        h hVar5;
        a aVar9;
        int i18;
        int i19;
        int i20;
        h hVar6;
        e.a aVar10;
        float f10;
        h hVar7;
        h hVar8;
        e.a aVar11;
        h hVar9;
        SparseArray<h> sparseArray;
        boolean z12;
        int i21;
        int i22;
        int i23;
        float fAbs;
        int i24;
        ArrayList<ConstraintHelper> arrayList;
        String str;
        int iG;
        h hVar10;
        ConstraintLayout constraintLayout = this;
        boolean z13 = constraintLayout.f2319h;
        constraintLayout.f2319h = z13;
        int i25 = 0;
        if (!z13) {
            int childCount = constraintLayout.getChildCount();
            for (int i26 = 0; i26 < childCount; i26++) {
                if (constraintLayout.getChildAt(i26).isLayoutRequested()) {
                    constraintLayout.f2319h = true;
                    break;
                }
            }
        }
        boolean zE = constraintLayout.e();
        i iVar = constraintLayout.f2314c;
        iVar.f96w0 = zE;
        if (constraintLayout.f2319h) {
            constraintLayout.f2319h = false;
            int childCount2 = constraintLayout.getChildCount();
            int i27 = 0;
            while (true) {
                if (i27 >= childCount2) {
                    z10 = false;
                    break;
                } else {
                    if (constraintLayout.getChildAt(i27).isLayoutRequested()) {
                        z10 = true;
                        break;
                    }
                    i27++;
                }
            }
            if (z10) {
                boolean zIsInEditMode = constraintLayout.isInEditMode();
                int childCount3 = constraintLayout.getChildCount();
                for (int i28 = 0; i28 < childCount3; i28++) {
                    h hVarC = constraintLayout.c(constraintLayout.getChildAt(i28));
                    if (hVarC != null) {
                        hVarC.C();
                    }
                }
                Object obj = null;
                if (zIsInEditMode) {
                    for (int i29 = 0; i29 < childCount3; i29++) {
                        View childAt = constraintLayout.getChildAt(i29);
                        try {
                            String resourceName = constraintLayout.getResources().getResourceName(childAt.getId());
                            Integer numValueOf = Integer.valueOf(childAt.getId());
                            if (resourceName != null) {
                                if (constraintLayout.f2323m == null) {
                                    constraintLayout.f2323m = new HashMap<>();
                                }
                                int iIndexOf = resourceName.indexOf("/");
                                try {
                                    constraintLayout.f2323m.put(iIndexOf != -1 ? resourceName.substring(iIndexOf + 1) : resourceName, numValueOf);
                                } catch (Resources.NotFoundException unused) {
                                }
                            }
                            int iIndexOf2 = resourceName.indexOf(47);
                            if (iIndexOf2 != -1) {
                                resourceName = resourceName.substring(iIndexOf2 + 1);
                            }
                            int id2 = childAt.getId();
                            if (id2 != 0) {
                                View viewFindViewById = constraintLayout.f2312a.get(id2);
                                if (viewFindViewById == null && (viewFindViewById = constraintLayout.findViewById(id2)) != null && viewFindViewById != constraintLayout && viewFindViewById.getParent() == constraintLayout) {
                                    constraintLayout.onViewAdded(viewFindViewById);
                                }
                                hVar10 = viewFindViewById == constraintLayout ? iVar : viewFindViewById == null ? null : ((a) viewFindViewById.getLayoutParams()).f2357q0;
                            }
                            hVar10.f65j0 = resourceName;
                        } catch (Resources.NotFoundException unused2) {
                        }
                    }
                }
                if (constraintLayout.f2322l != -1) {
                    for (int i30 = 0; i30 < childCount3; i30++) {
                        View childAt2 = constraintLayout.getChildAt(i30);
                        if (childAt2.getId() == constraintLayout.f2322l && (childAt2 instanceof Constraints)) {
                            constraintLayout.j = ((Constraints) childAt2).getConstraintSet();
                        }
                    }
                }
                androidx.constraintlayout.widget.b bVar = constraintLayout.j;
                if (bVar != null) {
                    bVar.a(constraintLayout);
                }
                iVar.f136r0.clear();
                ArrayList<ConstraintHelper> arrayList2 = constraintLayout.f2313b;
                int size = arrayList2.size();
                if (size > 0) {
                    int i31 = 0;
                    while (i31 < size) {
                        ConstraintHelper constraintHelper = arrayList2.get(i31);
                        HashMap<Integer, String> map = constraintHelper.f2310i;
                        if (constraintHelper.isInEditMode()) {
                            constraintHelper.setIds(constraintHelper.f2307f);
                        }
                        a0.l lVar = constraintHelper.f2305d;
                        if (lVar == null) {
                            arrayList = arrayList2;
                        } else {
                            lVar.f127s0 = i25;
                            Arrays.fill(lVar.f126r0, obj);
                            int i32 = 0;
                            while (i32 < constraintHelper.f2303b) {
                                int i33 = constraintHelper.f2302a[i32];
                                View viewB = constraintLayout.b(i33);
                                if (viewB == null && (iG = constraintHelper.g(constraintLayout, (str = map.get(Integer.valueOf(i33))))) != 0) {
                                    constraintHelper.f2302a[i32] = iG;
                                    map.put(Integer.valueOf(iG), str);
                                    viewB = constraintLayout.b(iG);
                                }
                                View view = viewB;
                                if (view != null) {
                                    a0.l lVar2 = constraintHelper.f2305d;
                                    h hVarC2 = constraintLayout.c(view);
                                    lVar2.getClass();
                                    if (hVarC2 != lVar2 && hVarC2 != null) {
                                        int i34 = lVar2.f127s0 + 1;
                                        h[] hVarArr = lVar2.f126r0;
                                        if (i34 > hVarArr.length) {
                                            lVar2.f126r0 = (h[]) Arrays.copyOf(hVarArr, hVarArr.length * 2);
                                        }
                                        h[] hVarArr2 = lVar2.f126r0;
                                        int i35 = lVar2.f127s0;
                                        hVarArr2[i35] = hVarC2;
                                        lVar2.f127s0 = i35 + 1;
                                    }
                                }
                                i32++;
                                arrayList2 = arrayList2;
                            }
                            arrayList = arrayList2;
                            constraintHelper.f2305d.S();
                        }
                        i31++;
                        arrayList2 = arrayList;
                        obj = null;
                        i25 = 0;
                    }
                }
                for (int i36 = 0; i36 < childCount3; i36++) {
                    View childAt3 = constraintLayout.getChildAt(i36);
                    if (childAt3 instanceof Placeholder) {
                        Placeholder placeholder = (Placeholder) childAt3;
                        if (placeholder.f2385a == -1 && !placeholder.isInEditMode()) {
                            placeholder.setVisibility(placeholder.f2387c);
                        }
                        View viewFindViewById2 = constraintLayout.findViewById(placeholder.f2385a);
                        placeholder.f2386b = viewFindViewById2;
                        if (viewFindViewById2 != null) {
                            ((a) viewFindViewById2.getLayoutParams()).f2337f0 = true;
                            placeholder.f2386b.setVisibility(0);
                            placeholder.setVisibility(0);
                        }
                    }
                }
                SparseArray<h> sparseArray2 = constraintLayout.f2324n;
                sparseArray2.clear();
                sparseArray2.put(0, iVar);
                sparseArray2.put(constraintLayout.getId(), iVar);
                for (int i37 = 0; i37 < childCount3; i37++) {
                    View childAt4 = constraintLayout.getChildAt(i37);
                    sparseArray2.put(childAt4.getId(), constraintLayout.c(childAt4));
                }
                int i38 = 0;
                while (i38 < childCount3) {
                    View childAt5 = constraintLayout.getChildAt(i38);
                    h hVarC3 = constraintLayout.c(childAt5);
                    if (hVarC3 == null) {
                        sparseArray = sparseArray2;
                        i12 = i38;
                        z11 = z10;
                        z12 = zIsInEditMode;
                        i21 = childCount3;
                    } else {
                        a aVar12 = (a) childAt5.getLayoutParams();
                        iVar.f136r0.add(hVarC3);
                        h hVar11 = hVarC3.V;
                        if (hVar11 != null) {
                            ((a0.p) hVar11).f136r0.remove(hVarC3);
                            hVarC3.C();
                        }
                        hVarC3.V = iVar;
                        aVar12.a();
                        hVarC3.f64i0 = childAt5.getVisibility();
                        if (aVar12.f2337f0) {
                            hVarC3.F = true;
                            hVarC3.f64i0 = 8;
                        }
                        hVarC3.f62h0 = childAt5;
                        if (childAt5 instanceof ConstraintHelper) {
                            ((ConstraintHelper) childAt5).j(hVarC3, iVar.f96w0);
                        }
                        if (aVar12.f2333d0) {
                            k kVar = (k) hVarC3;
                            int i39 = aVar12.f2352n0;
                            int i40 = aVar12.o0;
                            float f11 = aVar12.f2355p0;
                            if (f11 != -1.0f) {
                                if (f11 > -1.0f) {
                                    kVar.f120r0 = f11;
                                    kVar.f121s0 = -1;
                                    kVar.f122t0 = -1;
                                }
                            } else if (i39 != -1) {
                                if (i39 > -1) {
                                    kVar.f120r0 = -1.0f;
                                    kVar.f121s0 = i39;
                                    kVar.f122t0 = -1;
                                }
                            } else if (i40 != -1 && i40 > -1) {
                                kVar.f120r0 = -1.0f;
                                kVar.f121s0 = -1;
                                kVar.f122t0 = i40;
                            }
                            sparseArray = sparseArray2;
                            i12 = i38;
                            z11 = z10;
                            z12 = zIsInEditMode;
                            i21 = childCount3;
                        } else {
                            int i41 = aVar12.f2339g0;
                            int i42 = aVar12.f2341h0;
                            int i43 = aVar12.f2343i0;
                            int i44 = aVar12.f2344j0;
                            int i45 = aVar12.f2346k0;
                            int i46 = aVar12.f2348l0;
                            i12 = i38;
                            float f12 = aVar12.f2350m0;
                            int i47 = aVar12.f2354p;
                            e.a aVar13 = e.a.f38c;
                            e.a aVar14 = e.a.f36a;
                            z11 = z10;
                            e.a aVar15 = e.a.f39d;
                            e.a aVar16 = e.a.f37b;
                            if (i47 != -1) {
                                h hVar12 = sparseArray2.get(i47);
                                if (hVar12 != null) {
                                    float f13 = aVar12.f2358r;
                                    int i48 = aVar12.f2356q;
                                    e.a aVar17 = e.a.f41f;
                                    hVarC3.v(aVar17, hVar12, aVar17, i48, 0);
                                    hVarC3.D = f13;
                                }
                                constraintLayout = this;
                                hVar6 = hVarC3;
                                aVar9 = aVar12;
                                aVar5 = aVar13;
                                aVar4 = aVar14;
                                aVar10 = aVar15;
                                aVar8 = aVar16;
                            } else {
                                if (i41 != -1) {
                                    h hVar13 = sparseArray2.get(i41);
                                    if (hVar13 != null) {
                                        hVar = hVarC3;
                                        aVar = aVar14;
                                        hVar.v(aVar, hVar13, aVar14, ((ViewGroup.MarginLayoutParams) aVar12).leftMargin, i45);
                                    } else {
                                        hVar = hVarC3;
                                        aVar = aVar14;
                                    }
                                } else {
                                    hVar = hVarC3;
                                    aVar = aVar14;
                                    if (i42 != -1 && (hVar2 = sparseArray2.get(i42)) != null) {
                                        hVar.v(aVar, hVar2, aVar13, ((ViewGroup.MarginLayoutParams) aVar12).leftMargin, i45);
                                        aVar2 = aVar;
                                        aVar3 = aVar13;
                                    }
                                    if (i43 != -1) {
                                        hVar9 = sparseArray2.get(i43);
                                        if (hVar9 != null) {
                                            hVar.v(aVar3, hVar9, aVar2, ((ViewGroup.MarginLayoutParams) aVar12).rightMargin, i46);
                                        }
                                        aVar4 = aVar2;
                                    } else {
                                        aVar4 = aVar2;
                                        if (i44 != -1 && (hVar3 = sparseArray2.get(i44)) != null) {
                                            hVar.v(aVar3, hVar3, aVar3, ((ViewGroup.MarginLayoutParams) aVar12).rightMargin, i46);
                                        }
                                    }
                                    aVar5 = aVar3;
                                    i13 = aVar12.f2342i;
                                    if (i13 != -1) {
                                        hVar8 = sparseArray2.get(i13);
                                        if (hVar8 != null) {
                                            aVar11 = aVar16;
                                            hVar.v(aVar11, hVar8, aVar16, ((ViewGroup.MarginLayoutParams) aVar12).topMargin, aVar12.f2363x);
                                        } else {
                                            aVar11 = aVar16;
                                        }
                                        aVar6 = aVar11;
                                        aVar7 = aVar15;
                                        i15 = -1;
                                    } else {
                                        i14 = aVar12.j;
                                        i15 = -1;
                                        if (i14 != -1 || (hVar4 = sparseArray2.get(i14)) == null) {
                                            aVar6 = aVar16;
                                            aVar7 = aVar15;
                                        } else {
                                            hVar.v(aVar16, hVar4, aVar15, ((ViewGroup.MarginLayoutParams) aVar12).topMargin, aVar12.f2363x);
                                            aVar6 = aVar16;
                                            aVar7 = aVar15;
                                        }
                                    }
                                    i16 = aVar12.f2345k;
                                    if (i16 != i15) {
                                        hVar7 = sparseArray2.get(i16);
                                        if (hVar7 != null) {
                                            e.a aVar18 = aVar6;
                                            hVar.v(aVar7, hVar7, aVar18, ((ViewGroup.MarginLayoutParams) aVar12).bottomMargin, aVar12.f2365z);
                                            aVar8 = aVar18;
                                        } else {
                                            aVar8 = aVar6;
                                        }
                                    } else {
                                        aVar8 = aVar6;
                                        i17 = aVar12.f2347l;
                                        if (i17 != i15 && (hVar5 = sparseArray2.get(i17)) != null) {
                                            hVar.v(aVar7, hVar5, aVar7, ((ViewGroup.MarginLayoutParams) aVar12).bottomMargin, aVar12.f2365z);
                                        }
                                    }
                                    aVar9 = aVar12;
                                    i18 = aVar9.f2349m;
                                    if (i18 != -1) {
                                        constraintLayout = this;
                                        hVar6 = hVar;
                                        constraintLayout.h(hVar6, aVar9, sparseArray2, i18, e.a.f40e);
                                    } else {
                                        i19 = aVar9.f2351n;
                                        if (i19 != -1) {
                                            constraintLayout = this;
                                            hVar6 = hVar;
                                            constraintLayout.h(hVar6, aVar9, sparseArray2, i19, aVar8);
                                        } else {
                                            i20 = aVar9.f2353o;
                                            constraintLayout = this;
                                            hVar6 = hVar;
                                            aVar10 = aVar7;
                                            if (i20 != -1) {
                                                constraintLayout.h(hVar6, aVar9, sparseArray2, i20, aVar10);
                                            }
                                        }
                                        if (f12 >= 0.0f) {
                                            hVar6.f58f0 = f12;
                                        }
                                        f10 = aVar9.F;
                                        if (f10 >= 0.0f) {
                                            hVar6.f60g0 = f10;
                                        }
                                    }
                                    aVar10 = aVar7;
                                    if (f12 >= 0.0f) {
                                        hVar6.f58f0 = f12;
                                    }
                                    f10 = aVar9.F;
                                    if (f10 >= 0.0f) {
                                        hVar6.f60g0 = f10;
                                    }
                                }
                                aVar2 = aVar;
                                aVar3 = aVar13;
                                if (i43 != -1) {
                                    hVar9 = sparseArray2.get(i43);
                                    if (hVar9 != null) {
                                        hVar.v(aVar3, hVar9, aVar2, ((ViewGroup.MarginLayoutParams) aVar12).rightMargin, i46);
                                    }
                                    aVar4 = aVar2;
                                } else {
                                    aVar4 = aVar2;
                                    if (i44 != -1) {
                                        hVar.v(aVar3, hVar3, aVar3, ((ViewGroup.MarginLayoutParams) aVar12).rightMargin, i46);
                                    }
                                }
                                aVar5 = aVar3;
                                i13 = aVar12.f2342i;
                                if (i13 != -1) {
                                    hVar8 = sparseArray2.get(i13);
                                    if (hVar8 != null) {
                                        aVar11 = aVar16;
                                        hVar.v(aVar11, hVar8, aVar16, ((ViewGroup.MarginLayoutParams) aVar12).topMargin, aVar12.f2363x);
                                    } else {
                                        aVar11 = aVar16;
                                    }
                                    aVar6 = aVar11;
                                    aVar7 = aVar15;
                                    i15 = -1;
                                } else {
                                    i14 = aVar12.j;
                                    i15 = -1;
                                    if (i14 != -1) {
                                        aVar6 = aVar16;
                                        aVar7 = aVar15;
                                    } else {
                                        aVar6 = aVar16;
                                        aVar7 = aVar15;
                                    }
                                }
                                i16 = aVar12.f2345k;
                                if (i16 != i15) {
                                    hVar7 = sparseArray2.get(i16);
                                    if (hVar7 != null) {
                                        e.a aVar19 = aVar6;
                                        hVar.v(aVar7, hVar7, aVar19, ((ViewGroup.MarginLayoutParams) aVar12).bottomMargin, aVar12.f2365z);
                                        aVar8 = aVar19;
                                    } else {
                                        aVar8 = aVar6;
                                    }
                                } else {
                                    aVar8 = aVar6;
                                    i17 = aVar12.f2347l;
                                    if (i17 != i15) {
                                        hVar.v(aVar7, hVar5, aVar7, ((ViewGroup.MarginLayoutParams) aVar12).bottomMargin, aVar12.f2365z);
                                    }
                                }
                                aVar9 = aVar12;
                                i18 = aVar9.f2349m;
                                if (i18 != -1) {
                                    constraintLayout = this;
                                    hVar6 = hVar;
                                    constraintLayout.h(hVar6, aVar9, sparseArray2, i18, e.a.f40e);
                                } else {
                                    i19 = aVar9.f2351n;
                                    if (i19 != -1) {
                                        constraintLayout = this;
                                        hVar6 = hVar;
                                        constraintLayout.h(hVar6, aVar9, sparseArray2, i19, aVar8);
                                    } else {
                                        i20 = aVar9.f2353o;
                                        constraintLayout = this;
                                        hVar6 = hVar;
                                        aVar10 = aVar7;
                                        if (i20 != -1) {
                                            constraintLayout.h(hVar6, aVar9, sparseArray2, i20, aVar10);
                                        }
                                    }
                                    if (f12 >= 0.0f) {
                                        hVar6.f58f0 = f12;
                                    }
                                    f10 = aVar9.F;
                                    if (f10 >= 0.0f) {
                                        hVar6.f60g0 = f10;
                                    }
                                }
                                aVar10 = aVar7;
                                if (f12 >= 0.0f) {
                                    hVar6.f58f0 = f12;
                                }
                                f10 = aVar9.F;
                                if (f10 >= 0.0f) {
                                    hVar6.f60g0 = f10;
                                }
                            }
                            if (zIsInEditMode && ((i24 = aVar9.T) != -1 || aVar9.U != -1)) {
                                int i49 = aVar9.U;
                                hVar6.f48a0 = i24;
                                hVar6.f50b0 = i49;
                            }
                            boolean z14 = aVar9.f2327a0;
                            h.a aVar20 = h.a.f88b;
                            h.a aVar21 = h.a.f87a;
                            sparseArray = sparseArray2;
                            h.a aVar22 = h.a.f90d;
                            h.a aVar23 = h.a.f89c;
                            if (z14) {
                                z12 = zIsInEditMode;
                                i21 = childCount3;
                                hVar6.M(aVar21);
                                hVar6.O(((ViewGroup.MarginLayoutParams) aVar9).width);
                                if (((ViewGroup.MarginLayoutParams) aVar9).width == -2) {
                                    hVar6.M(aVar20);
                                }
                            } else {
                                z12 = zIsInEditMode;
                                i21 = childCount3;
                                if (((ViewGroup.MarginLayoutParams) aVar9).width == -1) {
                                    if (aVar9.W) {
                                        hVar6.M(aVar23);
                                    } else {
                                        hVar6.M(aVar22);
                                    }
                                    hVar6.i(aVar4).f33g = ((ViewGroup.MarginLayoutParams) aVar9).leftMargin;
                                    hVar6.i(aVar5).f33g = ((ViewGroup.MarginLayoutParams) aVar9).rightMargin;
                                } else {
                                    hVar6.M(aVar23);
                                    hVar6.O(0);
                                }
                            }
                            if (aVar9.f2329b0) {
                                hVar6.N(aVar21);
                                hVar6.L(((ViewGroup.MarginLayoutParams) aVar9).height);
                                if (((ViewGroup.MarginLayoutParams) aVar9).height == -2) {
                                    hVar6.N(aVar20);
                                }
                            } else if (((ViewGroup.MarginLayoutParams) aVar9).height == -1) {
                                if (aVar9.X) {
                                    hVar6.N(aVar23);
                                } else {
                                    hVar6.N(aVar22);
                                }
                                hVar6.i(aVar8).f33g = ((ViewGroup.MarginLayoutParams) aVar9).topMargin;
                                hVar6.i(aVar10).f33g = ((ViewGroup.MarginLayoutParams) aVar9).bottomMargin;
                            } else {
                                hVar6.N(aVar23);
                                hVar6.L(0);
                            }
                            String str2 = aVar9.G;
                            if (str2 == null || str2.length() == 0) {
                                hVar6.Y = 0.0f;
                            } else {
                                int length = str2.length();
                                int iIndexOf3 = str2.indexOf(44);
                                if (iIndexOf3 <= 0 || iIndexOf3 >= length - 1) {
                                    i22 = 0;
                                    i23 = -1;
                                } else {
                                    String strSubstring = str2.substring(0, iIndexOf3);
                                    i23 = strSubstring.equalsIgnoreCase("W") ? 0 : strSubstring.equalsIgnoreCase("H") ? 1 : -1;
                                    i22 = iIndexOf3 + 1;
                                }
                                int iIndexOf4 = str2.indexOf(58);
                                if (iIndexOf4 < 0 || iIndexOf4 >= length - 1) {
                                    String strSubstring2 = str2.substring(i22);
                                    if (strSubstring2.length() > 0) {
                                        fAbs = Float.parseFloat(strSubstring2);
                                    } else {
                                        fAbs = 0.0f;
                                    }
                                } else {
                                    String strSubstring3 = str2.substring(i22, iIndexOf4);
                                    String strSubstring4 = str2.substring(iIndexOf4 + 1);
                                    if (strSubstring3.length() <= 0 || strSubstring4.length() <= 0) {
                                        fAbs = 0.0f;
                                    } else {
                                        try {
                                            float f14 = Float.parseFloat(strSubstring3);
                                            float f15 = Float.parseFloat(strSubstring4);
                                            if (f14 <= 0.0f || f15 <= 0.0f) {
                                                fAbs = 0.0f;
                                            } else {
                                                fAbs = i23 == 1 ? Math.abs(f15 / f14) : Math.abs(f14 / f15);
                                            }
                                        } catch (NumberFormatException unused3) {
                                        }
                                    }
                                }
                                if (fAbs > 0.0f) {
                                    hVar6.Y = fAbs;
                                    hVar6.Z = i23;
                                }
                            }
                            float f16 = aVar9.H;
                            float[] fArr = hVar6.f71m0;
                            fArr[0] = f16;
                            fArr[1] = aVar9.I;
                            hVar6.f67k0 = aVar9.J;
                            hVar6.f69l0 = aVar9.K;
                            int i50 = aVar9.Z;
                            if (i50 >= 0 && i50 <= 3) {
                                hVar6.f77q = i50;
                            }
                            int i51 = aVar9.L;
                            int i52 = aVar9.N;
                            int i53 = aVar9.P;
                            float f17 = aVar9.R;
                            hVar6.f79r = i51;
                            hVar6.u = i52;
                            if (i53 == Integer.MAX_VALUE) {
                                i53 = 0;
                            }
                            hVar6.f82v = i53;
                            hVar6.f83w = f17;
                            if (f17 > 0.0f && f17 < 1.0f && i51 == 0) {
                                hVar6.f79r = 2;
                            }
                            int i54 = aVar9.M;
                            int i55 = aVar9.O;
                            int i56 = aVar9.Q;
                            float f18 = aVar9.S;
                            hVar6.f80s = i54;
                            hVar6.f84x = i55;
                            hVar6.f85y = i56 == Integer.MAX_VALUE ? 0 : i56;
                            hVar6.f86z = f18;
                            if (f18 > 0.0f && f18 < 1.0f && i54 == 0) {
                                hVar6.f80s = 2;
                            }
                        }
                    }
                    i38 = i12 + 1;
                    sparseArray2 = sparseArray;
                    zIsInEditMode = z12;
                    childCount3 = i21;
                    z10 = z11;
                }
            }
            if (z10) {
                iVar.f92s0.c(iVar);
            }
        }
        iVar.f97x0.getClass();
        constraintLayout.g(iVar, constraintLayout.f2320i, i10, i11);
        int iQ = iVar.q();
        int iK = iVar.k();
        boolean z15 = iVar.F0;
        boolean z16 = iVar.G0;
        b bVar2 = constraintLayout.f2325o;
        int i57 = bVar2.f2371e;
        int iResolveSizeAndState = View.resolveSizeAndState(iQ + bVar2.f2370d, i10, 0);
        int iResolveSizeAndState2 = View.resolveSizeAndState(iK + i57, i11, 0) & 16777215;
        int iMin = Math.min(constraintLayout.f2317f, iResolveSizeAndState & 16777215);
        int iMin2 = Math.min(constraintLayout.f2318g, iResolveSizeAndState2);
        if (z15) {
            iMin |= 16777216;
        }
        if (z16) {
            iMin2 |= 16777216;
        }
        constraintLayout.setMeasuredDimension(iMin, iMin2);
    }

    @Override // android.view.ViewGroup
    public void onViewAdded(View view) {
        super.onViewAdded(view);
        h hVarC = c(view);
        if ((view instanceof Guideline) && !(hVarC instanceof k)) {
            a aVar = (a) view.getLayoutParams();
            k kVar = new k();
            aVar.f2357q0 = kVar;
            aVar.f2333d0 = true;
            kVar.S(aVar.V);
        }
        if (view instanceof ConstraintHelper) {
            ConstraintHelper constraintHelper = (ConstraintHelper) view;
            constraintHelper.m();
            ((a) view.getLayoutParams()).f2335e0 = true;
            ArrayList<ConstraintHelper> arrayList = this.f2313b;
            if (!arrayList.contains(constraintHelper)) {
                arrayList.add(constraintHelper);
            }
        }
        this.f2312a.put(view.getId(), view);
        this.f2319h = true;
    }

    @Override // android.view.ViewGroup
    public void onViewRemoved(View view) {
        super.onViewRemoved(view);
        this.f2312a.remove(view.getId());
        h hVarC = c(view);
        this.f2314c.f136r0.remove(hVarC);
        hVarC.C();
        this.f2313b.remove(view);
        this.f2319h = true;
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        this.f2319h = true;
        super.requestLayout();
    }

    public void setConstraintSet(androidx.constraintlayout.widget.b bVar) {
        this.j = bVar;
    }

    @Override // android.view.View
    public void setId(int i10) {
        int id2 = getId();
        SparseArray<View> sparseArray = this.f2312a;
        sparseArray.remove(id2);
        super.setId(i10);
        sparseArray.put(getId(), this);
    }

    public void setMaxHeight(int i10) {
        if (i10 == this.f2318g) {
            return;
        }
        this.f2318g = i10;
        requestLayout();
    }

    public void setMaxWidth(int i10) {
        if (i10 == this.f2317f) {
            return;
        }
        this.f2317f = i10;
        requestLayout();
    }

    public void setMinHeight(int i10) {
        if (i10 == this.f2316e) {
            return;
        }
        this.f2316e = i10;
        requestLayout();
    }

    public void setMinWidth(int i10) {
        if (i10 == this.f2315d) {
            return;
        }
        this.f2315d = i10;
        requestLayout();
    }

    public void setOnConstraintsChanged(d0.b bVar) {
        d0.a aVar = this.f2321k;
        if (aVar != null) {
            aVar.getClass();
        }
    }

    public void setOptimizationLevel(int i10) {
        this.f2320i = i10;
        i iVar = this.f2314c;
        iVar.E0 = i10;
        y.d.f36942q = iVar.W(512);
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }
}
