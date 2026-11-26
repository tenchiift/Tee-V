###### Class com.huawei.hms.ads.fq (com.huawei.hms.ads.fq)
.class public Lcom/huawei/hms/ads/fq;
.super Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ka;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;-><init>(Lcom/huawei/hms/ads/ka;)V

    return-void
.end method

.method private n()V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/fq$3;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fq$3;-><init>(Lcom/huawei/hms/ads/fq;)V

    const-wide/16 v1, 0x7d0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method


# virtual methods
.method public I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public l()V
    .registers 7

    const-string v0, "start"

    const-string v1, "CacheAdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, -0x4

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void

    :cond_15
    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->Z()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2a

    new-instance v2, Lcom/huawei/hms/ads/fq$1;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/fq$1;-><init>(Lcom/huawei/hms/ads/fq;)V

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    :cond_2a
    iput-object v3, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/hms/ads/fo;->S:Z

    if-eqz v3, :cond_85

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v0

    const/16 v4, 0xc

    if-ne v0, v4, :cond_76

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->Z()I

    move-result v0

    if-ne v0, v2, :cond_6a

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->I()Lcom/huawei/openalliance/ad/inter/listeners/b;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->I()Lcom/huawei/openalliance/ad/inter/listeners/b;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/listeners/m;

    invoke-static {v3}, Lcom/huawei/hms/ads/ji;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v2

    const-string v4, "on content find, linkedAd loaded. "

    invoke-static {v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/inter/listeners/m;->Code(Lcom/huawei/openalliance/ad/inter/data/l;)V

    iput-object v3, p0, Lcom/huawei/hms/ads/fo;->L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Lcom/huawei/hms/ads/fq;->n()V

    const/16 v0, 0xc8

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->B(I)V

    return-void

    :cond_6a
    const/16 v0, 0x4b0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fq;->m()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fq;->n()V

    return-void

    :cond_76
    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    if-nez v0, :cond_92

    const/16 v0, 0x1f1

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fq;->m()V

    goto :goto_92

    :cond_85
    const-string v2, "show sloganView"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/fq$2;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/fq$2;-><init>(Lcom/huawei/hms/ads/fq;)V

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/hms/ads/ko;)V

    :cond_92
    :goto_92
    invoke-direct {p0}, Lcom/huawei/hms/ads/fq;->n()V

    return-void
.end method

.method public m()V
    .registers 3

    const-string v0, "CacheAdMediator"

    const-string v1, "onAdFailToDisplay"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

###### Class com.huawei.hms.ads.fq.AnonymousClass1 (com.huawei.hms.ads.fq$1)
.class Lcom/huawei/hms/ads/fq$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fq;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fq;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fq$1;->Code:Lcom/huawei/hms/ads/fq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fq$1;->Code:Lcom/huawei/hms/ads/fq;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v0

    if-eqz v0, :cond_3a

    iget-object v1, p0, Lcom/huawei/hms/ads/fq$1;->Code:Lcom/huawei/hms/ads/fq;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-eqz v1, :cond_3a

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-class v2, Ljava/lang/String;

    const-string v3, "queryCacheSplashAd"

    invoke-virtual {v1, v3, v0, v2}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fq$1;->Code:Lcom/huawei/hms/ads/fq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v1, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object v0

    :cond_3a
    const-string v0, "CacheAdMediator"

    const-string v1, "adslot is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fq$1;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.fq.AnonymousClass2 (com.huawei.hms.ads.fq$2)
.class Lcom/huawei/hms/ads/fq$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ko;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fq;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fq;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fq$2;->Code:Lcom/huawei/hms/ads/fq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "CacheAdMediator"

    const-string v1, "on Slogan Reach Min Show Time"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "CacheAdMediator"

    const-string v1, "on Slogan Show End"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/fq$2$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fq$2$1;-><init>(Lcom/huawei/hms/ads/fq$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fq.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.fq$2$1)
.class Lcom/huawei/hms/ads/fq$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fq$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fq$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fq$2$1;->Code:Lcom/huawei/hms/ads/fq$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fq$2$1;->Code:Lcom/huawei/hms/ads/fq$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fq$2;->Code:Lcom/huawei/hms/ads/fq;

    const/16 v1, 0x1f2

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fq$2$1;->Code:Lcom/huawei/hms/ads/fq$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fq$2;->Code:Lcom/huawei/hms/ads/fq;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

###### Class com.huawei.hms.ads.fq.AnonymousClass3 (com.huawei.hms.ads.fq$3)
.class Lcom/huawei/hms/ads/fq$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fq;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fq;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fq$3;->Code:Lcom/huawei/hms/ads/fq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fq$3;->Code:Lcom/huawei/hms/ads/fq;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->c()V

    return-void
.end method
