package com.huawei.openalliance.ad.views;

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
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.download.app.k;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.w;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class ProgressButton extends View implements View.OnClickListener {
    private boolean A;
    String Code;
    int I;
    int V;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Rect f20715b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Paint f20716c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20717d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private CharSequence f20718e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20719f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20720g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f20721h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f20722i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f20723k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private float f20724l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Float f20725m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20726n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f20727o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Drawable f20728p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private Drawable f20729q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private long f20730r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final byte[] f20731s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Paint f20732t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private a f20733v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f20734w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f20735x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f20736y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int f20737z;

    public static final class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.huawei.openalliance.ad.views.ProgressButton.SavedState.1
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
            public SavedState[] newArray(int i10) {
                return new SavedState[i10];
            }
        };
        private static SavedState V;
        int Code;

        private SavedState(Parcel parcel) {
            super(parcel);
            this.Code = parcel.readInt();
        }

        private SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        public static SavedState Code(Parcelable parcelable) {
            if (V == null) {
                V = new SavedState(parcelable);
            }
            return V;
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.Code);
        }
    }

    public interface a {
        void Code(int i10, int i11);
    }

    public ProgressButton(Context context) {
        this(context, null);
        I();
    }

    public ProgressButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.progressBarStyle);
        Code(context, attributeSet);
        I();
    }

    public ProgressButton(Context context, AttributeSet attributeSet, int i10) {
        this(context, attributeSet, i10, 0);
        Code(context, attributeSet);
        I();
    }

    public ProgressButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10);
        this.f20715b = new Rect();
        this.f20719f = false;
        this.f20720g = true;
        this.f20723k = -1;
        this.f20724l = 12.0f;
        this.f20725m = null;
        this.Code = null;
        this.V = -1;
        this.I = -1;
        this.f20726n = 0;
        this.f20727o = 100;
        this.f20731s = new byte[0];
        this.A = false;
        setOnClickListener(this);
        Code(context, attributeSet);
        I();
    }

    private void B() {
        Paint paint = new Paint();
        paint.setTextSize(this.f20724l);
        Rect rect = new Rect();
        paint.getTextBounds("...", 0, 3, rect);
        this.f20717d = rect.width();
    }

    private void C() {
        synchronized (this.f20731s) {
            try {
                int[] drawableState = getDrawableState();
                Drawable drawable = this.f20728p;
                if (drawable != null && drawable.isStateful()) {
                    this.f20728p.setState(drawableState);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private float Code(CharSequence charSequence, float f10) {
        ex.Code("ProgressButton", "startSize:%s", Float.valueOf(f10));
        int paddingSize = getPaddingSize();
        int buttonSize = getButtonSize();
        int iCode = w.Code(getContext(), f10);
        while (iCode > 9 && !Code(charSequence, iCode, paddingSize, buttonSize)) {
            iCode--;
        }
        float fZ = w.Z(getContext(), iCode);
        ex.Code("ProgressButton", "resultSize:%s", Float.valueOf(fZ));
        return fZ;
    }

    private int Code(int i10, int i11, int i12) {
        if (i10 <= 0) {
            i10 = i11;
        }
        return (!this.A || i12 <= 0 || i10 >= i12) ? i10 : i12;
    }

    private CharSequence Code(CharSequence charSequence, int i10, int i11) {
        int length = getText().length();
        int iCeil = (int) Math.ceil((((double) (i10 - i11)) / ((double) getPromptRect().width())) * ((double) length));
        int iCeil2 = (int) Math.ceil(((double) (this.f20717d * length)) / ((double) getPromptRect().width()));
        int i12 = length - iCeil;
        if (i12 - iCeil2 <= 0) {
            return i12 > 0 ? charSequence.toString().substring(0, i12) : charSequence;
        }
        return charSequence.toString().substring(0, length - (iCeil + iCeil2)) + "...";
    }

    private void Code(int i10, int i11) {
        synchronized (this.f20731s) {
            try {
                Drawable drawable = this.f20728p;
                if (drawable != null) {
                    drawable.setBounds(0, 0, i10, i11);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void Code(int i10, ViewGroup.LayoutParams layoutParams) {
        int i11 = this.f20721h;
        if (i10 <= i11 || i11 <= 0) {
            int i12 = this.f20722i;
            if (i10 < i12) {
                i10 = i12;
            }
        } else {
            CharSequence charSequenceCode = Code(this.f20718e, i10, i11);
            this.f20718e = charSequenceCode;
            this.f20716c.getTextBounds(charSequenceCode.toString(), 0, this.f20718e.length(), this.f20715b);
            i10 = this.f20721h;
        }
        layoutParams.width = i10;
    }

    private void Code(int i10, boolean z10, boolean z11) {
        synchronized (this.f20731s) {
            try {
                int i11 = this.f20727o;
                float f10 = i11 > 0 ? i10 / i11 : 0.0f;
                Drawable drawable = this.f20729q;
                if (drawable != null) {
                    drawable.setLevel((int) (10000.0f * f10));
                } else {
                    invalidate();
                }
                if (z11) {
                    Code(f10, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void Code(Context context, AttributeSet attributeSet) {
        String str;
        String str2;
        synchronized (this.f20731s) {
            if (attributeSet != null) {
                TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button);
                TypedArray typedArrayObtainStyledAttributes2 = null;
                try {
                    typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, new int[]{R.attr.layout_height});
                    int dimensionPixelSize = typedArrayObtainStyledAttributes2.getDimensionPixelSize(0, -2);
                    this.j = dimensionPixelSize;
                    ex.Code("ProgressButton", "layoutHeight: %s", Integer.valueOf(dimensionPixelSize));
                } catch (Throwable th2) {
                    try {
                        ex.I("ProgressButton", "get layout height ex: %s", th2.getClass().getSimpleName());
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
                        this.f20719f = typedArrayObtainStyledAttributes.getBoolean(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_fixedWidth, false);
                        this.f20720g = typedArrayObtainStyledAttributes.getBoolean(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_resetWidth, true);
                        this.f20721h = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_maxWidth, 0);
                        this.f20722i = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_minWidth, 0);
                        float dimension = typedArrayObtainStyledAttributes.getDimension(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_textSize, 0.0f);
                        this.f20724l = dimension;
                        setOriginTextSize(Float.valueOf(dimension));
                        this.f20723k = typedArrayObtainStyledAttributes.getColor(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_textColor, -1);
                        this.Code = typedArrayObtainStyledAttributes.getString(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_fontFamily);
                        this.I = typedArrayObtainStyledAttributes.getInt(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_styleIndex, -1);
                        this.V = typedArrayObtainStyledAttributes.getInt(com.huawei.hms.ads.nativead.R.styleable.hiad_progress_button_hiad_typefaceIndex, -1);
                    } catch (Throwable th4) {
                        typedArrayObtainStyledAttributes.recycle();
                        throw th4;
                    }
                } catch (RuntimeException unused) {
                    str = "ProgressButton";
                    str2 = "initButtonAttr RuntimeException";
                    ex.I(str, str2);
                } catch (Exception unused2) {
                    str = "ProgressButton";
                    str2 = "initButtonAttr error";
                    ex.I(str, str2);
                }
                typedArrayObtainStyledAttributes.recycle();
                if (this.j <= 0) {
                    this.j = ((int) this.f20724l) + getPaddingTop() + getPaddingBottom();
                }
            }
        }
    }

    private void Code(Canvas canvas) {
        synchronized (this.f20731s) {
            try {
                CharSequence charSequence = this.f20718e;
                if (charSequence != null && charSequence.length() > 0) {
                    String strIntern = this.f20718e.toString().intern();
                    int width = (getWidth() / 2) - this.f20715b.centerX();
                    if (this.A && width < this.f20735x) {
                        width = getTextStart();
                    }
                    canvas.drawText((CharSequence) strIntern, 0, strIntern.length(), width, (getHeight() / 2) - this.f20715b.centerY(), this.f20716c);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void Code(String str, int i10, int i11) {
        Typeface typefaceCreate;
        ex.Code("ProgressButton", "setTypefaceFromAttrs");
        if (str != null) {
            typefaceCreate = Typeface.create(str, i11);
            if (typefaceCreate != null) {
                ex.Code("ProgressButton", "setTypeface");
                setPaintTypeface(typefaceCreate);
                this.f20716c.setTypeface(typefaceCreate);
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
        Code(typefaceCreate, i11);
    }

    private boolean Code(Drawable drawable) {
        Drawable drawableFindDrawableByLayerId;
        if (drawable == null || !(drawable instanceof LayerDrawable) || (drawableFindDrawableByLayerId = ((LayerDrawable) drawable).findDrawableByLayerId(R.id.progress)) == null) {
            return false;
        }
        if ((drawableFindDrawableByLayerId instanceof f) || (drawableFindDrawableByLayerId instanceof g)) {
            return this.u;
        }
        return false;
    }

    private boolean Code(CharSequence charSequence, int i10, int i11, int i12) {
        float fZ = w.Z(getContext(), i10);
        ex.Code("ProgressButton", "currentSize:%s", Float.valueOf(fZ));
        ex.Code("ProgressButton", "buttonSize:%s", Integer.valueOf(i12));
        if (i12 < 0) {
            return true;
        }
        this.f20732t.setTextSize(fZ);
        this.f20732t.getTextBounds(charSequence.toString(), 0, charSequence.length(), this.f20715b);
        int iWidth = this.f20715b.width() + i11;
        ex.Code("ProgressButton", "textWidth:%s, btnWidth:%s", Integer.valueOf(iWidth), Integer.valueOf(i12));
        return iWidth <= i12;
    }

    private void I() {
        Paint paint = new Paint();
        this.f20716c = paint;
        paint.setAntiAlias(true);
        this.f20716c.setTextSize(this.f20724l);
        this.f20716c.setColor(this.f20723k);
        Paint paint2 = new Paint();
        this.f20732t = paint2;
        paint2.setTextSize(this.f20724l);
        int i10 = this.I;
        if (i10 != -1) {
            this.Code = null;
        }
        Code(this.Code, this.V, i10);
        setClickable(true);
        Paint paint3 = new Paint();
        paint3.setTextSize(this.f20724l);
        Rect rect = new Rect();
        paint3.getTextBounds("...", 0, 3, rect);
        this.f20717d = rect.width();
        this.u = bb.C();
        this.f20734w = w.V(getContext(), 40.0f);
    }

    private void V(int i10, ViewGroup.LayoutParams layoutParams) {
        int width = getWidth();
        if (width <= 0 && this.f20720g) {
            width = layoutParams.width;
        }
        if (i10 > width && width > 0) {
            CharSequence charSequenceCode = Code(this.f20718e, i10, width);
            this.f20718e = charSequenceCode;
            this.f20716c.getTextBounds(charSequenceCode.toString(), 0, this.f20718e.length(), this.f20715b);
        } else {
            if (width > 0 || !this.f20720g) {
                return;
            }
            layoutParams.width = i10;
        }
    }

    private void V(int i10, boolean z10) {
        synchronized (this.f20731s) {
            Code(i10, z10, true);
        }
    }

    private void Z() {
        if (this.A) {
            int measuredHeight = this.j;
            if (measuredHeight <= 0) {
                measuredHeight = getMeasuredHeight();
            }
            if (measuredHeight <= 0) {
                return;
            }
            boolean z10 = measuredHeight < this.f20734w;
            this.f20735x = w.V(getContext(), z10 ? 24 : 36);
            this.f20736y = w.V(getContext(), z10 ? 8 : 16);
            this.f20737z = w.V(getContext(), z10 ? 4 : 8) + (w.V(getContext(), 12) / 2) + (measuredHeight / 2);
            ex.Code("ProgressButton", "update text safe padding, start: %s, end: %s", Integer.valueOf(this.f20736y), Integer.valueOf(this.f20737z));
        }
    }

    private int getButtonSize() {
        if (!this.f20719f) {
            return this.f20721h;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        int width = getWidth();
        return width <= 0 ? layoutParams.width : width;
    }

    private int getPaddingSize() {
        return Code(getPaddingStart(), getPaddingLeft(), this.f20736y) + Code(getPaddingEnd(), getPaddingRight(), this.f20737z);
    }

    private int getTextStart() {
        if (bb.C()) {
            return this.f20737z;
        }
        int width = ((getWidth() - this.f20715b.width()) - this.f20735x) / 2;
        int i10 = this.f20736y;
        if (width < i10) {
            width = i10;
        }
        ex.Code("ProgressButton", "safeTextStart: %s", Integer.valueOf(width));
        return width;
    }

    private void setOriginTextSize(Float f10) {
        if (f10 != null) {
            Float f11 = this.f20725m;
            if (f11 == null || f11.floatValue() == 0.0f) {
                this.f20725m = f10;
            }
        }
    }

    public void Code(float f10, boolean z10) {
    }

    public void Code(int i10, boolean z10) {
        synchronized (this.f20731s) {
            if (i10 < 0) {
                i10 = 0;
            }
            try {
                int i11 = this.f20727o;
                if (i10 > i11) {
                    i10 = i11;
                }
                if (i10 != this.f20726n) {
                    this.f20726n = i10;
                    V(i10, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(Typeface typeface, int i10) {
        if (i10 <= 0) {
            this.f20716c.setFakeBoldText(false);
            this.f20716c.setTextSkewX(0.0f);
            setPaintTypeface(typeface);
        } else {
            Typeface typefaceDefaultFromStyle = typeface == null ? Typeface.defaultFromStyle(i10) : Typeface.create(typeface, i10);
            setPaintTypeface(typefaceDefaultFromStyle);
            int i11 = (~(typefaceDefaultFromStyle != null ? typefaceDefaultFromStyle.getStyle() : 0)) & i10;
            this.f20716c.setFakeBoldText((i11 & 1) != 0);
            this.f20716c.setTextSkewX((i11 & 2) != 0 ? -0.25f : 0.0f);
        }
    }

    public void Code(Drawable drawable, int i10) {
        boolean z10;
        synchronized (this.f20731s) {
            try {
                Drawable drawable2 = this.f20728p;
                if (drawable2 == null || drawable == drawable2) {
                    z10 = false;
                } else {
                    drawable2.setCallback(null);
                    z10 = true;
                }
                if (drawable != null) {
                    drawable.setCallback(this);
                }
                this.f20728p = drawable;
                this.f20729q = drawable;
                if (z10) {
                    Code(getWidth(), getHeight());
                    if (i10 < 0) {
                        i10 = 0;
                    }
                    int i11 = this.f20727o;
                    if (i10 > i11) {
                        i10 = i11;
                    }
                    this.f20726n = i10;
                    Code(i10, false, false);
                } else {
                    setProgress(i10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(CharSequence charSequence, boolean z10) {
        this.A = z10;
        setText(charSequence);
    }

    public boolean Code() {
        if (System.currentTimeMillis() - this.f20730r < 500) {
            return true;
        }
        this.f20730r = System.currentTimeMillis();
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0080 A[Catch: all -> 0x004e, TryCatch #0 {all -> 0x004e, blocks: (B:4:0x0003, B:6:0x0007, B:9:0x000e, B:15:0x0050, B:17:0x0054, B:18:0x0056, B:20:0x005a, B:21:0x0069, B:23:0x006d, B:24:0x0070, B:28:0x007c, B:30:0x0080, B:25:0x0074, B:27:0x0078, B:11:0x004c), top: B:33:0x0003 }] */
    public void V() {
        a aVar;
        synchronized (this.f20731s) {
            try {
                CharSequence charSequence = this.f20718e;
                if (charSequence != null && charSequence.length() != 0) {
                    this.f20716c.getTextBounds(this.f20718e.toString(), 0, this.f20718e.length(), this.f20715b);
                    int iCode = Code(getPaddingStart(), getPaddingLeft(), this.f20736y);
                    int iWidth = this.f20715b.width() + iCode + Code(getPaddingEnd(), getPaddingRight(), this.f20737z);
                    ViewGroup.LayoutParams layoutParams = getLayoutParams();
                    if (layoutParams != null) {
                        int i10 = this.j;
                        if (i10 > 0) {
                            layoutParams.height = i10;
                        }
                        if (layoutParams.height <= 0) {
                            layoutParams.height = ((int) this.f20724l) + getPaddingTop() + getPaddingBottom();
                        }
                        if (this.f20719f) {
                            V(iWidth, layoutParams);
                        } else if (iWidth != layoutParams.width) {
                            Code(iWidth, layoutParams);
                        } else {
                            aVar = this.f20733v;
                            if (aVar != null) {
                                aVar.Code(layoutParams.width, layoutParams.height);
                            }
                        }
                        setLayoutParams(layoutParams);
                        aVar = this.f20733v;
                        if (aVar != null) {
                            aVar.Code(layoutParams.width, layoutParams.height);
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
        ex.Code("ProgressButton", "drawableStateChanged");
        super.drawableStateChanged();
        C();
    }

    public int getProgress() {
        int i10;
        synchronized (this.f20731s) {
            i10 = this.f20726n;
        }
        return i10;
    }

    public Drawable getProgressDrawable() {
        Drawable drawable;
        synchronized (this.f20731s) {
            drawable = this.f20728p;
        }
        return drawable;
    }

    public Rect getPromptRect() {
        Rect rect;
        synchronized (this.f20731s) {
            rect = this.f20715b;
        }
        return rect;
    }

    public k getStatus() {
        return null;
    }

    public CharSequence getText() {
        CharSequence charSequence;
        synchronized (this.f20731s) {
            charSequence = this.f20718e;
        }
        return charSequence;
    }

    @Override // android.view.View
    public void jumpDrawablesToCurrentState() {
        synchronized (this.f20731s) {
            try {
                super.jumpDrawablesToCurrentState();
                Drawable drawable = this.f20728p;
                if (drawable != null) {
                    drawable.jumpToCurrentState();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        synchronized (this.f20731s) {
            try {
                super.onDraw(canvas);
                Drawable drawable = this.f20729q;
                if (drawable != null) {
                    drawable.draw(canvas);
                }
                if (Code(drawable)) {
                    canvas.scale(-1.0f, 1.0f, getWidth() / 2.0f, getHeight() / 2.0f);
                }
                Code(canvas);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        setProgress(savedState.Code);
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedStateCode;
        synchronized (this.f20731s) {
            savedStateCode = SavedState.Code(super.onSaveInstanceState());
            savedStateCode.Code = this.f20726n;
        }
        return savedStateCode;
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        Code(i10, i11);
    }

    public void setFixedWidth(boolean z10) {
        this.f20719f = z10;
    }

    public void setFontFamily(String str) {
        this.Code = str;
        Code(str, this.V, this.I);
    }

    public void setMax(int i10) {
        synchronized (this.f20731s) {
            if (i10 < 0) {
                i10 = 0;
            }
            try {
                if (i10 != this.f20727o) {
                    this.f20727o = i10;
                    postInvalidate();
                    if (this.f20726n > i10) {
                        this.f20726n = i10;
                    }
                    V(this.f20726n, false);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void setMaxWidth(int i10) {
        synchronized (this.f20731s) {
            this.f20721h = i10;
        }
    }

    public void setMinWidth(int i10) {
        synchronized (this.f20731s) {
            this.f20722i = i10;
        }
    }

    public void setPaintTypeface(Typeface typeface) {
        synchronized (this.f20731s) {
            this.f20716c.setTypeface(typeface);
        }
    }

    public void setProgress(int i10) {
        synchronized (this.f20731s) {
            Code(i10, false);
        }
    }

    public void setProgressDrawable(Drawable drawable) {
        Code(drawable, 0);
    }

    public void setResetListener(a aVar) {
        this.f20733v = aVar;
    }

    public void setResetWidth(boolean z10) {
        this.f20720g = z10;
    }

    public void setText(CharSequence charSequence) {
        ex.Code("ProgressButton", "setText:%s, need safepadding: %s", charSequence, Boolean.valueOf(this.A));
        synchronized (this.f20731s) {
            try {
                Z();
                this.f20718e = String.valueOf(charSequence).toUpperCase(Locale.getDefault());
                Float f10 = this.f20725m;
                float fCode = Code(this.f20718e, f10 != null ? f10.floatValue() : this.f20724l);
                if (!TextUtils.isEmpty(charSequence) && Math.abs(fCode - this.f20724l) >= 0.5f) {
                    setTextSize(fCode);
                }
                if (getWidth() > 0 || this.f20720g) {
                    V();
                } else {
                    post(new Runnable() { // from class: com.huawei.openalliance.ad.views.ProgressButton.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (ex.Code()) {
                                ex.Code("ProgressButton", "view post, resetButtonSize");
                            }
                            ProgressButton.this.V();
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
        this.f20723k = i10;
        Paint paint = this.f20716c;
        if (paint != null) {
            paint.setColor(i10);
        }
    }

    public void setTextSize(float f10) {
        this.f20724l = f10;
        setOriginTextSize(Float.valueOf(f10));
        Paint paint = this.f20716c;
        if (paint != null) {
            paint.setAntiAlias(true);
            this.f20716c.setTextSize(this.f20724l);
        }
        B();
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        boolean z10;
        synchronized (this.f20731s) {
            try {
                z10 = drawable == this.f20728p || super.verifyDrawable(drawable);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }
}
