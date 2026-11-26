package l9;

import ag.h0;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h0 f27573a = new j();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public h0 f27574b = new j();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h0 f27575c = new j();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public h0 f27576d = new j();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f27577e = new l9.a(0.0f);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d f27578f = new l9.a(0.0f);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public d f27579g = new l9.a(0.0f);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f27580h = new l9.a(0.0f);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public f f27581i = new f();
    public f j = new f();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f f27582k = new f();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public f f27583l = new f();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public h0 f27584a = new j();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public h0 f27585b = new j();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public h0 f27586c = new j();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public h0 f27587d = new j();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public d f27588e = new l9.a(0.0f);

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public d f27589f = new l9.a(0.0f);

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public d f27590g = new l9.a(0.0f);

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public d f27591h = new l9.a(0.0f);

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public f f27592i = new f();
        public f j = new f();

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public f f27593k = new f();

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public f f27594l = new f();

        public final k a() {
            k kVar = new k();
            kVar.f27573a = this.f27584a;
            kVar.f27574b = this.f27585b;
            kVar.f27575c = this.f27586c;
            kVar.f27576d = this.f27587d;
            kVar.f27577e = this.f27588e;
            kVar.f27578f = this.f27589f;
            kVar.f27579g = this.f27590g;
            kVar.f27580h = this.f27591h;
            kVar.f27581i = this.f27592i;
            kVar.j = this.j;
            kVar.f27582k = this.f27593k;
            kVar.f27583l = this.f27594l;
            return kVar;
        }
    }

    public interface b {
        d a(d dVar);
    }

    public static a a(Context context, int i10, int i11) {
        return b(context, i10, i11, new l9.a(0));
    }

    public static a b(Context context, int i10, int i11, l9.a aVar) {
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, i10);
        if (i11 != 0) {
            contextThemeWrapper.getTheme().applyStyle(i11, true);
        }
        TypedArray typedArrayObtainStyledAttributes = contextThemeWrapper.obtainStyledAttributes(n8.a.B);
        try {
            int i12 = typedArrayObtainStyledAttributes.getInt(0, 0);
            int i13 = typedArrayObtainStyledAttributes.getInt(3, i12);
            int i14 = typedArrayObtainStyledAttributes.getInt(4, i12);
            int i15 = typedArrayObtainStyledAttributes.getInt(2, i12);
            int i16 = typedArrayObtainStyledAttributes.getInt(1, i12);
            d dVarD = d(typedArrayObtainStyledAttributes, 5, aVar);
            d dVarD2 = d(typedArrayObtainStyledAttributes, 8, dVarD);
            d dVarD3 = d(typedArrayObtainStyledAttributes, 9, dVarD);
            d dVarD4 = d(typedArrayObtainStyledAttributes, 7, dVarD);
            d dVarD5 = d(typedArrayObtainStyledAttributes, 6, dVarD);
            a aVar2 = new a();
            aVar2.f27584a = a4.b.h(i13);
            aVar2.f27588e = dVarD2;
            aVar2.f27585b = a4.b.h(i14);
            aVar2.f27589f = dVarD3;
            aVar2.f27586c = a4.b.h(i15);
            aVar2.f27590g = dVarD4;
            aVar2.f27587d = a4.b.h(i16);
            aVar2.f27591h = dVarD5;
            return aVar2;
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static a c(Context context, AttributeSet attributeSet, int i10, int i11) {
        l9.a aVar = new l9.a(0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.u, i10, i11);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        return b(context, resourceId, resourceId2, aVar);
    }

    public static d d(TypedArray typedArray, int i10, d dVar) {
        TypedValue typedValuePeekValue = typedArray.peekValue(i10);
        if (typedValuePeekValue != null) {
            int i11 = typedValuePeekValue.type;
            if (i11 == 5) {
                return new l9.a(TypedValue.complexToDimensionPixelSize(typedValuePeekValue.data, typedArray.getResources().getDisplayMetrics()));
            }
            if (i11 == 6) {
                return new i(typedValuePeekValue.getFraction(1.0f, 1.0f));
            }
        }
        return dVar;
    }

    public final boolean e() {
        return (this.f27574b instanceof j) && (this.f27573a instanceof j) && (this.f27575c instanceof j) && (this.f27576d instanceof j);
    }

    public final boolean f(RectF rectF) {
        boolean z10 = this.f27583l.getClass().equals(f.class) && this.j.getClass().equals(f.class) && this.f27581i.getClass().equals(f.class) && this.f27582k.getClass().equals(f.class);
        float fA = this.f27577e.a(rectF);
        return z10 && ((this.f27578f.a(rectF) > fA ? 1 : (this.f27578f.a(rectF) == fA ? 0 : -1)) == 0 && (this.f27580h.a(rectF) > fA ? 1 : (this.f27580h.a(rectF) == fA ? 0 : -1)) == 0 && (this.f27579g.a(rectF) > fA ? 1 : (this.f27579g.a(rectF) == fA ? 0 : -1)) == 0) && e();
    }

    public final a g() {
        a aVar = new a();
        aVar.f27584a = new j();
        aVar.f27585b = new j();
        aVar.f27586c = new j();
        aVar.f27587d = new j();
        aVar.f27588e = new l9.a(0.0f);
        aVar.f27589f = new l9.a(0.0f);
        aVar.f27590g = new l9.a(0.0f);
        aVar.f27591h = new l9.a(0.0f);
        aVar.f27592i = new f();
        aVar.j = new f();
        aVar.f27593k = new f();
        new f();
        aVar.f27584a = this.f27573a;
        aVar.f27585b = this.f27574b;
        aVar.f27586c = this.f27575c;
        aVar.f27587d = this.f27576d;
        aVar.f27588e = this.f27577e;
        aVar.f27589f = this.f27578f;
        aVar.f27590g = this.f27579g;
        aVar.f27591h = this.f27580h;
        aVar.f27592i = this.f27581i;
        aVar.j = this.j;
        aVar.f27593k = this.f27582k;
        aVar.f27594l = this.f27583l;
        return aVar;
    }

    public final k h(b bVar) {
        a aVarG = g();
        aVarG.f27588e = bVar.a(this.f27577e);
        aVarG.f27589f = bVar.a(this.f27578f);
        aVarG.f27591h = bVar.a(this.f27580h);
        aVarG.f27590g = bVar.a(this.f27579g);
        return aVarG.a();
    }

    public final String toString() {
        return "[" + this.f27577e + ", " + this.f27578f + ", " + this.f27579g + ", " + this.f27580h + "]";
    }
}
