package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CampaignAssetKtKt {
    /* JADX INFO: renamed from: -initializecampaignAsset, reason: not valid java name */
    public static final CampaignMetadataOuterClass.CampaignAsset m266initializecampaignAsset(l<? super CampaignAssetKt.Dsl, r> lVar) {
        CampaignAssetKt.Dsl dsl_create = CampaignAssetKt.Dsl.Companion._create(CampaignMetadataOuterClass.CampaignAsset.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final CampaignMetadataOuterClass.CampaignAsset copy(CampaignMetadataOuterClass.CampaignAsset campaignAsset, l<? super CampaignAssetKt.Dsl, r> lVar) {
        CampaignAssetKt.Dsl dsl_create = CampaignAssetKt.Dsl.Companion._create(campaignAsset.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
