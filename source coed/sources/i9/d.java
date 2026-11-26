package i9;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Typeface;
import android.os.Build;
import android.text.TextPaint;
import android.util.TypedValue;
import android.util.Xml;
import k0.h;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ColorStateList f24484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f24485b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f24486c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24487d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f24488e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f24489f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f24490g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f24491h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f24492i;
    public final float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f24493k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f24494l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f24495m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f24496n = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f24497o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Typeface f24498p;

    public class a extends h.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ k7.c f24499a;

        public a(k7.c cVar) {
            this.f24499a = cVar;
        }

        @Override // k0.h.d
        public final void b(int i10) {
            d.this.f24496n = true;
            this.f24499a.o(i10);
        }

        @Override // k0.h.d
        public final void c(Typeface typeface) {
            d dVar = d.this;
            dVar.f24498p = Typeface.create(typeface, dVar.f24487d);
            dVar.f24496n = true;
            this.f24499a.p(dVar.f24498p, false);
        }
    }

    public d(Context context, int i10) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i10, i.a.f24177w);
        this.f24494l = typedArrayObtainStyledAttributes.getDimension(0, 0.0f);
        this.f24493k = c.a(context, typedArrayObtainStyledAttributes, 3);
        c.a(context, typedArrayObtainStyledAttributes, 4);
        c.a(context, typedArrayObtainStyledAttributes, 5);
        this.f24487d = typedArrayObtainStyledAttributes.getInt(2, 0);
        this.f24488e = typedArrayObtainStyledAttributes.getInt(1, 1);
        int i11 = typedArrayObtainStyledAttributes.hasValue(12) ? 12 : 10;
        this.f24495m = typedArrayObtainStyledAttributes.getResourceId(i11, 0);
        this.f24485b = typedArrayObtainStyledAttributes.getString(i11);
        typedArrayObtainStyledAttributes.getBoolean(14, false);
        this.f24484a = c.a(context, typedArrayObtainStyledAttributes, 6);
        this.f24489f = typedArrayObtainStyledAttributes.getFloat(7, 0.0f);
        this.f24490g = typedArrayObtainStyledAttributes.getFloat(8, 0.0f);
        this.f24491h = typedArrayObtainStyledAttributes.getFloat(9, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(i10, n8.a.f28945w);
        this.f24492i = typedArrayObtainStyledAttributes2.hasValue(0);
        this.j = typedArrayObtainStyledAttributes2.getFloat(0, 0.0f);
        if (Build.VERSION.SDK_INT >= 26) {
            this.f24486c = typedArrayObtainStyledAttributes2.getString(typedArrayObtainStyledAttributes2.hasValue(3) ? 3 : 1);
        }
        typedArrayObtainStyledAttributes2.recycle();
    }

    public final void a() {
        String str;
        Typeface typeface = this.f24498p;
        int i10 = this.f24487d;
        if (typeface == null && (str = this.f24485b) != null) {
            this.f24498p = Typeface.create(str, i10);
        }
        if (this.f24498p == null) {
            int i11 = this.f24488e;
            if (i11 == 1) {
                this.f24498p = Typeface.SANS_SERIF;
            } else if (i11 == 2) {
                this.f24498p = Typeface.SERIF;
            } else if (i11 != 3) {
                this.f24498p = Typeface.DEFAULT;
            } else {
                this.f24498p = Typeface.MONOSPACE;
            }
            this.f24498p = Typeface.create(this.f24498p, i10);
        }
    }

    public final void b(Context context, k7.c cVar) {
        if (!c(context)) {
            a();
        }
        int i10 = this.f24495m;
        if (i10 == 0) {
            this.f24496n = true;
        }
        if (this.f24496n) {
            cVar.p(this.f24498p, true);
            return;
        }
        try {
            a aVar = new a(cVar);
            ThreadLocal<TypedValue> threadLocal = h.f26118a;
            if (context.isRestricted()) {
                aVar.a(-4);
            } else {
                h.c(context, i10, new TypedValue(), 0, aVar, false, false);
            }
        } catch (Resources.NotFoundException unused) {
            this.f24496n = true;
            cVar.o(1);
        } catch (Exception unused2) {
            this.f24496n = true;
            cVar.o(-3);
        }
    }

    public final boolean c(Context context) throws Exception {
        Context context2;
        Typeface typefaceC;
        String string;
        Typeface typefaceCreate;
        if (this.f24496n) {
            return true;
        }
        int i10 = this.f24495m;
        if (i10 != 0) {
            ThreadLocal<TypedValue> threadLocal = h.f26118a;
            Typeface typefaceCreate2 = null;
            if (context.isRestricted()) {
                context2 = context;
                typefaceC = null;
            } else {
                context2 = context;
                typefaceC = h.c(context2, i10, new TypedValue(), 0, null, false, true);
            }
            if (typefaceC != null) {
                this.f24498p = typefaceC;
                this.f24496n = true;
                return true;
            }
            if (!this.f24497o) {
                this.f24497o = true;
                Resources resources = context2.getResources();
                int i11 = this.f24495m;
                if (i11 == 0 || !resources.getResourceTypeName(i11).equals("font")) {
                    string = null;
                    break;
                }
                try {
                    XmlResourceParser xml = resources.getXml(i11);
                    while (true) {
                        if (xml.getEventType() == 1) {
                            string = null;
                            break;
                        }
                        if (xml.getEventType() == 2 && xml.getName().equals("font-family")) {
                            TypedArray typedArrayObtainAttributes = resources.obtainAttributes(Xml.asAttributeSet(xml), g0.a.f23059b);
                            string = typedArrayObtainAttributes.getString(7);
                            typedArrayObtainAttributes.recycle();
                            break;
                        }
                        xml.next();
                        string = null;
                        break;
                    }
                } catch (Throwable unused) {
                }
                if (string != null && (typefaceCreate = Typeface.create(string, 0)) != Typeface.DEFAULT) {
                    typefaceCreate2 = Typeface.create(typefaceCreate, this.f24487d);
                }
            }
            if (typefaceCreate2 != null) {
                this.f24498p = typefaceCreate2;
                this.f24496n = true;
                return true;
            }
        }
        return false;
    }

    public final void d(Context context, TextPaint textPaint, k7.c cVar) {
        e(context, textPaint, cVar);
        ColorStateList colorStateList = this.f24493k;
        textPaint.setColor(colorStateList != null ? colorStateList.getColorForState(textPaint.drawableState, colorStateList.getDefaultColor()) : -16777216);
        ColorStateList colorStateList2 = this.f24484a;
        textPaint.setShadowLayer(this.f24491h, this.f24489f, this.f24490g, colorStateList2 != null ? colorStateList2.getColorForState(textPaint.drawableState, colorStateList2.getDefaultColor()) : 0);
    }

    public final void e(Context context, TextPaint textPaint, k7.c cVar) {
        Typeface typeface;
        if (c(context) && this.f24496n && (typeface = this.f24498p) != null) {
            f(context, textPaint, typeface);
            return;
        }
        a();
        f(context, textPaint, this.f24498p);
        b(context, new e(this, context, textPaint, cVar));
    }

    public final void f(Context context, TextPaint textPaint, Typeface typeface) {
        Typeface typefaceA = f.a(context.getResources().getConfiguration(), typeface);
        if (typefaceA != null) {
            typeface = typefaceA;
        }
        textPaint.setTypeface(typeface);
        int i10 = (~typeface.getStyle()) & this.f24487d;
        textPaint.setFakeBoldText((i10 & 1) != 0);
        textPaint.setTextSkewX((i10 & 2) != 0 ? -0.25f : 0.0f);
        textPaint.setTextSize(this.f24494l);
        if (Build.VERSION.SDK_INT >= 26) {
            textPaint.setFontVariationSettings(this.f24486c);
        }
        if (this.f24492i) {
            textPaint.setLetterSpacing(this.j);
        }
    }
}
