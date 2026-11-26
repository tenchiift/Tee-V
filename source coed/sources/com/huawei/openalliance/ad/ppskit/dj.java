package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class dj extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15253b = "CmdQueryPkgInfo";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15254c = "pkgName";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15255d = "versionName";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15256e = "versionCode";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15257f = "pkgType";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f15258g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f15259h = 1;

    public dj() {
        super(ez.as);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        String string = new JSONObject(str3).getString(f15254c);
        if (de.a(string)) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("versionCode", com.huawei.openalliance.ad.ppskit.utils.n.m(context, string));
            jSONObject.put(f15255d, com.huawei.openalliance.ad.ppskit.utils.n.n(context, string));
            jSONObject.put(f15257f, com.huawei.openalliance.ad.ppskit.utils.aw.c(context, string) ? 1 : 0);
        } catch (JSONException unused) {
            lw.d(f15253b, "json exception");
        }
        return jSONObject.toString();
    }
}
