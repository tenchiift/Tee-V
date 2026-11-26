###### Class com.huawei.openalliance.ad.ppskit.utils.cn (com.huawei.openalliance.ad.ppskit.utils.cn)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cn;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "\\+86"

.field private static final b:Ljava/lang/String; = "PNUM"

.field private static final c:I = 0x0

.field private static final d:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Ljava/lang/String;
    .registers 8

    const-string v0, "PNUM"

    :try_start_2
    const-string v1, "get num, start time:%s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_26

    :catchall_24
    move-exception v1

    goto :goto_3c

    :cond_26
    :goto_26
    const-string v2, "get num, end time:%s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v5

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3b
    .catchall {:try_start_2 .. :try_end_3b} :catchall_24

    return-object v0

    :goto_3c
    const-string v2, "get hw num err: "

    invoke-static {v2, v0, v1}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_c

    const-string p0, "PNUM"

    const-string v0, "context is null"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0

    :cond_c
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->a()Ljava/lang/String;

    move-result-object p0

    :cond_1e
    return-object p0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_19

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\+86"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "-"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    return-object v1
.end method

.method private static b(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    const-string v0, "PNUM"

    :try_start_2
    const-string v1, "get msim num, start time:%s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-static {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_26

    :catchall_24
    move-exception p0

    goto :goto_3c

    :cond_26
    :goto_26
    const-string p0, "get msim num, end time:%s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v5

    invoke-static {v0, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_3b
    .catchall {:try_start_2 .. :try_end_3b} :catchall_24

    return-object p0

    :goto_3c
    const-string v1, "get msim num err: "

    invoke-static {v1, v0, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method
