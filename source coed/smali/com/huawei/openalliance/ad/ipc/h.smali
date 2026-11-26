###### Class com.huawei.openalliance.ad.ipc.h (com.huawei.openalliance.ad.ipc.h)
.class public Lcom/huawei/openalliance/ad/ipc/h;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ipc/g;
    .registers 2

    if-eqz p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object p0

    return-object p0

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    return-object p0
.end method
