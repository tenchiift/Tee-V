package com.huawei.openalliance.ad.uriaction;

import com.huawei.hag.abilitykit.entities.CallerInfo;
import com.huawei.openalliance.ad.fadata.PPSAbilityData;
import com.huawei.openalliance.ad.fadata.PPSAbilityDataContent;
import com.huawei.openalliance.ad.fadata.PPSAbilityResult;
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
        private String Code = null;
        private String V = null;
        private List<PPSAbilityResult> I = new ArrayList(1);

        public a Code(PPSAbilityDataContent pPSAbilityDataContent) {
            PPSAbilityData pPSAbilityData = new PPSAbilityData();
            pPSAbilityData.Code("FA_BASICE_INFO");
            pPSAbilityData.Code(new ArrayList(Arrays.asList(pPSAbilityDataContent)));
            PPSAbilityResult pPSAbilityResult = new PPSAbilityResult();
            pPSAbilityResult.Code("1");
            pPSAbilityResult.Code(new ArrayList<>(Arrays.asList(pPSAbilityData)));
            this.I.add(0, pPSAbilityResult);
            return this;
        }

        public a Code(String str) {
            this.Code = str;
            return this;
        }

        public RequestMsgBuilder Code() {
            return new RequestMsgBuilder(this);
        }

        public a V(String str) {
            this.V = str;
            return this;
        }
    }

    private RequestMsgBuilder(a aVar) {
        CallerInfo callerInfo = new CallerInfo();
        this.version = FA_VERSION;
        callerInfo.setPackageName(aVar.Code);
        callerInfo.setBusinessPkgName(aVar.V);
        this.callerInfo = callerInfo;
        this.abilityInfos = aVar.I;
    }
}
