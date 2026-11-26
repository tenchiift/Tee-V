package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ij extends ig implements iv {

    /* JADX INFO: renamed from: com.huawei.hms.ads.ij$1, reason: invalid class name */
    public class AnonymousClass1 implements Runnable {
        final /* synthetic */ String Code;

        public AnonymousClass1(String str) {
            this.Code = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("video_download_url", this.Code);
                com.huawei.openalliance.ad.ipc.g.V(((ig) ij.this).V).Code("checkCachedVideo", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.ij.1.1
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, CallResult<String> callResult) {
                        final String data = callResult.getData();
                        if (TextUtils.isEmpty(data) || !data.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
                            return;
                        }
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ij.1.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                ((kb) ij.this.I()).Code(data);
                            }
                        });
                    }
                }, String.class);
            } catch (JSONException unused) {
                ex.Code("PPSVideoViewPresenter", "check video cache jsonEx");
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ij.1.2
                    @Override // java.lang.Runnable
                    public void run() {
                        ((kb) ij.this.I()).Code(AnonymousClass1.this.Code);
                    }
                });
            }
        }
    }

    public ij(Context context, kb kbVar) {
        super(context, kbVar);
    }

    @Override // com.huawei.hms.ads.iv
    public void Code(long j, long j10, long j11, long j12) {
        jh.Code(((ig) this).V, this.Code, "playEnd", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf((int) j11), Integer.valueOf((int) j12));
    }

    @Override // com.huawei.hms.ads.iv
    public void Code(boolean z10) {
        AdEventReport adEventReportCode = jh.Code(this.Code);
        adEventReportCode.I(z10);
        com.huawei.openalliance.ad.ipc.g.V(((ig) this).V).Code("rptSoundBtnEvent", com.huawei.openalliance.ad.utils.aa.V(adEventReportCode), null, null);
    }

    @Override // com.huawei.hms.ads.iv
    public void S() {
        jh.Code(((ig) this).V, this.Code, "playStart", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    @Override // com.huawei.hms.ads.ig
    public void V(String str) {
        ((kb) I()).B();
        ex.V("PPSVideoViewPresenter", "onMaterialLoaded - begin to load video");
        if (TextUtils.isEmpty(str) || !str.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
            ex.V("PPSVideoViewPresenter", "check if video cached.");
            com.huawei.openalliance.ad.utils.g.I(new AnonymousClass1(str));
        } else {
            ex.V("PPSVideoViewPresenter", "video is cached.");
            ((kb) I()).Code(str);
        }
    }
}
