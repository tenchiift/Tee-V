###### Class com.unity3d.ads.core.domain.TriggerInitializeListener (com.unity3d.ads.core.domain.TriggerInitializeListener)
.class public final Lcom/unity3d/ads/core/domain/TriggerInitializeListener;
.super Ljava/lang/Object;


# instance fields
.field private final coroutineDispatcher:Lzc/y;


# direct methods
.method public constructor <init>(Lzc/y;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener;->coroutineDispatcher:Lzc/y;

    return-void
.end method


# virtual methods
.method public final error(Lcom/unity3d/ads/core/data/model/exception/InitializationException;)V
    .registers 5

    iget-object v0, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener;->coroutineDispatcher:Lzc/y;

    invoke-static {v0}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object v0

    new-instance v1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;-><init>(Lcom/unity3d/ads/core/data/model/exception/InitializationException;Lgc/d;)V

    const/4 p1, 0x3

    invoke-static {v0, v2, v1, p1}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-void
.end method

.method public final success()V
    .registers 5

    iget-object v0, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener;->coroutineDispatcher:Lzc/y;

    invoke-static {v0}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object v0

    new-instance v1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;-><init>(Lgc/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v1, v3}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-void
.end method

###### Class com.unity3d.ads.core.domain.TriggerInitializeListener.AnonymousClass1 (com.unity3d.ads.core.domain.TriggerInitializeListener$error$1)
.class final Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.core.domain.TriggerInitializeListener$error$1"
    f = "TriggerInitializeListener.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field final synthetic $e:Lcom/unity3d/ads/core/data/model/exception/InitializationException;

.field label:I


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/data/model/exception/InitializationException;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/ads/core/data/model/exception/InitializationException;",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->$e:Lcom/unity3d/ads/core/data/model/exception/InitializationException;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;

    iget-object v0, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->$e:Lcom/unity3d/ads/core/data/model/exception/InitializationException;

    invoke-direct {p1, v0, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;-><init>(Lcom/unity3d/ads/core/data/model/exception/InitializationException;Lgc/d;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->invoke(Lzc/c0;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lzc/c0;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/c0;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->label:I

    if-nez v0, :cond_f

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$error$1;->$e:Lcom/unity3d/ads/core/data/model/exception/InitializationException;

    invoke-static {p1}, Lcom/unity3d/services/core/properties/SdkProperties;->notifyInitializationFailed(Lcom/unity3d/ads/core/data/model/exception/InitializationException;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.unity3d.ads.core.domain.TriggerInitializeListener.C04831 (com.unity3d.ads.core.domain.TriggerInitializeListener$success$1)
.class final Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.core.domain.TriggerInitializeListener$success$1"
    f = "TriggerInitializeListener.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field label:I


# direct methods
.method public constructor <init>(Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;

    invoke-direct {p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;-><init>(Lgc/d;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;->invoke(Lzc/c0;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lzc/c0;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/c0;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lcom/unity3d/ads/core/domain/TriggerInitializeListener$success$1;->label:I

    if-nez v0, :cond_d

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/unity3d/services/core/properties/SdkProperties;->notifyInitializationComplete()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
