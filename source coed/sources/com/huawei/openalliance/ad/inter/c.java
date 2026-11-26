package com.huawei.openalliance.ad.inter;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.ji;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.l;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.fc;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.bf;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class c extends BroadcastReceiver {
    private ec F;
    private Context S;

    public c(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.S = applicationContext;
        this.F = ec.Code(applicationContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AdContentData Code(JSONObject jSONObject) {
        AdContentData adContentData = null;
        try {
            String strOptString = jSONObject.optString("contentRecord");
            AdContentData adContentData2 = (AdContentData) aa.V(strOptString, AdContentData.class, new Class[0]);
            try {
                if (ex.Code()) {
                    ex.Code("ExLinkedSplashReceiver", " adContent content=%s", bf.Code(strOptString));
                }
                if (adContentData2 != null) {
                    V(jSONObject);
                }
                return adContentData2;
            } catch (Throwable th2) {
                th = th2;
                adContentData = adContentData2;
                ex.I("ExLinkedSplashReceiver", "handleResponse exception: %s", th.getClass().getSimpleName());
                return adContentData;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code() {
        com.huawei.openalliance.ad.ipc.d.Code(this.S).Code(fc.f15689k, null, null, null);
    }

    private void V(JSONObject jSONObject) {
        int iOptInt = jSONObject.optInt("splash_skip_area");
        String strOptString = jSONObject.optString("globalSwitch");
        if (ex.Code()) {
            ex.Code("ExLinkedSplashReceiver", "splashSkipArea=%s", Integer.valueOf(iOptInt));
            ex.Code("ExLinkedSplashReceiver", "globalSwitch=%s", bf.Code(strOptString));
        }
        ec ecVar = this.F;
        if (ecVar != null) {
            ecVar.C(iOptInt);
            this.F.I(strOptString);
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        if (intent == null) {
            return;
        }
        try {
            if ("com.huawei.hms.EXSPLASH_START_LINKED".equals(intent.getAction())) {
                ex.V("ExLinkedSplashReceiver", "receiver exlinkedsplash action");
                long longExtra = intent.getLongExtra("exsplash_slogan_start_time", 0L);
                Long lValueOf = Long.valueOf(longExtra);
                int intExtra = intent.getIntExtra("exsplash_slogan_show_time", 0);
                String stringExtra = intent.getStringExtra("linked_content_id");
                String stringExtra2 = intent.getStringExtra("linked_content_slotId");
                int intExtra2 = intent.getIntExtra("exsplash_redundancy_time", 0);
                ex.Code("ExLinkedSplashReceiver", "ExLinkedSplashReceiver, startTime: %s, showTime: %s, contentId: %s", lValueOf, Integer.valueOf(intExtra), stringExtra);
                context.removeStickyBroadcast(intent);
                ec ecVar = this.F;
                if (ecVar != null) {
                    ecVar.V(longExtra);
                    this.F.Z(intExtra);
                    this.F.V(stringExtra);
                    this.F.B(intExtra2);
                }
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("content_id", stringExtra);
                jSONObject.put("package_name", this.S.getPackageName());
                jSONObject.put("is_old_fat", false);
                if (!TextUtils.isEmpty(stringExtra2)) {
                    jSONObject.put("slotid", stringExtra2);
                }
                com.huawei.openalliance.ad.ipc.d.Code(context).Code(fc.j, jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.c.1
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, CallResult<String> callResult) {
                        if (callResult.getCode() != 200) {
                            ex.I("ExLinkedSplashReceiver", "call reqExLinked failed");
                            c.this.Code();
                            return;
                        }
                        ex.V("ExLinkedSplashReceiver", "reqExLinkedVideo success");
                        try {
                            final AdContentData adContentDataCode = c.this.Code(new JSONObject(callResult.getData()));
                            if (adContentDataCode != null) {
                                adContentDataCode.C(true);
                                final l lVarCode = ji.Code(adContentDataCode);
                                lVarCode.Code(true);
                                final com.huawei.openalliance.ad.inter.listeners.f fVarC = g.Code(context).C();
                                if (fVarC != null) {
                                    com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.inter.c.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            String strN;
                                            String strL;
                                            boolean zCode = fVarC.Code(lVarCode);
                                            ex.V("ExLinkedSplashReceiver", "onReceive, isCanDisplay: %s", Boolean.valueOf(zCode));
                                            if (zCode) {
                                                return;
                                            }
                                            ex.I("ExLinkedSplashReceiver", "isCanDisplay false, start show normal splash. ");
                                            c.this.Code();
                                            l lVar = lVarCode;
                                            if (lVar != null) {
                                                strL = lVar.L();
                                                strN = lVarCode.n();
                                            } else {
                                                strN = null;
                                                strL = null;
                                            }
                                            cz.Code(context, strN, strL, 0L, adContentDataCode, am.as);
                                        }
                                    });
                                    return;
                                }
                                ex.I("ExLinkedSplashReceiver", "exSplashCallback is null");
                            } else {
                                ex.I("ExLinkedSplashReceiver", "content is null");
                            }
                            c.this.Code();
                        } catch (JSONException unused) {
                            ex.I("ExLinkedSplashReceiver", "reqLinkedVideo onRemoteCallResult JSONException ");
                        }
                    }
                }, String.class);
            }
        } catch (JSONException unused) {
            ex.I("ExLinkedSplashReceiver", "reqExLinkedVideo JSONException");
            Code();
        } catch (Throwable th2) {
            ex.I("ExLinkedSplashReceiver", "reqLinkedVideo exception: %s", th2.getClass().getSimpleName());
        }
    }
}
