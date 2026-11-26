package a5;

import android.net.Uri;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f347a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f348b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f349c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f350d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f351e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f352f;

    public g(Uri uri, long j, long j10, long j11, String str, int i10) {
        a1.h.d(j >= 0);
        a1.h.d(j10 >= 0);
        a1.h.d(j11 > 0 || j11 == -1);
        this.f347a = uri;
        this.f348b = j;
        this.f349c = j10;
        this.f350d = j11;
        this.f351e = str;
        this.f352f = i10;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("DataSpec[");
        sb2.append(this.f347a);
        sb2.append(", ");
        sb2.append(Arrays.toString((byte[]) null));
        sb2.append(", ");
        sb2.append(this.f348b);
        sb2.append(", ");
        sb2.append(this.f349c);
        sb2.append(", ");
        sb2.append(this.f350d);
        sb2.append(", ");
        sb2.append(this.f351e);
        sb2.append(", ");
        return a0.g.c(sb2, this.f352f, "]");
    }
}
