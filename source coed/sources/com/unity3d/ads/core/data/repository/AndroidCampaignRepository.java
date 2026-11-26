package com.unity3d.ads.core.data.repository;

import cc.j;
import cc.r;
import cd.g0;
import cd.t0;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.domain.GetSharedDataTimestamps;
import dc.b0;
import dc.v;
import gatewayprotocol.v1.CampaignKt;
import gatewayprotocol.v1.CampaignStateKt;
import gatewayprotocol.v1.CampaignStateOuterClass;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidCampaignRepository implements CampaignRepository {
    private final g0<Map<String, CampaignStateOuterClass.Campaign>> campaigns = t0.a(v.f21756a);
    private final GetSharedDataTimestamps getSharedDataTimestamps;

    public AndroidCampaignRepository(GetSharedDataTimestamps getSharedDataTimestamps) {
        this.getSharedDataTimestamps = getSharedDataTimestamps;
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public CampaignStateOuterClass.Campaign getCampaign(ByteString byteString) {
        return (CampaignStateOuterClass.Campaign) ((Map) this.campaigns.getValue()).get(byteString.toStringUtf8());
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public CampaignStateOuterClass.CampaignState getCampaignState() {
        Collection collectionValues = ((Map) this.campaigns.getValue()).values();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : collectionValues) {
            if (((CampaignStateOuterClass.Campaign) obj).hasShowTimestamp()) {
                arrayList.add(obj);
            } else {
                arrayList2.add(obj);
            }
        }
        CampaignStateKt.Dsl dsl_create = CampaignStateKt.Dsl.Companion._create(CampaignStateOuterClass.CampaignState.newBuilder());
        dsl_create.plusAssignAllShownCampaigns(dsl_create.getShownCampaigns(), arrayList);
        dsl_create.plusAssignAllLoadedCampaigns(dsl_create.getLoadedCampaigns(), arrayList2);
        return dsl_create._build();
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public void removeState(ByteString byteString) {
        Object value;
        Map mapSingletonMap;
        g0<Map<String, CampaignStateOuterClass.Campaign>> g0Var = this.campaigns;
        do {
            value = g0Var.getValue();
            String stringUtf8 = byteString.toStringUtf8();
            LinkedHashMap linkedHashMap = new LinkedHashMap((Map) value);
            linkedHashMap.remove(stringUtf8);
            int size = linkedHashMap.size();
            if (size == 0) {
                mapSingletonMap = v.f21756a;
            } else if (size == 1) {
                mapSingletonMap = linkedHashMap;
                Map.Entry entry = (Map.Entry) linkedHashMap.entrySet().iterator().next();
                mapSingletonMap = Collections.singletonMap(entry.getKey(), entry.getValue());
            }
            mapSingletonMap = linkedHashMap;
        } while (!g0Var.f(value, mapSingletonMap));
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public void setCampaign(ByteString byteString, CampaignStateOuterClass.Campaign campaign) {
        Object value;
        g0<Map<String, CampaignStateOuterClass.Campaign>> g0Var = this.campaigns;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, b0.j((Map) value, new j(byteString.toStringUtf8(), campaign))));
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public void setLoadTimestamp(ByteString byteString) {
        CampaignStateOuterClass.Campaign campaign = getCampaign(byteString);
        if (campaign != null) {
            CampaignKt.Dsl dsl_create = CampaignKt.Dsl.Companion._create(campaign.toBuilder());
            dsl_create.setLoadTimestamp(this.getSharedDataTimestamps.invoke());
            r rVar = r.f5602a;
            setCampaign(byteString, dsl_create._build());
        }
    }

    @Override // com.unity3d.ads.core.data.repository.CampaignRepository
    public void setShowTimestamp(ByteString byteString) {
        CampaignStateOuterClass.Campaign campaign = getCampaign(byteString);
        if (campaign != null) {
            CampaignKt.Dsl dsl_create = CampaignKt.Dsl.Companion._create(campaign.toBuilder());
            dsl_create.setShowTimestamp(this.getSharedDataTimestamps.invoke());
            r rVar = r.f5602a;
            setCampaign(byteString, dsl_create._build());
        }
    }
}
