package w0;

import android.content.res.Resources;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AnimationUtils;
import android.widget.ListView;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int f36039q = ViewConfiguration.getTapTimeout();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0380a f36040a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AccelerateInterpolator f36041b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f36042c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f36043d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float[] f36044e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float[] f36045f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f36046g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f36047h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float[] f36048i;
    public final float[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float[] f36049k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f36050l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f36051m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f36052n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f36053o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f36054p;

    /* JADX INFO: renamed from: w0.a$a, reason: collision with other inner class name */
    public static class C0380a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f36055a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36056b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f36057c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f36058d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f36059e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f36060f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f36061g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f36062h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f36063i;

        public final float a(long j) {
            long j10 = this.f36059e;
            if (j < j10) {
                return 0.0f;
            }
            long j11 = this.f36061g;
            if (j11 < 0 || j < j11) {
                return a.b((j - j10) / this.f36055a, 0.0f, 1.0f) * 0.5f;
            }
            float f10 = this.f36062h;
            return (a.b((j - j11) / this.f36063i, 0.0f, 1.0f) * f10) + (1.0f - f10);
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            a aVar = a.this;
            View view = aVar.f36042c;
            C0380a c0380a = aVar.f36040a;
            if (aVar.f36053o) {
                if (aVar.f36051m) {
                    aVar.f36051m = false;
                    long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
                    c0380a.f36059e = jCurrentAnimationTimeMillis;
                    c0380a.f36061g = -1L;
                    c0380a.f36060f = jCurrentAnimationTimeMillis;
                    c0380a.f36062h = 0.5f;
                }
                if ((c0380a.f36061g > 0 && AnimationUtils.currentAnimationTimeMillis() > c0380a.f36061g + ((long) c0380a.f36063i)) || !aVar.e()) {
                    aVar.f36053o = false;
                    return;
                }
                if (aVar.f36052n) {
                    aVar.f36052n = false;
                    long jUptimeMillis = SystemClock.uptimeMillis();
                    MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                    view.onTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                }
                if (c0380a.f36060f == 0) {
                    throw new RuntimeException("Cannot compute scroll delta before calling start()");
                }
                long jCurrentAnimationTimeMillis2 = AnimationUtils.currentAnimationTimeMillis();
                float fA = c0380a.a(jCurrentAnimationTimeMillis2);
                long j = jCurrentAnimationTimeMillis2 - c0380a.f36060f;
                c0380a.f36060f = jCurrentAnimationTimeMillis2;
                ((d) aVar).f36067r.scrollListBy((int) (j * ((fA * 4.0f) + ((-4.0f) * fA * fA)) * c0380a.f36058d));
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                view.postOnAnimation(this);
            }
        }
    }

    public a(View view) {
        C0380a c0380a = new C0380a();
        c0380a.f36059e = Long.MIN_VALUE;
        c0380a.f36061g = -1L;
        c0380a.f36060f = 0L;
        this.f36040a = c0380a;
        this.f36041b = new AccelerateInterpolator();
        float[] fArr = {0.0f, 0.0f};
        this.f36044e = fArr;
        float[] fArr2 = {Float.MAX_VALUE, Float.MAX_VALUE};
        this.f36045f = fArr2;
        float[] fArr3 = {0.0f, 0.0f};
        this.f36048i = fArr3;
        float[] fArr4 = {0.0f, 0.0f};
        this.j = fArr4;
        float[] fArr5 = {Float.MAX_VALUE, Float.MAX_VALUE};
        this.f36049k = fArr5;
        this.f36042c = view;
        float f10 = Resources.getSystem().getDisplayMetrics().density;
        float f11 = ((int) ((1575.0f * f10) + 0.5f)) / 1000.0f;
        fArr5[0] = f11;
        fArr5[1] = f11;
        float f12 = ((int) ((f10 * 315.0f) + 0.5f)) / 1000.0f;
        fArr4[0] = f12;
        fArr4[1] = f12;
        this.f36046g = 1;
        fArr2[0] = Float.MAX_VALUE;
        fArr2[1] = Float.MAX_VALUE;
        fArr[0] = 0.2f;
        fArr[1] = 0.2f;
        fArr3[0] = 0.001f;
        fArr3[1] = 0.001f;
        this.f36047h = f36039q;
        c0380a.f36055a = 500;
        c0380a.f36056b = 500;
    }

    public static float b(float f10, float f11, float f12) {
        if (f10 > f12) {
            return f12;
        }
        return f10 < f11 ? f11 : f10;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x003c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:13:0x003d  */
    /* JADX WARN: Code duplicated, block: B:15:0x004d  */
    /* JADX WARN: Code duplicated, block: B:17:0x0054  */
    public final float a(float f10, float f11, float f12, int i10) {
        float fB;
        float interpolation;
        float fB2 = b(this.f36044e[i10] * f11, 0.0f, this.f36045f[i10]);
        float fC = c(f11 - f10, fB2) - c(f10, fB2);
        AccelerateInterpolator accelerateInterpolator = this.f36041b;
        if (fC >= 0.0f) {
            if (fC > 0.0f) {
                interpolation = accelerateInterpolator.getInterpolation(fC);
            } else {
                fB = 0.0f;
            }
            if (fB == 0.0f) {
                return 0.0f;
            }
            float f13 = this.f36048i[i10];
            float f14 = this.j[i10];
            float f15 = this.f36049k[i10];
            float f16 = f13 * f12;
            return fB > 0.0f ? b(fB * f16, f14, f15) : -b((-fB) * f16, f14, f15);
        }
        interpolation = -accelerateInterpolator.getInterpolation(-fC);
        fB = b(interpolation, -1.0f, 1.0f);
        if (fB == 0.0f) {
            return 0.0f;
        }
        float f17 = this.f36048i[i10];
        float f18 = this.j[i10];
        float f19 = this.f36049k[i10];
        float f110 = f17 * f12;
        if (fB > 0.0f) {
        }
    }

    public final float c(float f10, float f11) {
        if (f11 != 0.0f) {
            int i10 = this.f36046g;
            if (i10 == 0 || i10 == 1) {
                if (f10 < f11) {
                    if (f10 >= 0.0f) {
                        return 1.0f - (f10 / f11);
                    }
                    if (this.f36053o && i10 == 1) {
                        return 1.0f;
                    }
                }
            } else if (i10 == 2 && f10 < 0.0f) {
                return f10 / (-f11);
            }
        }
        return 0.0f;
    }

    public final void d() {
        int i10 = 0;
        if (this.f36051m) {
            this.f36053o = false;
            return;
        }
        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
        C0380a c0380a = this.f36040a;
        int i11 = (int) (jCurrentAnimationTimeMillis - c0380a.f36059e);
        int i12 = c0380a.f36056b;
        if (i11 > i12) {
            i10 = i12;
        } else if (i11 >= 0) {
            i10 = i11;
        }
        c0380a.f36063i = i10;
        c0380a.f36062h = c0380a.a(jCurrentAnimationTimeMillis);
        c0380a.f36061g = jCurrentAnimationTimeMillis;
    }

    public final boolean e() {
        ListView listView;
        int count;
        C0380a c0380a = this.f36040a;
        float f10 = c0380a.f36058d;
        int iAbs = (int) (f10 / Math.abs(f10));
        Math.abs(c0380a.f36057c);
        if (iAbs != 0 && (count = (listView = ((d) this).f36067r).getCount()) != 0) {
            int childCount = listView.getChildCount();
            int firstVisiblePosition = listView.getFirstVisiblePosition();
            int i10 = firstVisiblePosition + childCount;
            if (iAbs <= 0 ? !(iAbs >= 0 || (firstVisiblePosition <= 0 && listView.getChildAt(0).getTop() >= 0)) : !(i10 >= count && listView.getChildAt(childCount - 1).getBottom() <= listView.getHeight())) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0014, code lost:
    
        if (r0 != 3) goto L30;
     */
    @Override // android.view.View.OnTouchListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean onTouch(android.view.View r8, android.view.MotionEvent r9) {
        /*
            r7 = this;
            boolean r0 = r7.f36054p
            r1 = 0
            if (r0 != 0) goto L7
            goto L7c
        L7:
            int r0 = r9.getActionMasked()
            r2 = 1
            if (r0 == 0) goto L1b
            if (r0 == r2) goto L17
            r3 = 2
            if (r0 == r3) goto L1f
            r8 = 3
            if (r0 == r8) goto L17
            goto L7c
        L17:
            r7.d()
            return r1
        L1b:
            r7.f36052n = r2
            r7.f36050l = r1
        L1f:
            float r0 = r9.getX()
            int r3 = r8.getWidth()
            float r3 = (float) r3
            android.view.View r4 = r7.f36042c
            int r5 = r4.getWidth()
            float r5 = (float) r5
            float r0 = r7.a(r0, r3, r5, r1)
            float r9 = r9.getY()
            int r8 = r8.getHeight()
            float r8 = (float) r8
            int r3 = r4.getHeight()
            float r3 = (float) r3
            float r8 = r7.a(r9, r8, r3, r2)
            w0.a$a r9 = r7.f36040a
            r9.f36057c = r0
            r9.f36058d = r8
            boolean r8 = r7.f36053o
            if (r8 != 0) goto L7c
            boolean r8 = r7.e()
            if (r8 == 0) goto L7c
            w0.a$b r8 = r7.f36043d
            if (r8 != 0) goto L60
            w0.a$b r8 = new w0.a$b
            r8.<init>()
            r7.f36043d = r8
        L60:
            r7.f36053o = r2
            r7.f36051m = r2
            boolean r8 = r7.f36050l
            if (r8 != 0) goto L75
            int r8 = r7.f36047h
            if (r8 <= 0) goto L75
            w0.a$b r9 = r7.f36043d
            long r5 = (long) r8
            java.util.WeakHashMap<android.view.View, t0.p0> r8 = t0.i0.f33904a
            r4.postOnAnimationDelayed(r9, r5)
            goto L7a
        L75:
            w0.a$b r8 = r7.f36043d
            r8.run()
        L7a:
            r7.f36050l = r2
        L7c:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: w0.a.onTouch(android.view.View, android.view.MotionEvent):boolean");
    }
}
