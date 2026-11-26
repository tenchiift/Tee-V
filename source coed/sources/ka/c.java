package ka;

import android.content.Context;
import android.content.pm.PackageManager;
import cc.f;
import d7.j;

/* JADX INFO: loaded from: classes3.dex */
public final class c {
    public static String a(String str) {
        Context context = j.f21512d;
        if (context == null) {
            return "";
        }
        try {
            return context.getPackageManager().getPackageInfo(str, 0).versionName;
        } catch (PackageManager.NameNotFoundException e10) {
            f.b("h", "getVersion NameNotFoundException : " + e10.getMessage());
            return "";
        } catch (Exception e11) {
            f.b("h", "getVersion: " + e11.getMessage());
            return "";
        } catch (Throwable unused) {
            f.b("h", "throwable");
            return "";
        }
    }
}
