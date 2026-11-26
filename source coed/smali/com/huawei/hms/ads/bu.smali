###### Class com.huawei.hms.ads.bu (com.huawei.hms.ads.bu)
.class public Lcom/huawei/hms/ads/bu;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/nativead/DislikeAdReason;


# instance fields
.field private Code:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/bu;->Code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/bu;->Code:Ljava/lang/String;

    return-object v0
.end method
