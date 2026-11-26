package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CampaignStateKtKt {
    /* JADX INFO: renamed from: -initializecampaignState, reason: not valid java name */
    public static final CampaignStateOuterClass.CampaignState m269initializecampaignState(l<? super CampaignStateKt.Dsl, r> lVar) {
        CampaignStateKt.Dsl dsl_create = CampaignStateKt.Dsl.Companion._create(CampaignStateOuterClass.CampaignState.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final CampaignStateOuterClass.CampaignState copy(CampaignStateOuterClass.CampaignState campaignState, l<? super CampaignStateKt.Dsl, r> lVar) {
        CampaignStateKt.Dsl dsl_create = CampaignStateKt.Dsl.Companion._create(campaignState.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
