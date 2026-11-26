###### Class com.unity3d.ads.InterstitialAd$1$1 (com.unity3d.ads.InterstitialAd$1$1)
.class final Lcom/unity3d/ads/InterstitialAd$1$1;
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
    c = "com.unity3d.ads.InterstitialAd$1$1"
    f = "InterstitialAd.kt"
    l = {
        0x2d
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/unity3d/ads/InterstitialAd;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/InterstitialAd;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/ads/InterstitialAd;",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/ads/InterstitialAd$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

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

    new-instance p1, Lcom/unity3d/ads/InterstitialAd$1$1;

    iget-object v0, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-direct {p1, v0, p2}, Lcom/unity3d/ads/InterstitialAd$1$1;-><init>(Lcom/unity3d/ads/InterstitialAd;Lgc/d;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/InterstitialAd$1$1;->invoke(Lzc/c0;Lgc/d;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/InterstitialAd$1$1;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcom/unity3d/ads/InterstitialAd$1$1;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcom/unity3d/ads/InterstitialAd$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->label:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3e

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-static {p1}, Lcom/unity3d/ads/InterstitialAd;->access$getAdObject$p(Lcom/unity3d/ads/InterstitialAd;)Lcom/unity3d/ads/core/data/model/AdObject;

    move-result-object p1

    invoke-virtual {p1}, Lcom/unity3d/ads/core/data/model/AdObject;->getState()Lcd/g0;

    move-result-object p1

    sget-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->EXPIRED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    new-instance v2, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;

    invoke-direct {v2, p1, v0}, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;-><init>(Lcd/d;Lcom/unity3d/ads/core/data/model/AdObjectState;)V

    new-instance p1, Lcd/q;

    invoke-direct {p1, v2}, Lcd/q;-><init>(Lcd/d;)V

    new-instance v0, Lcom/unity3d/ads/InterstitialAd$1$1$2;

    iget-object v2, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-direct {v0, v2}, Lcom/unity3d/ads/InterstitialAd$1$1$2;-><init>(Lcom/unity3d/ads/InterstitialAd;)V

    iput v1, p0, Lcom/unity3d/ads/InterstitialAd$1$1;->label:I

    invoke-virtual {p1, v0, p0}, Lcd/q;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3e

    return-object v0

    :cond_3e
    :goto_3e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.InterstitialAd$1$1.AnonymousClass2 (com.unity3d.ads.InterstitialAd$1$1$2)
.class final Lcom/unity3d/ads/InterstitialAd$1$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcd/e;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unity3d/ads/InterstitialAd;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/InterstitialAd;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/unity3d/ads/core/data/model/AdObjectState;Lgc/d;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/ads/core/data/model/AdObjectState;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-static {p1}, Lcom/unity3d/ads/InterstitialAd;->access$getSafeCallbackInvoke$p(Lcom/unity3d/ads/InterstitialAd;)Lcom/unity3d/ads/core/domain/SafeCallbackInvoke;

    move-result-object p1

    new-instance p2, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;

    iget-object v0, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-direct {p2, v0}, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;-><init>(Lcom/unity3d/ads/InterstitialAd;)V

    invoke-interface {p1, p2}, Lcom/unity3d/ads/core/domain/SafeCallbackInvoke;->invoke(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/InterstitialAd$1$1$2;->emit(Lcom/unity3d/ads/core/data/model/AdObjectState;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.unity3d.ads.InterstitialAd$1$1.AnonymousClass2.AnonymousClass1 (com.unity3d.ads.InterstitialAd$1$1$2$1)
.class final Lcom/unity3d/ads/InterstitialAd$1$1$2$1;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unity3d/ads/InterstitialAd;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/InterstitialAd;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;->invoke()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

.method public final invoke()V
    .registers 3

    iget-object v0, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-virtual {v0}, Lcom/unity3d/ads/InterstitialAd;->getOnAdExpired()Lcom/unity3d/ads/AdExpiredListener;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$2$1;->this$0:Lcom/unity3d/ads/InterstitialAd;

    invoke-interface {v0, v1}, Lcom/unity3d/ads/AdExpiredListener;->onAdExpired(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

###### Class com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1 (com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1)
.class public final Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcd/d<",
        "Lcom/unity3d/ads/core/data/model/AdObjectState;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $this_unsafeTransform$inlined:Lcd/d;

.field final synthetic receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;


# direct methods
.method public constructor <init>(Lcd/d;Lcom/unity3d/ads/core/data/model/AdObjectState;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;->$this_unsafeTransform$inlined:Lcd/d;

    iput-object p2, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;->receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;->$this_unsafeTransform$inlined:Lcd/d;

    new-instance v1, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;

    iget-object v2, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1;->receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-direct {v1, p1, v2}, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;-><init>(Lcd/e;Lcom/unity3d/ads/core/data/model/AdObjectState;)V

    invoke-interface {v0, v1, p2}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_12

    return-object p1

    :cond_12
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1.AnonymousClass2 (com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2)
.class public final Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcd/e;"
    }
.end annotation


# instance fields
.field final synthetic $this_unsafeFlow:Lcd/e;

.field final synthetic receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;


# direct methods
.method public constructor <init>(Lcd/e;Lcom/unity3d/ads/core/data/model/AdObjectState;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;->$this_unsafeFlow:Lcd/e;

    iput-object p2, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;->receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;

    iget v1, v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;

    invoke-direct {v0, p0, p2}, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;-><init>(Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->result:Ljava/lang/Object;

    iget v1, v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-ne v1, v2, :cond_25

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_45

    :cond_25
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;->$this_unsafeFlow:Lcd/e;

    iget-object v1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;->receiver$inlined:Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iput v2, v0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_45

    return-object p2

    :cond_45
    :goto_45
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1.AnonymousClass2.AnonymousClass1 (com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1)
.class public final Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2"
    f = "InterstitialAd.kt"
    l = {
        0xdf
    }
    m = "emit"
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->this$0:Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->label:I

    iget-object p1, p0, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2$1;->this$0:Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/unity3d/ads/InterstitialAd$1$1$invokeSuspend$$inlined$filter$1$2;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
