package ha;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.utils.ah;

/* JADX INFO: loaded from: classes3.dex */
public final class o {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static o f23906b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final byte[] f23907c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final byte[] f23908d = new byte[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f23909a;

    public static o a(Context context) {
        o oVar;
        synchronized (f23907c) {
            try {
                if (f23906b == null) {
                    o oVar2 = new o();
                    oVar2.f23909a = ah.f(context);
                    f23906b = oVar2;
                }
                oVar = f23906b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return oVar;
    }

    public final String b() {
        String string;
        synchronized (f23908d) {
            string = q().getString("legal_interest_open_oaid", null);
        }
        return string;
    }

    public final String c() {
        String string;
        synchronized (f23908d) {
            string = q().getString("location_confirm_result_key", null);
        }
        return string;
    }

    public final void d(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("location_confirm_result_key", str).commit();
        }
    }

    public final String e() {
        String string;
        synchronized (f23908d) {
            string = q().getString("legal_interest_result_key", null);
        }
        return string;
    }

    public final void f(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("legal_interest_result_key", str).commit();
        }
    }

    public final String g() {
        String string;
        synchronized (f23908d) {
            string = q().getString("switch_confirm_result_key", null);
        }
        return string;
    }

    public final void h(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("switch_confirm_result_key", str).commit();
        }
    }

    public final String i() {
        String string;
        synchronized (f23908d) {
            string = q().getString("reset_confirm_result_key", null);
        }
        return string;
    }

    public final void j(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("reset_confirm_result_key", str).commit();
        }
    }

    public final void k(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("recommendation_switch_confirm_result_key", str).commit();
        }
    }

    public final void l(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("main_app_track_key", str).commit();
        }
    }

    public final String m() {
        String string;
        synchronized (f23908d) {
            string = q().getString("recommendation_switch_confirm_result_key", null);
        }
        return string;
    }

    public final void n(String str) {
        if (str == null) {
            return;
        }
        synchronized (f23908d) {
            q().edit().putString("sub_app_track_key", str).commit();
        }
    }

    public final String o() {
        String string;
        synchronized (f23908d) {
            string = q().getString("main_app_track_key", null);
        }
        return string;
    }

    public final String p() {
        String string;
        synchronized (f23908d) {
            string = q().getString("sub_app_track_key", null);
        }
        return string;
    }

    public final SharedPreferences q() {
        return this.f23909a.getSharedPreferences("consent_confirm_sp", 4);
    }
}
