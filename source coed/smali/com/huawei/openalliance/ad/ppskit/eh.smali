###### Class com.huawei.openalliance.ad.ppskit.eh (com.huawei.openalliance.ad.ppskit.eh)
.class public Lcom/huawei/openalliance/ad/ppskit/eh;
.super Lcom/huawei/openalliance/ad/ppskit/bp;


# static fields
.field static final c:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            ">;"
        }
    .end annotation
.end field

.field private static final d:I = 0x5

.field private static final e:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final f:I = 0x21

.field private static final g:Ljava/lang/String; = "CmdReqPreSplashAd"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/eh;->c:Landroid/util/LruCache;

    new-instance v0, Landroid/util/LruCache;

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/eh;->e:Landroid/util/LruCache;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "reqPreSplashAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->G(Ljava/lang/String;)J

    move-result-wide v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/eh;->e:Landroid/util/LruCache;

    invoke-virtual {v2, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_19

    :cond_17
    const-wide/16 v2, 0x0

    :goto_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    cmp-long v6, v4, v0

    if-gez v6, :cond_3f

    const-string p0, "request time limit, timeInter="

    const-string p2, ", lastTime="

    invoke-static {p0, v0, v1, p2}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " callerPkg: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CmdReqPreSplashAd"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/eh$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/eh$1;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static c()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/eh;->c:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/eh;->e:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 16

    const-string v2, "do preload from sdk"

    const-string v4, "CmdReqPreSplashAd"

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/eh;->e:Landroid/util/LruCache;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, p2, v5}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_2c

    iget-object v5, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_2c
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p3}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_40

    const-string v0, "doRreAdRequest, callerSdkVersion is wrong, please check it!"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_40
    const/16 v8, 0x21

    const/4 v9, 0x1

    if-ge v5, v8, :cond_48

    invoke-virtual {p4, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(I)V

    :cond_48
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v5

    if-eqz v5, :cond_60

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v8, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v5, v8, v9

    const-string v5, "doRreAdRequest, orientation %s"

    invoke-static {v4, v5, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_60
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v4

    invoke-virtual {v2, p2, p4, v4}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v4

    move-object v5, v2

    move-object v2, v4

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/eh$a;

    invoke-direct {v4, p3}, Lcom/huawei/openalliance/ad/ppskit/eh$a;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v0, v5

    const/4 v5, 0x0

    move-object v1, p2

    move-object v3, p4

    invoke-virtual/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZI)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    move-object v4, p4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    if-nez v4, :cond_f

    return-void

    :cond_f
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result p4

    const/4 v0, 0x1

    if-eq p4, v0, :cond_21

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result p4

    const/16 v1, 0x12

    if-eq p4, v1, :cond_21

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e(I)V

    :cond_21
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->y()Ljava/lang/Integer;

    move-result-object p4

    if-eqz p4, :cond_30

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->y()Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    goto :goto_31

    :cond_30
    const/4 p4, 0x0

    :goto_31
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/kl;->j(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p4, Lcom/huawei/openalliance/ad/ppskit/eh;->c:Landroid/util/LruCache;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->U()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v0

    invoke-virtual {p4, p2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/eh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.eh.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.eh$1)
.class final Lcom/huawei/openalliance/ad/ppskit/eh$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/eh;->c:Landroid/util/LruCache;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    if-eqz v5, :cond_1c

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/eh;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/eh;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/eh$1;->c:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/eh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/android/hms/ppskit/d;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.eh.a (com.huawei.openalliance.ad.ppskit.eh$a)
.class public Lcom/huawei/openalliance/ad/ppskit/eh$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/eh$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/eh$a;->a:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/eh$a;->a:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
