package p0;

import android.os.Build;
import android.os.ext.SdkExtensions;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: p0.a$a, reason: collision with other inner class name */
    public static final class C0301a {
        public static void a(int i10) {
            SdkExtensions.getExtensionVersion(i10);
        }
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 30) {
            C0301a.a(30);
        }
        if (i10 >= 30) {
            C0301a.a(31);
        }
        if (i10 >= 30) {
            C0301a.a(33);
        }
        if (i10 >= 30) {
            C0301a.a(aw.fU);
        }
    }

    public static final boolean a() {
        Integer num = 0;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 31) {
            return true;
        }
        if (i10 >= 30) {
            String str = Build.VERSION.CODENAME;
            if (!"REL".equals(str)) {
                Locale locale = Locale.ROOT;
                Integer num2 = str.toUpperCase(locale).equals("BAKLAVA") ? num : null;
                num = "S".toUpperCase(locale).equals("BAKLAVA") ? 0 : null;
                if (num2 == null || num == null) {
                    if (num2 == null && num == null) {
                        if (str.toUpperCase(locale).compareTo("S".toUpperCase(locale)) >= 0) {
                            return true;
                        }
                    } else if (num2 != null) {
                        return true;
                    }
                } else if (num2.intValue() >= num.intValue()) {
                    return true;
                }
            }
        }
        return false;
    }
}
