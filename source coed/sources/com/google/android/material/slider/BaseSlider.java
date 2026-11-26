package com.google.android.material.slider;

import a9.b;
import a9.c;
import android.R;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOverlay;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.SeekBar;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.i;
import com.google.android.material.slider.BaseSlider;
import com.huawei.hms.framework.common.NetworkUtil;
import java.math.BigDecimal;
import java.math.MathContext;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import l9.f;
import l9.j;

/* JADX INFO: loaded from: classes.dex */
abstract class BaseSlider<S extends BaseSlider<S, L, T>, L, T> extends View {
    public float A;
    public float B;
    public MotionEvent C;
    public boolean D;
    public float E;
    public float F;
    public ArrayList<Float> G;
    public int H;
    public int I;
    public float J;
    public float[] K;
    public int L;
    public int M;
    public int N;
    public int O;
    public boolean P;
    public boolean Q;
    public ColorStateList R;
    public ColorStateList S;
    public ColorStateList T;
    public ColorStateList U;
    public ColorStateList V;
    public Drawable W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11961a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public ArrayList f11962a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11963b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public float f11964b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11965c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f11966c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11967d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11968e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11969f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11970g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11971h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11972i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11973k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11974l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11975m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11976n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f11977o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Drawable f11978p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f11979q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f11980r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f11981s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ColorStateList f11982t;
    public Drawable u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f11983v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public Drawable f11984w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f11985x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ColorStateList f11986y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f11987z;

    public static class SliderState extends View.BaseSavedState {
        public static final Parcelable.Creator<SliderState> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f11988a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f11989b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList<Float> f11990c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f11991d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f11992e;

        public class a implements Parcelable.Creator<SliderState> {
            @Override // android.os.Parcelable.Creator
            public final SliderState createFromParcel(Parcel parcel) {
                SliderState sliderState = new SliderState(parcel);
                sliderState.f11988a = parcel.readFloat();
                sliderState.f11989b = parcel.readFloat();
                ArrayList<Float> arrayList = new ArrayList<>();
                sliderState.f11990c = arrayList;
                parcel.readList(arrayList, Float.class.getClassLoader());
                sliderState.f11991d = parcel.readFloat();
                sliderState.f11992e = parcel.createBooleanArray()[0];
                return sliderState;
            }

            @Override // android.os.Parcelable.Creator
            public final SliderState[] newArray(int i10) {
                return new SliderState[i10];
            }
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeFloat(this.f11988a);
            parcel.writeFloat(this.f11989b);
            parcel.writeList(this.f11990c);
            parcel.writeFloat(this.f11991d);
            parcel.writeBooleanArray(new boolean[]{this.f11992e});
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f11993a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final /* synthetic */ a[] f11994b;

        /* JADX INFO: Fake field, exist only in values array */
        a EF0;

        static {
            a aVar = new a("BOTH", 0);
            a aVar2 = new a("LEFT", 1);
            f11993a = aVar2;
            f11994b = new a[]{aVar, aVar2, new a("RIGHT", 2), new a("NONE", 3)};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f11994b.clone();
        }
    }

    private float[] getActiveRange() {
        float fFloatValue = this.G.get(0).floatValue();
        float fFloatValue2 = ((Float) b.b(1, this.G)).floatValue();
        if (this.G.size() == 1) {
            fFloatValue = this.E;
        }
        float fK = k(fFloatValue);
        float fK2 = k(fFloatValue2);
        if (c()) {
            float fMin = Math.min(0.5f, fK2);
            fK2 = Math.max(0.5f, fK2);
            fK = fMin;
        }
        return (c() || !(g() || h())) ? new float[]{fK, fK2} : new float[]{fK2, fK};
    }

    private ViewOverlay getContentViewOverlay() {
        View rootView = getRootView();
        ViewGroup viewGroup = (ViewGroup) rootView.findViewById(R.id.content);
        if (viewGroup == null) {
            viewGroup = (rootView == this || !(rootView instanceof ViewGroup)) ? null : (ViewGroup) rootView;
        }
        if (viewGroup == null) {
            return null;
        }
        return viewGroup.getOverlay();
    }

    private int getDesiredTickCount() {
        return (int) (((this.F - this.E) / this.J) + 1.0f);
    }

    private int getMaxTickCount() {
        return (this.O / 0) + 1;
    }

    private float getValueOfTouchPosition() {
        double dRound;
        float f10 = this.f11964b0;
        float f11 = this.J;
        if (f11 > 0.0f) {
            int i10 = (int) ((this.F - this.E) / f11);
            dRound = ((double) Math.round(f10 * i10)) / ((double) i10);
        } else {
            dRound = f10;
        }
        if (g() || h()) {
            dRound = 1.0d - dRound;
        }
        float f12 = this.F;
        float f13 = this.E;
        return (float) ((dRound * ((double) (f12 - f13))) + ((double) f13));
    }

    private float getValueOfTouchPositionAbsolute() {
        float f10 = this.f11964b0;
        if (g() || h()) {
            f10 = 1.0f - f10;
        }
        float f11 = this.F;
        float f12 = this.E;
        return r.d(f11, f12, f10, f12);
    }

