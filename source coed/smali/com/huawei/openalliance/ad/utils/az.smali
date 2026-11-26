###### Class com.huawei.openalliance.ad.utils.az (com.huawei.openalliance.ad.utils.az)
.class public abstract Lcom/huawei/openalliance/ad/utils/az;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "az"

.field private static final V:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RESU",
            "LT:Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TRESU",
            "LT;",
            ">;JTRESU",
            "LT;",
            ")TRESU",
            "LT;"
        }
    .end annotation

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {p0, p3, p1, p2, v0}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RESU",
            "LT:Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TRESU",
            "LT;",
            ">;TRESU",
            "LT;",
            ")TRESU",
            "LT;"
        }
    .end annotation

    const-wide/16 v0, 0x1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {p0, p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RESU",
            "LT:Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TRESU",
            "LT;",
            ">;TRESU",
            "LT;",
            "J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TRESU",
            "LT;"
        }
    .end annotation

    const-string v0, "call "

    if-nez p0, :cond_5

    goto :goto_29

    :cond_5
    sget-object v1, Lcom/huawei/openalliance/ad/utils/g$a;->B:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/util/concurrent/Callable;Lcom/huawei/openalliance/ad/utils/g$a;)Ljava/util/concurrent/Future;

    move-result-object p0

    :try_start_b
    invoke-interface {p0, p2, p3, p4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_f} :catch_17
    .catchall {:try_start_b .. :try_end_f} :catchall_10

    return-object p0

    :catchall_10
    move-exception p0

    sget-object p2, Lcom/huawei/openalliance/ad/utils/az;->Code:Ljava/lang/String;

    invoke-static {v0, p2, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_29

    :catch_17
    move-exception p0

    sget-object p2, Lcom/huawei/openalliance/ad/utils/az;->Code:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_29
    return-object p1
.end method
