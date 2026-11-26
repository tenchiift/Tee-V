package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cw extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15237b = "CmdQueryActivity";

    public cw() {
        super(ez.at);
    }

    private boolean a(Context context, Intent intent) {
        PackageManager packageManager = context.getPackageManager();
        if (packageManager != null) {
            if (intent.getData() != null) {
                intent = intent.setDataAndTypeAndNormalize(intent.getData(), intent.getType());
            }
            if (!packageManager.queryIntentActivities(intent, 0).isEmpty()) {
                return true;
            }
        }
        return false;
    }

    private boolean a(Context context, String str, String str2) {
        try {
            JSONObject jSONObject = new JSONObject(str2);
            ContentRecord contentRecordA = r.a(context, str, jSONObject.getString("content_id"), jSONObject);
            if (contentRecordA == null) {
                if (lw.a()) {
                    lw.a(f15237b, "content record is empty");
                }
                return false;
            }
            String strC = contentRecordA.C();
            AppInfo appInfoP = contentRecordA.P();
            String packageName = appInfoP == null ? null : appInfoP.getPackageName();
            String strB = appInfoP.B();
            if (!TextUtils.isEmpty(strB) && !TextUtils.isEmpty(packageName)) {
                return b(context, strB, packageName);
            }
            return c(context, strC, packageName);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("query activity err, ", f15237b, th2);
            return false;
        }
    }

    private boolean b(Context context, String str, String str2) {
        Intent intent = new Intent();
        intent.setClassName(str2, str);
        return a(context, intent);
    }

    private boolean c(Context context, String str, String str2) {
        try {
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            Intent uri = Intent.parseUri(Uri.decode(str), 1);
            if (!TextUtils.isEmpty(str2)) {
                uri.setPackage(str2);
            }
            return a(context, uri);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("handle intent url fail:", f15237b, th2);
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        return String.valueOf(a(context, str, str3));
    }
}
