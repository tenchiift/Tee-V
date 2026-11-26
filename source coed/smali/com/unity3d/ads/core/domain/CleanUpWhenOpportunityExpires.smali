###### Class com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires (com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires)
.class public final Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires;
.super Ljava/lang/Object;


# instance fields
.field private final coroutineExceptionHandler:Lzc/z;

.field private final coroutineScope:Lzc/c0;


# direct methods
.method public constructor <init>(Lzc/y;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1;

    sget-object v1, Lzc/z$a;->a:Lzc/z$a;

    invoke-direct {v0, v1}, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1;-><init>(Lzc/z$a;)V

    iput-object v0, p0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires;->coroutineExceptionHandler:Lzc/z;

    new-instance v1, Lzc/a2;

    invoke-direct {v1}, Lzc/m1;-><init>()V

    invoke-static {v1, p1}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    invoke-interface {p1, v0}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    invoke-static {p1}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires;->coroutineScope:Lzc/c0;

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/unity3d/ads/core/data/model/AdObject;)V
    .registers 6

    invoke-virtual {p1}, Lcom/unity3d/ads/core/data/model/AdObject;->getAdPlayer()Lcom/unity3d/ads/adplayer/AdPlayer;

    move-result-object v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires;->coroutineScope:Lzc/c0;

    new-instance v1, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$job$1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$job$1;-><init>(Lcom/unity3d/ads/core/data/model/AdObject;Lgc/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v1, v3}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    move-result-object v0

    invoke-virtual {p1}, Lcom/unity3d/ads/core/data/model/AdObject;->getAdPlayer()Lcom/unity3d/ads/adplayer/AdPlayer;

    move-result-object p1

    invoke-interface {p1}, Lcom/unity3d/ads/adplayer/AdPlayer;->getScope()Lzc/c0;

    move-result-object p1

    invoke-interface {p1}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p1

    invoke-static {p1}, La1/h;->j(Lgc/f;)Lzc/j1;

    move-result-object p1

    new-instance v1, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;

    invoke-direct {v1, v0}, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;-><init>(Lzc/j1;)V

    invoke-interface {p1, v1}, Lzc/j1;->w(Lpc/l;)Lzc/s0;

    return-void

    :cond_2c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "AdObject does not have an adPlayer."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires.AnonymousClass2 (com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$2)
.class final Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/l<",
        "Ljava/lang/Throwable;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $job:Lzc/j1;


# direct methods
.method public constructor <init>(Lzc/j1;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;->$job:Lzc/j1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;->invoke(Ljava/lang/Throwable;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Throwable;)V
    .registers 3

    iget-object p1, p0, Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$invoke$2;->$job:Lzc/j1;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    return-void
.end method
