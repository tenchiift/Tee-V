package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class im extends ib implements iz {
    public im(Context context, kh khVar) {
        Code(khVar);
        ((ib) this).V = context != null ? context.getApplicationContext() : context;
    }

    @Override // com.huawei.hms.ads.ib
    public String C() {
        return "PlacementVideoViewPresenter_" + hashCode();
    }

    @Override // com.huawei.hms.ads.iz
    public void Code(com.huawei.openalliance.ad.inter.data.o oVar) {
        this.Code = oVar != null ? oVar.m() : null;
    }

    @Override // com.huawei.hms.ads.iz
    public void Code(final com.huawei.openalliance.ad.inter.data.q qVar) {
        if (qVar == null) {
            return;
        }
        ex.V(C(), "checkVideoHash");
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.im.1
            @Override // java.lang.Runnable
            public void run() {
                Runnable runnable;
                final boolean zI = qVar.I();
                String strZ = qVar.Z();
                if (TextUtils.isEmpty(strZ) || !strZ.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
                    try {
                        try {
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("video_download_url", qVar.Z());
                            com.huawei.openalliance.ad.ipc.g.V(((ib) im.this).V).Code("checkCachedVideo", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.im.1.2
                                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                                public void onRemoteCallResult(String str, CallResult<String> callResult) {
                                    String data = callResult.getData();
                                    if (TextUtils.isEmpty(data) || !data.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
                                        return;
                                    }
                                    ex.V(im.this.C(), "got video cached url");
                                    qVar.V(data);
                                }
                            }, String.class);
                            runnable = new Runnable() { // from class: com.huawei.hms.ads.im.1.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    ex.Code(im.this.C(), "video path: %s", qVar.e());
                                    ((kh) im.this.I()).Code(qVar, zI);
                                }
                            };
                        } catch (JSONException unused) {
                            ex.Code(im.this.C(), "check video cache jsonEx");
                            runnable = new Runnable() { // from class: com.huawei.hms.ads.im.1.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    ex.Code(im.this.C(), "video path: %s", qVar.e());
                                    ((kh) im.this.I()).Code(qVar, zI);
                                }
                            };
                        }
                    } catch (Throwable th2) {
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.im.1.3
                            @Override // java.lang.Runnable
                            public void run() {
                                ex.Code(im.this.C(), "video path: %s", qVar.e());
                                ((kh) im.this.I()).Code(qVar, zI);
                            }
                        });
                        throw th2;
                    }
                } else {
                    runnable = new Runnable() { // from class: com.huawei.hms.ads.im.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ex.V(im.this.C(), "video is cached.");
                            ((kh) im.this.I()).Code(qVar, zI);
                        }
                    };
                }
                com.huawei.openalliance.ad.utils.bd.Code(runnable);
                if (2 == qVar.c() || qVar.I()) {
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.im.1.4
                        @Override // java.lang.Runnable
                        public void run() {
                            ((kh) im.this.I()).Code(qVar, true);
                        }
                    });
                }
            }
        });
    }
}
