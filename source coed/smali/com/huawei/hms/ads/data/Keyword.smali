###### Class com.huawei.hms.ads.data.Keyword (com.huawei.hms.ads.data.Keyword)
.class public Lcom/huawei/hms/ads/data/Keyword;
.super Ljava/lang/Object;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/DataKeep;
.end annotation


# instance fields
.field private keyword:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/c;
        Code = "kw"
    .end annotation
.end field

.field private type:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/data/Keyword;->type:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/hms/ads/data/Keyword;->keyword:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKeyword()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/data/Keyword;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/data/Keyword;->type:Ljava/lang/Integer;

    return-object v0
.end method

.method public setKeyword(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/data/Keyword;->keyword:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/Integer;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/data/Keyword;->type:Ljava/lang/Integer;

    return-void
.end method
