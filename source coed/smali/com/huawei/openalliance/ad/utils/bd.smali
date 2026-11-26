###### Class com.huawei.openalliance.ad.utils.bd (com.huawei.openalliance.ad.utils.bd)
.class public abstract Lcom/huawei/openalliance/ad/utils/bd;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Lcom/huawei/openalliance/ad/utils/s;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/utils/s;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/utils/s;-><init>(Landroid/os/Handler;)V

    sput-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Ljava/lang/Runnable;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Ljava/lang/Runnable;J)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1, p2}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static Code(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, p1, v1, v2}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static Code(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static Code(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bd;->Code:Lcom/huawei/openalliance/ad/utils/s;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/String;)V

    return-void
.end method
