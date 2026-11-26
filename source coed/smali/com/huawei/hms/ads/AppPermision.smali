###### Class com.huawei.hms.ads.AppPermision (com.huawei.hms.ads.AppPermision)
.class public Lcom/huawei/hms/ads/AppPermision;
.super Ljava/lang/Object;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/DataKeep;
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;->Code()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppPermision;->name:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;->V()I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/AppPermision;->type:I

    :cond_11
    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppPermision;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AppPermision;->type:I

    return v0
.end method
