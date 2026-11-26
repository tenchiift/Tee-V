###### Class gatewayprotocol.v1.CampaignAssetKt (gatewayprotocol.v1.CampaignAssetKt)
.class public final Lgatewayprotocol/v1/CampaignAssetKt;
.super Ljava/lang/Object;


# static fields
.field public static final INSTANCE:Lgatewayprotocol/v1/CampaignAssetKt;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lgatewayprotocol/v1/CampaignAssetKt;

    invoke-direct {v0}, Lgatewayprotocol/v1/CampaignAssetKt;-><init>()V

    sput-object v0, Lgatewayprotocol/v1/CampaignAssetKt;->INSTANCE:Lgatewayprotocol/v1/CampaignAssetKt;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class gatewayprotocol.v1.CampaignAssetKt.Dsl (gatewayprotocol.v1.CampaignAssetKt$Dsl)
.class public final Lgatewayprotocol/v1/CampaignAssetKt$Dsl;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgatewayprotocol/v1/CampaignAssetKt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Dsl"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;


# instance fields
.field private final _builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->Companion:Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;

    return-void
.end method

.method private constructor <init>(Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public synthetic constructor <init>(Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;Lkotlin/jvm/internal/g;)V
    .registers 3

    invoke-direct {p0, p1}, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;-><init>(Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;)V

    return-void
.end method


# virtual methods
.method public final synthetic _build()Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset;
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset;

    return-object v0
.end method

.method public final clearPriority()V
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->clearPriority()Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public final clearRequired()V
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->clearRequired()Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public final clearUrl()V
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->clearUrl()Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public final getPriority()I
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->getPriority()I

    move-result v0

    return v0
.end method

.method public final getRequired()Z
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->getRequired()Z

    move-result v0

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final setPriority(I)V
    .registers 3

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0, p1}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->setPriority(I)Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public final setRequired(Z)V
    .registers 3

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0, p1}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->setRequired(Z)Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

.method public final setUrl(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;->_builder:Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    invoke-virtual {v0, p1}, Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;->setUrl(Ljava/lang/String;)Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;

    return-void
.end method

###### Class gatewayprotocol.v1.CampaignAssetKt.Dsl.Companion (gatewayprotocol.v1.CampaignAssetKt$Dsl$Companion)
.class public final Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lgatewayprotocol/v1/CampaignAssetKt$Dsl$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic _create(Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;)Lgatewayprotocol/v1/CampaignAssetKt$Dsl;
    .registers 4

    new-instance v0, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lgatewayprotocol/v1/CampaignAssetKt$Dsl;-><init>(Lgatewayprotocol/v1/CampaignMetadataOuterClass$CampaignAsset$Builder;Lkotlin/jvm/internal/g;)V

    return-object v0
.end method
