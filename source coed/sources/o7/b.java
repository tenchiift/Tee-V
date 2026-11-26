package o7;

import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @RecentlyNonNull
    public final String f29671a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f29672b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f29673c;

    public b(@RecentlyNonNull String str) {
        t7.g.d(str, "The log tag cannot be null or empty.");
        this.f29671a = str;
        this.f29672b = str.length() <= 23;
    }

    public final void a(@RecentlyNonNull String str, @RecentlyNonNull Object... objArr) {
        if (this.f29672b && Log.isLoggable(this.f29671a, 3)) {
            d(str, objArr);
        }
    }

    public final void b(@RecentlyNonNull String str, @RecentlyNonNull Object... objArr) {
        if (this.f29672b && Log.isLoggable(this.f29671a, 3)) {
            d(str, objArr);
        }
    }

    public final void c(@RecentlyNonNull Object... objArr) {
        Log.e(this.f29671a, d("Bundle is null", objArr));
    }

    @RecentlyNonNull
    public final String d(@RecentlyNonNull String str, @RecentlyNonNull Object... objArr) {
        if (objArr.length != 0) {
            str = String.format(Locale.ROOT, str, objArr);
        }
        if (TextUtils.isEmpty(this.f29673c)) {
            return str;
        }
        String strValueOf = String.valueOf(this.f29673c);
        String strValueOf2 = String.valueOf(str);
        return strValueOf2.length() != 0 ? strValueOf.concat(strValueOf2) : new String(strValueOf);
    }
}
