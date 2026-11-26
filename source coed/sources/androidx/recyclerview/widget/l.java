package androidx.recyclerview.widget;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.view.MotionEvent;
import java.util.ArrayList;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class l extends RecyclerView.n implements RecyclerView.s {
    public static final int[] C = {R.attr.state_pressed};
    public static final int[] D = new int[0];
    public int A;
    public final a B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f3999a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4000b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final StateListDrawable f4001c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Drawable f4002d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f4003e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4004f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final StateListDrawable f4005g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f4006h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f4007i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f4008k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4009l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f4010m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f4011n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4012o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f4013p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final RecyclerView f4016s;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ValueAnimator f4022z;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f4014q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f4015r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f4017t = false;
    public boolean u = false;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f4018v = 0;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f4019w = 0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int[] f4020x = new int[2];

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int[] f4021y = new int[2];

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            l lVar = l.this;
            ValueAnimator valueAnimator = lVar.f4022z;
            int i10 = lVar.A;
            if (i10 == 1) {
                valueAnimator.cancel();
            } else if (i10 != 2) {
                return;
            }
            lVar.A = 3;
            valueAnimator.setFloatValues(((Float) valueAnimator.getAnimatedValue()).floatValue(), 0.0f);
            valueAnimator.setDuration(500);
            valueAnimator.start();
        }
    }

    public class b extends RecyclerView.t {
        public b() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public final void b(RecyclerView recyclerView, int i10, int i11) {
            int iComputeHorizontalScrollOffset = recyclerView.computeHorizontalScrollOffset();
            int iComputeVerticalScrollOffset = recyclerView.computeVerticalScrollOffset();
            l lVar = l.this;
            int i12 = lVar.f3999a;
            int iComputeVerticalScrollRange = lVar.f4016s.computeVerticalScrollRange();
            int i13 = lVar.f4015r;
            lVar.f4017t = iComputeVerticalScrollRange - i13 > 0 && i13 >= i12;
            int iComputeHorizontalScrollRange = lVar.f4016s.computeHorizontalScrollRange();
            int i14 = lVar.f4014q;
            boolean z10 = iComputeHorizontalScrollRange - i14 > 0 && i14 >= i12;
            lVar.u = z10;
            boolean z11 = lVar.f4017t;
            if (!z11 && !z10) {
                if (lVar.f4018v != 0) {
                    lVar.i(0);
                    return;
                }
                return;
            }
            if (z11) {
                float f10 = i13;
                lVar.f4009l = (int) ((((f10 / 2.0f) + iComputeVerticalScrollOffset) * f10) / iComputeVerticalScrollRange);
                lVar.f4008k = Math.min(i13, (i13 * i13) / iComputeVerticalScrollRange);
            }
            if (lVar.u) {
                float f11 = iComputeHorizontalScrollOffset;
                float f12 = i14;
                lVar.f4012o = (int) ((((f12 / 2.0f) + f11) * f12) / iComputeHorizontalScrollRange);
                lVar.f4011n = Math.min(i14, (i14 * i14) / iComputeHorizontalScrollRange);
            }
            int i15 = lVar.f4018v;
            if (i15 == 0 || i15 == 1) {
                lVar.i(1);
            }
        }
    }

    public class c extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f4025a = false;

        public c() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationCancel(Animator animator) {
            this.f4025a = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            if (this.f4025a) {
                this.f4025a = false;
                return;
            }
            l lVar = l.this;
            if (((Float) lVar.f4022z.getAnimatedValue()).floatValue() == 0.0f) {
                lVar.A = 0;
                lVar.i(0);
            } else {
                lVar.A = 2;
                lVar.f4016s.invalidate();
            }
        }
    }

    public class d implements ValueAnimator.AnimatorUpdateListener {
        public d() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
            int iFloatValue = (int) (((Float) valueAnimator.getAnimatedValue()).floatValue() * 255.0f);
            l lVar = l.this;
            lVar.f4001c.setAlpha(iFloatValue);
            lVar.f4002d.setAlpha(iFloatValue);
            lVar.f4016s.invalidate();
        }
    }

    public l(RecyclerView recyclerView, StateListDrawable stateListDrawable, Drawable drawable, StateListDrawable stateListDrawable2, Drawable drawable2, int i10, int i11, int i12) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f4022z = valueAnimatorOfFloat;
        this.A = 0;
        a aVar = new a();
        this.B = aVar;
        b bVar = new b();
        this.f4001c = stateListDrawable;
        this.f4002d = drawable;
        this.f4005g = stateListDrawable2;
        this.f4006h = drawable2;
        this.f4003e = Math.max(i10, stateListDrawable.getIntrinsicWidth());
        this.f4004f = Math.max(i10, drawable.getIntrinsicWidth());
        this.f4007i = Math.max(i10, stateListDrawable2.getIntrinsicWidth());
        this.j = Math.max(i10, drawable2.getIntrinsicWidth());
        this.f3999a = i11;
        this.f4000b = i12;
        stateListDrawable.setAlpha(SnappyFramed.STREAM_IDENTIFIER_FLAG);
        drawable.setAlpha(SnappyFramed.STREAM_IDENTIFIER_FLAG);
        valueAnimatorOfFloat.addListener(new c());
        valueAnimatorOfFloat.addUpdateListener(new d());
        RecyclerView recyclerView2 = this.f4016s;
        if (recyclerView2 == recyclerView) {
            return;
        }
        if (recyclerView2 != null) {
            recyclerView2.g0(this);
            RecyclerView recyclerView3 = this.f4016s;
            recyclerView3.f3738r.remove(this);
            if (recyclerView3.f3740s == this) {
                recyclerView3.f3740s = null;
            }
            ArrayList arrayList = this.f4016s.f3726k0;
            if (arrayList != null) {
                arrayList.remove(bVar);
            }
            this.f4016s.removeCallbacks(aVar);
        }
        this.f4016s = recyclerView;
        recyclerView.i(this);
        this.f4016s.f3738r.add(this);
        this.f4016s.j(bVar);
    }

    public static int h(float f10, float f11, int[] iArr, int i10, int i11, int i12) {
        int i13 = iArr[1] - iArr[0];
        if (i13 != 0) {
            int i14 = i10 - i12;
            int i15 = (int) (((f11 - f10) / i13) * i14);
            int i16 = i11 + i15;
            if (i16 < i14 && i16 >= 0) {
                return i15;
            }
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.s
    public final boolean a(RecyclerView recyclerView, MotionEvent motionEvent) {
        int i10 = this.f4018v;
        if (i10 != 1) {
            return i10 == 2;
        }
        boolean zG = g(motionEvent.getX(), motionEvent.getY());
        boolean zF = f(motionEvent.getX(), motionEvent.getY());
        if (motionEvent.getAction() != 0) {
            return false;
        }
        if (!zG && !zF) {
            return false;
        }
        if (zF) {
            this.f4019w = 1;
            this.f4013p = (int) motionEvent.getX();
        } else if (zG) {
            this.f4019w = 2;
            this.f4010m = (int) motionEvent.getY();
        }
        i(2);
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.s
    public final void b(MotionEvent motionEvent) {
        if (this.f4018v == 0) {
            return;
        }
        if (motionEvent.getAction() == 0) {
            boolean zG = g(motionEvent.getX(), motionEvent.getY());
            boolean zF = f(motionEvent.getX(), motionEvent.getY());
            if (zG || zF) {
                if (zF) {
                    this.f4019w = 1;
                    this.f4013p = (int) motionEvent.getX();
                } else if (zG) {
                    this.f4019w = 2;
                    this.f4010m = (int) motionEvent.getY();
                }
                i(2);
                return;
            }
            return;
        }
        if (motionEvent.getAction() == 1 && this.f4018v == 2) {
            this.f4010m = 0.0f;
            this.f4013p = 0.0f;
            i(1);
            this.f4019w = 0;
            return;
        }
        if (motionEvent.getAction() == 2 && this.f4018v == 2) {
            j();
            int i10 = this.f4019w;
            int i11 = this.f4000b;
            if (i10 == 1) {
                float x2 = motionEvent.getX();
                int[] iArr = this.f4021y;
                iArr[0] = i11;
                int i12 = this.f4014q - i11;
                iArr[1] = i12;
                float fMax = Math.max(i11, Math.min(i12, x2));
                if (Math.abs(this.f4012o - fMax) >= 2.0f) {
                    int iH = h(this.f4013p, fMax, iArr, this.f4016s.computeHorizontalScrollRange(), this.f4016s.computeHorizontalScrollOffset(), this.f4014q);
                    if (iH != 0) {
                        this.f4016s.scrollBy(iH, 0);
                    }
                    this.f4013p = fMax;
                }
            }
            if (this.f4019w == 2) {
                float y8 = motionEvent.getY();
                int[] iArr2 = this.f4020x;
                iArr2[0] = i11;
                int i13 = this.f4015r - i11;
                iArr2[1] = i13;
                float fMax2 = Math.max(i11, Math.min(i13, y8));
                if (Math.abs(this.f4009l - fMax2) < 2.0f) {
                    return;
                }
                int iH2 = h(this.f4010m, fMax2, iArr2, this.f4016s.computeVerticalScrollRange(), this.f4016s.computeVerticalScrollOffset(), this.f4015r);
                if (iH2 != 0) {
                    this.f4016s.scrollBy(0, iH2);
                }
                this.f4010m = fMax2;
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.n
    public final void e(Canvas canvas, RecyclerView recyclerView) {
        if (this.f4014q != this.f4016s.getWidth() || this.f4015r != this.f4016s.getHeight()) {
            this.f4014q = this.f4016s.getWidth();
            this.f4015r = this.f4016s.getHeight();
            i(0);
            return;
        }
        if (this.A != 0) {
            if (this.f4017t) {
                int i10 = this.f4014q;
                int i11 = this.f4003e;
                int i12 = i10 - i11;
                int i13 = this.f4009l;
                int i14 = this.f4008k;
                int i15 = i13 - (i14 / 2);
                StateListDrawable stateListDrawable = this.f4001c;
                stateListDrawable.setBounds(0, 0, i11, i14);
                int i16 = this.f4004f;
                int i17 = this.f4015r;
                Drawable drawable = this.f4002d;
                drawable.setBounds(0, 0, i16, i17);
                if (this.f4016s.getLayoutDirection() == 1) {
                    drawable.draw(canvas);
                    canvas.translate(i11, i15);
                    canvas.scale(-1.0f, 1.0f);
                    stateListDrawable.draw(canvas);
                    canvas.scale(-1.0f, 1.0f);
                    canvas.translate(-i11, -i15);
                } else {
                    canvas.translate(i12, 0.0f);
                    drawable.draw(canvas);
                    canvas.translate(0.0f, i15);
                    stateListDrawable.draw(canvas);
                    canvas.translate(-i12, -i15);
                }
            }
            if (this.u) {
                int i18 = this.f4015r;
                int i19 = this.f4007i;
                int i20 = i18 - i19;
                int i21 = this.f4012o;
                int i22 = this.f4011n;
                int i23 = i21 - (i22 / 2);
                StateListDrawable stateListDrawable2 = this.f4005g;
                stateListDrawable2.setBounds(0, 0, i22, i19);
                int i24 = this.f4014q;
                int i25 = this.j;
                Drawable drawable2 = this.f4006h;
                drawable2.setBounds(0, 0, i24, i25);
                canvas.translate(0.0f, i20);
                drawable2.draw(canvas);
                canvas.translate(i23, 0.0f);
                stateListDrawable2.draw(canvas);
                canvas.translate(-i23, -i20);
            }
        }
    }

    public final boolean f(float f10, float f11) {
        if (f11 < this.f4015r - this.f4007i) {
            return false;
        }
        int i10 = this.f4012o;
        int i11 = this.f4011n;
        return f10 >= ((float) (i10 - (i11 / 2))) && f10 <= ((float) ((i11 / 2) + i10));
    }

    public final boolean g(float f10, float f11) {
        int layoutDirection = this.f4016s.getLayoutDirection();
        int i10 = this.f4003e;
        if (layoutDirection == 1) {
            if (f10 > i10) {
                return false;
            }
        } else if (f10 < this.f4014q - i10) {
            return false;
        }
        int i11 = this.f4009l;
        int i12 = this.f4008k / 2;
        return f11 >= ((float) (i11 - i12)) && f11 <= ((float) (i12 + i11));
    }

    public final void i(int i10) {
        a aVar = this.B;
        StateListDrawable stateListDrawable = this.f4001c;
        if (i10 == 2 && this.f4018v != 2) {
            stateListDrawable.setState(C);
            this.f4016s.removeCallbacks(aVar);
        }
        if (i10 == 0) {
            this.f4016s.invalidate();
        } else {
            j();
        }
        if (this.f4018v == 2 && i10 != 2) {
            stateListDrawable.setState(D);
            this.f4016s.removeCallbacks(aVar);
            this.f4016s.postDelayed(aVar, 1200);
        } else if (i10 == 1) {
            this.f4016s.removeCallbacks(aVar);
            this.f4016s.postDelayed(aVar, 1500);
        }
        this.f4018v = i10;
    }

    public final void j() {
        int i10 = this.A;
        ValueAnimator valueAnimator = this.f4022z;
        if (i10 != 0) {
            if (i10 != 3) {
                return;
            } else {
                valueAnimator.cancel();
            }
        }
        this.A = 1;
        valueAnimator.setFloatValues(((Float) valueAnimator.getAnimatedValue()).floatValue(), 1.0f);
        valueAnimator.setDuration(500L);
        valueAnimator.setStartDelay(0L);
        valueAnimator.start();
    }
}
