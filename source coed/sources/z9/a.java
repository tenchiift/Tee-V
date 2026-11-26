package z9;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Object f37387d = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile a f37388e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f37389a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f37390b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SharedPreferences f37391c;

    public static a a(Context context) {
        if (f37388e == null) {
            synchronized (f37387d) {
                try {
                    if (f37388e == null) {
                        a aVar = new a();
                        try {
                            if (Build.VERSION.SDK_INT >= 24) {
                                context = context.createDeviceProtectedStorageContext();
                            }
                            aVar.f37391c = context.getSharedPreferences("MarketHomeCountry.DataStorage", 0);
                        } catch (Exception unused) {
                            Log.e("HomeCountrySharedPreference", "getSharedPreference error");
                        }
                        f37388e = aVar;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f37388e;
    }

    public final void b(long j) {
        try {
            this.f37391c.edit().putLong("effectiveduration", j).commit();
        } catch (Exception unused) {
            Log.e("HomeCountrySharedPreference", "setEffectiveDuration, putLong error");
        }
    }

    public final void c(String str) {
        SharedPreferences sharedPreferences = this.f37391c;
        try {
            sharedPreferences.edit().putString("homeCountryInProvider", str).commit();
            sharedPreferences.edit().putLong("providerUpdateTime", System.currentTimeMillis()).commit();
        } catch (Exception unused) {
            Log.e("HomeCountrySharedPreference", "setHomeCountryInProvider, putString error");
        }
    }

    public final void d(String str) {
        this.f37389a = str;
        this.f37390b = str != null ? System.currentTimeMillis() : 0L;
    }
}
