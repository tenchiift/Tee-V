###### Class com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityDataContent (com.huawei.openalliance.ad.ppskit.fadata.PPSAbilityDataContent)
.class public Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;
.super Ljava/lang/Object;


# instance fields
.field private abilityId:Ljava/lang/String;

.field private abilityName:Ljava/lang/String;

.field private appName:Ljava/lang/String;

.field private brief:Ljava/lang/String;

.field private faParams:Ljava/lang/String;

.field private logoUrl:Ljava/lang/String;

.field private moduleName:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private serviceName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;->faParams:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;->faParams:Ljava/lang/String;

    return-void
.end method
