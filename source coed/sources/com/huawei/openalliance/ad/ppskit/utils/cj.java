package com.huawei.openalliance.ad.ppskit.utils;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class cj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18508a = "PackageManagerHelper";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PackageManager f18509b;

    public cj(Context context) {
        this.f18509b = context.getPackageManager();
    }

    private boolean b(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        this.f18509b.getPreferredActivities(arrayList, arrayList2, str);
        int size = arrayList2.size();
        for (int i10 = 0; i10 < size; i10++) {
            lw.a(f18508a, " preferredCompents pkg: %s", ((ComponentName) arrayList2.get(i10)).getPackageName());
        }
        return arrayList2.size() > 0;
    }

    public String a(Intent intent) {
        if (intent == null) {
            return null;
        }
        List<ResolveInfo> listQueryIntentActivities = this.f18509b.queryIntentActivities(intent, 0);
        int size = listQueryIntentActivities.size();
        for (int i10 = 0; i10 < size; i10++) {
            String str = listQueryIntentActivities.get(i10).activityInfo.packageName;
            if (b(str)) {
                return str;
            }
        }
        return null;
    }

    public boolean a(String str) {
        ApplicationInfo applicationInfo;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            applicationInfo = this.f18509b.getApplicationInfo(str, 0);
        } catch (PackageManager.NameNotFoundException unused) {
            lw.a(f18508a, "isAppInstalledStatusEnable package not find! package:%s", str);
            applicationInfo = null;
        } catch (Exception e10) {
            lw.a(f18508a, "getApplicationInfo ".concat(e10.getClass().getSimpleName()));
            applicationInfo = null;
        }
        if (applicationInfo != null) {
            return applicationInfo.enabled;
        }
        return false;
    }
}
