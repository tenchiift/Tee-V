package ha;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23901a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f23902b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f23903c;

    public m(Context context, boolean z10) {
        Context contextF = ah.f(context.getApplicationContext());
        this.f23901a = contextF;
        this.f23902b = z10;
        this.f23903c = new x(context);
        SharedPreferences sharedPreferences = contextF.getSharedPreferences("pps_ats", 4);
        if (sharedPreferences.contains("app_track")) {
            return;
        }
        sharedPreferences.edit().putBoolean("app_track", z10).apply();
    }

    public final void a(boolean z10) {
        SharedPreferences sharedPreferencesC = c();
        ArrayList arrayList = new ArrayList();
        Map<String, ?> all = sharedPreferencesC.getAll();
        if (!bv.a(all)) {
            arrayList.addAll(all.keySet());
        }
        if (br.a(arrayList) || !arrayList.contains("app_track")) {
            arrayList.add("app_track");
        }
        SharedPreferences.Editor editorEdit = sharedPreferencesC.edit();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            editorEdit.putBoolean((String) obj, z10);
        }
        editorEdit.apply();
    }

    public final boolean b() {
        SharedPreferences sharedPreferencesC = c();
        Map<String, ?> all = sharedPreferencesC.getAll();
        if (sharedPreferencesC.getBoolean("app_track", false)) {
            for (Map.Entry<String, ?> entry : all.entrySet()) {
                if (entry != null && (entry.getValue() instanceof Boolean)) {
                    String key = entry.getKey();
                    if (TextUtils.isEmpty(key) || TextUtils.equals(key, "app_track") || TextUtils.equals(key, "UNKNOWN") || ((Boolean) entry.getValue()).booleanValue()) {
                    }
                }
            }
            return true;
        }
        return false;
    }

    public final SharedPreferences c() {
        return this.f23901a.getSharedPreferences("pps_ats", 4);
    }
}
