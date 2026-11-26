###### Class com.huawei.openalliance.ad.ppskit.ef (com.huawei.openalliance.ad.ppskit.ef)
.class public Lcom/huawei/openalliance/ad/ppskit/ef;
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

.field private static final e:Ljava/lang/String; = "CmdReqPreInterstitialAd"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ef;->c:Landroid/util/LruCache;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "reqPreInterstitialAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bm(Ljava/lang/String;)J

    move-result-wide v1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bb(Ljava/lang/String;)I

    move-result v0

    int-to-long v3, v0

    const-wide/32 v5, 0xea60

    mul-long v3, v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    cmp-long v0, v5, v3

    if-gez v0, :cond_38

    const-string p0, "request time limit, timeInter="

    const-string p2, ", lastTime="

    invoke-static {p0, v3, v4, p2}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " callerPkg: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CmdReqPreInterstitialAd"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_38
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ef$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ef$1;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static c()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ef;->c:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->g(Ljava/lang/String;J)V

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_23
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p2, p4, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/eg$a;

    invoke-direct {v3, p3}, Lcom/huawei/openalliance/ad/ppskit/eg$a;-><init>(Ljava/lang/String;)V

    const/16 v4, 0xc

    const/4 v7, 0x1

    move-object v1, p2

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/vl;IJZ)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ef.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ef$1)
.class final Lcom/huawei/openalliance/ad/ppskit/ef$1;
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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ef;->c:Landroid/util/LruCache;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    if-eqz v5, :cond_1c

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ef;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/ef;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ef$1;->c:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ef;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/android/hms/ppskit/d;)V

    :cond_1c
    return-void
.end method
