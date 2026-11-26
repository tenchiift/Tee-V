###### Class com.huawei.hms.ads.dk (com.huawei.hms.ads.dk)
.class public abstract Lcom/huawei/hms/ads/dk;
.super Ljava/lang/Object;


# instance fields
.field protected Code:Landroid/content/Context;

.field private I:Lcom/huawei/hms/ads/dk;

.field private V:Lcom/huawei/hms/ads/dk$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/dk;->Code:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public Code()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->Code:Landroid/content/Context;

    return-object v0
.end method

.method public Code(Lcom/huawei/hms/ads/dk$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/dk;->V:Lcom/huawei/hms/ads/dk$a;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/dk;->I:Lcom/huawei/hms/ads/dk;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->V:Lcom/huawei/hms/ads/dk$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/dk$a;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_7
    return-void
.end method

.method public abstract Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->V:Lcom/huawei/hms/ads/dk$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/dk$a;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_7
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->I:Lcom/huawei/hms/ads/dk;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/hms/ads/dk;->V:Lcom/huawei/hms/ads/dk$a;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/hms/ads/dk$a;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->I:Lcom/huawei/hms/ads/dk;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V

    return-void

    :cond_f
    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/dk;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.hms.ads.dk.a (com.huawei.hms.ads.dk$a)
.class public interface abstract Lcom/huawei/hms/ads/dk$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
.end method

.method public abstract V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
.end method
