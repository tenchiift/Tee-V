package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class il extends fz implements iy {
    private Context I;

    public il(Context context, kd kdVar) {
        Code(kdVar);
        this.I = context;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(String str, com.huawei.openalliance.ad.inter.data.q qVar) {
        if (str == null) {
            Code((com.huawei.openalliance.ad.inter.data.q) null);
        } else {
            qVar.V(str);
            Code(qVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(final com.huawei.openalliance.ad.inter.data.q qVar) {
        if (qVar == null) {
            return;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.I(qVar.e());
        sourceParam.Code(52428800L);
        sourceParam.V(qVar.C());
        sourceParam.V(qVar.I());
        sourceParam.I(true);
        com.huawei.openalliance.ad.utils.z.Code(this.I, sourceParam, new com.huawei.openalliance.ad.utils.am() { // from class: com.huawei.hms.ads.il.3
            @Override // com.huawei.openalliance.ad.utils.am
            public void Code() {
                ex.I("PlacementImageViewPresenter", "placement image load failed");
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.il.3.2
                    @Override // java.lang.Runnable
                    public void run() {
                        ((kd) il.this.I()).Code(null, null);
                    }
                });
            }

            @Override // com.huawei.openalliance.ad.utils.am
            public void Code(String str, final Drawable drawable) {
                com.huawei.openalliance.ad.inter.data.q qVar2 = qVar;
                if (qVar2 == null || !TextUtils.equals(str, qVar2.e())) {
                    return;
                }
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.il.3.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ((kd) il.this.I()).Code(qVar, drawable);
                    }
                });
            }
        });
    }

    @Override // com.huawei.hms.ads.iy
    public void Code(final com.huawei.openalliance.ad.inter.data.o oVar) {
        final com.huawei.openalliance.ad.inter.data.q qVarS;
        if (oVar == null || (qVarS = oVar.S()) == null) {
            return;
        }
        String strZ = qVarS.Z();
        if (strZ == null) {
            Code((com.huawei.openalliance.ad.inter.data.q) null);
        } else if (strZ.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
            Code(strZ, qVarS);
        } else {
            com.huawei.openalliance.ad.utils.g.V(new Runnable() { // from class: com.huawei.hms.ads.il.2
                @Override // java.lang.Runnable
                public void run() {
                    SourceParam sourceParam = new SourceParam();
                    sourceParam.I(qVarS.Z());
                    sourceParam.V(qVarS.C());
                    sourceParam.Code("placement");
                    sourceParam.V(qVarS.L() == 0);
                    sourceParam.I(true);
                    Integer numC = com.huawei.openalliance.ad.utils.ap.Code(il.this.I).c();
                    if (numC != null) {
                        sourceParam.V(numC.intValue());
                    }
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("content_id", oVar.L());
                        jSONObject.put("slotid", oVar.n());
                        jSONObject.put("content", com.huawei.openalliance.ad.utils.aa.V(sourceParam));
                        com.huawei.openalliance.ad.ipc.g.V(il.this.I).Code("downSourceFetcher", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.il.2.1
                            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                                String data = callResult.getData();
                                AnonymousClass2 anonymousClass2 = AnonymousClass2.this;
                                il.this.Code(data, qVarS);
                            }
                        }, String.class);
                    } catch (JSONException unused) {
                        ex.I("PlacementImageViewPresenter", "loadImageInfo jsonex");
                    }
                }
            });
        }
    }

    public void Code(final com.huawei.openalliance.ad.inter.data.q qVar) {
        if (qVar == null) {
            ((kd) I()).Code(null, null);
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.il.1
                @Override // java.lang.Runnable
                public void run() {
                    if (qVar.I()) {
                        il.this.V(qVar);
                    }
                }
            });
        }
    }
}
