###### Class com.huawei.openalliance.ad.ppskit.uw (com.huawei.openalliance.ad.ppskit.uw)
.class public Lcom/huawei/openalliance/ad/ppskit/uw;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "FlowControlManager"

.field private static final b:I = 0x64

.field private static final c:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/util/List;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_25

    :cond_c
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_25
    :goto_25
    return-object v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 7

    const-string v0, "FlowControlManager"

    if-eqz p0, :cond_3c

    if-nez p2, :cond_7

    goto :goto_3c

    :cond_7
    :try_start_7
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_3b

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_15
    :goto_15
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;

    move-result-object v2

    if-eqz v2, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;

    move-result-object v1

    invoke-interface {v2, p1, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;)V

    goto :goto_15

    :catchall_39
    move-exception p0

    goto :goto_42

    :cond_3b
    return-void

    :cond_3c
    :goto_3c
    const-string p0, "para is empty"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_41
    .catchall {:try_start_7 .. :try_end_41} :catchall_39

    return-void

    :goto_42
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    const-string p0, "save fc err, %s"

    invoke-static {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uw$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/uw$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/security/SecureRandom;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/security/SecureRandom;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;",
            "I)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->b()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-lez v6, :cond_18

    invoke-static {p0, p1, p5, p7}, Lcom/huawei/openalliance/ad/ppskit/uw;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {p2, p5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_18
    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->a()I

    move-result p6

    if-lez p6, :cond_49

    const/16 p7, 0x64

    if-gt p6, p7, :cond_49

    const/16 p7, 0x65

    invoke-virtual {p4, p7}, Ljava/util/Random;->nextInt(I)I

    move-result p4

    const/4 p7, 0x1

    if-gt p4, p6, :cond_41

    new-array p2, p7, [Ljava/lang/Object;

    aput-object p5, p2, v0

    const-string p4, "FlowControlManager"

    const-string p6, "discard slot %s"

    invoke-static {p4, p6, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/kl;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, p5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void

    :cond_41
    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p5, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_49
    invoke-interface {p2, p5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Z
    .registers 14

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v8, 0x0

    if-nez p2, :cond_9

    return v8

    :cond_9
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_89

    if-nez p0, :cond_17

    goto/16 :goto_89

    :cond_17
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v9, 0x1

    :try_start_1d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->cd(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_32

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/uw;->a(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Ljava/util/Map;)V

    return v9

    :catchall_2f
    move-exception v0

    move-object p0, v0

    goto :goto_68

    :cond_32
    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/kl;->v(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;

    move-result-object v6

    if-eqz v6, :cond_5c

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v7

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/uw;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/security/SecureRandom;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;I)V

    goto :goto_65

    :cond_5c
    move-object v0, p0

    move-object v1, p1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v2, v5, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_65
    .catchall {:try_start_1d .. :try_end_65} :catchall_2f

    :goto_65
    move-object p0, v0

    move-object p1, v1

    goto :goto_3b

    :goto_68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v9, [Ljava/lang/Object;

    aput-object p0, p1, v8

    const-string p0, "FlowControlManager"

    const-string v0, "filter err, %s"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7b
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_82

    return v8

    :cond_82
    invoke-virtual {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Ljava/util/Map;)V

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Ljava/util/List;)V

    return v9

    :cond_89
    :goto_89
    return v8
.end method

###### Class com.huawei.openalliance.ad.ppskit.uw.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.uw$1)
.class final Lcom/huawei/openalliance/ad/ppskit/uw$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->c:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->a:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->c:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->x(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "FlowControlManager"

    const-string v4, "fc counts: %d"

    invoke-static {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-gtz v1, :cond_2a

    const-string v0, "no need report"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->a:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->c:Ljava/lang/String;

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->d:I

    invoke-virtual {v2, v3, v4, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;II)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/uw$1;->c:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->y(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
