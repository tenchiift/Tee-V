package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.Closeable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class kz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16481a = "ApiCallManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static kz f16482b = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16484d = "content";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f16485e = ".pps.apiprovider";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f16486f = ".pps.innerapiprovider";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16487g = "com.huawei.hwid.pps.apiprovider";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f16488h = "/pps/api/call";
    private volatile Uri j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Context f16490k;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f16483c = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final Uri f16489i = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/pps/api/call").build();

    private kz(Context context) {
        this.f16490k = context.getApplicationContext();
    }

    private Uri a(boolean z10) {
        if (!z10 && !com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f16490k)) {
            if (this.j == null) {
                this.j = new Uri.Builder().scheme("content").authority(this.f16490k.getPackageName() + f16486f).path("/pps/api/call").build();
            }
            return this.j;
        }
        return f16489i;
    }

    public static kz a(Context context) {
        kz kzVar;
        synchronized (f16483c) {
            try {
                if (f16482b == null) {
                    f16482b = new kz(context);
                }
                kzVar = f16482b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kzVar;
    }

    public <T> lb<T> a(String str, String str2, Class<T> cls) {
        return a(str, str2, cls, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> lb<T> a(String str, String str2, Class<T> cls, boolean z10) {
        String message;
        lb<T> lbVar = (lb<T>) new lb();
        Cursor cursorQuery = null;
        try {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("sdk_version", com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
                jSONObject.put("content", str2);
                cursorQuery = this.f16490k.getContentResolver().query(a(z10), null, null, new String[]{str, jSONObject.toString()}, null);
                if (cursorQuery != null && cursorQuery.moveToFirst()) {
                    int i10 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(Constant.CALLBACK_KEY_CODE));
                    lbVar.a(i10);
                    String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("content"));
                    if (lw.a()) {
                        lw.a(f16481a, "call: %s code: %s result: %s", str, Integer.valueOf(i10), string);
                    }
                    if (i10 == 200) {
                        lbVar.a(lg.a(string, cls));
                    } else {
                        lbVar.a(string);
                    }
                }
            } catch (IllegalArgumentException e10) {
                lw.c(f16481a, "callRemote IllegalArgumentException");
                lbVar.a(-1);
                message = e10.getMessage();
                lbVar.a(message);
            } catch (Throwable th2) {
                lw.c(f16481a, "callRemote ".concat(th2.getClass().getSimpleName()));
                lbVar.a(-1);
                message = th2.getMessage();
                lbVar.a(message);
            }
            dd.a(cursorQuery);
            lw.b(f16481a, "call %s code: %s msg: %s", str, Integer.valueOf(lbVar.b()), lbVar.c());
            return lbVar;
        } catch (Throwable th3) {
            dd.a((Closeable) null);
            throw th3;
        }
    }
}
