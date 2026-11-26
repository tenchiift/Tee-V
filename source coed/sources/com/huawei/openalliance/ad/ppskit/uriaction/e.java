package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.hag.abilitykit.dispatch.callback.StartAbilityCallBack;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityDataContent;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.utils.at;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class e extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18092a = "FeatureAbilityAction";

    public e(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        String str;
        try {
            lw.b(f18092a, "handle Feature ability action");
            if (at.b()) {
                ContentRecord contentRecord = this.f20141d;
                if (contentRecord == null || TextUtils.isEmpty(contentRecord.aZ())) {
                    str = "parameters is empty!";
                } else {
                    lw.a(f18092a, "AbilityDetailInfo is %s", this.f20141d.aZ());
                    lw.a(f18092a, "HwChannelID is %s", this.f20141d.ba());
                    PPSAbilityDataContent pPSAbilityDataContent = (PPSAbilityDataContent) bq.b(this.f20141d.aZ(), PPSAbilityDataContent.class, new Class[0]);
                    if (pPSAbilityDataContent != null) {
                        pPSAbilityDataContent.a(new FaParams(this.f20141d.ac(), this.f20141d.ba()).c());
                        KitSdkManager.getInstance().startAbilityByAbilityInfo(this.f20140c, bq.b(new RequestMsgBuilder.a().a(this.f20140c.getPackageName()).b("com.huawei.ads").a(pPSAbilityDataContent).a()), new StartAbilityCallBack() { // from class: com.huawei.openalliance.ad.ppskit.uriaction.e.1
                            public void onFailed(int i10, String str2) {
                                lw.b(e.f18092a, "start ability failed, retErrCode is %s, errMsg is %s", Integer.valueOf(i10), str2);
                                if (((xe) e.this).f20142e) {
                                    th.a(((xe) e.this).f20140c, ((xe) e.this).f20141d, "faOpenFail", (Integer) 1, Integer.valueOf(i10));
                                }
                                e.this.c();
                            }

                            public void onSuccess(int i10) {
                                lw.b(e.f18092a, "start ability success, retCode is %s", Integer.valueOf(i10));
                                if (((xe) e.this).f20142e) {
                                    th.a(((xe) e.this).f20140c, ((xe) e.this).f20141d, "faOpenSuccess", (Integer) 1, (Integer) null);
                                }
                            }
                        });
                        b("harmonyService");
                        return true;
                    }
                    str = "abilityDataContent is not json!";
                }
            } else {
                str = "UnSupport HAG!";
            }
            lw.b(f18092a, str);
            return c();
        } catch (Throwable th2) {
            lw.c(f18092a, "handle uri exception: %s", th2.getClass().getSimpleName());
            return c();
        }
    }
}