    private void setValuesInternal(ArrayList<Float> arrayList) {
        if (arrayList.isEmpty()) {
            throw new IllegalArgumentException("At least one value must be set");
        }
        Collections.sort(arrayList);
        if (this.G.size() == arrayList.size() && this.G.equals(arrayList)) {
            return;
        }
        this.G = arrayList;
        this.Q = true;
        this.I = 0;
        n();
        throw null;
    }

    public final int a() {
        int i10 = this.f11963b / 2;
        int i11 = this.f11965c;
        if (i11 == 1 || i11 == 3) {
            throw null;
        }
        return i10;
    }

    public final void b(ColorStateList colorStateList) {
        colorStateList.getColorForState(getDrawableState(), colorStateList.getDefaultColor());
    }

    public boolean c() {
        return this.f11977o;
    }

    public final boolean d(double d10) {
        double dDoubleValue = new BigDecimal(Double.toString(d10)).divide(new BigDecimal(Float.toString(this.J)), MathContext.DECIMAL64).doubleValue();
        return Math.abs(((double) Math.round(dDoubleValue)) - dDoubleValue) < 1.0E-4d;
    }

    @Override // android.view.View
    public boolean dispatchHoverEvent(MotionEvent motionEvent) {
        throw null;
    }

    @Override // android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        b(this.V);
        throw null;
    }

