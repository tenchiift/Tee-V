###### Class gatewayprotocol.v1.CampaignStateKtKt (gatewayprotocol.v1.CampaignStateKtKt)
.class public final Lgatewayprotocol/v1/CampaignStateKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializecampaignState(Lpc/l;)Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lgatewayprotocol/v1/CampaignStateKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;"
        }
    .end annotation

    sget-object v0, Lgatewayprotocol/v1/CampaignStateKt$Dsl;->Companion:Lgatewayprotocol/v1/CampaignStateKt$Dsl$Companion;

    invoke-static {}, Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;->newBuilder()Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lgatewayprotocol/v1/CampaignStateKt$Dsl$Companion;->_create(Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState$Builder;)Lgatewayprotocol/v1/CampaignStateKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignStateKt$Dsl;->_build()Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;Lpc/l;)Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;",
            "Lpc/l<",
            "-",
            "Lgatewayprotocol/v1/CampaignStateKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;"
        }
    .end annotation

    sget-object v0, Lgatewayprotocol/v1/CampaignStateKt$Dsl;->Companion:Lgatewayprotocol/v1/CampaignStateKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState$Builder;

    invoke-virtual {v0, p0}, Lgatewayprotocol/v1/CampaignStateKt$Dsl$Companion;->_create(Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState$Builder;)Lgatewayprotocol/v1/CampaignStateKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lgatewayprotocol/v1/CampaignStateKt$Dsl;->_build()Lgatewayprotocol/v1/CampaignStateOuterClass$CampaignState;

    move-result-object p0

    return-object p0
.end method
