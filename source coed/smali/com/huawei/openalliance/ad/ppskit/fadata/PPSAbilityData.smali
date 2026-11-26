###### Class com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityData (com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityData)
.class public Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;
.super Ljava/lang/Object;


# instance fields
.field private abilityDataContent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;",
            ">;"
        }
    .end annotation
.end field

.field private displayForm:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;->displayForm:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;->displayForm:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;->abilityDataContent:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;->abilityDataContent:Ljava/util/List;

    return-object v0
.end method
