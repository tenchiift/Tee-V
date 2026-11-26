package f5;

import android.text.TextUtils;
import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Format f22720b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Format f22721c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22722d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f22723e;

    public h(String str, Format format, Format format2, int i10, int i11) {
        d7.a.b(i10 == 0 || i11 == 0);
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException();
        }
        this.f22719a = str;
        format.getClass();
        this.f22720b = format;
        format2.getClass();
        this.f22721c = format2;
        this.f22722d = i10;
        this.f22723e = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && h.class == obj.getClass()) {
            h hVar = (h) obj;
            if (this.f22722d == hVar.f22722d && this.f22723e == hVar.f22723e && this.f22719a.equals(hVar.f22719a) && this.f22720b.equals(hVar.f22720b) && this.f22721c.equals(hVar.f22721c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f22721c.hashCode() + ((this.f22720b.hashCode() + a0.a.a((((527 + this.f22722d) * 31) + this.f22723e) * 31, 31, this.f22719a)) * 31);
    }
}
