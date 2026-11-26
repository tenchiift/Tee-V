package com.huawei.openalliance.ad.ipc;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.utils.aw;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.w;
import java.io.Closeable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final String B = ".pps.apiprovider";
    private static final String C = ".pps.innerapiprovider";
    private static final String Code = "ApiCallManager";
    private static final String F = "/pps/api/call";
    private static final String S = "com.huawei.hwid.pps.apiprovider";
    private static b V = null;
    private static final String Z = "content";
    private volatile Uri L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f13520a;
    private static final byte[] I = new byte[0];
    private static final Uri D = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/pps/api/call").build();

    private b(Context context) {
        this.f13520a = context.getApplicationContext();
    }

    private Uri Code(boolean z10) {
        if (z10) {
            return D;
        }
        int iT = ec.Code(this.f13520a).t();
        ex.V(Code, "ads selection:" + iT);
        if (w.V(this.f13520a) && (iT == 0 || iT == 2)) {
            return D;
        }
        if (!w.I()) {
            return D;
        }
        if (this.L == null) {
            this.L = new Uri.Builder().scheme("content").authority(this.f13520a.getPackageName() + C).path("/pps/api/call").build();
        }
        return this.L;
    }

    public static b Code(Context context) {
        b bVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new b(context);
                }
                bVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bVar;
    }

    public <T> CallResult<T> Code(String str, String str2, Class<T> cls) {
        return Code(str, str2, cls, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> CallResult<T> Code(String str, String str2, Class<T> cls, boolean z10) {
        String message;
        CallResult<T> callResult = (CallResult<T>) new CallResult();
        Cursor cursorQuery = null;
        try {
            try {
                ex.V(Code, "call remote method: %s", str);
                if (ex.Code()) {
                    ex.Code(Code, "paramContent: %s", bf.Code(str2));
                }
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("sdk_version", "13.4.66.300");
                jSONObject.put("content", str2);
                cursorQuery = this.f13520a.getContentResolver().query(Code(z10), null, null, new String[]{str, jSONObject.toString()}, null);
                if (cursorQuery != null && cursorQuery.moveToFirst()) {
                    int i10 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(Constant.CALLBACK_KEY_CODE));
                    callResult.setCode(i10);
                    String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("content"));
                    ex.Code(Code, "call: %s code: %s result: %s", str, Integer.valueOf(i10), string);
                    if (i10 == 200) {
                        callResult.setData(i.Code(string, cls));
                    } else {
                        callResult.setMsg(string);
                    }
                }
            } catch (IllegalArgumentException e10) {
                ex.I(Code, "callRemote IllegalArgumentException");
                callResult.setCode(-1);
                message = e10.getMessage();
                callResult.setMsg(message);
            } catch (Throwable th2) {
                ex.I(Code, "callRemote ".concat(th2.getClass().getSimpleName()));
                callResult.setCode(-1);
                message = th2.getMessage();
                callResult.setMsg(message);
            }
            aw.Code(cursorQuery);
            ex.V(Code, "call %s code: %s msg: %s", str, Integer.valueOf(callResult.getCode()), callResult.getMsg());
            return callResult;
        } catch (Throwable th3) {
            aw.Code((Closeable) null);
            throw th3;
        }
    }
}