    public final boolean e(MotionEvent motionEvent) {
        if (motionEvent.getToolType(0) != 3) {
            for (ViewParent parent = getParent(); parent instanceof ViewGroup; parent = parent.getParent()) {
                ViewGroup viewGroup = (ViewGroup) parent;
                if ((viewGroup.canScrollHorizontally(1) || viewGroup.canScrollHorizontally(-1)) && viewGroup.shouldDelayChildPressedState()) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean f(MotionEvent motionEvent) {
        if (motionEvent.getToolType(0) != 3) {
            for (ViewParent parent = getParent(); parent instanceof ViewGroup; parent = parent.getParent()) {
                ViewGroup viewGroup = (ViewGroup) parent;
                if ((viewGroup.canScrollVertically(1) || viewGroup.canScrollVertically(-1)) && viewGroup.shouldDelayChildPressedState()) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean g() {
        return getLayoutDirection() == 1;
    }

    @Override // android.view.View
    public CharSequence getAccessibilityClassName() {
        return SeekBar.class.getName();
    }

    public final int getAccessibilityFocusedVirtualViewId() {
        throw null;
    }

    public int getActiveThumbIndex() {
        return this.H;
    }

    public int getFocusedThumbIndex() {
        return this.I;
    }

    public int getHaloRadius() {
        return this.f11971h;
    }

    public ColorStateList getHaloTintList() {
        return this.R;
    }

    public int getLabelBehavior() {
        return this.f11965c;
    }

    public float getMinSeparation() {
        return 0.0f;
    }

    public float getStepSize() {
        return this.J;
    }

    public float getThumbElevation() {
        throw null;
    }

    public int getThumbHeight() {
        return this.f11970g;
    }

    public int getThumbRadius() {
        return this.f11969f / 2;
    }

    public ColorStateList getThumbStrokeColor() {
        throw null;
    }

    public float getThumbStrokeWidth() {
        throw null;
    }

    public ColorStateList getThumbTintList() {
        throw null;
    }

    public int getThumbTrackGapSize() {
        return this.f11972i;
    }

    public int getThumbWidth() {
        return this.f11969f;
    }

    public int getTickActiveRadius() {
        return this.M;
    }

    public ColorStateList getTickActiveTintList() {
        return this.S;
    }

    public int getTickInactiveRadius() {
        return this.N;
    }

    public ColorStateList getTickInactiveTintList() {
        return this.T;
    }

    public ColorStateList getTickTintList() {
        if (this.T.equals(this.S)) {
            return this.S;
        }
        throw new IllegalStateException("The inactive and active ticks are different colors. Use the getTickColorInactive() and getTickColorActive() methods instead.");
    }

    public int getTickVisibilityMode() {
        return this.L;
    }

    public ColorStateList getTrackActiveTintList() {
        return this.U;
    }

    public int getTrackCornerSize() {
        int i10 = this.f11975m;
        return i10 == -1 ? this.f11967d / 2 : i10;
    }

    public int getTrackHeight() {
        return this.f11967d;
    }

    public ColorStateList getTrackIconActiveColor() {
        return this.f11982t;
    }

    public Drawable getTrackIconActiveEnd() {
        return this.f11980r;
    }

    public Drawable getTrackIconActiveStart() {
        return this.f11978p;
    }

    public ColorStateList getTrackIconInactiveColor() {
        return this.f11986y;
    }

    public Drawable getTrackIconInactiveEnd() {
        return this.f11984w;
    }

    public Drawable getTrackIconInactiveStart() {
        return this.u;
    }

    public int getTrackIconSize() {
        return this.f11987z;
    }

    public ColorStateList getTrackInactiveTintList() {
        return this.V;
    }

    public int getTrackInsideCornerSize() {
        return this.f11976n;
    }

    public int getTrackSidePadding() {
        return this.f11968e;
    }

    public int getTrackStopIndicatorSize() {
        return this.f11974l;
    }

    public ColorStateList getTrackTintList() {
        if (this.V.equals(this.U)) {
            return this.U;
        }
        throw new IllegalStateException("The inactive and active parts of the track are different colors. Use the getInactiveTrackColor() and getActiveTrackColor() methods instead.");
    }

    public int getTrackWidth() {
        return this.O;
    }

    public float getValueFrom() {
        return this.E;
    }

    public float getValueTo() {
        return this.F;
    }

    public List<Float> getValues() {
        return new ArrayList(this.G);
    }

    public boolean h() {
        return this.f11961a == 1;
    }

    public final boolean i(int i10) {
        int i11 = this.I;
        long j = ((long) i11) + ((long) i10);
        long size = this.G.size() - 1;
        if (j < 0) {
            j = 0;
        } else if (j > size) {
            j = size;
        }
        int i12 = (int) j;
        this.I = i12;
        if (i12 == i11) {
            return false;
        }
        if (this.H != -1) {
            this.H = i12;
        }
        n();
        postInvalidate();
        return true;
    }

    public final void j(int i10) {
        if (g() || h()) {
            i10 = i10 == Integer.MIN_VALUE ? NetworkUtil.UNAVAILABLE : -i10;
        }
        i(i10);
    }

    public final float k(float f10) {
        float f11 = this.E;
        float f12 = (f10 - f11) / (this.F - f11);
        return (g() || h()) ? 1.0f - f12 : f12;
    }

    public boolean l() {
        if (this.H == -1) {
            float valueOfTouchPositionAbsolute = getValueOfTouchPositionAbsolute();
            float fY = y(valueOfTouchPositionAbsolute);
            this.H = 0;
            float fAbs = Math.abs(this.G.get(0).floatValue() - valueOfTouchPositionAbsolute);
            for (int i10 = 1; i10 < this.G.size(); i10++) {
                float fAbs2 = Math.abs(this.G.get(i10).floatValue() - valueOfTouchPositionAbsolute);
                float fY2 = y(this.G.get(i10).floatValue());
                if (Float.compare(fAbs2, fAbs) > 0) {
                    break;
                }
                boolean z10 = g() || h() ? fY2 - fY > 0.0f : fY2 - fY < 0.0f;
                if (Float.compare(fAbs2, fAbs) < 0) {
                    this.H = i10;
                } else {
                    if (Float.compare(fAbs2, fAbs) != 0) {
                        continue;
                    } else {
                        if (Math.abs(fY2 - fY) < 0) {
                            this.H = -1;
                            return false;
                        }
                        if (z10) {
                            this.H = i10;
                        }
                    }
                }
                fAbs = fAbs2;
            }
            if (this.H == -1) {
                return false;
            }
        }
        return true;
    }

    public final void m(float f10) {
        int i10 = this.H;
        this.I = i10;
        if (Math.abs(f10 - this.G.get(i10).floatValue()) < 1.0E-4d) {
            return;
        }
        float minSeparation = getMinSeparation();
        if (this.f11966c0 == 0) {
            if (minSeparation == 0.0f) {
                minSeparation = 0.0f;
            } else {
                float f11 = (minSeparation - this.f11968e) / this.O;
                float f12 = this.E;
                minSeparation = r.d(f12, this.F, f11, f12);
            }
        }
        if (g() || h()) {
            minSeparation = -minSeparation;
        }
        int i11 = i10 + 1;
        int i12 = i10 - 1;
        this.G.set(i10, Float.valueOf(i.g(f10, i12 < 0 ? this.E : minSeparation + this.G.get(i12).floatValue(), i11 >= this.G.size() ? this.F : this.G.get(i11).floatValue() - minSeparation)));
        throw null;
    }

    public final void n() {
        if (!(getBackground() instanceof RippleDrawable) || getMeasuredWidth() <= 0) {
            return;
        }
        Drawable background = getBackground();
        if (background instanceof RippleDrawable) {
            float fK = (k(this.G.get(this.I).floatValue()) * this.O) + this.f11968e;
            int iA = a();
            int i10 = this.f11971h;
            float f10 = i10;
            float[] fArr = {fK - f10, iA - i10, fK + f10, iA + i10};
            if (h()) {
                throw null;
            }
            background.setHotspotBounds((int) fArr[0], (int) fArr[1], (int) fArr[2], (int) fArr[3]);
        }
    }

    public final void o() {
        int i10 = this.f11972i;
        if (i10 > 0) {
            int i11 = this.f11969f;
            this.j = i11;
            this.f11973k = i10;
            int iRound = Math.round(i11 * 0.5f);
            int i12 = this.f11969f - iRound;
            setThumbWidth(iRound);
            setThumbTrackGapSize(this.f11972i - (i12 / 2));
        }
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        isShown();
        getViewTreeObserver().addOnScrollChangedListener(null);
        getViewTreeObserver().addOnGlobalLayoutListener(null);
        throw null;
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        throw null;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        if (this.Q) {
            w();
            p();
        }
        super.onDraw(canvas);
        a();
        if ((((getActiveRange()[0] * this.O) + this.f11968e) - this.f11972i) - (this.f11968e - getTrackCornerSize()) <= getTrackCornerSize() - this.f11972i) {
            throw null;
        }
        throw null;
    }

    @Override // android.view.View
    public final void onFocusChanged(boolean z10, int i10, Rect rect) {
        super.onFocusChanged(z10, i10, rect);
        if (!z10) {
            this.H = -1;
            throw null;
        }
        if (i10 == 1) {
            i(NetworkUtil.UNAVAILABLE);
            throw null;
        }
        if (i10 == 2) {
            i(Integer.MIN_VALUE);
            throw null;
        }
        if (i10 == 17) {
            j(NetworkUtil.UNAVAILABLE);
            throw null;
        }
        if (i10 != 66) {
            throw null;
        }
        j(Integer.MIN_VALUE);
        throw null;
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setVisibleToUser(false);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0047  */
    /* JADX WARN: Code duplicated, block: B:22:0x004d  */
    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (!isEnabled()) {
            return super.onKeyDown(i10, keyEvent);
        }
        if (this.G.size() == 1) {
            this.H = 0;
        }
        Float fValueOf = null;
        Boolean boolValueOf = null;
        fValueOf = null;
        fValueOf = null;
        if (this.H == -1) {
            if (i10 != 61) {
                if (i10 == 66) {
                    this.H = this.I;
                    postInvalidate();
                    boolValueOf = Boolean.TRUE;
                } else if (i10 == 81) {
                    i(1);
                    boolValueOf = Boolean.TRUE;
                } else if (i10 == 69) {
                    i(-1);
                    boolValueOf = Boolean.TRUE;
                } else if (i10 != 70) {
                    switch (i10) {
                        case 21:
                            j(-1);
                            boolValueOf = Boolean.TRUE;
                            break;
                        case 22:
                            j(1);
                            boolValueOf = Boolean.TRUE;
                            break;
                        case 23:
                            this.H = this.I;
                            postInvalidate();
                            boolValueOf = Boolean.TRUE;
                            break;
                    }
                } else {
                    i(1);
                    boolValueOf = Boolean.TRUE;
                }
            } else if (keyEvent.hasNoModifiers()) {
                boolValueOf = Boolean.valueOf(i(1));
            } else {
                boolValueOf = keyEvent.isShiftPressed() ? Boolean.valueOf(i(-1)) : Boolean.FALSE;
            }
            return boolValueOf != null ? boolValueOf.booleanValue() : super.onKeyDown(i10, keyEvent);
        }
        boolean zIsLongPress = this.P | keyEvent.isLongPress();
        this.P = zIsLongPress;
        float fRound = 1.0f;
        if (zIsLongPress) {
            float f10 = this.J;
            fRound = f10 != 0.0f ? f10 : 1.0f;
            float f11 = (this.F - this.E) / fRound;
            float f12 = 20;
            if (f11 > f12) {
                fRound *= Math.round(f11 / f12);
            }
        } else {
            float f13 = this.J;
            if (f13 != 0.0f) {
                fRound = f13;
            }
        }
        if (i10 == 69) {
            fValueOf = Float.valueOf(-fRound);
        } else if (i10 != 70 && i10 != 81) {
            switch (i10) {
                case 19:
                    if (h()) {
                        fValueOf = Float.valueOf(fRound);
                    }
                    break;
                case 20:
                    if (h()) {
                        fValueOf = Float.valueOf(-fRound);
                    }
                    break;
                case 21:
                    if (!g()) {
                        fRound = -fRound;
                    }
                    fValueOf = Float.valueOf(fRound);
                    break;
                case 22:
                    if (g()) {
                        fRound = -fRound;
                    }
                    fValueOf = Float.valueOf(fRound);
                    break;
            }
        } else {
            fValueOf = Float.valueOf(fRound);
        }
        if (fValueOf != null) {
            m(fValueOf.floatValue() + this.G.get(this.H).floatValue());
            return true;
        }
        if (i10 != 23) {
            if (i10 == 61) {
                if (keyEvent.hasNoModifiers()) {
                    return i(1);
                }
                if (keyEvent.isShiftPressed()) {
                    return i(-1);
                }
                return false;
            }
            if (i10 != 66) {
                return super.onKeyDown(i10, keyEvent);
            }
        }
        this.H = -1;
        postInvalidate();
        return true;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i10, KeyEvent keyEvent) {
        this.P = false;
        return super.onKeyUp(i10, keyEvent);
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int i12 = this.f11965c;
        if (i12 == 1 || i12 == 3) {
            throw null;
        }
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.f11963b, 1073741824);
        if (h()) {
            super.onMeasure(iMakeMeasureSpec, i11);
        } else {
            super.onMeasure(i10, iMakeMeasureSpec);
        }
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SliderState sliderState = (SliderState) parcelable;
        super.onRestoreInstanceState(sliderState.getSuperState());
        this.E = sliderState.f11988a;
        this.F = sliderState.f11989b;
        setValuesInternal(sliderState.f11990c);
        this.J = sliderState.f11991d;
        if (sliderState.f11992e) {
            requestFocus();
        }
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SliderState sliderState = new SliderState(super.onSaveInstanceState());
        sliderState.f11988a = this.E;
        sliderState.f11989b = this.F;
        sliderState.f11990c = new ArrayList<>(this.G);
        sliderState.f11991d = this.J;
        sliderState.f11992e = hasFocus();
        return sliderState;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        if (h()) {
            i10 = i11;
        }
        this.O = Math.max(i10 - (this.f11968e * 2), 0);
        p();
        n();
    }

    /* JADX WARN: Code duplicated, block: B:43:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:57:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:66:0x0113  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        MotionEvent motionEvent2;
        int i10;
        float f10;
        if (isEnabled()) {
            float y8 = h() ? motionEvent.getY() : motionEvent.getX();
            float x2 = h() ? motionEvent.getX() : motionEvent.getY();
            float f11 = (y8 - this.f11968e) / this.O;
            this.f11964b0 = f11;
            float fMax = Math.max(0.0f, f11);
            this.f11964b0 = fMax;
            this.f11964b0 = Math.min(1.0f, fMax);
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.A = y8;
                this.B = x2;
                if ((h() || !f(motionEvent)) && (!h() || !e(motionEvent))) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                    if (l()) {
                        requestFocus();
                        this.D = true;
                        o();
                        throw null;
                    }
                }
            } else if (actionMasked == 1) {
                this.D = false;
                motionEvent2 = this.C;
                if (motionEvent2 != null && motionEvent2.getActionMasked() == 0) {
                    f10 = 0;
                    if (Math.abs(this.C.getX() - motionEvent.getX()) <= f10 && Math.abs(this.C.getY() - motionEvent.getY()) <= f10 && l()) {
                        throw null;
                    }
                }
                if (this.H != -1) {
                    m(getValueOfTouchPosition());
                    n();
                    if (this.f11972i > 0 && (i10 = this.j) != -1 && this.f11973k != -1) {
                        setThumbWidth(i10);
                        setThumbTrackGapSize(this.f11973k);
                    }
                    this.H = -1;
                    throw null;
                }
                invalidate();
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    this.D = false;
                    motionEvent2 = this.C;
                    if (motionEvent2 != null) {
                        f10 = 0;
                        if (Math.abs(this.C.getX() - motionEvent.getX()) <= f10) {
                            throw null;
                        }
                    }
                    if (this.H != -1) {
                        m(getValueOfTouchPosition());
                        n();
                        if (this.f11972i > 0) {
                            setThumbWidth(i10);
                            setThumbTrackGapSize(this.f11973k);
                        }
                        this.H = -1;
                        throw null;
                    }
                    invalidate();
                }
            } else if (this.D) {
                m(getValueOfTouchPosition());
                n();
                invalidate();
            } else if ((h() || !f(motionEvent) || Math.abs(y8 - this.A) >= 0) && (!h() || !e(motionEvent) || Math.abs(x2 - this.B) >= 0 * 0.8f)) {
                getParent().requestDisallowInterceptTouchEvent(true);
                if (l()) {
                    this.D = true;
                    o();
                    throw null;
                }
            }
            setPressed(this.D);
            this.C = MotionEvent.obtain(motionEvent);
            return true;
        }
        return false;
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        if (i10 != 0 && getContentViewOverlay() != null) {
            throw null;
        }
    }

    public final void p() {
        w();
        int iMin = 0;
        if (this.J <= 0.0f) {
            q(0);
            return;
        }
        int i10 = this.L;
        if (i10 == 0) {
            iMin = Math.min(getDesiredTickCount(), getMaxTickCount());
        } else if (i10 == 1) {
            int desiredTickCount = getDesiredTickCount();
            if (desiredTickCount <= getMaxTickCount()) {
                iMin = desiredTickCount;
            }
        } else if (i10 != 2) {
            throw new IllegalStateException("Unexpected tickVisibilityMode: " + this.L);
        }
        q(iMin);
    }

    public final void q(int i10) {
        if (i10 == 0) {
            this.K = null;
            return;
        }
        float[] fArr = this.K;
        if (fArr == null || fArr.length != i10 * 2) {
            this.K = new float[i10 * 2];
        }
        float f10 = this.O / (i10 - 1);
        float fA = a();
        for (int i11 = 0; i11 < i10 * 2; i11 += 2) {
            float[] fArr2 = this.K;
            fArr2[i11] = ((i11 / 2.0f) * f10) + this.f11968e;
            fArr2[i11 + 1] = fA;
        }
        if (h()) {
            throw null;
        }
    }

    public final void r() {
        Drawable drawable = this.f11980r;
        if (drawable != null) {
            if (!this.f11981s && this.f11982t != null) {
                this.f11980r = m0.a.g(drawable).mutate();
                this.f11981s = true;
            }
            if (this.f11981s) {
                this.f11980r.setTintList(this.f11982t);
            }
        }
    }

    public final void s() {
        Drawable drawable = this.f11978p;
        if (drawable != null) {
            if (!this.f11979q && this.f11982t != null) {
                this.f11978p = m0.a.g(drawable).mutate();
                this.f11979q = true;
            }
            if (this.f11979q) {
                this.f11978p.setTintList(this.f11982t);
            }
        }
    }

    public void setActiveThumbIndex(int i10) {
        this.H = i10;
    }

    public void setCentered(boolean z10) {
        if (this.f11977o == z10) {
            return;
        }
        this.f11977o = z10;
        if (z10) {
            setValues(Float.valueOf((this.E + this.F) / 2.0f));
        } else {
            setValues(Float.valueOf(this.E));
        }
        v();
    }

    public void setCustomThumbDrawable(int i10) {
        setCustomThumbDrawable(getResources().getDrawable(i10));
    }

    public void setCustomThumbDrawable(Drawable drawable) {
        Drawable drawableNewDrawable = drawable.mutate().getConstantState().newDrawable();
        int intrinsicWidth = drawableNewDrawable.getIntrinsicWidth();
        int intrinsicHeight = drawableNewDrawable.getIntrinsicHeight();
        if (intrinsicWidth == -1 && intrinsicHeight == -1) {
            drawableNewDrawable.setBounds(0, 0, this.f11969f, this.f11970g);
        } else {
            float fMax = Math.max(this.f11969f, this.f11970g) / Math.max(intrinsicWidth, intrinsicHeight);
            drawableNewDrawable.setBounds(0, 0, (int) (intrinsicWidth * fMax), (int) (intrinsicHeight * fMax));
        }
        this.W = drawableNewDrawable;
        this.f11962a0.clear();
        postInvalidate();
    }

    public void setCustomThumbDrawablesForValues(int... iArr) {
        Drawable[] drawableArr = new Drawable[iArr.length];
        for (int i10 = 0; i10 < iArr.length; i10++) {
            drawableArr[i10] = getResources().getDrawable(iArr[i10]);
        }
        setCustomThumbDrawablesForValues(drawableArr);
    }

    public void setCustomThumbDrawablesForValues(Drawable... drawableArr) {
        this.W = null;
        this.f11962a0 = new ArrayList();
        for (Drawable drawable : drawableArr) {
            ArrayList arrayList = this.f11962a0;
            Drawable drawableNewDrawable = drawable.mutate().getConstantState().newDrawable();
            int intrinsicWidth = drawableNewDrawable.getIntrinsicWidth();
            int intrinsicHeight = drawableNewDrawable.getIntrinsicHeight();
            if (intrinsicWidth == -1 && intrinsicHeight == -1) {
                drawableNewDrawable.setBounds(0, 0, this.f11969f, this.f11970g);
            } else {
                float fMax = Math.max(this.f11969f, this.f11970g) / Math.max(intrinsicWidth, intrinsicHeight);
                drawableNewDrawable.setBounds(0, 0, (int) (intrinsicWidth * fMax), (int) (intrinsicHeight * fMax));
            }
            arrayList.add(drawableNewDrawable);
        }
        postInvalidate();
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        super.setEnabled(z10);
        setLayerType(z10 ? 0 : 2, null);
    }

    public void setFocusedThumbIndex(int i10) {
        if (i10 < 0 || i10 >= this.G.size()) {
            throw new IllegalArgumentException("index out of range");
        }
        this.I = i10;
        throw null;
    }

    public void setHaloRadius(int i10) {
        if (i10 == this.f11971h) {
            return;
        }
        this.f11971h = i10;
        Drawable background = getBackground();
        if ((getBackground() instanceof RippleDrawable) && (background instanceof RippleDrawable)) {
            c.e((RippleDrawable) background, this.f11971h);
        } else {
            postInvalidate();
        }
    }

    public void setHaloRadiusResource(int i10) {
        setHaloRadius(getResources().getDimensionPixelSize(i10));
    }

    public void setHaloTintList(ColorStateList colorStateList) {
        if (colorStateList.equals(this.R)) {
            return;
        }
        this.R = colorStateList;
        Drawable background = getBackground();
        if ((getBackground() instanceof RippleDrawable) && (background instanceof RippleDrawable)) {
            ((RippleDrawable) background).setColor(colorStateList);
        } else {
            b(colorStateList);
            throw null;
        }
    }

    public void setLabelBehavior(int i10) {
        if (this.f11965c != i10) {
            this.f11965c = i10;
            v();
        }
    }

    public void setLabelFormatter(com.google.android.material.slider.a aVar) {
    }

    public void setOrientation(int i10) {
        if (this.f11961a == i10) {
            return;
        }
        this.f11961a = i10;
        v();
    }

    public void setSeparationUnit(int i10) {
        this.f11966c0 = i10;
        this.Q = true;
        postInvalidate();
    }

    public void setStepSize(float f10) {
        if (f10 >= 0.0f) {
            if (this.J != f10) {
                this.J = f10;
                this.Q = true;
                postInvalidate();
                return;
            }
            return;
        }
        throw new IllegalArgumentException("The stepSize(" + f10 + ") must be 0, or a factor of the valueFrom(" + this.E + ")-valueTo(" + this.F + ") range");
    }

    public void setThumbElevation(float f10) {
        throw null;
    }

    public void setThumbElevationResource(int i10) {
        setThumbElevation(getResources().getDimension(i10));
    }

    public void setThumbHeight(int i10) {
        if (i10 == this.f11970g) {
            return;
        }
        this.f11970g = i10;
        throw null;
    }

    public void setThumbHeightResource(int i10) {
        setThumbHeight(getResources().getDimensionPixelSize(i10));
    }

    public void setThumbRadius(int i10) {
        int i11 = i10 * 2;
        setThumbWidth(i11);
        setThumbHeight(i11);
    }

    public void setThumbRadiusResource(int i10) {
        setThumbRadius(getResources().getDimensionPixelSize(i10));
    }

    public void setThumbStrokeColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setThumbStrokeColorResource(int i10) {
        if (i10 != 0) {
            setThumbStrokeColor(j0.a.c(i10, getContext()));
        }
    }

    public void setThumbStrokeWidth(float f10) {
        throw null;
    }

    public void setThumbStrokeWidthResource(int i10) {
        if (i10 != 0) {
            setThumbStrokeWidth(getResources().getDimension(i10));
        }
    }

    public void setThumbTintList(ColorStateList colorStateList) {
        throw null;
    }

    public void setThumbTrackGapSize(int i10) {
        if (this.f11972i == i10) {
            return;
        }
        this.f11972i = i10;
        invalidate();
    }

    public void setThumbWidth(int i10) {
        if (i10 == this.f11969f) {
            return;
        }
        this.f11969f = i10;
        new j();
        new j();
        new j();
        new j();
        new f();
        new f();
        new f();
        new f();
        a4.b.h(0);
        throw null;
    }

    public void setThumbWidthResource(int i10) {
        setThumbWidth(getResources().getDimensionPixelSize(i10));
    }

    public void setTickActiveRadius(int i10) {
        if (this.M == i10) {
            return;
        }
        this.M = i10;
        throw null;
    }

    public void setTickActiveTintList(ColorStateList colorStateList) {
        if (colorStateList.equals(this.S)) {
            return;
        }
        this.S = colorStateList;
        b(colorStateList);
        throw null;
    }

    public void setTickInactiveRadius(int i10) {
        if (this.N == i10) {
            return;
        }
        this.N = i10;
        throw null;
    }

    public void setTickInactiveTintList(ColorStateList colorStateList) {
        if (colorStateList.equals(this.T)) {
            return;
        }
        this.T = colorStateList;
        b(colorStateList);
        throw null;
    }

    public void setTickTintList(ColorStateList colorStateList) {
        setTickInactiveTintList(colorStateList);
        setTickActiveTintList(colorStateList);
    }

    public void setTickVisibilityMode(int i10) {
        if (this.L != i10) {
            this.L = i10;
            postInvalidate();
        }
    }

    @Deprecated
    public void setTickVisible(boolean z10) {
        setTickVisibilityMode(z10 ? 0 : 2);
    }

    public void setTrackActiveTintList(ColorStateList colorStateList) {
        if (colorStateList.equals(this.U)) {
            return;
        }
        this.U = colorStateList;
        b(colorStateList);
        throw null;
    }

    public void setTrackCornerSize(int i10) {
        if (this.f11975m == i10) {
            return;
        }
        this.f11975m = i10;
        invalidate();
    }

    public void setTrackHeight(int i10) {
        if (this.f11967d == i10) {
            return;
        }
        this.f11967d = i10;
        throw null;
    }

    public void setTrackIconActiveColor(ColorStateList colorStateList) {
        if (colorStateList == this.f11982t) {
            return;
        }
        this.f11982t = colorStateList;
        s();
        r();
        invalidate();
    }

    public void setTrackIconActiveEnd(int i10) {
        setTrackIconActiveEnd(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setTrackIconActiveEnd(Drawable drawable) {
        if (drawable == this.f11980r) {
            return;
        }
        this.f11980r = drawable;
        this.f11981s = false;
        r();
        invalidate();
    }

    public void setTrackIconActiveStart(int i10) {
        setTrackIconActiveStart(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setTrackIconActiveStart(Drawable drawable) {
        if (drawable == this.f11978p) {
            return;
        }
        this.f11978p = drawable;
        this.f11979q = false;
        s();
        invalidate();
    }

    public void setTrackIconInactiveColor(ColorStateList colorStateList) {
        if (colorStateList == this.f11986y) {
            return;
        }
        this.f11986y = colorStateList;
        u();
        t();
        invalidate();
    }

    public void setTrackIconInactiveEnd(int i10) {
        setTrackIconInactiveEnd(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setTrackIconInactiveEnd(Drawable drawable) {
        if (drawable == this.f11984w) {
            return;
        }
        this.f11984w = drawable;
        this.f11985x = false;
        t();
        invalidate();
    }

    public void setTrackIconInactiveStart(int i10) {
        setTrackIconInactiveStart(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setTrackIconInactiveStart(Drawable drawable) {
        if (drawable == this.u) {
            return;
        }
        this.u = drawable;
        this.f11983v = false;
        u();
        invalidate();
    }

    public void setTrackIconSize(int i10) {
        if (this.f11987z == i10) {
            return;
        }
        this.f11987z = i10;
        invalidate();
    }

    public void setTrackInactiveTintList(ColorStateList colorStateList) {
        if (colorStateList.equals(this.V)) {
            return;
        }
        this.V = colorStateList;
        b(colorStateList);
        throw null;
    }

    public void setTrackInsideCornerSize(int i10) {
        if (this.f11976n == i10) {
            return;
        }
        this.f11976n = i10;
        invalidate();
    }

    public void setTrackStopIndicatorSize(int i10) {
        if (this.f11974l == i10) {
            return;
        }
        this.f11974l = i10;
        throw null;
    }

    public void setTrackTintList(ColorStateList colorStateList) {
        setTrackInactiveTintList(colorStateList);
        setTrackActiveTintList(colorStateList);
    }

    public void setValueFrom(float f10) {
        this.E = f10;
        this.Q = true;
        postInvalidate();
    }

    public void setValueTo(float f10) {
        this.F = f10;
        this.Q = true;
        postInvalidate();
    }

    public void setValues(List<Float> list) {
        setValuesInternal(new ArrayList<>(list));
    }

    public void setValues(Float... fArr) {
        ArrayList<Float> arrayList = new ArrayList<>();
        Collections.addAll(arrayList, fArr);
        setValuesInternal(arrayList);
    }

    public final void t() {
        Drawable drawable = this.f11984w;
        if (drawable != null) {
            if (!this.f11985x && this.f11986y != null) {
                this.f11984w = m0.a.g(drawable).mutate();
                this.f11985x = true;
            }
            if (this.f11985x) {
                this.f11984w.setTintList(this.f11986y);
            }
        }
    }

    public final void u() {
        Drawable drawable = this.u;
        if (drawable != null) {
            if (!this.f11983v && this.f11986y != null) {
                this.u = m0.a.g(drawable).mutate();
                this.f11983v = true;
            }
            if (this.f11983v) {
                this.u.setTintList(this.f11986y);
            }
        }
    }

    public final void v() {
        int paddingTop;
        int paddingBottom;
        if (h()) {
            paddingTop = getPaddingLeft();
            paddingBottom = getPaddingRight();
        } else {
            paddingTop = getPaddingTop();
            paddingBottom = getPaddingBottom();
        }
        int i10 = paddingBottom + paddingTop;
        int iMax = Math.max(0, Math.max(this.f11967d + i10, this.f11970g + i10));
        if (iMax != this.f11963b) {
            this.f11963b = iMax;
        }
        int iMax2 = Math.max(Math.max(Math.max(this.f11969f / 2, 0), Math.max(this.f11967d / 2, 0)), Math.max(Math.max(this.M, 0), Math.max(this.N, 0)));
        if (this.f11968e != iMax2) {
            this.f11968e = iMax2;
            if (isLaidOut()) {
                this.O = Math.max((h() ? getHeight() : getWidth()) - (this.f11968e * 2), 0);
                p();
            }
        }
        if (h()) {
            a();
            throw null;
        }
        requestLayout();
    }

    public final void w() {
        if (this.Q) {
            if (this.E >= this.F) {
                throw new IllegalStateException("valueFrom(" + this.E + ") must be smaller than valueTo(" + this.F + ")");
            }
            ArrayList<Float> arrayList = this.G;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Float f10 = arrayList.get(i10);
                i10++;
                Float f11 = f10;
                if (f11.floatValue() < this.E || f11.floatValue() > this.F) {
                    throw new IllegalStateException("Slider value(" + f11 + ") must be greater or equal to valueFrom(" + this.E + "), and lower or equal to valueTo(" + this.F + ")");
                }
                if (this.J > 0.0f && !x(f11.floatValue())) {
                    float f12 = this.E;
                    float f13 = this.J;
                    throw new IllegalStateException("Value(" + f11 + ") must be equal to valueFrom(" + f12 + ") plus a multiple of stepSize(" + f13 + ") when using stepSize(" + f13 + ")");
                }
            }
            if (this.J > 0.0f && !x(this.F)) {
                throw new IllegalStateException("The stepSize(" + this.J + ") must be 0, or a factor of the valueFrom(" + this.E + ")-valueTo(" + this.F + ") range");
            }
            float minSeparation = getMinSeparation();
            if (minSeparation < 0.0f) {
                throw new IllegalStateException("minSeparation(" + minSeparation + ") must be greater or equal to 0");
            }
            float f14 = this.J;
            if (f14 > 0.0f && minSeparation > 0.0f) {
                if (this.f11966c0 != 1) {
                    throw new IllegalStateException("minSeparation(" + minSeparation + ") cannot be set as a dimension when using stepSize(" + this.J + ")");
                }
                if (minSeparation < f14 || !d(minSeparation)) {
                    float f15 = this.J;
                    throw new IllegalStateException("minSeparation(" + minSeparation + ") must be greater or equal and a multiple of stepSize(" + f15 + ") when using stepSize(" + f15 + ")");
                }
            }
            float f16 = this.J;
            if (f16 != 0.0f) {
                if (((int) f16) != f16) {
                    Log.w("BaseSlider", "Floating point value used for stepSize(" + f16 + "). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.");
                }
                float f17 = this.E;
                if (((int) f17) != f17) {
                    Log.w("BaseSlider", "Floating point value used for valueFrom(" + f17 + "). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.");
                }
                float f18 = this.F;
                if (((int) f18) != f18) {
                    Log.w("BaseSlider", "Floating point value used for valueTo(" + f18 + "). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.");
                }
            }
            this.Q = false;
        }
    }

    public final boolean x(float f10) {
        return d(new BigDecimal(Float.toString(f10)).subtract(new BigDecimal(Float.toString(this.E)), MathContext.DECIMAL64).doubleValue());
    }

    public final float y(float f10) {
        return (k(f10) * this.O) + this.f11968e;
    }
}
