package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CampaignMetadataKtKt {
    /* JADX INFO: renamed from: -initializecampaignMetadata, reason: not valid java name */
    public static final CampaignMetadataOuterClass.CampaignMetadata m268initializecampaignMetadata(l<? super CampaignMetadataKt.Dsl, r> lVar) {
        CampaignMetadataKt.Dsl dsl_create = CampaignMetadataKt.Dsl.Companion._create(CampaignMetadataOuterClass.CampaignMetadata.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final CampaignMetadataOuterClass.CampaignMetadata copy(CampaignMetadataOuterClass.CampaignMetadata campaignMetadata, l<? super CampaignMetadataKt.Dsl, r> lVar) {
        CampaignMetadataKt.Dsl dsl_create = CampaignMetadataKt.Dsl.Companion._create(campaignMetadata.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
