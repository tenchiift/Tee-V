package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.huawei.hms.ads.if, reason: invalid class name */
/* JADX INFO: loaded from: classes3.dex */
public class Cif extends ib implements is {
    public Cif(Context context, jt jtVar) {
        Code(jtVar);
        ((ib) this).V = context;
    }

    private void V(final com.huawei.openalliance.ad.inter.data.k kVar) {
        String strL;
        String strD;
        if (kVar == null) {
            return;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.I(kVar.Z());
        sourceParam.Code(52428800L);
        sourceParam.V(kVar.I());
        sourceParam.V(kVar.S());
        sourceParam.I(true);
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            strL = adContentData.L();
            strD = this.Code.D();
        } else {
            strL = null;
            strD = null;
        }
        com.huawei.openalliance.ad.utils.z.Code(((ib) this).V, sourceParam, strL, strD, new com.huawei.openalliance.ad.utils.am() { // from class: com.huawei.hms.ads.if.2
            @Override // com.huawei.openalliance.ad.utils.am
            public void Code() {
                ex.I("NativeVideoP", "cover image load fail");
            }

            @Override // com.huawei.openalliance.ad.utils.am
            public void Code(String str, final Drawable drawable) {
                com.huawei.openalliance.ad.inter.data.k kVar2 = kVar;
                if (kVar2 == null || !TextUtils.equals(str, kVar2.Z())) {
                    return;
                }
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.if.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ((jt) Cif.this.I()).Code(kVar, drawable);
                    }
                });
            }
        });
    }

    @Override // com.huawei.hms.ads.ib
    public String C() {
        return "NativeVideoP";
    }

    @Override // com.huawei.hms.ads.is
    public void Code(com.huawei.openalliance.ad.inter.data.k kVar) {
        if (kVar == null) {
            return;
        }
        V(kVar);
    }

    @Override // com.huawei.hms.ads.is
    public void Code(com.huawei.openalliance.ad.inter.data.m mVar) {
        this.Code = mVar != null ? mVar.m() : null;
    }

    @Override // com.huawei.hms.ads.is
    public void Code(final com.huawei.openalliance.ad.inter.data.u uVar) {
        if (uVar == null) {
            return;
        }
        final boolean zCode = uVar.Code();
        String strV = uVar.V();
        if (TextUtils.isEmpty(strV) || !strV.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
            ex.V("NativeVideoP", "check if video cached.");
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.if.1
                @Override // java.lang.Runnable
                public void run() {
                    Runnable runnable;
                    try {
                        try {
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("video_download_url", uVar.V());
                            com.huawei.openalliance.ad.ipc.g.V(((ib) Cif.this).V).Code("checkCachedVideo", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.if.1.1
                                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                                public void onRemoteCallResult(String str, CallResult<String> callResult) {
                                    String data = callResult.getData();
                                    if (TextUtils.isEmpty(data) || !data.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString())) {
                                        return;
                                    }
                                    uVar.V(data);
                                }
                            }, String.class);
                            runnable = new Runnable() { // from class: com.huawei.hms.ads.if.1.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    ex.Code("NativeVideoP", "video path: %s", uVar.V());
                                    jt jtVar = (jt) Cif.this.I();
                                    AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                    jtVar.Code(uVar, zCode);
                                }
                            };
                        } catch (JSONException unused) {
                            ex.Code("NativeVideoP", "check video cache jsonEx");
                            runnable = new Runnable() { // from class: com.huawei.hms.ads.if.1.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    ex.Code("NativeVideoP", "video path: %s", uVar.V());
                                    jt jtVar = (jt) Cif.this.I();
                                    AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                    jtVar.Code(uVar, zCode);
                                }
                            };
                        }
                        com.huawei.openalliance.ad.utils.bd.Code(runnable);
                    } catch (Throwable th2) {
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.if.1.2
                            @Override // java.lang.Runnable
                            public void run() {
                                ex.Code("NativeVideoP", "video path: %s", uVar.V());
                                jt jtVar = (jt) Cif.this.I();
                                AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                jtVar.Code(uVar, zCode);
                            }
                        });
                        throw th2;
                    }
                }
            });
        } else {
            ex.V("NativeVideoP", "video is cached.");
            ((jt) I()).Code(uVar, zCode);
        }
    }

    @Override // com.huawei.hms.ads.is
    public void Code(boolean z10) {
        jh.Code(((ib) this).V, this.Code, z10);
    }
}
