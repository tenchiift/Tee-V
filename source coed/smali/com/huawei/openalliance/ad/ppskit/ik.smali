###### Class com.huawei.openalliance.ad.ppskit.ik (com.huawei.openalliance.ad.ppskit.ik)
.class public Lcom/huawei/openalliance/ad/ppskit/ik;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "hiad_recd.db"

.field private static final b:Ljava/lang/String; = "DbSizeMonitor"

.field private static final c:Ljava/lang/String; = "hiad_recd"


# instance fields
.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/kj;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->e:Lcom/huawei/openalliance/ad/ppskit/kj;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 12

    const-string v0, "143"

    const-string v1, "DbSizeMonitor"

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_6
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->e:Lcom/huawei/openalliance/ad/ppskit/kj;

    invoke-interface {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/kj;->a(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "lastRptTime:%s"

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v7, v8, v2

    invoke-static {v1, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v4, v6, v4

    const-wide/32 v8, 0x5265c00

    cmp-long v10, v4, v8

    if-gez v10, :cond_2e

    const-string v0, "rpt once time a day"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_2c
    move-exception v0

    goto :goto_56

    :cond_2e
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->e:Lcom/huawei/openalliance/ad/ppskit/kj;

    invoke-interface {v4, v0, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/kj;->a(Ljava/lang/String;J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-string v4, "hiad_recd.db"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_55

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ik;->d:Landroid/content/Context;

    invoke-direct {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    const-string v6, "hiad_recd"

    invoke-virtual {v0, v6, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;J)V
    :try_end_55
    .catchall {:try_start_6 .. :try_end_55} :catchall_2c

    :cond_55
    return-void

    :goto_56
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "check db size ex:%s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
