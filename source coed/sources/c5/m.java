package c5;

import android.os.SystemClock;
import android.text.TextUtils;
import com.google.android.exoplayer2.Format;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class m extends d1 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f5092c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f5093d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5094e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Format f5095f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f5096g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g6.p f5097h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5098i;

    public m(int i10, Exception exc, int i11) {
        this(i10, exc, i11, null, -1, null, 4, false);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public m(int i10, Throwable th2, int i11, String str, int i12, Format format, int i13, boolean z10) {
        String str2;
        int i14;
        Format format2;
        String string;
        String str3;
        if (i10 == 0) {
            str2 = str;
            i14 = i12;
            format2 = format;
            string = "Source error";
        } else if (i10 != 1) {
            string = i10 != 3 ? "Unexpected runtime error" : "Remote error";
            str2 = str;
            i14 = i12;
            format2 = format;
        } else {
            StringBuilder sb2 = new StringBuilder();
            str2 = str;
            sb2.append(str2);
            sb2.append(" error, index=");
            i14 = i12;
            sb2.append(i14);
            sb2.append(", format=");
            format2 = format;
            sb2.append(format2);
            sb2.append(", format_supported=");
            UUID uuid = f.f4985a;
            if (i13 == 0) {
                str3 = "NO";
            } else if (i13 == 1) {
                str3 = "NO_UNSUPPORTED_TYPE";
            } else if (i13 == 2) {
                str3 = "NO_UNSUPPORTED_DRM";
            } else if (i13 == 3) {
                str3 = "NO_EXCEEDS_CAPABILITIES";
            } else {
                if (i13 != 4) {
                    throw new IllegalStateException();
                }
                str3 = "YES";
            }
            sb2.append(str3);
            string = sb2.toString();
        }
        this(TextUtils.isEmpty(null) ? string : a9.a.d(string, ": null"), th2, i11, i10, str2, i14, format2, i13, null, SystemClock.elapsedRealtime(), z10);
    }

    public m(String str, Throwable th2, int i10, int i11, String str2, int i12, Format format, int i13, g6.p pVar, long j, boolean z10) {
        super(str, th2, i10, j);
        d7.a.b(!z10 || i11 == 1);
        d7.a.b(th2 != null || i11 == 3);
        this.f5092c = i11;
        this.f5093d = str2;
        this.f5094e = i12;
        this.f5095f = format;
        this.f5096g = i13;
        this.f5097h = pVar;
        this.f5098i = z10;
    }

    public final m a(g6.p pVar) {
        String message = getMessage();
        int i10 = d7.j0.f21513a;
        return new m(message, getCause(), this.f4961a, this.f5092c, this.f5093d, this.f5094e, this.f5095f, this.f5096g, pVar, this.f4962b, this.f5098i);
    }
}
