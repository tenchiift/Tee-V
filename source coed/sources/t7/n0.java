package t7;

import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f34359e = new Uri.Builder().scheme("content").authority("com.google.android.gms.chimera").build();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f34360a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f34361b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f34362c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f34363d;

    public n0(String str, boolean z10) {
        g.c(str);
        this.f34360a = str;
        g.c(aw.gJ);
        this.f34361b = aw.gJ;
        this.f34362c = 4225;
        this.f34363d = z10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof n0)) {
            return false;
        }
        n0 n0Var = (n0) obj;
        return f.a(this.f34360a, n0Var.f34360a) && f.a(this.f34361b, n0Var.f34361b) && f.a(null, null) && this.f34362c == n0Var.f34362c && this.f34363d == n0Var.f34363d;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f34360a, this.f34361b, null, Integer.valueOf(this.f34362c), Boolean.valueOf(this.f34363d)});
    }

    public final String toString() {
        String str = this.f34360a;
        if (str != null) {
            return str;
        }
        g.f(null);
        throw null;
    }
}
