package com.google.android.gms.cast.framework.media.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import cd.h0;
import com.google.android.gms.internal.cast.w;
import com.unity3d.scar.adapter.common.g;
import j7.e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.regex.Pattern;
import n7.b;
import n7.c;
import n7.d;
import o7.a;
import studio.scillarium.ottnavigator.R;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public class CastSeekBar extends View {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f10594t = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c f10595a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f10596b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Integer f10597c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f10598d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @RecentlyNullable
    public ArrayList f10599e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public h0 f10600f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f10601g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f10602h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f10603i;
    public final float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f10604k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Paint f10605l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10606m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f10607n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10608o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f10609p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int[] f10610q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Point f10611r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public g f10612s;

    public CastSeekBar(@RecentlyNonNull Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f10599e = new ArrayList();
        setAccessibilityDelegate(new d(this));
        Paint paint = new Paint(1);
        this.f10605l = paint;
        paint.setStyle(Paint.Style.FILL);
        this.f10601g = context.getResources().getDimension(R.dimen.cast_seek_bar_minimum_width);
        this.f10602h = context.getResources().getDimension(R.dimen.cast_seek_bar_minimum_height);
        this.f10603i = context.getResources().getDimension(R.dimen.cast_seek_bar_progress_height) / 2.0f;
        this.j = context.getResources().getDimension(R.dimen.cast_seek_bar_thumb_size) / 2.0f;
        this.f10604k = context.getResources().getDimension(R.dimen.cast_seek_bar_ad_break_minimum_width);
        c cVar = new c();
        this.f10595a = cVar;
        cVar.f28913b = 1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, e.f25593a, R.attr.castExpandedControllerStyle, R.style.CastExpandedController);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(18, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(20, 0);
        int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(23, 0);
        int resourceId4 = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        this.f10606m = context.getResources().getColor(resourceId);
        this.f10607n = context.getResources().getColor(resourceId2);
        this.f10608o = context.getResources().getColor(resourceId3);
        this.f10609p = context.getResources().getColor(resourceId4);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void a(@RecentlyNonNull ArrayList arrayList) {
        if (f.a(this.f10599e, arrayList)) {
            return;
        }
        this.f10599e = arrayList == null ? null : new ArrayList(arrayList);
        postInvalidate();
    }

    public final int b(int i10) {
        return (int) ((((double) i10) / ((double) ((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight()))) * ((double) this.f10595a.f28913b));
    }

    public final void c(Canvas canvas, int i10, int i11, int i12, int i13, int i14) {
        Paint paint = this.f10605l;
        paint.setColor(i14);
        float f10 = i12;
        float f11 = i13;
        float f12 = (i10 / f10) * f11;
        float f13 = this.f10603i;
        canvas.drawRect(f12, -f13, (i11 / f10) * f11, f13, paint);
    }

    public final void d(int i10) {
        c cVar = this.f10595a;
        if (cVar.f28917f) {
            int i11 = cVar.f28915d;
            int i12 = cVar.f28916e;
            Pattern pattern = a.f29669a;
            this.f10597c = Integer.valueOf(Math.min(Math.max(i10, i11), i12));
            h0 h0Var = this.f10600f;
            if (h0Var != null) {
                h0Var.a(getProgress(), true);
            }
            g gVar = this.f10612s;
            if (gVar == null) {
                this.f10612s = new g(this);
            } else {
                removeCallbacks(gVar);
            }
            postDelayed(this.f10612s, 200L);
            postInvalidate();
        }
    }

    public final void e() {
        this.f10596b = true;
        h0 h0Var = this.f10600f;
        if (h0Var != null) {
            Iterator it = ((m7.b) h0Var.f5648a).f28255d.iterator();
            while (it.hasNext()) {
                ((w) it.next()).f(false);
            }
        }
    }

    public int getMaxProgress() {
        return this.f10595a.f28913b;
    }

    public int getProgress() {
        Integer num = this.f10597c;
        return num != null ? num.intValue() : this.f10595a.f28912a;
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        g gVar = this.f10612s;
        if (gVar != null) {
            removeCallbacks(gVar);
        }
        super.onDetachedFromWindow();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x008d  */
    @Override // android.view.View
    public final void onDraw(@RecentlyNonNull Canvas canvas) {
        Canvas canvas2;
        int i10;
        int i11;
        int i12;
        int iSave = canvas.save();
        canvas.translate(getPaddingLeft(), getPaddingTop());
        b bVar = this.f10598d;
        if (bVar == null) {
            int measuredWidth = (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
            int measuredHeight = getMeasuredHeight();
            int paddingTop = getPaddingTop();
            int paddingBottom = getPaddingBottom();
            int progress = getProgress();
            int iSave2 = canvas.save();
            canvas.translate(0.0f, ((measuredHeight - paddingTop) - paddingBottom) / 2);
            c cVar = this.f10595a;
            int i13 = 0;
            if (cVar.f28917f) {
                int i14 = cVar.f28915d;
                if (i14 > 0) {
                    c(canvas, 0, i14, cVar.f28913b, measuredWidth, this.f10608o);
                }
                c cVar2 = this.f10595a;
                int i15 = cVar2.f28915d;
                if (progress > i15) {
                    c(canvas, i15, progress, cVar2.f28913b, measuredWidth, this.f10606m);
                    i12 = progress;
                } else {
                    i12 = progress;
                }
                c cVar3 = this.f10595a;
                int i16 = cVar3.f28916e;
                if (i16 > i12) {
                    c(canvas, i12, i16, cVar3.f28913b, measuredWidth, this.f10607n);
                }
                c cVar4 = this.f10595a;
                int i17 = cVar4.f28913b;
                int i18 = cVar4.f28916e;
                if (i17 > i18) {
                    canvas2 = canvas;
                    c(canvas2, i18, i17, i17, measuredWidth, this.f10608o);
                } else {
                    canvas2 = canvas;
                }
            } else {
                int iMax = Math.max(cVar.f28914c, 0);
                if (iMax > 0) {
                    i10 = iMax;
                    c(canvas, 0, i10, this.f10595a.f28913b, measuredWidth, this.f10608o);
                } else {
                    i10 = iMax;
                }
                if (progress > i10) {
                    c(canvas, i10, progress, this.f10595a.f28913b, measuredWidth, this.f10606m);
                    i11 = progress;
                } else {
                    i11 = progress;
                }
                int i19 = this.f10595a.f28913b;
                if (i19 > i11) {
                    canvas2 = canvas;
                    c(canvas2, i11, i19, i19, measuredWidth, this.f10608o);
                } else {
                    canvas2 = canvas;
                }
            }
            canvas2.restoreToCount(iSave2);
            ArrayList arrayList = this.f10599e;
            Paint paint = this.f10605l;
            if (arrayList != null && !arrayList.isEmpty()) {
                paint.setColor(this.f10609p);
                int measuredWidth2 = (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
                int measuredHeight2 = getMeasuredHeight();
                int paddingTop2 = getPaddingTop();
                int paddingBottom2 = getPaddingBottom();
                int iSave3 = canvas2.save();
                canvas2.translate(0.0f, ((measuredHeight2 - paddingTop2) - paddingBottom2) / 2);
                int size = arrayList.size();
                while (i13 < size) {
                    Object obj = arrayList.get(i13);
                    i13++;
                    n7.a aVar = (n7.a) obj;
                    if (aVar != null) {
                        int iMin = Math.min(aVar.f28907a, this.f10595a.f28913b);
                        int i20 = aVar.f28909c ? aVar.f28908b : 1;
                        float f10 = measuredWidth2;
                        float f11 = this.f10595a.f28913b;
                        float f12 = (iMin * f10) / f11;
                        float f13 = ((iMin + i20) * f10) / f11;
                        float f14 = f13 - f12;
                        float f15 = this.f10604k;
                        if (f14 < f15) {
                            f13 = f12 + f15;
                        }
                        if (f13 <= f10) {
                            f10 = f13;
                        }
                        if (f10 - f12 < f15) {
                            f12 = f10 - f15;
                        }
                        float f16 = this.f10603i;
                        Canvas canvas3 = canvas2;
                        canvas3.drawRect(f12, -f16, f10, f16, paint);
                        canvas2 = canvas3;
                    }
                }
                canvas2.restoreToCount(iSave3);
            }
            if (isEnabled() && this.f10595a.f28917f) {
                paint.setColor(this.f10606m);
                int measuredWidth3 = getMeasuredWidth();
                int paddingLeft = getPaddingLeft();
                int paddingRight = getPaddingRight();
                int measuredHeight3 = getMeasuredHeight();
                int paddingTop3 = getPaddingTop();
                int paddingBottom3 = getPaddingBottom();
                int progress2 = getProgress();
                int i21 = this.f10595a.f28913b;
                int iSave4 = canvas2.save();
                canvas2.drawCircle((int) ((((double) progress2) / ((double) i21)) * ((double) ((measuredWidth3 - paddingLeft) - paddingRight))), ((measuredHeight3 - paddingTop3) - paddingBottom3) / 2.0f, this.j, paint);
                canvas2.restoreToCount(iSave4);
            }
        } else {
            int measuredWidth4 = (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
            int measuredHeight4 = getMeasuredHeight();
            int paddingTop4 = getPaddingTop();
            int paddingBottom4 = getPaddingBottom();
            int iSave5 = canvas.save();
            canvas.translate(0.0f, ((measuredHeight4 - paddingTop4) - paddingBottom4) / 2);
            c(canvas, 0, bVar.f28910a, bVar.f28911b, measuredWidth4, this.f10609p);
            int i22 = bVar.f28910a;
            int i23 = bVar.f28911b;
            canvas2 = canvas;
            c(canvas2, i22, i23, i23, measuredWidth4, this.f10608o);
            canvas2.restoreToCount(iSave5);
        }
        canvas2.restoreToCount(iSave);
    }

    @Override // android.view.View
    public final synchronized void onMeasure(int i10, int i11) {
        setMeasuredDimension(View.resolveSizeAndState((int) (this.f10601g + getPaddingLeft() + getPaddingRight()), i10, 0), View.resolveSizeAndState((int) (this.f10602h + getPaddingTop() + getPaddingBottom()), i11, 0));
    }

    @Override // android.view.View
    public final boolean onTouchEvent(@RecentlyNonNull MotionEvent motionEvent) {
        if (isEnabled() && this.f10595a.f28917f) {
            if (this.f10611r == null) {
                this.f10611r = new Point();
            }
            if (this.f10610q == null) {
                this.f10610q = new int[2];
            }
            getLocationOnScreen(this.f10610q);
            this.f10611r.set((((int) motionEvent.getRawX()) - this.f10610q[0]) - getPaddingLeft(), ((int) motionEvent.getRawY()) - this.f10610q[1]);
            int action = motionEvent.getAction();
            if (action == 0) {
                e();
                d(b(this.f10611r.x));
                return true;
            }
            if (action == 1) {
                d(b(this.f10611r.x));
                this.f10596b = false;
                h0 h0Var = this.f10600f;
                if (h0Var != null) {
                    h0Var.b(this);
                }
                return true;
            }
            if (action == 2) {
                d(b(this.f10611r.x));
                return true;
            }
            if (action == 3) {
                this.f10596b = false;
                this.f10597c = null;
                h0 h0Var2 = this.f10600f;
                if (h0Var2 != null) {
                    h0Var2.a(getProgress(), true);
                    this.f10600f.b(this);
                }
                postInvalidate();
                return true;
            }
        }
        return false;
    }
}
