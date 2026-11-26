package com.huawei.hms.ads;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ck {
    private static final String Code = "ActivityStarter";
    private static final String I = "com.huawei.hms.pps.action.PPS_AR";
    private static final String V = "com.huawei.hms.pps.action.PPS_DETAIL";
    private static final int Z = 1;

    private static String Code() {
        return Build.VERSION.SDK_INT == 26 ? "com.huawei.hms.pps.action.PPS_LANDING_DETAIL_CUSTOM" : "com.huawei.hms.pps.action.PPS_LANDING_DETAIL";
    }

    public static void Code(Context context, View view, AdContentData adContentData) {
        ex.V(Code, "jump to domestic dsa activity.");
        if (context == null) {
            ex.I(Code, "context is null");
            return;
        }
        if (adContentData == null || !adContentData.aP() || com.huawei.openalliance.ad.utils.ax.Code(adContentData.aO())) {
            ex.V(Code, "start domestic dsa activity failed, switch close or empty url.");
            return;
        }
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        ex.V(Code, "startDomesticDsaActivity, anchorView.getLocationInWindow [x,y]= %d, %d", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
        V(context, view, iArr, adContentData);
    }

    public static void Code(Context context, View view, int[] iArr, AdContentData adContentData) {
        ex.V(Code, "jump to domestic dsa activity.");
        if (context == null) {
            ex.I(Code, "context is null");
        } else if (adContentData == null || !adContentData.aP() || com.huawei.openalliance.ad.utils.ax.Code(adContentData.aO())) {
            ex.V(Code, "start domestic dsa activity failed, switch close or empty url.");
        } else {
            V(context, view, iArr, adContentData);
        }
    }

    public static void Code(Context context, AdContentData adContentData) {
        ex.V(Code, "jump to landing details start.");
        if (context == null) {
            ex.I(Code, "context is null");
            return;
        }
        if (adContentData == null || adContentData.x() == null || TextUtils.isEmpty(adContentData.x().s())) {
            ex.V(Code, "jump to landing details detailUrl is empty.");
            return;
        }
        try {
            Intent intent = new Intent();
            intent.putExtra("content_id", adContentData.L());
            intent.putExtra("templateId", adContentData.aD());
            intent.putExtra("slotid", adContentData.D());
            intent.putExtra("apiVer", adContentData.aE());
            intent.putExtra("caller_package_name", context.getPackageName());
            intent.putExtra("show_id", adContentData.F());
            intent.putExtra("request_id", adContentData.K());
            intent.setAction(Code());
            intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(context));
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            com.huawei.openalliance.ad.inter.data.AppInfo appInfoX = adContentData.x();
            if (appInfoX != null) {
                intent.putExtra("unique_id", appInfoX.e());
            }
            com.huawei.openalliance.ad.utils.bb.Code(context, intent);
        } catch (Throwable th2) {
            ex.Z(Code, "start ac failed: %s", th2.getClass().getSimpleName());
        }
    }

    private static void Code(Context context, AdContentData adContentData, Intent intent) {
        intent.putExtra("content_id", adContentData.L());
        intent.putExtra("sdk_version", "13.4.66.300");
        intent.putExtra("show_id", adContentData.F());
        intent.putExtra("request_id", adContentData.K());
        intent.putExtra("caller_package_name", context.getPackageName());
        intent.putExtra("custom_data_key", adContentData.as());
        intent.putExtra("user_id_key", adContentData.at());
        intent.putExtra("templateId", adContentData.aD());
        intent.putExtra("slotid", adContentData.D());
        intent.putExtra("apiVer", adContentData.aE());
    }

    private static void Code(Context context, AdContentData adContentData, ep epVar) {
        JSONObject jSONObject = new JSONObject();
        try {
            Code(adContentData, jSONObject);
            jSONObject.put("is_auto_download", adContentData.w());
            jSONObject.put("need_app_download", adContentData.z());
            jSONObject.put("unique_id", adContentData.Y());
            Code(jSONObject, epVar);
            com.huawei.openalliance.ad.ipc.h.Code(context, adContentData.ao()).Code("openDetailPage", jSONObject.toString(), null, null);
        } catch (JSONException e10) {
            ex.I(Code, "startAdActivityViaAidl, e:".concat(e10.getClass().getSimpleName()));
        }
    }

    public static void Code(Context context, AdContentData adContentData, ep epVar, boolean z10) {
        try {
            if (!(context instanceof Activity) || adContentData.ao()) {
                Code(context, adContentData, epVar);
                return;
            }
            ex.V(Code, "activity context");
            Intent intent = new Intent();
            intent.setAction(V);
            intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(context));
            Code(context, adContentData, intent);
            intent.putExtra("is_auto_download", adContentData.w());
            intent.putExtra("need_app_download", adContentData.z());
            intent.putExtra("unique_id", adContentData.Y());
            Code(intent, epVar);
            if (z10) {
                intent.addFlags(268959744);
            }
            intent.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            ((Activity) context).startActivityForResult(intent, 1);
        } catch (Throwable th2) {
            ex.Code(3, th2);
            ex.V(Code, "startAdActivity error, %s", th2.getClass().getSimpleName());
        }
    }

    private static void Code(Intent intent, ep epVar) {
        ex.Code(Code, "parseLinkedAdConfig");
        if (intent == null || epVar == null) {
            return;
        }
        intent.putExtra("linked_custom_linked_video_mode", epVar.B());
        intent.putExtra("linked_custom_show_id", epVar.C());
        intent.putExtra("linked_custom_video_progress", epVar.Code());
        intent.putExtra("linked_custom_return_ad_direct", epVar.I());
        intent.putExtra("linked_custom_mute_state", epVar.V());
    }

    private static void Code(Intent intent, JSONObject jSONObject, Map<String, String> map, boolean z10) {
        if (map == null || map.isEmpty()) {
            return;
        }
        String strV = com.huawei.openalliance.ad.utils.aa.V(map);
        if (com.huawei.openalliance.ad.utils.ax.Code(strV)) {
            return;
        }
        if (z10) {
            intent.putExtra("arLinkedParams", strV);
            return;
        }
        try {
            jSONObject.put("arLinkedParams", strV);
        } catch (JSONException e10) {
            ex.Z(Code, "set ar linked params error,".concat(e10.getClass().getSimpleName()));
        }
    }

    private static void Code(AdContentData adContentData, JSONObject jSONObject) throws JSONException {
        jSONObject.put("content_id", adContentData.L());
        jSONObject.put("sdk_version", "13.4.66.300");
        jSONObject.put("show_id", adContentData.F());
        jSONObject.put("request_id", adContentData.K());
        jSONObject.put("custom_data_key", adContentData.as());
        jSONObject.put("user_id_key", adContentData.at());
        jSONObject.put("templateId", adContentData.aD());
        jSONObject.put("slotid", adContentData.D());
        jSONObject.put("apiVer", adContentData.aE());
    }

    public static void Code(JSONObject jSONObject, ep epVar) {
        if (jSONObject == null || epVar == null) {
            return;
        }
        ex.Code(Code, "parseLinkedAdConfigViaAid");
        try {
            jSONObject.put("linked_custom_linked_video_mode", epVar.B());
            jSONObject.put("linked_custom_show_id", epVar.C());
            jSONObject.put("linked_custom_video_progress", epVar.Code());
            jSONObject.put("linked_custom_return_ad_direct", epVar.I());
            jSONObject.put("linked_custom_mute_state", epVar.V());
        } catch (JSONException e10) {
            ex.I(Code, "startAdActivityViaAidl, e:".concat(e10.getClass().getSimpleName()));
        }
    }

    public static boolean Code(Context context, AdContentData adContentData, Map<String, String> map) {
        String strConcat;
        try {
            if (!(context instanceof Activity) || adContentData.ao()) {
                return V(context, adContentData, map);
            }
            try {
                try {
                    Intent intent = new Intent();
                    intent.setAction(I);
                    intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(context));
                    Code(context, adContentData, intent);
                    Code(intent, (JSONObject) null, map, true);
                    intent.setClipData(com.huawei.openalliance.ad.constant.w.cH);
                    ((Activity) context).startActivityForResult(intent, 1);
                    return true;
                } catch (ActivityNotFoundException e10) {
                    strConcat = "ActivityNotFoundException e:".concat(e10.getClass().getSimpleName());
                    ex.I(Code, strConcat);
                    return false;
                }
            } catch (Exception e11) {
                strConcat = "Exception e:".concat(e11.getClass().getSimpleName());
                ex.I(Code, strConcat);
                return false;
            }
        } catch (Throwable th2) {
            ex.Code(3, th2);
            ex.V(Code, "startArActivity error, %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean Code(Context context, String str) {
        ex.V(Code, "startTransparencyActivity");
        if (context == null || TextUtils.isEmpty(str)) {
            ex.I(Code, "param is null");
            return false;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("dsa_url", str);
            com.huawei.openalliance.ad.ipc.g.V(context).Code("openTransparencyPage", jSONObject.toString(), null, null);
            return true;
        } catch (JSONException e10) {
            ex.I(Code, "startTransparencyActivity, ex:".concat(e10.getClass().getSimpleName()));
            return true;
        }
    }

    private static void V(Context context, View view, int[] iArr, AdContentData adContentData) {
        int[] iArr2 = new int[2];
        view.getLocationOnScreen(iArr2);
        view.getViewTreeObserver().addOnGlobalLayoutListener(new com.huawei.openalliance.ad.activity.a.ViewTreeObserverOnGlobalLayoutListenerC0137a(view, context, iArr2));
        int[] iArr3 = {view.getMeasuredWidth(), view.getMeasuredHeight()};
        try {
            Intent intent = new Intent();
            intent.setAction(com.huawei.openalliance.ad.constant.w.cP);
            intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(context));
            intent.putExtra("content_data", com.huawei.openalliance.ad.utils.aa.V(adContentData));
            intent.putExtra("anchor_location", iArr);
            intent.putExtra("anchor_size", iArr3);
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            com.huawei.openalliance.ad.utils.bb.Code(context, intent);
        } catch (Throwable th2) {
            ex.Z(Code, "start ac failed: %s", th2.getClass().getSimpleName());
        }
    }

    private static boolean V(Context context, AdContentData adContentData, Map<String, String> map) {
        JSONObject jSONObject = new JSONObject();
        try {
            Code(adContentData, jSONObject);
            Code((Intent) null, jSONObject, map, false);
            com.huawei.openalliance.ad.ipc.h.Code(context, adContentData.ao()).Code("openArDetailPage", jSONObject.toString(), null, null);
            return true;
        } catch (JSONException e10) {
            ex.I(Code, "startArActivityViaAidl, e:".concat(e10.getClass().getSimpleName()));
            return false;
        }
    }
}
