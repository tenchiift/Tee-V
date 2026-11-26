package com.huawei.openalliance.ad.msgnotify;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.ipc.g;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.aq;
import com.huawei.openalliance.ad.utils.w;
import com.unity3d.services.core.fid.Constants;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final String Code = "MessageNotifyManager";

    private static Object Code() {
        try {
            return aq.Code(null, PersistentMessageCenter.class, Constants.GET_INSTANCE, null, null);
        } catch (Throwable unused) {
            ex.V(Code, "get inner msg notify");
            return a.Code();
        }
    }

    public static void Code(Context context, String str) {
        I(context, str);
        if (w.B(context)) {
            return;
        }
        V(context, str);
    }

    public static void Code(Context context, String str, Intent intent) {
        ex.V(Code, "notifyMessage via hard link");
        Object objCode = Code();
        if (objCode != null) {
            if (objCode instanceof a) {
                ((a) objCode).Code(str, intent);
            } else {
                aq.Code(objCode, objCode.getClass(), "notifyMessage", new Class[]{String.class, String.class, Intent.class}, new Object[]{context.getPackageName(), str, intent});
            }
        }
    }

    public static void Code(Context context, String str, NotifyCallback notifyCallback) {
        I(context, str, notifyCallback);
    }

    public static void Code(Context context, String str, String str2, Intent intent) {
        if (!w.B(context)) {
            Code(context, str2, intent);
            return;
        }
        ex.V(Code, "notifyMessage via aidl");
        String strCode = c.Code(str, str2, intent);
        if (TextUtils.isEmpty(strCode)) {
            return;
        }
        g.V(context).Code("message_notify_send", strCode, null, null);
    }

    private static void I(Context context, String str) {
        ex.V(Code, "unregisterAllNotify via aidl");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.putOpt("msg_name", str);
            jSONObject.putOpt("msg_action", "msg_unregister");
            g.V(context).Code("message_notify_handler", jSONObject.toString(), null, null);
        } catch (JSONException e10) {
            ex.I(Code, "unregisterAllNotify ".concat(e10.getClass().getSimpleName()));
        }
    }

    private static void I(Context context, String str, final NotifyCallback notifyCallback) {
        ex.V(Code, "registerNotifyViaAidl");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.putOpt("msg_name", str);
            jSONObject.putOpt("msg_action", "msg_register");
            g.V(context).Code("message_notify_handler", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.msgnotify.b.1
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str2, CallResult<String> callResult) {
                    Intent intentCode;
                    if (notifyCallback == null || callResult == null || callResult.getCode() != 200 || (intentCode = c.Code(callResult.getData())) == null) {
                        return;
                    }
                    SafeIntent safeIntent = new SafeIntent(intentCode);
                    String stringExtra = safeIntent.getStringExtra("msg_name");
                    ex.V(b.Code, "receive msg: " + stringExtra);
                    notifyCallback.onMessageNotify(stringExtra, safeIntent);
                }
            }, String.class);
        } catch (JSONException e10) {
            ex.Code(5, Code, "registerNotify ", e10);
        }
    }

    public static void V(Context context, String str) {
        ex.V(Code, "unregisterAllNotify via hard link");
        Object objCode = Code();
        if (objCode != null) {
            if (objCode instanceof a) {
                ((a) objCode).Code(str);
            } else {
                aq.Code(objCode, objCode.getClass(), "unregisterAll", new Class[]{String.class, String.class}, new Object[]{context.getPackageName(), str});
            }
        }
    }

    public static void V(Context context, String str, NotifyCallback notifyCallback) {
        if (context == null || TextUtils.isEmpty(str) || notifyCallback == null) {
            ex.V(Code, "registerNotifyViaHardLink some param is empty");
            return;
        }
        ex.V(Code, "registerNotifyViaHardLink");
        Object objCode = Code();
        if (objCode != null) {
            if (objCode instanceof a) {
                ((a) objCode).Code(str, notifyCallback);
            } else {
                aq.Code(objCode, objCode.getClass(), "registerNotifyCallbackFromSdk", new Class[]{String.class, String.class, Object.class}, new Object[]{context.getPackageName(), str, notifyCallback});
            }
        }
    }
}
