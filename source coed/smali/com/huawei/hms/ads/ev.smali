###### Class com.huawei.hms.ads.ev (com.huawei.hms.ads.ev)
.class public abstract Lcom/huawei/hms/ads/ev;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fc;


# instance fields
.field protected Code:Lcom/huawei/hms/ads/fc;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/hms/ads/fc;)Lcom/huawei/hms/ads/fc;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    iput-object p1, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    return-object v0
.end method
