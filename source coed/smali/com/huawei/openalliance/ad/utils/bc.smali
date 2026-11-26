###### Class com.huawei.openalliance.ad.utils.bc (com.huawei.openalliance.ad.utils.bc)
.class public Lcom/huawei/openalliance/ad/utils/bc;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final Code:Ljava/lang/String; = "TaskWrapper"


# instance fields
.field private V:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/bc;->V:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/bc;->V:Ljava/lang/Runnable;

    if-eqz v0, :cond_1e

    const/4 v1, 0x0

    :try_start_5
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/bc;->V:Ljava/lang/Runnable;

    return-void

    :catchall_b
    move-exception v0

    :try_start_c
    const-string v2, "TaskWrapper"

    const-string v3, "exception in task run"

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/Throwable;)V
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_1a

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/bc;->V:Ljava/lang/Runnable;

    return-void

    :catchall_1a
    move-exception v0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/bc;->V:Ljava/lang/Runnable;

    throw v0

    :cond_1e
    return-void
.end method
