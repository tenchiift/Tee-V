###### Class com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityResult (com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityResult)
.class public Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityResult;
.super Ljava/lang/Object;


# instance fields
.field private abilityDatas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;",
            ">;"
        }
    .end annotation
.end field

.field private intentSn:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityResult;->intentSn:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityResult;->intentSn:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityResult;->abilityDatas:Ljava/util/ArrayList;

    return-void
.end method

.method public b()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityData;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityResult;->abilityDatas:Ljava/util/ArrayList;

    return-object v0
.end method
