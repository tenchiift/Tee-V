package com.huawei.openalliance.ad.ppskit.views;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.yj;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class ProgressButton extends View implements View.OnClickListener, yj {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f19396d = "ProgressButton";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19397e = 9;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f19398f = "...";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f19399g = 10000;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f19400h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19401i = 2;
    private static final int j = 3;
    private long A;
    private final byte[] B;
    private Paint C;
    private boolean D;
    private a E;
    private int F;
    private int G;
    private int H;
    private int I;
    private boolean J;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    String f19402a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f19403b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f19404c;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Rect f19405k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Paint f19406l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19407m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private CharSequence f19408n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f19409o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f19410p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f19411q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f19412r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19413s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f19414t;
    private float u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private Float f19415v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f19416w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f19417x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private Drawable f19418y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private Drawable f19419z;

    public static final class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.huawei.openalliance.ad.ppskit.views.ProgressButton.SavedState.1
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public SavedState[] newArray(int i10) {
                return new SavedState[i10];
            }
        };

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static SavedState f19421b;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f19422a;

        private SavedState(Parcel parcel) {
            super(parcel);
            this.f19422a = parcel.readInt();
        }

        private SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        public static SavedState a(Parcelable parcelable) {
            if (f19421b == null) {
                f19421b = new SavedState(parcelable);
            }
            return f19421b;
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f19422a);
        }
    }

    public interface a {
        void a(int i10, int i11);
    }

    public ProgressButton(Context context) {
        this(context, null);
        c();
    }

    public ProgressButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.progressBarStyle);
        a(context, attributeSet);
        c();
    }

    public ProgressButton(Context context, AttributeSet attributeSet, int i10) {
        this(context, attributeSet, i10, 0);
        a(context, attributeSet);
        c();
    }

    public ProgressButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10);
        this.f19405k = new Rect();
        this.f19409o = false;
        this.f19410p = true;
        this.f19414t = -1;
        this.u = 12.0f;
        this.f19415v = null;
        this.f19402a = null;
        this.f19403b = -1;
        this.f19404c = -1;
        this.f19416w = 0;
        this.f19417x = 100;
        this.B = new byte[0];
        this.J = false;
        setOnClickListener(this);
        a(context, attributeSet);
        c();
    }

    private float a(CharSequence charSequence, float f10) {
        lw.a(f19396d, "startSize:%s", Float.valueOf(f10));
        int paddingSize = getPaddingSize();
        int buttonSize = getButtonSize();
        int iB = ay.b(getContext(), f10);
        while (iB > 9 && !a(charSequence, iB, paddingSize, buttonSize)) {
            iB--;
        }
        float fD = ay.d(getContext(), iB);
        lw.a(f19396d, "resultSize:%s", Float.valueOf(fD));
        return fD;
    }

    private int a(int i10, int i11, int i12) {
        if (i10 <= 0) {
            i10 = i11;
        }
        return (!this.J || i12 <= 0 || i10 >= i12) ? i10 : i12;
    }

    private CharSequence a(CharSequence charSequence, int i10, int i11) {
        int length = getText().length();
        int iCeil = (int) Math.ceil((((double) (i10 - i11)) / ((double) getPromptRect().width())) * ((double) length));
        int iCeil2 = (int) Math.ceil(((double) (this.f19407m * length)) / ((double) getPromptRect().width()));
        int i12 = length - iCeil;
        if (i12 - iCeil2 <= 0) {
            return i12 > 0 ? charSequence.toString().substring(0, i12) : charSequence;
        }
        return charSequence.toString().substring(0, length - (iCeil + iCeil2)) + f19398f;
    }

    private void a(int i10, int i11) {
        synchronized (this.B) {
            try {
                Drawable drawable = this.f19418y;
                if (drawable != null) {
                    drawable.setBounds(0, 0, i10, i11);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(int i10, ViewGroup.LayoutParams layoutParams) {
        int i11 = this.f19411q;
        if (i10 <= i11 || i11 <= 0) {
            int i12 = this.f19412r;
            if (i10 < i12) {
                i10 = i12;
            }
        } else {
            CharSequence charSequenceA = a(this.f19408n, i10, i11);
            this.f19408n = charSequenceA;
            this.f19406l.getTextBounds(charSequenceA.toString(), 0, this.f19408n.length(), this.f19405k);
            i10 = this.f19411q;
        }
        layoutParams.width = i10;
    }

    private void a(int i10, boolean z10, boolean z11) {
        synchronized (this.B) {
            try {
                int i11 = this.f19417x;
                float f10 = i11 > 0 ? i10 / i11 : 0.0f;
                Drawable drawable = this.f19419z;
                if (drawable != null) {
                    drawable.setLevel((int) (10000.0f * f10));
                } else {
                    invalidate();
                }
                if (z11) {
                    a(f10, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(Context context, AttributeSet attributeSet) {
        String str;
        String str2;
        synchronized (this.B) {
            if (attributeSet != null) {
                TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23391i);
                TypedArray typedArrayObtainStyledAttributes2 = null;
                try {
                    typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, new int[]{R.attr.layout_height});
                    int dimensionPixelSize = typedArrayObtainStyledAttributes2.getDimensionPixelSize(0, -2);
                    this.f19413s = dimensionPixelSize;
                    lw.a(f19396d, "layoutHeight: %s", Integer.valueOf(dimensionPixelSize));
                } catch (Throwable th2) {
                    try {
                        lw.c(f19396d, "get layout height ex: %s", th2.getClass().getSimpleName());
                        if (typedArrayObtainStyledAttributes2 != null) {
                        }
                    } catch (Throwable th3) {
                        if (typedArrayObtainStyledAttributes2 != null) {
                            typedArrayObtainStyledAttributes2.recycle();
                        }
                        throw th3;
                    }
                }
                typedArrayObtainStyledAttributes2.recycle();
                try {
                    try {
                        this.f19409o = typedArrayObtainStyledAttributes.getBoolean(0, false);
                        this.f19410p = typedArrayObtainStyledAttributes.getBoolean(4, true);
                        this.f19411q = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, 0);
                        this.f19412r = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, 0);
                        float dimension = typedArrayObtainStyledAttributes.getDimension(7, 0.0f);
                        this.u = dimension;
                        setOriginTextSize(Float.valueOf(dimension));
                        this.f19414t = typedArrayObtainStyledAttributes.getColor(6, -1);
                        this.f19402a = typedArrayObtainStyledAttributes.getString(1);
                        this.f19404c = typedArrayObtainStyledAttributes.getInt(5, -1);
                        this.f19403b = typedArrayObtainStyledAttributes.getInt(8, -1);
                    } catch (Throwable th4) {
                        typedArrayObtainStyledAttributes.recycle();
                        throw th4;
                    }
                } catch (RuntimeException unused) {
                    str = f19396d;
                    str2 = "initButtonAttr RuntimeException";
                    lw.c(str, str2);
                } catch (Exception unused2) {
                    str = f19396d;
                    str2 = "initButtonAttr error";
                    lw.c(str, str2);
                }
                typedArrayObtainStyledAttributes.recycle();
                if (this.f19413s <= 0) {
                    this.f19413s = ((int) this.u) + getPaddingTop() + getPaddingBottom();
                }
            }
        }
    }

    private void a(Canvas canvas) {
        synchronized (this.B) {
            try {
                CharSequence charSequence = this.f19408n;
                if (charSequence != null && charSequence.length() > 0) {
                    String strIntern = this.f19408n.toString().intern();
                    int width = (getWidth() / 2) - this.f19405k.centerX();
                    if (this.J && width < this.G) {
                        width = getTextStart();
                    }
                    canvas.drawText((CharSequence) strIntern, 0, strIntern.length(), width, (getHeight() / 2) - this.f19405k.centerY(), this.f19406l);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(Typeface typeface, int i10) {
        if (i10 <= 0) {
            this.f19406l.setFakeBoldText(false);
            this.f19406l.setTextSkewX(0.0f);
            setPaintTypeface(typeface);
        } else {
            Typeface typefaceDefaultFromStyle = typeface == null ? Typeface.defaultFromStyle(i10) : Typeface.create(typeface, i10);
            setPaintTypeface(typefaceDefaultFromStyle);
            int i11 = (~(typefaceDefaultFromStyle != null ? typefaceDefaultFromStyle.getStyle() : 0)) & i10;
            this.f19406l.setFakeBoldText((i11 & 1) != 0);
            this.f19406l.setTextSkewX((i11 & 2) != 0 ? -0.25f : 0.0f);
        }
    }

    private void a(String str, int i10, int i11) {
        Typeface typefaceCreate;
        lw.a(f19396d, "setTypefaceFromAttrs");
        if (str != null) {
            typefaceCreate = Typeface.create(str, i11);
            if (typefaceCreate != null) {
                lw.a(f19396d, "setTypeface");
                setPaintTypeface(typefaceCreate);
                this.f19406l.setTypeface(typefaceCreate);
                return;
            }
        } else {
            typefaceCreate = null;
        }
        if (i10 == 1) {
            typefaceCreate = Typeface.SANS_SERIF;
        } else if (i10 == 2) {
            typefaceCreate = Typeface.SERIF;
        } else if (i10 == 3) {
            typefaceCreate = Typeface.MONOSPACE;
        }
        a(typefaceCreate, i11);
    }

    private boolean a(Drawable drawable) {
        Drawable drawableFindDrawableByLayerId;
        if (drawable == null || !(drawable instanceof LayerDrawable) || (drawableFindDrawableByLayerId = ((LayerDrawable) drawable).findDrawableByLayerId(R.id.progress)) == null) {
            return false;
        }
        if ((drawableFindDrawableByLayerId instanceof f) || (drawableFindDrawableByLayerId instanceof g)) {
            return this.D;
        }
        return false;
    }

    private boolean a(CharSequence charSequence, int i10, int i11, int i12) {
        float fD = ay.d(getContext(), i10);
        lw.a(f19396d, "currentSize:%s", Float.valueOf(fD));
        lw.a(f19396d, "buttonSize:%s", Integer.valueOf(i12));
        if (i12 < 0) {
            return true;
        }
        this.C.setTextSize(fD);
        this.C.getTextBounds(charSequence.toString(), 0, charSequence.length(), this.f19405k);
        int iWidth = this.f19405k.width() + i11;
        lw.a(f19396d, "textWidth:%s, btnWidth:%s", Integer.valueOf(iWidth), Integer.valueOf(i12));
        return iWidth <= i12;
    }

    private void b(int i10, ViewGroup.LayoutParams layoutParams) {
        int width = getWidth();
        if (width <= 0 && this.f19410p) {
            width = layoutParams.width;
        }
        if (i10 > width && width > 0) {
            CharSequence charSequenceA = a(this.f19408n, i10, width);
            this.f19408n = charSequenceA;
            this.f19406l.getTextBounds(charSequenceA.toString(), 0, this.f19408n.length(), this.f19405k);
        } else {
            if (width > 0 || !this.f19410p) {
                return;
            }
            layoutParams.width = i10;
        }
    }

    private void b(int i10, boolean z10) {
        synchronized (this.B) {
            a(i10, z10, true);
        }
    }

    private void c() {
        Paint paint = new Paint();
        this.f19406l = paint;
        paint.setAntiAlias(true);
        this.f19406l.setTextSize(this.u);
        this.f19406l.setColor(this.f19414t);
        Paint paint2 = new Paint();
        this.C = paint2;
        paint2.setTextSize(this.u);
        int i10 = this.f19404c;
        if (i10 != -1) {
            this.f19402a = null;
        }
        a(this.f19402a, this.f19403b, i10);
        setClickable(true);
        Paint paint3 = new Paint();
        paint3.setTextSize(this.u);
        Rect rect = new Rect();
        paint3.getTextBounds(f19398f, 0, 3, rect);
        this.f19407m = rect.width();
        this.D = dh.l();
        this.F = ay.a(getContext(), 40.0f);
    }

    private void d() {
        if (this.J) {
            int measuredHeight = this.f19413s;
            if (measuredHeight <= 0) {
                measuredHeight = getMeasuredHeight();
            }
            if (measuredHeight <= 0) {
                return;
            }
            boolean z10 = measuredHeight < this.F;
            this.G = ay.a(getContext(), z10 ? 24 : 36);
            this.H = ay.a(getContext(), z10 ? 8 : 16);
            this.I = ay.a(getContext(), z10 ? 4 : 8) + (ay.a(getContext(), 12) / 2) + (measuredHeight / 2);
            lw.a(f19396d, "update text safe padding, start: %s, end: %s", Integer.valueOf(this.H), Integer.valueOf(this.I));
        }
    }

    private void e() {
        Paint paint = new Paint();
        paint.setTextSize(this.u);
        Rect rect = new Rect();
        paint.getTextBounds(f19398f, 0, 3, rect);
        this.f19407m = rect.width();
    }

    private void f() {
        synchronized (this.B) {
            try {
                int[] drawableState = getDrawableState();
                Drawable drawable = this.f19418y;
                if (drawable != null && drawable.isStateful()) {
                    this.f19418y.setState(drawableState);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private int getButtonSize() {
        if (!this.f19409o) {
            return this.f19411q;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        int width = getWidth();
        return width <= 0 ? layoutParams.width : width;
    }

    private int getPaddingSize() {
        return a(getPaddingStart(), getPaddingLeft(), this.H) + a(getPaddingEnd(), getPaddingRight(), this.I);
    }

    private int getTextStart() {
        if (dh.l()) {
            return this.I;
        }
        int width = ((getWidth() - this.f19405k.width()) - this.G) / 2;
        int i10 = this.H;
        if (width < i10) {
            width = i10;
        }
        lw.a(f19396d, "safeTextStart: %s", Integer.valueOf(width));
        return width;
    }

    private void setOriginTextSize(Float f10) {
        if (f10 != null) {
            Float f11 = this.f19415v;
            if (f11 == null || f11.floatValue() == 0.0f) {
                this.f19415v = f10;
            }
        }
    }

    public void a(float f10, boolean z10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public final void a(int i10) {
        synchronized (this.B) {
            setProgress(this.f19416w + i10);
        }
    }

    public void a(int i10, boolean z10) {
        synchronized (this.B) {
            try {
                int i11 = this.f19417x;
                if (i10 > i11) {
                    i10 = i11;
                }
                if (i10 < 0) {
                    i10 = 0;
                }
                if (i10 != this.f19416w) {
                    this.f19416w = i10;
                    b(i10, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void a(Drawable drawable, int i10) {
        boolean z10;
        synchronized (this.B) {
            try {
                Drawable drawable2 = this.f19418y;
                if (drawable2 == null || drawable == drawable2) {
                    z10 = false;
                } else {
                    drawable2.setCallback(null);
                    z10 = true;
                }
                if (drawable != null) {
                    drawable.setCallback(this);
                }
                this.f19418y = drawable;
                this.f19419z = drawable;
                if (z10) {
                    a(getWidth(), getHeight());
                    if (i10 < 0) {
                        i10 = 0;
                    }
                    int i11 = this.f19417x;
                    if (i10 > i11) {
                        i10 = i11;
                    }
                    this.f19416w = i10;
                    a(i10, false, false);
                } else {
                    setProgress(i10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(CharSequence charSequence, boolean z10) {
        this.J = z10;
        setText(charSequence);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public boolean a() {
        if (System.currentTimeMillis() - this.A < 500) {
            return true;
        }
        this.A = System.currentTimeMillis();
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0080 A[Catch: all -> 0x004e, TryCatch #0 {all -> 0x004e, blocks: (B:4:0x0003, B:6:0x0007, B:9:0x000e, B:15:0x0050, B:17:0x0054, B:18:0x0056, B:20:0x005a, B:21:0x0069, B:23:0x006d, B:24:0x0070, B:28:0x007c, B:30:0x0080, B:25:0x0074, B:27:0x0078, B:11:0x004c), top: B:33:0x0003 }] */
    public void b() {
        a aVar;
        synchronized (this.B) {
            try {
                CharSequence charSequence = this.f19408n;
                if (charSequence != null && charSequence.length() != 0) {
                    this.f19406l.getTextBounds(this.f19408n.toString(), 0, this.f19408n.length(), this.f19405k);
                    int iA = a(getPaddingStart(), getPaddingLeft(), this.H);
                    int iWidth = this.f19405k.width() + iA + a(getPaddingEnd(), getPaddingRight(), this.I);
                    ViewGroup.LayoutParams layoutParams = getLayoutParams();
                    if (layoutParams != null) {
                        int i10 = this.f19413s;
                        if (i10 > 0) {
                            layoutParams.height = i10;
                        }
                        if (layoutParams.height <= 0) {
                            layoutParams.height = ((int) this.u) + getPaddingTop() + getPaddingBottom();
                        }
                        if (this.f19409o) {
                            b(iWidth, layoutParams);
                        } else if (iWidth != layoutParams.width) {
                            a(iWidth, layoutParams);
                        } else {
                            aVar = this.E;
                            if (aVar != null) {
                                aVar.a(layoutParams.width, layoutParams.height);
                            }
                        }
                        setLayoutParams(layoutParams);
                        aVar = this.E;
                        if (aVar != null) {
                            aVar.a(layoutParams.width, layoutParams.height);
                        }
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.view.View
    public void drawableStateChanged() {
        lw.a(f19396d, "drawableStateChanged");
        super.drawableStateChanged();
        f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public int getProgress() {
        int i10;
        synchronized (this.B) {
            i10 = this.f19416w;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public Drawable getProgressDrawable() {
        Drawable drawable;
        synchronized (this.B) {
            drawable = this.f19418y;
        }
        return drawable;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public Rect getPromptRect() {
        Rect rect;
        synchronized (this.B) {
            rect = this.f19405k;
        }
        return rect;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public AppStatus getStatus() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public CharSequence getText() {
        CharSequence charSequence;
        synchronized (this.B) {
            charSequence = this.f19408n;
        }
        return charSequence;
    }

    @Override // android.view.View
    public void jumpDrawablesToCurrentState() {
        synchronized (this.B) {
            try {
                super.jumpDrawablesToCurrentState();
                Drawable drawable = this.f19418y;
                if (drawable != null) {
                    drawable.jumpToCurrentState();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void onClick(View view) {
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        synchronized (this.B) {
            try {
                super.onDraw(canvas);
                Drawable drawable = this.f19419z;
                if (drawable != null) {
                    drawable.draw(canvas);
                }
                if (a(drawable)) {
                    canvas.scale(-1.0f, 1.0f, getWidth() / 2.0f, getHeight() / 2.0f);
                }
                a(canvas);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        setProgress(savedState.f19422a);
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedStateA;
        synchronized (this.B) {
            savedStateA = SavedState.a(super.onSaveInstanceState());
            savedStateA.f19422a = this.f19416w;
        }
        return savedStateA;
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        a(i10, i11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setFixedWidth(boolean z10) {
        this.f19409o = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setFontFamily(String str) {
        this.f19402a = str;
        a(str, this.f19403b, this.f19404c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMax(int i10) {
        synchronized (this.B) {
            if (i10 < 0) {
                i10 = 0;
            }
            try {
                if (i10 != this.f19417x) {
                    this.f19417x = i10;
                    postInvalidate();
                    if (this.f19416w > i10) {
                        this.f19416w = i10;
                    }
                    b(this.f19416w, false);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMaxWidth(int i10) {
        synchronized (this.B) {
            this.f19411q = i10;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMinWidth(int i10) {
        synchronized (this.B) {
            this.f19412r = i10;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setPaintTypeface(Typeface typeface) {
        synchronized (this.B) {
            this.f19406l.setTypeface(typeface);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setProgress(int i10) {
        synchronized (this.B) {
            a(i10, false);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setProgressDrawable(Drawable drawable) {
        a(drawable, 0);
    }

    public void setResetListener(a aVar) {
        this.E = aVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setResetWidth(boolean z10) {
        this.f19410p = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setText(CharSequence charSequence) {
        lw.a(f19396d, "setText:%s, need safepadding: %s", charSequence, Boolean.valueOf(this.J));
        synchronized (this.B) {
            try {
                d();
                this.f19408n = String.valueOf(charSequence).toUpperCase(Locale.getDefault());
                Float f10 = this.f19415v;
                float fA = a(this.f19408n, f10 != null ? f10.floatValue() : this.u);
                if (!TextUtils.isEmpty(charSequence) && Math.abs(fA - this.u) >= 0.5f) {
                    setTextSize(fA);
                }
                if (getWidth() > 0 || this.f19410p) {
                    b();
                } else {
                    post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.ProgressButton.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (lw.a()) {
                                lw.a(ProgressButton.f19396d, "view post, resetButtonSize");
                            }
                            ProgressButton.this.b();
                        }
                    });
                }
                invalidate();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void setTextColor(int i10) {
        this.f19414t = i10;
        Paint paint = this.f19406l;
        if (paint != null) {
            paint.setColor(i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setTextSize(float f10) {
        this.u = f10;
        setOriginTextSize(Float.valueOf(f10));
        Paint paint = this.f19406l;
        if (paint != null) {
            paint.setAntiAlias(true);
            this.f19406l.setTextSize(this.u);
        }
        e();
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        boolean z10;
        synchronized (this.B) {
            try {
                z10 = drawable == this.f19418y || super.verifyDrawable(drawable);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }
}
