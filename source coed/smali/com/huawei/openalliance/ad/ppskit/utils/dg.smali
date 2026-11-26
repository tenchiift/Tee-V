###### Class com.huawei.openalliance.ad.ppskit.utils.dg (com.huawei.openalliance.ad.ppskit.utils.dg)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/dg;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "dg"

.field private static final b:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;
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

    invoke-static {p0, p3, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;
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

    invoke-static {p0, p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 6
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

    if-nez p0, :cond_3

    goto :goto_1f

    :cond_3
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/util/concurrent/Callable;I)Ljava/util/concurrent/Future;

    move-result-object p0

    :try_start_8
    invoke-interface {p0, p2, p3, p4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_c} :catch_1a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8 .. :try_end_c} :catch_15
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_8 .. :try_end_c} :catch_d

    return-object p0

    :catch_d
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a:Ljava/lang/String;

    const-string p2, "call TimeoutException"

    :goto_11
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1f

    :catch_15
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a:Ljava/lang/String;

    const-string p2, "call ExecutionException"

    goto :goto_11

    :catch_1a
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a:Ljava/lang/String;

    const-string p2, "call InterruptedException"

    goto :goto_11

    :goto_1f
    return-object p1
.end method

.method public static a(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RESU",
            "LT:Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TRESU",
            "LT;",
            ">;)",
            "Ljava/util/concurrent/Future<",
            "TRESU",
            "LT;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/util/concurrent/Callable;I)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RESU",
            "LT:Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TRESU",
            "LT;",
            ">;)TRESU",
            "LT;"
        }
    .end annotation

    const-wide/16 v0, 0x1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v3, 0x0

    invoke-static {p0, v3, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
