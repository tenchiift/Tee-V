###### Class com.huawei.openalliance.ad.uriaction.k (com.huawei.openalliance.ad.uriaction.k)
.class public Lcom/huawei/openalliance/ad/uriaction/k;
.super Lcom/huawei/openalliance/ad/uriaction/q;


# static fields
.field private static final Code:Ljava/lang/String; = "NoAction"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/q;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 3

    const-string v0, "NoAction"

    const-string v1, "handle no action"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method
