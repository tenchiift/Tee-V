package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Base64;
import com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiAdData;
import com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiDataConverter;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.tencent.mm.opensdk.modelbiz.WXLaunchMiniProgram;
import com.tencent.mm.opensdk.openapi.IWXAPI;
import com.tencent.mm.opensdk.openapi.WXAPIFactory;
import java.security.KeyFactory;
import java.security.Signature;
import java.security.spec.X509EncodedKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class sb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17534a = "LandingPagePresenter";

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private ContentRecord f17538a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Context f17539b;

        public a(Context context, ContentRecord contentRecord) {
            this.f17538a = contentRecord;
            if (context != null) {
                this.f17539b = context.getApplicationContext();
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            Context context = this.f17539b;
            if (context != null) {
                new ao(context).d(this.f17538a);
            }
        }
    }

    private ApiAdData a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        int iIndexOf = str.indexOf(com.huawei.openalliance.ad.ppskit.constant.aw.aI);
        String strSubstring = str.substring(0, iIndexOf);
        String strSubstring2 = str.substring(iIndexOf + 1);
        if ("0".equalsIgnoreCase(strSubstring)) {
            try {
                return (ApiAdData) bq.a(strSubstring2, ApiAdData.class, new Class[0]);
            } catch (Exception e10) {
                lw.c(f17534a, "retrive ApiAdData error: %s", e10.getClass().getSimpleName());
            }
        }
        return null;
    }

    private String b(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            return de.a(Base64.decode(str, 2));
        } catch (Exception e10) {
            lw.c(f17534a, "retriveOrigContent error: %s", e10.getClass().getSimpleName());
            return null;
        }
    }

    public ContentRecord a(final Context context, String str) {
        ApiAdData apiAdDataA = a(b(str));
        if (lw.a()) {
            lw.a(f17534a, "apiData: %s", bq.b(apiAdDataA));
        }
        final ContentRecord contentRecordA = ApiDataConverter.a(apiAdDataA);
        if (contentRecordA != null) {
            contentRecordA.q(4);
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sb.1
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.ppskit.handlers.m.a(context).a(contentRecordA);
                }
            });
        }
        return contentRecordA;
    }

    public boolean a(Context context, ContentRecord contentRecord) {
        return tf.d(contentRecord.T()) == 2 || com.huawei.openalliance.ad.ppskit.utils.ay.h(context);
    }

    public boolean a(VideoInfo videoInfo) {
        if (videoInfo == null) {
            return false;
        }
        Float fN = videoInfo.n();
        return fN == null || fN.floatValue() >= 1.0f;
    }

    public boolean a(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.c(f17534a, "content or sig empty, verifyContent failed.");
            return false;
        }
        String strA = com.huawei.openalliance.ad.ppskit.utils.da.a(de.d(str));
        try {
            if (a(strA, str2, false)) {
                return true;
            }
            return a(strA, str2, true);
        } catch (Exception e10) {
            lw.d(f17534a, "verifyContent error: %s", e10.getClass().getSimpleName());
            return false;
        }
    }

    public boolean a(String str, String str2, boolean z10) {
        try {
            Signature signature = Signature.getInstance(z10 ? "SHA256withRSA/PSS" : "SHA256withRSA");
            signature.initVerify(KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(Base64.decode(com.huawei.openalliance.ad.ppskit.constant.aw.gr, 2))));
            signature.update(com.huawei.openalliance.ad.ppskit.utils.ax.a(str));
            return signature.verify(Base64.decode(str2.getBytes("UTF-8"), 2));
        } catch (Exception e10) {
            lw.d(f17534a, "verify error: %s", e10.getClass().getSimpleName());
            return false;
        }
    }

    public boolean b(Context context, ContentRecord contentRecord) {
        if (context == null || contentRecord == null || !cs.a(com.huawei.openalliance.ad.ppskit.constant.aw.f14325kf)) {
            return false;
        }
        IWXAPI iwxapiCreateWXAPI = WXAPIFactory.createWXAPI(context, ConfigSpHandler.a(context).aX());
        WXLaunchMiniProgram.Req req = new WXLaunchMiniProgram.Req();
        req.userName = contentRecord.bd();
        req.path = contentRecord.bc();
        req.miniprogramType = 0;
        boolean zSendReq = iwxapiCreateWXAPI.sendReq(req);
        lw.b(f17534a, "openWxApp, id: %s, path: %s, ret: %s", de.l(contentRecord.bd()), com.huawei.openalliance.ad.ppskit.utils.dp.a(contentRecord.bc()), Boolean.valueOf(zSendReq));
        if (zSendReq) {
            com.huawei.openalliance.ad.ppskit.utils.r.b(new a(context, contentRecord));
        }
        return zSendReq;
    }
}
