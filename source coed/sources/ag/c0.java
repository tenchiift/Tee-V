package ag;

import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri.Builder f570a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f571b;

    public static final class a {
        public static c0 a(int i10, String str, String str2) {
            boolean z10 = (i10 & 2) == 0;
            if ((i10 & 4) != 0) {
                str2 = null;
            }
            if (!xc.n.y(str, "://", false)) {
                str = androidx.appcompat.widget.y.e(z10 ? et.f14872b : et.f14871a, str);
            }
            if (str2 != null) {
                str = xc.l.t(str, "://", a0.a.b("://", str2, "."), false);
            }
            Uri uri = Uri.parse(str);
            return new c0(uri.buildUpon(), uri);
        }
    }

    public c0(Uri.Builder builder, Uri uri) {
        this.f570a = builder;
        this.f571b = uri;
    }

    public static void c(c0 c0Var, String str) {
        c0Var.f570a.appendPath(str);
    }

    public final void a(Object obj, String str) {
        String string;
        if (obj == null || (string = obj.toString()) == null) {
            string = "";
        }
        this.f570a.appendQueryParameter(str, string);
    }

    public final void b(Map map) {
        for (Map.Entry entry : map.entrySet()) {
            String str = (String) entry.getKey();
            String str2 = (String) entry.getValue();
            if (str2 == null) {
                str2 = "";
            }
            this.f570a.appendQueryParameter(str, str2);
        }
    }

    public final String toString() {
        return this.f570a.toString();
    }
}
