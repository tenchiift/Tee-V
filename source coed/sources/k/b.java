package k;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.SystemClock;
import android.util.SparseArray;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class b extends Drawable implements Drawable.Callback {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f26050m = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c f26051a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Rect f26052b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f26053c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f26054d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f26055e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f26056f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f26057g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f26058h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f26059i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f26060k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public C0258b f26061l;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ d f26062a;

        public a(d dVar) {
            this.f26062a = dVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            d dVar = this.f26062a;
            dVar.a(true);
            dVar.invalidateSelf();
        }
    }

    /* JADX INFO: renamed from: k.b$b, reason: collision with other inner class name */
    public static class C0258b implements Drawable.Callback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Drawable.Callback f26063a;

        @Override // android.graphics.drawable.Drawable.Callback
        public final void invalidateDrawable(Drawable drawable) {
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
            Drawable.Callback callback = this.f26063a;
            if (callback != null) {
                callback.scheduleDrawable(drawable, runnable, j);
            }
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
            Drawable.Callback callback = this.f26063a;
            if (callback != null) {
                callback.unscheduleDrawable(drawable, runnable);
            }
        }
    }

    public static abstract class c extends Drawable.ConstantState {
        public boolean A;
        public ColorFilter B;
        public boolean C;
        public ColorStateList D;
        public PorterDuff.Mode E;
        public boolean F;
        public boolean G;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d f26064a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Resources f26065b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f26066c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f26067d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f26068e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public SparseArray<Drawable.ConstantState> f26069f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Drawable[] f26070g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f26071h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f26072i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public Rect f26073k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f26074l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public boolean f26075m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f26076n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f26077o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f26078p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f26079q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public boolean f26080r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f26081s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public boolean f26082t;
        public boolean u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public boolean f26083v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public boolean f26084w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public int f26085x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public int f26086y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f26087z;

        public c(d.a aVar, d dVar, Resources resources) {
            this.f26072i = false;
            this.f26074l = false;
            this.f26084w = true;
            this.f26086y = 0;
            this.f26087z = 0;
            this.f26064a = dVar;
            this.f26065b = resources != null ? resources : aVar != null ? aVar.f26065b : null;
            int i10 = aVar != null ? aVar.f26066c : 0;
            int i11 = b.f26050m;
            i10 = resources != null ? resources.getDisplayMetrics().densityDpi : i10;
            i10 = i10 == 0 ? 160 : i10;
            this.f26066c = i10;
            if (aVar == null) {
                this.f26070g = new Drawable[10];
                this.f26071h = 0;
                return;
            }
            this.f26067d = aVar.f26067d;
            this.f26068e = aVar.f26068e;
            this.u = true;
            this.f26083v = true;
            this.f26072i = aVar.f26072i;
            this.f26074l = aVar.f26074l;
            this.f26084w = aVar.f26084w;
            this.f26085x = aVar.f26085x;
            this.f26086y = aVar.f26086y;
            this.f26087z = aVar.f26087z;
            this.A = aVar.A;
            this.B = aVar.B;
            this.C = aVar.C;
            this.D = aVar.D;
            this.E = aVar.E;
            this.F = aVar.F;
            this.G = aVar.G;
            if (aVar.f26066c == i10) {
                if (aVar.j) {
                    this.f26073k = aVar.f26073k != null ? new Rect(aVar.f26073k) : null;
                    this.j = true;
                }
                if (aVar.f26075m) {
                    this.f26076n = aVar.f26076n;
                    this.f26077o = aVar.f26077o;
                    this.f26078p = aVar.f26078p;
                    this.f26079q = aVar.f26079q;
                    this.f26075m = true;
                }
            }
            if (aVar.f26080r) {
                this.f26081s = aVar.f26081s;
                this.f26080r = true;
            }
            if (aVar.f26082t) {
                this.f26082t = true;
            }
            Drawable[] drawableArr = aVar.f26070g;
            this.f26070g = new Drawable[drawableArr.length];
            this.f26071h = aVar.f26071h;
            SparseArray<Drawable.ConstantState> sparseArray = aVar.f26069f;
            if (sparseArray != null) {
                this.f26069f = sparseArray.clone();
            } else {
                this.f26069f = new SparseArray<>(this.f26071h);
            }
            int i12 = this.f26071h;
            for (int i13 = 0; i13 < i12; i13++) {
                Drawable drawable = drawableArr[i13];
                if (drawable != null) {
                    Drawable.ConstantState constantState = drawable.getConstantState();
                    if (constantState != null) {
                        this.f26069f.put(i13, constantState);
                    } else {
                        this.f26070g[i13] = drawableArr[i13];
                    }
                }
            }
        }

        public final int a(Drawable drawable) {
            int i10 = this.f26071h;
            if (i10 >= this.f26070g.length) {
                int i11 = i10 + 10;
                d.a aVar = (d.a) this;
                Drawable[] drawableArr = new Drawable[i11];
                Drawable[] drawableArr2 = aVar.f26070g;
                if (drawableArr2 != null) {
                    System.arraycopy(drawableArr2, 0, drawableArr, 0, i10);
                }
                aVar.f26070g = drawableArr;
                int[][] iArr = new int[i11][];
                System.arraycopy(aVar.H, 0, iArr, 0, i10);
                aVar.H = iArr;
            }
            drawable.mutate();
            drawable.setVisible(false, true);
            drawable.setCallback(this.f26064a);
            this.f26070g[i10] = drawable;
            this.f26071h++;
            this.f26068e = drawable.getChangingConfigurations() | this.f26068e;
            this.f26080r = false;
            this.f26082t = false;
            this.f26073k = null;
            this.j = false;
            this.f26075m = false;
            this.u = false;
            return i10;
        }

        public final void b() {
            this.f26075m = true;
            c();
            int i10 = this.f26071h;
            Drawable[] drawableArr = this.f26070g;
            this.f26077o = -1;
            this.f26076n = -1;
            this.f26079q = 0;
            this.f26078p = 0;
            for (int i11 = 0; i11 < i10; i11++) {
                Drawable drawable = drawableArr[i11];
                int intrinsicWidth = drawable.getIntrinsicWidth();
                if (intrinsicWidth > this.f26076n) {
                    this.f26076n = intrinsicWidth;
                }
                int intrinsicHeight = drawable.getIntrinsicHeight();
                if (intrinsicHeight > this.f26077o) {
                    this.f26077o = intrinsicHeight;
                }
                int minimumWidth = drawable.getMinimumWidth();
                if (minimumWidth > this.f26078p) {
                    this.f26078p = minimumWidth;
                }
                int minimumHeight = drawable.getMinimumHeight();
                if (minimumHeight > this.f26079q) {
                    this.f26079q = minimumHeight;
                }
            }
        }

        public final void c() {
            SparseArray<Drawable.ConstantState> sparseArray = this.f26069f;
            if (sparseArray != null) {
                int size = sparseArray.size();
                for (int i10 = 0; i10 < size; i10++) {
                    int iKeyAt = this.f26069f.keyAt(i10);
                    Drawable.ConstantState constantStateValueAt = this.f26069f.valueAt(i10);
                    Drawable[] drawableArr = this.f26070g;
                    Drawable drawableNewDrawable = constantStateValueAt.newDrawable(this.f26065b);
                    if (Build.VERSION.SDK_INT >= 23) {
                        m0.a.c(drawableNewDrawable, this.f26085x);
                    }
                    Drawable drawableMutate = drawableNewDrawable.mutate();
                    drawableMutate.setCallback(this.f26064a);
                    drawableArr[iKeyAt] = drawableMutate;
                }
                this.f26069f = null;
            }
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final boolean canApplyTheme() {
            int i10 = this.f26071h;
            Drawable[] drawableArr = this.f26070g;
            for (int i11 = 0; i11 < i10; i11++) {
                Drawable drawable = drawableArr[i11];
                if (drawable == null) {
                    Drawable.ConstantState constantState = this.f26069f.get(i11);
                    if (constantState != null && constantState.canApplyTheme()) {
                        return true;
                    }
                } else if (drawable.canApplyTheme()) {
                    return true;
                }
            }
            return false;
        }

        public final Drawable d(int i10) {
            int iIndexOfKey;
            Drawable drawable = this.f26070g[i10];
            if (drawable != null) {
                return drawable;
            }
            SparseArray<Drawable.ConstantState> sparseArray = this.f26069f;
            if (sparseArray == null || (iIndexOfKey = sparseArray.indexOfKey(i10)) < 0) {
                return null;
            }
            Drawable drawableNewDrawable = this.f26069f.valueAt(iIndexOfKey).newDrawable(this.f26065b);
            if (Build.VERSION.SDK_INT >= 23) {
                m0.a.c(drawableNewDrawable, this.f26085x);
            }
            Drawable drawableMutate = drawableNewDrawable.mutate();
            drawableMutate.setCallback(this.f26064a);
            this.f26070g[i10] = drawableMutate;
            this.f26069f.removeAt(iIndexOfKey);
            if (this.f26069f.size() == 0) {
                this.f26069f = null;
            }
            return drawableMutate;
        }

        public abstract void e();

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final int getChangingConfigurations() {
            return this.f26067d | this.f26068e;
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x003f  */
    /* JADX WARN: Code duplicated, block: B:16:0x0045  */
    /* JADX WARN: Code duplicated, block: B:18:0x0049  */
    /* JADX WARN: Code duplicated, block: B:19:0x0052  */
    /* JADX WARN: Code duplicated, block: B:20:0x0065  */
    /* JADX WARN: Code duplicated, block: B:23:0x006a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:26:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    public final void a(boolean z10) {
        boolean z11;
        Drawable drawable;
        long j;
        boolean z12 = true;
        this.f26056f = true;
        long jUptimeMillis = SystemClock.uptimeMillis();
        Drawable drawable2 = this.f26053c;
        if (drawable2 != null) {
            long j10 = this.j;
            if (j10 != 0) {
                if (j10 <= jUptimeMillis) {
                    drawable2.setAlpha(this.f26055e);
                    this.j = 0L;
                } else {
                    drawable2.setAlpha(((255 - (((int) ((j10 - jUptimeMillis) * 255)) / this.f26051a.f26086y)) * this.f26055e) / SnappyFramed.STREAM_IDENTIFIER_FLAG);
                    z11 = true;
                }
            }
            drawable = this.f26054d;
            if (drawable != null) {
                j = this.f26060k;
                if (j == 0) {
                    if (j <= jUptimeMillis) {
                        drawable.setVisible(false, false);
                        this.f26054d = null;
                        this.f26060k = 0L;
                    } else {
                        drawable.setAlpha(((((int) ((j - jUptimeMillis) * 255)) / this.f26051a.f26087z) * this.f26055e) / SnappyFramed.STREAM_IDENTIFIER_FLAG);
                    }
                }
                if (z10 || !z12) {
                }
                scheduleSelf(this.f26059i, jUptimeMillis + 16);
                return;
            }
            this.f26060k = 0L;
            z12 = z11;
            if (z10) {
            }
        }
        this.j = 0L;
        z11 = false;
        drawable = this.f26054d;
        if (drawable != null) {
            j = this.f26060k;
            if (j == 0) {
                if (j <= jUptimeMillis) {
                    drawable.setVisible(false, false);
                    this.f26054d = null;
                    this.f26060k = 0L;
                } else {
                    drawable.setAlpha(((((int) ((j - jUptimeMillis) * 255)) / this.f26051a.f26087z) * this.f26055e) / SnappyFramed.STREAM_IDENTIFIER_FLAG);
                }
            }
            if (z10) {
            }
        }
        this.f26060k = 0L;
        z12 = z11;
        if (z10) {
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void applyTheme(Resources.Theme theme) {
        c cVar = this.f26051a;
        if (theme == null) {
            cVar.getClass();
            return;
        }
        cVar.c();
        int i10 = cVar.f26071h;
        Drawable[] drawableArr = cVar.f26070g;
        for (int i11 = 0; i11 < i10; i11++) {
            Drawable drawable = drawableArr[i11];
            if (drawable != null && drawable.canApplyTheme()) {
                drawableArr[i11].applyTheme(theme);
                cVar.f26068e |= drawableArr[i11].getChangingConfigurations();
            }
        }
        Resources resources = theme.getResources();
        if (resources != null) {
            cVar.f26065b = resources;
            int i12 = resources.getDisplayMetrics().densityDpi;
            if (i12 == 0) {
                i12 = 160;
            }
            int i13 = cVar.f26066c;
            cVar.f26066c = i12;
            if (i13 != i12) {
                cVar.f26075m = false;
                cVar.j = false;
            }
        }
    }

    public c b() {
        throw null;
    }

    public final void c(Drawable drawable) {
        if (this.f26061l == null) {
            this.f26061l = new C0258b();
        }
        C0258b c0258b = this.f26061l;
        c0258b.f26063a = drawable.getCallback();
        drawable.setCallback(c0258b);
        try {
            if (this.f26051a.f26086y <= 0 && this.f26056f) {
                drawable.setAlpha(this.f26055e);
            }
            c cVar = this.f26051a;
            if (cVar.C) {
                drawable.setColorFilter(cVar.B);
            } else {
                if (cVar.F) {
                    drawable.setTintList(cVar.D);
                }
                c cVar2 = this.f26051a;
                if (cVar2.G) {
                    drawable.setTintMode(cVar2.E);
                }
            }
            drawable.setVisible(isVisible(), true);
            drawable.setDither(this.f26051a.f26084w);
            drawable.setState(getState());
            drawable.setLevel(getLevel());
            drawable.setBounds(getBounds());
            if (Build.VERSION.SDK_INT >= 23) {
                m0.a.c(drawable, m0.a.b(this));
            }
            drawable.setAutoMirrored(this.f26051a.A);
            Rect rect = this.f26052b;
            if (rect != null) {
                drawable.setHotspotBounds(rect.left, rect.top, rect.right, rect.bottom);
            }
        } finally {
            C0258b c0258b2 = this.f26061l;
            Drawable.Callback callback = c0258b2.f26063a;
            c0258b2.f26063a = null;
            drawable.setCallback(callback);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean canApplyTheme() {
        return this.f26051a.canApplyTheme();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0055  */
    public final boolean d(int i10) {
        if (i10 == this.f26057g) {
            return false;
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        if (this.f26051a.f26087z > 0) {
            Drawable drawable = this.f26054d;
            if (drawable != null) {
                drawable.setVisible(false, false);
            }
            Drawable drawable2 = this.f26053c;
            if (drawable2 != null) {
                this.f26054d = drawable2;
                this.f26060k = ((long) this.f26051a.f26087z) + jUptimeMillis;
            } else {
                this.f26054d = null;
                this.f26060k = 0L;
            }
        } else {
            Drawable drawable3 = this.f26053c;
            if (drawable3 != null) {
                drawable3.setVisible(false, false);
            }
        }
        if (i10 >= 0) {
            c cVar = this.f26051a;
            if (i10 < cVar.f26071h) {
                Drawable drawableD = cVar.d(i10);
                this.f26053c = drawableD;
                this.f26057g = i10;
                if (drawableD != null) {
                    int i11 = this.f26051a.f26086y;
                    if (i11 > 0) {
                        this.j = jUptimeMillis + ((long) i11);
                    }
                    c(drawableD);
                }
            } else {
                this.f26053c = null;
                this.f26057g = -1;
            }
        } else {
            this.f26053c = null;
            this.f26057g = -1;
        }
        if (this.j != 0 || this.f26060k != 0) {
            a aVar = this.f26059i;
            if (aVar == null) {
                this.f26059i = new a((d) this);
            } else {
                unscheduleSelf(aVar);
            }
            a(true);
        }
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            drawable.draw(canvas);
        }
        Drawable drawable2 = this.f26054d;
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
    }

    public void e(c cVar) {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f26055e;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        return super.getChangingConfigurations() | this.f26051a.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        boolean z10;
        c cVar = this.f26051a;
        if (!cVar.u) {
            cVar.c();
            cVar.u = true;
            int i10 = cVar.f26071h;
            Drawable[] drawableArr = cVar.f26070g;
            int i11 = 0;
            while (true) {
                if (i11 >= i10) {
                    cVar.f26083v = true;
                    z10 = true;
                    break;
                }
                if (drawableArr[i11].getConstantState() == null) {
                    cVar.f26083v = false;
                    z10 = false;
                    break;
                }
                i11++;
            }
        } else {
            z10 = cVar.f26083v;
        }
        if (!z10) {
            return null;
        }
        this.f26051a.f26067d = getChangingConfigurations();
        return this.f26051a;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable getCurrent() {
        return this.f26053c;
    }

    @Override // android.graphics.drawable.Drawable
    public final void getHotspotBounds(Rect rect) {
        Rect rect2 = this.f26052b;
        if (rect2 != null) {
            rect.set(rect2);
        } else {
            super.getHotspotBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        c cVar = this.f26051a;
        if (cVar.f26074l) {
            if (!cVar.f26075m) {
                cVar.b();
            }
            return cVar.f26077o;
        }
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            return drawable.getIntrinsicHeight();
        }
        return -1;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        c cVar = this.f26051a;
        if (cVar.f26074l) {
            if (!cVar.f26075m) {
                cVar.b();
            }
            return cVar.f26076n;
        }
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            return drawable.getIntrinsicWidth();
        }
        return -1;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getMinimumHeight() {
        c cVar = this.f26051a;
        if (cVar.f26074l) {
            if (!cVar.f26075m) {
                cVar.b();
            }
            return cVar.f26079q;
        }
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            return drawable.getMinimumHeight();
        }
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getMinimumWidth() {
        c cVar = this.f26051a;
        if (cVar.f26074l) {
            if (!cVar.f26075m) {
                cVar.b();
            }
            return cVar.f26078p;
        }
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            return drawable.getMinimumWidth();
        }
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Drawable drawable = this.f26053c;
        int opacity = -2;
        if (drawable != null && drawable.isVisible()) {
            c cVar = this.f26051a;
            if (cVar.f26080r) {
                return cVar.f26081s;
            }
            cVar.c();
            int i10 = cVar.f26071h;
            Drawable[] drawableArr = cVar.f26070g;
            opacity = i10 > 0 ? drawableArr[0].getOpacity() : -2;
            for (int i11 = 1; i11 < i10; i11++) {
                opacity = Drawable.resolveOpacity(opacity, drawableArr[i11].getOpacity());
            }
            cVar.f26081s = opacity;
            cVar.f26080r = true;
        }
        return opacity;
    }

    @Override // android.graphics.drawable.Drawable
    public final void getOutline(Outline outline) {
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            drawable.getOutline(outline);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean getPadding(Rect rect) {
        c cVar = this.f26051a;
        Rect rect2 = null;
        boolean padding = false;
        if (!cVar.f26072i) {
            Rect rect3 = cVar.f26073k;
            if (rect3 != null || cVar.j) {
                rect2 = rect3;
            } else {
                cVar.c();
                Rect rect4 = new Rect();
                int i10 = cVar.f26071h;
                Drawable[] drawableArr = cVar.f26070g;
                for (int i11 = 0; i11 < i10; i11++) {
                    if (drawableArr[i11].getPadding(rect4)) {
                        if (rect2 == null) {
                            rect2 = new Rect(0, 0, 0, 0);
                        }
                        int i12 = rect4.left;
                        if (i12 > rect2.left) {
                            rect2.left = i12;
                        }
                        int i13 = rect4.top;
                        if (i13 > rect2.top) {
                            rect2.top = i13;
                        }
                        int i14 = rect4.right;
                        if (i14 > rect2.right) {
                            rect2.right = i14;
                        }
                        int i15 = rect4.bottom;
                        if (i15 > rect2.bottom) {
                            rect2.bottom = i15;
                        }
                    }
                }
                cVar.j = true;
                cVar.f26073k = rect2;
            }
        }
        if (rect2 != null) {
            rect.set(rect2);
            if ((rect2.left | rect2.top | rect2.bottom | rect2.right) != 0) {
                padding = true;
            }
        } else {
            Drawable drawable = this.f26053c;
            padding = drawable != null ? drawable.getPadding(rect) : super.getPadding(rect);
        }
        if (this.f26051a.A && m0.a.b(this) == 1) {
            int i16 = rect.left;
            rect.left = rect.right;
            rect.right = i16;
        }
        return padding;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        c cVar = this.f26051a;
        if (cVar != null) {
            cVar.f26080r = false;
            cVar.f26082t = false;
        }
        if (drawable != this.f26053c || getCallback() == null) {
            return;
        }
        getCallback().invalidateDrawable(this);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        return this.f26051a.A;
    }

    @Override // android.graphics.drawable.Drawable
    public void jumpToCurrentState() {
        boolean z10;
        Drawable drawable = this.f26054d;
        boolean z11 = true;
        if (drawable != null) {
            drawable.jumpToCurrentState();
            this.f26054d = null;
            z10 = true;
        } else {
            z10 = false;
        }
        Drawable drawable2 = this.f26053c;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
            if (this.f26056f) {
                this.f26053c.setAlpha(this.f26055e);
            }
        }
        if (this.f26060k != 0) {
            this.f26060k = 0L;
            z10 = true;
        }
        if (this.j != 0) {
            this.j = 0L;
        } else {
            z11 = z10;
        }
        if (z11) {
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable mutate() {
        if (!this.f26058h && super.mutate() == this) {
            c cVarB = b();
            cVarB.e();
            e(cVarB);
            this.f26058h = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f26054d;
        if (drawable != null) {
            drawable.setBounds(rect);
        }
        Drawable drawable2 = this.f26053c;
        if (drawable2 != null) {
            drawable2.setBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLayoutDirectionChanged(int i10) {
        c cVar = this.f26051a;
        int i11 = this.f26057g;
        int i12 = cVar.f26071h;
        Drawable[] drawableArr = cVar.f26070g;
        boolean z10 = false;
        for (int i13 = 0; i13 < i12; i13++) {
            Drawable drawable = drawableArr[i13];
            if (drawable != null) {
                boolean zC = Build.VERSION.SDK_INT >= 23 ? m0.a.c(drawable, i10) : false;
                if (i13 == i11) {
                    z10 = zC;
                }
            }
        }
        cVar.f26085x = i10;
        return z10;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i10) {
        Drawable drawable = this.f26054d;
        if (drawable != null) {
            return drawable.setLevel(i10);
        }
        Drawable drawable2 = this.f26053c;
        if (drawable2 != null) {
            return drawable2.setLevel(i10);
        }
        return false;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        if (drawable != this.f26053c || getCallback() == null) {
            return;
        }
        getCallback().scheduleDrawable(this, runnable, j);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        if (this.f26056f && this.f26055e == i10) {
            return;
        }
        this.f26056f = true;
        this.f26055e = i10;
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            if (this.j == 0) {
                drawable.setAlpha(i10);
            } else {
                a(false);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z10) {
        c cVar = this.f26051a;
        if (cVar.A != z10) {
            cVar.A = z10;
            Drawable drawable = this.f26053c;
            if (drawable != null) {
                drawable.setAutoMirrored(z10);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        c cVar = this.f26051a;
        cVar.C = true;
        if (cVar.B != colorFilter) {
            cVar.B = colorFilter;
            Drawable drawable = this.f26053c;
            if (drawable != null) {
                drawable.setColorFilter(colorFilter);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setDither(boolean z10) {
        c cVar = this.f26051a;
        if (cVar.f26084w != z10) {
            cVar.f26084w = z10;
            Drawable drawable = this.f26053c;
            if (drawable != null) {
                drawable.setDither(z10);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setHotspot(float f10, float f11) {
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            drawable.setHotspot(f10, f11);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setHotspotBounds(int i10, int i11, int i12, int i13) {
        Rect rect = this.f26052b;
        if (rect == null) {
            this.f26052b = new Rect(i10, i11, i12, i13);
        } else {
            rect.set(i10, i11, i12, i13);
        }
        Drawable drawable = this.f26053c;
        if (drawable != null) {
            drawable.setHotspotBounds(i10, i11, i12, i13);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i10) {
        setTintList(ColorStateList.valueOf(i10));
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        c cVar = this.f26051a;
        cVar.F = true;
        if (cVar.D != colorStateList) {
            cVar.D = colorStateList;
            m0.a.e(this.f26053c, colorStateList);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        c cVar = this.f26051a;
        cVar.G = true;
        if (cVar.E != mode) {
            cVar.E = mode;
            m0.a.f(this.f26053c, mode);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z10, boolean z11) {
        boolean visible = super.setVisible(z10, z11);
        Drawable drawable = this.f26054d;
        if (drawable != null) {
            drawable.setVisible(z10, z11);
        }
        Drawable drawable2 = this.f26053c;
        if (drawable2 != null) {
            drawable2.setVisible(z10, z11);
        }
        return visible;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        if (drawable != this.f26053c || getCallback() == null) {
            return;
        }
        getCallback().unscheduleDrawable(this, runnable);
    }
}
