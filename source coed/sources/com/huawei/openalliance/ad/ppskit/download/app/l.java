package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.lc;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15381a = "ApReDnApi";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15382b = "startFatDownloadApp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15383c = "reserveDownloadApp";

    private static JSONObject a(String str) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (lw.a()) {
            lw.a(f15381a, "appDownloadTask: %s", str);
        }
        jSONObject.put("content", str);
        return jSONObject;
    }

    private static void a(Context context, ContentRecord contentRecord, String str, JSONObject jSONObject) throws JSONException {
        if (contentRecord == null) {
            return;
        }
        String strB = contentRecord.b(context);
        jSONObject.put(di.G, strB);
        String strB2 = bq.b(contentRecord.c(context));
        jSONObject.put(di.H, strB2);
        if (lw.a()) {
            lw.a(f15381a, "pfs: %s", dp.a(strB));
            lw.a(f15381a, "monitors: %s", dp.a(strB2));
        }
        String strB3 = bq.b(contentRecord);
        jSONObject.put("contentRecord", strB3);
        jSONObject.put("unique_id", str);
        lw.b(f15381a, "content: %s", dp.a(strB3));
    }

    public static <T> void a(Context context, String str, ContentRecord contentRecord, String str2, lf<T> lfVar, Class<T> cls) {
        try {
            JSONObject jSONObjectA = a(str);
            a(context, contentRecord, str2, jSONObjectA);
            lc.a(context).a("startFatDownloadApp", jSONObjectA.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "startDownload JSONException", "startFatDownloadApp");
        }
    }

    private static <T> void a(lf<T> lfVar, String str, String str2) {
        lw.c(f15381a, str);
        if (lfVar != null) {
            lb<T> lbVar = new lb();
            lbVar.a(-1);
            lbVar.a(str);
            lfVar.a(str2, lbVar);
        }
    }

    public static <T> void b(Context context, String str, ContentRecord contentRecord, String str2, lf<T> lfVar, Class<T> cls) {
        try {
            JSONObject jSONObjectA = a(str);
            a(context, contentRecord, str2, jSONObjectA);
            lc.a(context).a("reserveDownloadApp", jSONObjectA.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "reserveDownloadApp JSONException", "reserveDownloadApp");
        }
    }
}
