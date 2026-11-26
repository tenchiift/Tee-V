package ka;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;

/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static SharedPreferences f26431a;

    public static synchronized SharedPreferences a(Context context) {
        try {
            if (f26431a == null) {
                if (Build.VERSION.SDK_INT >= 24) {
                    f26431a = context.createDeviceProtectedStorageContext().getSharedPreferences("aegis", 0);
                } else {
                    f26431a = context.getApplicationContext().getSharedPreferences("aegis", 0);
                }
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f26431a;
    }
}
