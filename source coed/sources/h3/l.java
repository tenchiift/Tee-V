package h3;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.ColorSpace;
import android.os.Build;
import okhttp3.Headers;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23786a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Bitmap.Config f23787b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ColorSpace f23788c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i3.g f23789d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i3.f f23790e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f23791f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f23792g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f23793h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f23794i;
    public final Headers j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q f23795k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final m f23796l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f23797m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f23798n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f23799o;

    public l(Context context, Bitmap.Config config, ColorSpace colorSpace, i3.g gVar, i3.f fVar, boolean z10, boolean z11, boolean z12, String str, Headers headers, q qVar, m mVar, int i10, int i11, int i12) {
        this.f23786a = context;
        this.f23787b = config;
        this.f23788c = colorSpace;
        this.f23789d = gVar;
        this.f23790e = fVar;
        this.f23791f = z10;
        this.f23792g = z11;
        this.f23793h = z12;
        this.f23794i = str;
        this.j = headers;
        this.f23795k = qVar;
        this.f23796l = mVar;
        this.f23797m = i10;
        this.f23798n = i11;
        this.f23799o = i12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        if (kotlin.jvm.internal.l.a(this.f23786a, lVar.f23786a) && this.f23787b == lVar.f23787b) {
            return (Build.VERSION.SDK_INT < 26 || kotlin.jvm.internal.l.a(this.f23788c, lVar.f23788c)) && kotlin.jvm.internal.l.a(this.f23789d, lVar.f23789d) && this.f23790e == lVar.f23790e && this.f23791f == lVar.f23791f && this.f23792g == lVar.f23792g && this.f23793h == lVar.f23793h && kotlin.jvm.internal.l.a(this.f23794i, lVar.f23794i) && kotlin.jvm.internal.l.a(this.j, lVar.j) && kotlin.jvm.internal.l.a(this.f23795k, lVar.f23795k) && kotlin.jvm.internal.l.a(this.f23796l, lVar.f23796l) && this.f23797m == lVar.f23797m && this.f23798n == lVar.f23798n && this.f23799o == lVar.f23799o;
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode = (this.f23787b.hashCode() + (this.f23786a.hashCode() * 31)) * 31;
        ColorSpace colorSpace = this.f23788c;
        int iHashCode2 = (((((((this.f23790e.hashCode() + ((this.f23789d.hashCode() + ((iHashCode + (colorSpace != null ? colorSpace.hashCode() : 0)) * 31)) * 31)) * 31) + (this.f23791f ? 1231 : 1237)) * 31) + (this.f23792g ? 1231 : 1237)) * 31) + (this.f23793h ? 1231 : 1237)) * 31;
        String str = this.f23794i;
        return t1.d.a(this.f23799o) + ((t1.d.a(this.f23798n) + ((t1.d.a(this.f23797m) + ((this.f23796l.f23801a.hashCode() + ((this.f23795k.f23814a.hashCode() + ((this.j.hashCode() + ((iHashCode2 + (str != null ? str.hashCode() : 0)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31);
    }
}
