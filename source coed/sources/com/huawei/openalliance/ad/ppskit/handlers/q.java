package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16007a = "DEMigrationHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16008b = "pps_de_migration";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f16009c;

    public q(Context context) {
        this.f16009c = context.getApplicationContext();
    }

    public void a(String str) {
        try {
            if (com.huawei.openalliance.ad.ppskit.utils.ah.a()) {
                Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(this.f16009c);
                SharedPreferences sharedPreferences = contextF.getSharedPreferences(f16008b, 4);
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                if (sharedPreferences.getBoolean(str, false)) {
                    return;
                }
                if (!contextF.moveSharedPreferencesFrom(this.f16009c, str)) {
                    lw.c(f16007a, "Failed to migrate " + str);
                }
                editorEdit.putBoolean(str, true);
                editorEdit.apply();
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("migrateFile ex: ", f16007a, th2);
        }
    }

    public void b(String str) {
        try {
            if (com.huawei.openalliance.ad.ppskit.utils.ah.a()) {
                Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(this.f16009c);
                SharedPreferences sharedPreferences = contextF.getSharedPreferences(f16008b, 4);
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                if (sharedPreferences.getBoolean(str, false)) {
                    return;
                }
                if (!contextF.moveDatabaseFrom(this.f16009c, str)) {
                    lw.c(f16007a, "Failed to migrate " + str);
                }
                editorEdit.putBoolean(str, true);
                editorEdit.apply();
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("migrateFile ex: ", f16007a, th2);
        }
    }
}
