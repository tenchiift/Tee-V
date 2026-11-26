package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;
import com.huawei.hms.ads.base.R;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.ArrayList;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ak extends ag {
    private static final String Z = "JsbFeedBackClick";

    public ak() {
        super(aj.A);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        final JSONObject jSONObject = new JSONObject(str);
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.ak.1
            private boolean Code(Context context2, AdContentData adContentData, FeedbackInfo feedbackInfo) {
                ex.V(ak.Z, "click complain");
                if (feedbackInfo == null || context2 == null || adContentData == null) {
                    return false;
                }
                try {
                    Intent intent = new Intent();
                    intent.putExtra("package_name", context2.getPackageName());
                    intent.putExtra("slotid", adContentData.D());
                    intent.putExtra("content_id", adContentData.L());
                    intent.putExtra("apiVer", adContentData.aE());
                    intent.putExtra("complainH5Title", feedbackInfo.Code());
                    intent.setAction(com.huawei.openalliance.ad.constant.w.cN);
                    intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(context2));
                    if (!(context2 instanceof Activity)) {
                        intent.addFlags(268435456);
                    }
                    com.huawei.openalliance.ad.utils.bb.Code(context2, intent);
                } catch (Throwable th2) {
                    ex.I(ak.Z, "start ac failed: %s", th2.getClass().getSimpleName());
                }
                return true;
            }

            public void Code(final Context context2, AdContentData adContentData, int i10, FeedbackInfo feedbackInfo) {
                try {
                    ArrayList arrayList = new ArrayList();
                    arrayList.add(feedbackInfo);
                    if (i10 != 1) {
                        if (i10 == 2) {
                            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ak.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    Toast.makeText(context2, R.string.hiad_feedback_had_feedback, 0);
                                }
                            });
                            jh.Code(context2, adContentData, arrayList, 2);
                            return;
                        } else if (i10 != 3) {
                            ex.Code(ak.Z, "invalid feedback type");
                            return;
                        }
                    }
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ak.1.2
                        @Override // java.lang.Runnable
                        public void run() {
                            Toast.makeText(context2, R.string.hiad_feedback_reduce_such_content, 0);
                        }
                    });
                    if (i10 == 3) {
                        Code(context2, adContentData, feedbackInfo);
                    }
                    jh.Code(context2, adContentData, arrayList, 1);
                } catch (Throwable th2) {
                    ex.I(ak.Z, "itemClickAction error: %s", th2.getClass().getSimpleName());
                }
            }

            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                int i10;
                int iOptInt = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.aF, -111111);
                Integer num = null;
                if (adContentData != null) {
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(com.huawei.openalliance.ad.constant.av.aG);
                    FeedbackInfo feedbackInfo = (FeedbackInfo) com.huawei.openalliance.ad.utils.aa.V(jSONObjectOptJSONObject.toString(), FeedbackInfo.class, new Class[0]);
                    if (feedbackInfo != null) {
                        long jCode = com.huawei.openalliance.ad.utils.ax.Code(jSONObjectOptJSONObject.optString("id"), -111111L);
                        if (jCode != -111111) {
                            feedbackInfo.Code(jCode);
                            Code(context, adContentData, iOptInt, feedbackInfo);
                            i10 = 1000;
                        } else {
                            ex.V(ak.Z, "invalid id");
                            i10 = br.f12687i;
                        }
                    } else {
                        i10 = 1000;
                    }
                    if (iOptInt == 3) {
                        num = 0;
                    }
                } else {
                    ex.Code(ak.Z, "ad not exist");
                    i10 = br.f12682d;
                }
                ag.Code(remoteCallResultCallback, ak.this.Code, i10, num, true);
            }
        });
    }
}
