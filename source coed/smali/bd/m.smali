###### Class bd.m (bd.m)
.class public final Lbd/m;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.channels.ChannelsKt__ChannelsKt$trySendBlocking$2"
    f = "Channels.kt"
    l = {
        0x27
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lbd/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbd/x<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;


# direct methods
.method public constructor <init>(Lbd/x;Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;Lgc/d;)V
    .registers 4

    iput-object p1, p0, Lbd/m;->c:Lbd/x;

    iput-object p2, p0, Lbd/m;->d:Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 6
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

    new-instance v0, Lbd/m;

    iget-object v1, p0, Lbd/m;->c:Lbd/x;

    iget-object v2, p0, Lbd/m;->d:Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;

    invoke-direct {v0, v1, v2, p2}, Lbd/m;-><init>(Lbd/x;Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;Lgc/d;)V

    iput-object p1, v0, Lbd/m;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lbd/m;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lbd/m;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lbd/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lbd/m;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    if-ne v0, v1, :cond_d

    :try_start_7
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_2b

    :catchall_b
    move-exception p1

    goto :goto_2e

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_15
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lbd/m;->b:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    iget-object p1, p0, Lbd/m;->c:Lbd/x;

    iget-object v0, p0, Lbd/m;->d:Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;

    :try_start_20
    iput v1, p0, Lbd/m;->a:I

    invoke-interface {p1, p0, v0}, Lbd/x;->b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_b

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_2b

    return-object v0

    :cond_2b
    :goto_2b
    :try_start_2b
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_b

    goto :goto_34

    :goto_2e
    new-instance v0, Lcc/k$a;

    invoke-direct {v0, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_34
    nop

    instance-of v0, p1, Lcc/k$a;

    if-nez v0, :cond_3c

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_46

    :cond_3c
    invoke-static {p1}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    new-instance v0, Lbd/k$a;

    invoke-direct {v0, p1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_46
    new-instance v0, Lbd/k;

    invoke-direct {v0, p1}, Lbd/k;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
