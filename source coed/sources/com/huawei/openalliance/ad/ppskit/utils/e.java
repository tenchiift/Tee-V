package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.PromoteInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.kz;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.List;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18676a = "AdDataUtil";

    public static Pair<String, String> a(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("url", str);
            lb lbVarA = kz.a(context).a("queryFilePath", jSONObject.toString(), String.class, true);
            if (lbVarA == null || 200 != lbVarA.b()) {
                lw.b(f18676a, "getFilePathFromKit fail");
                return null;
            }
            lw.b(f18676a, "getFilePathFromKit success");
            JSONObject jSONObject2 = new JSONObject((String) lbVarA.a());
            return new Pair<>(jSONObject2.optString("filePath"), jSONObject2.optString("contentDownMethod"));
        } catch (Throwable th2) {
            lw.c(f18676a, "getFilePathFromKit err: %s", th2.getClass().getSimpleName());
        }
    }

    public static String a(Context context, ContentRecord contentRecord) {
        List<String> listJ;
        if (contentRecord != null && contentRecord.d() != null) {
            MetaData metaDataE = AdContentData.a(context, contentRecord).e();
            if (2 == contentRecord.z()) {
                listJ = metaDataE.K();
            } else {
                listJ = (9 == contentRecord.z() || 12 == contentRecord.z()) ? metaDataE.J() : null;
            }
            if (!br.a(listJ)) {
                return listJ.get(0);
            }
        }
        return null;
    }

    public static String a(Context context, ContentRecord contentRecord, int i10) {
        if (context == null || contentRecord == null) {
            return null;
        }
        String strB = b(context, contentRecord);
        if (TextUtils.isEmpty(strB)) {
            return null;
        }
        Resources resources = context.getResources();
        return i10 == 0 ? resources.getString(R.string.hiad_touch_jump_to, strB) : resources.getString(R.string.hiad_jump_to, strB);
    }

    public static boolean a(Context context, ContentRecord contentRecord, String str) {
        Pair<String, String> pairA = a(context, str);
        if (pairA == null || TextUtils.isEmpty((CharSequence) pairA.first) || TextUtils.isEmpty((CharSequence) pairA.second)) {
            return false;
        }
        if (contentRecord == null) {
            return true;
        }
        contentRecord.i((String) pairA.first);
        contentRecord.p((String) pairA.second);
        return true;
    }

    public static boolean a(Context context, ContentRecord contentRecord, String str, Asset asset) {
        try {
            Pair<String, String> pairA = a(context, str);
            if (pairA == null || TextUtils.isEmpty((CharSequence) pairA.first) || TextUtils.isEmpty((CharSequence) pairA.second)) {
                return false;
            }
            if (asset != null) {
                asset.b((String) pairA.first);
            }
            if (contentRecord != null) {
                contentRecord.p((String) pairA.second);
            }
            return true;
        } catch (Throwable th2) {
            lw.b(f18676a, "get path err: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean a(CtrlExt ctrlExt) {
        if (ctrlExt == null) {
            return false;
        }
        return "1".equals(ctrlExt.a());
    }

    public static boolean a(CtrlExt ctrlExt, Integer num) {
        return a(ctrlExt) && a(num);
    }

    public static boolean a(Integer num) {
        if (num == null) {
            return false;
        }
        int iIntValue = num.intValue();
        if (iIntValue != 1 && iIntValue != 2 && iIntValue != 6) {
            switch (iIntValue) {
                case 12:
                case 13:
                case 14:
                    break;
                default:
                    return false;
            }
        }
        return true;
    }

    private static String b(Context context, ContentRecord contentRecord) {
        String strB;
        int iX = contentRecord.x();
        if (iX == 0) {
            return null;
        }
        PromoteInfo promoteInfoQ = contentRecord.Q();
        if (iX == 10) {
            if (promoteInfoQ != null && promoteInfoQ.a() == 2 && !TextUtils.isEmpty(promoteInfoQ.b())) {
                return context.getResources().getString(R.string.hiad_wechat_mini_spec, promoteInfoQ.b());
            }
            String string = context.getResources().getString(R.string.hiad_wechat_mini_spec, "");
            if (string == null) {
                return null;
            }
            return string.trim();
        }
        if (promoteInfoQ != null) {
            strB = promoteInfoQ.b();
            if (promoteInfoQ.a() == 1) {
                boolean zIsEmpty = TextUtils.isEmpty(strB);
                Resources resources = context.getResources();
                if (!zIsEmpty) {
                    return resources.getString(R.string.hiad_fast_app_spec, strB);
                }
                String string2 = resources.getString(R.string.hiad_fast_app_spec, "");
                if (string2 == null) {
                    return null;
                }
                return string2.trim();
            }
        } else {
            strB = null;
        }
        if (TextUtils.isEmpty(strB)) {
            AppInfo appInfoP = contentRecord.P();
            if (appInfoP == null) {
                return null;
            }
            if (!TextUtils.isEmpty(appInfoP.getAppName()) && n.a(context, appInfoP.getPackageName())) {
                return appInfoP.getAppName();
            }
        }
        return strB;
    }

    public static boolean b(Integer num) {
        return num != null && num.intValue() == 7;
    }
}
