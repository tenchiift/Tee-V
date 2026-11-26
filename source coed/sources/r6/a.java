package r6;

import android.graphics.Bitmap;
import android.text.Layout;
import android.text.Spanned;
import android.text.SpannedString;
import android.text.TextUtils;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final a f32046r;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f32047a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Layout.Alignment f32048b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Layout.Alignment f32049c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Bitmap f32050d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f32051e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f32052f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f32053g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f32054h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f32055i;
    public final float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f32056k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f32057l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f32058m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f32059n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f32060o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f32061p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final float f32062q;

    /* JADX INFO: renamed from: r6.a$a, reason: collision with other inner class name */
    public static final class C0327a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public CharSequence f32063a = null;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Bitmap f32064b = null;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Layout.Alignment f32065c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Layout.Alignment f32066d = null;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f32067e = -3.4028235E38f;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f32068f = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f32069g = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f32070h = -3.4028235E38f;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f32071i = Integer.MIN_VALUE;
        public int j = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public float f32072k = -3.4028235E38f;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public float f32073l = -3.4028235E38f;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public float f32074m = -3.4028235E38f;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public boolean f32075n = false;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f32076o = -16777216;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f32077p = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public float f32078q;

        public final a a() {
            return new a(this.f32063a, this.f32065c, this.f32066d, this.f32064b, this.f32067e, this.f32068f, this.f32069g, this.f32070h, this.f32071i, this.j, this.f32072k, this.f32073l, this.f32074m, this.f32075n, this.f32076o, this.f32077p, this.f32078q);
        }
    }

    static {
        C0327a c0327a = new C0327a();
        c0327a.f32063a = "";
        f32046r = c0327a.a();
    }

    public a(CharSequence charSequence, Layout.Alignment alignment, Layout.Alignment alignment2, Bitmap bitmap, float f10, int i10, int i11, float f11, int i12, int i13, float f12, float f13, float f14, boolean z10, int i14, int i15, float f15) {
        if (charSequence == null) {
            bitmap.getClass();
        } else {
            d7.a.b(bitmap == null);
        }
        if (charSequence instanceof Spanned) {
            this.f32047a = SpannedString.valueOf(charSequence);
        } else if (charSequence != null) {
            this.f32047a = charSequence.toString();
        } else {
            this.f32047a = null;
        }
        this.f32048b = alignment;
        this.f32049c = alignment2;
        this.f32050d = bitmap;
        this.f32051e = f10;
        this.f32052f = i10;
        this.f32053g = i11;
        this.f32054h = f11;
        this.f32055i = i12;
        this.j = f13;
        this.f32056k = f14;
        this.f32057l = z10;
        this.f32058m = i14;
        this.f32059n = i13;
        this.f32060o = f12;
        this.f32061p = i15;
        this.f32062q = f15;
    }

    public final C0327a a() {
        C0327a c0327a = new C0327a();
        c0327a.f32063a = this.f32047a;
        c0327a.f32064b = this.f32050d;
        c0327a.f32065c = this.f32048b;
        c0327a.f32066d = this.f32049c;
        c0327a.f32067e = this.f32051e;
        c0327a.f32068f = this.f32052f;
        c0327a.f32069g = this.f32053g;
        c0327a.f32070h = this.f32054h;
        c0327a.f32071i = this.f32055i;
        c0327a.j = this.f32059n;
        c0327a.f32072k = this.f32060o;
        c0327a.f32073l = this.j;
        c0327a.f32074m = this.f32056k;
        c0327a.f32075n = this.f32057l;
        c0327a.f32076o = this.f32058m;
        c0327a.f32077p = this.f32061p;
        c0327a.f32078q = this.f32062q;
        return c0327a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || a.class != obj.getClass()) {
            return false;
        }
        a aVar = (a) obj;
        Bitmap bitmap = aVar.f32050d;
        if (!TextUtils.equals(this.f32047a, aVar.f32047a) || this.f32048b != aVar.f32048b || this.f32049c != aVar.f32049c) {
            return false;
        }
        Bitmap bitmap2 = this.f32050d;
        if (bitmap2 == null) {
            if (bitmap != null) {
                return false;
            }
        } else if (bitmap == null || !bitmap2.sameAs(bitmap)) {
            return false;
        }
        return this.f32051e == aVar.f32051e && this.f32052f == aVar.f32052f && this.f32053g == aVar.f32053g && this.f32054h == aVar.f32054h && this.f32055i == aVar.f32055i && this.j == aVar.j && this.f32056k == aVar.f32056k && this.f32057l == aVar.f32057l && this.f32058m == aVar.f32058m && this.f32059n == aVar.f32059n && this.f32060o == aVar.f32060o && this.f32061p == aVar.f32061p && this.f32062q == aVar.f32062q;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f32047a, this.f32048b, this.f32049c, this.f32050d, Float.valueOf(this.f32051e), Integer.valueOf(this.f32052f), Integer.valueOf(this.f32053g), Float.valueOf(this.f32054h), Integer.valueOf(this.f32055i), Float.valueOf(this.j), Float.valueOf(this.f32056k), Boolean.valueOf(this.f32057l), Integer.valueOf(this.f32058m), Integer.valueOf(this.f32059n), Float.valueOf(this.f32060o), Integer.valueOf(this.f32061p), Float.valueOf(this.f32062q)});
    }
}
