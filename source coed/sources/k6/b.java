package k6;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26241a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f26242b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f26243c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f26244d;

    public b(String str, String str2, int i10, int i11) {
        this.f26241a = str;
        this.f26242b = str2;
        this.f26243c = i10;
        this.f26244d = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f26243c == bVar.f26243c && this.f26244d == bVar.f26244d && p9.e.a(this.f26241a, bVar.f26241a) && p9.e.a(this.f26242b, bVar.f26242b);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f26241a, this.f26242b, Integer.valueOf(this.f26243c), Integer.valueOf(this.f26244d)});
    }
}
