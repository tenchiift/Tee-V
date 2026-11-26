package com.huawei.openalliance.ad.ppskit.uriaction;

import android.text.TextUtils;
import com.huawei.hag.abilitykit.entities.CallerInfo;
import com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityData;
import com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityDataContent;
import com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityResult;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class RequestMsgBuilder {
    private static final String FA_VERSION = "2.0";
    private List<PPSAbilityResult> abilityInfos;
    private CallerInfo callerInfo;
    private String version;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f18085a = null;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f18086b = null;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private List<PPSAbilityResult> f18087c = new ArrayList(1);

        public a a(PPSAbilityDataContent pPSAbilityDataContent) {
            PPSAbilityData pPSAbilityData = new PPSAbilityData();
            pPSAbilityData.a("FA_BASICE_INFO");
            pPSAbilityData.a(new ArrayList(Arrays.asList(pPSAbilityDataContent)));
            PPSAbilityResult pPSAbilityResult = new PPSAbilityResult();
            pPSAbilityResult.a("1");
            pPSAbilityResult.a(new ArrayList<>(Arrays.asList(pPSAbilityData)));
            this.f18087c.add(0, pPSAbilityResult);
            return this;
        }

        public a a(String str) {
            this.f18085a = str;
            return this;
        }

        public RequestMsgBuilder a() {
            if (TextUtils.isEmpty(this.f18085a) || TextUtils.isEmpty(this.f18086b)) {
                throw new IllegalArgumentException("The input parameter is missing.");
            }
            if (this.f18087c.get(0).b() != null) {
                return new RequestMsgBuilder(this);
            }
            throw new IllegalArgumentException("AbilityData is missing.");
        }

        public a b(String str) {
            this.f18086b = str;
            return this;
        }
    }

    private RequestMsgBuilder(a aVar) {
        CallerInfo callerInfo = new CallerInfo();
        this.version = FA_VERSION;
        callerInfo.setPackageName(aVar.f18085a);
        callerInfo.setBusinessPkgName(aVar.f18086b);
        this.callerInfo = callerInfo;
        this.abilityInfos = aVar.f18087c;
    }
}
