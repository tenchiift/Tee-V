package com.huawei.hms.framework.network.grs.f;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.framework.common.AssetsUtil;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.network.grs.GrsApp;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map<String, b> f12992b = new ConcurrentHashMap(16);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Object f12993c = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f12994a;

    public b(Context context, boolean z10) {
        a(context, z10);
        f12992b.put(context.getPackageName(), this);
    }

    public static b a(String str) {
        return f12992b.get(str);
    }

    public com.huawei.hms.framework.network.grs.local.model.a a() {
        return this.f12994a.a();
    }

    public String a(Context context, com.huawei.hms.framework.network.grs.e.a aVar, GrsBaseInfo grsBaseInfo, String str, String str2, boolean z10) {
        String strA;
        synchronized (f12993c) {
            strA = this.f12994a.a(context, aVar, grsBaseInfo, str, str2, z10);
        }
        return strA;
    }

    public Map<String, String> a(Context context, com.huawei.hms.framework.network.grs.e.a aVar, GrsBaseInfo grsBaseInfo, String str, boolean z10) {
        Map<String, String> mapA;
        synchronized (f12993c) {
            mapA = this.f12994a.a(context, aVar, grsBaseInfo, str, z10);
        }
        return mapA;
    }

    public void a(Context context, boolean z10) {
        String[] list = AssetsUtil.list(context, GrsApp.getInstance().getBrand(""));
        List<String> arrayList = list == null ? new ArrayList<>() : Arrays.asList(list);
        String appConfigName = GrsApp.getInstance().getAppConfigName();
        Logger.i("LocalManagerProxy", "appConfigName is: " + appConfigName);
        this.f12994a = new d(false, z10);
        if (arrayList.contains("grs_app_global_route_config.json") || !TextUtils.isEmpty(appConfigName)) {
            this.f12994a = new d(context, appConfigName, z10);
        }
        if (!this.f12994a.c() && arrayList.contains("grs_sdk_global_route_config.json")) {
            this.f12994a = new c(context, z10);
        }
        this.f12994a.a(context, arrayList);
    }

    public void a(GrsBaseInfo grsBaseInfo) {
        this.f12994a.a(grsBaseInfo);
    }

    public Set<String> b() {
        return this.f12994a.b();
    }
}
