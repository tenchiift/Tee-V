###### Class com.unity3d.ads.core.data.repository.OrientationRepository (com.unity3d.ads.core.data.repository.OrientationRepository)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository;
.super Ljava/lang/Object;


# instance fields
.field private final _resumedActivityOrientation:Lcd/g0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/g0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultDispatcher:Lzc/y;

.field private final getLifecycleFlow:Lcom/unity3d/ads/core/domain/AndroidGetLifecycleFlow;

.field private final isRunning:Lcd/g0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/g0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final resumedActivityOrientation:Lcd/r0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/r0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/domain/AndroidGetLifecycleFlow;Lzc/y;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->getLifecycleFlow:Lcom/unity3d/ads/core/domain/AndroidGetLifecycleFlow;

    iput-object p2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->defaultDispatcher:Lzc/y;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lcd/t0;->a(Ljava/lang/Object;)Lcd/s0;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->isRunning:Lcd/g0;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lcd/t0;->a(Ljava/lang/Object;)Lcd/s0;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->_resumedActivityOrientation:Lcd/g0;

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->resumedActivityOrientation:Lcd/r0;

    return-void
.end method

.method public static final synthetic access$get_resumedActivityOrientation$p(Lcom/unity3d/ads/core/data/repository/OrientationRepository;)Lcd/g0;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->_resumedActivityOrientation:Lcd/g0;

    return-object p0
.end method


# virtual methods
.method public final getResumedActivityOrientation()Lcd/r0;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcd/r0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->resumedActivityOrientation:Lcd/r0;

    return-object v0
.end method

.method public final invoke()V
    .registers 5

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->isRunning:Lcd/g0;

    :cond_2
    invoke-interface {v0}, Lcd/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Lcd/g0;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1b

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->getLifecycleFlow:Lcom/unity3d/ads/core/domain/AndroidGetLifecycleFlow;

    invoke-virtual {v0}, Lcom/unity3d/ads/core/domain/AndroidGetLifecycleFlow;->invoke()Lcd/d;

    move-result-object v0

    new-instance v1, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1;

    invoke-direct {v1, v0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1;-><init>(Lcd/d;)V

    sget-object v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;->INSTANCE:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;

    new-instance v2, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;

    invoke-direct {v2, v1, v0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;-><init>(Lcd/d;Lvc/j;)V

    new-instance v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;-><init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository;Lgc/d;)V

    new-instance v1, Lcd/b0;

    invoke-direct {v1, v2, v0}, Lcd/b0;-><init>(Lcd/d;Lpc/p;)V

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->defaultDispatcher:Lzc/y;

    invoke-static {v0}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object v0

    invoke-static {v1, v0}, Lcd/f;->o(Lcd/d;Lzc/c0;)V

    return-void
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository.AnonymousClass3 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$3)
.class final synthetic Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;
.super Lkotlin/jvm/internal/u;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation


# static fields
.field public static final INSTANCE:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;

    invoke-direct {v0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;-><init>()V

    sput-object v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;->INSTANCE:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$3;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    const-string v0, "getActivity()Ljava/lang/ref/WeakReference;"

    const/4 v1, 0x0

    const-class v2, Lcom/unity3d/ads/core/domain/LifecycleEvent;

    const-string v3, "activity"

    invoke-direct {p0, v2, v3, v0, v1}, Lkotlin/jvm/internal/u;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/unity3d/ads/core/domain/LifecycleEvent;

    invoke-interface {p1}, Lcom/unity3d/ads/core/domain/LifecycleEvent;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object p1

    return-object p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository.AnonymousClass4 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$4)
.class final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;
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
        "Ljava/lang/ref/WeakReference<",
        "Landroid/app/Activity;",
        ">;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$4"
    f = "OrientationRepository.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/ads/core/data/repository/OrientationRepository;",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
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

    new-instance v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;

    iget-object v1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository;

    invoke-direct {v0, v1, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;-><init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository;Lgc/d;)V

    iput-object p1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/ref/WeakReference;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->invoke(Ljava/lang/ref/WeakReference;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/ref/WeakReference;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->label:I

    if-nez v0, :cond_2a

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$4;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository;

    invoke-static {v0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository;->access$get_resumedActivityOrientation$p(Lcom/unity3d/ads/core/data/repository/OrientationRepository;)Lcd/g0;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p1

    goto :goto_1f

    :cond_1e
    const/4 p1, -0x1

    :goto_1f
    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v0, v1}, Lcd/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1;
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
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $this_unsafeTransform$inlined:Lcd/d;


# direct methods
.method public constructor <init>(Lcd/d;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1;->$this_unsafeTransform$inlined:Lcd/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1;->$this_unsafeTransform$inlined:Lcd/d;

    new-instance v1, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;

    invoke-direct {v1, p1}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;-><init>(Lcd/e;)V

    invoke-interface {v0, v1, p2}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_10

    return-object p1

    :cond_10
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1.AnonymousClass2 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;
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


# direct methods
.method public constructor <init>(Lcd/e;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;->$this_unsafeFlow:Lcd/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;

    iget v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;

    invoke-direct {v0, p0, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;-><init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->result:Ljava/lang/Object;

    iget v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-ne v1, v2, :cond_25

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_41

    :cond_25
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;->$this_unsafeFlow:Lcd/e;

    instance-of v1, p1, Lcom/unity3d/ads/core/domain/LifecycleEvent$Resumed;

    if-eqz v1, :cond_41

    iput v2, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_41

    return-object p2

    :cond_41
    :goto_41
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1.AnonymousClass2.AnonymousClass1 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2"
    f = "OrientationRepository.kt"
    l = {
        0xe0
    }
    m = "emit"
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->label:I

    iget-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$filterIsInstance$1$2;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;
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
        "Ljava/lang/ref/WeakReference<",
        "Landroid/app/Activity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic $this_unsafeTransform$inlined:Lcd/d;

.field final synthetic receiver$inlined:Lvc/j;


# direct methods
.method public constructor <init>(Lcd/d;Lvc/j;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;->$this_unsafeTransform$inlined:Lcd/d;

    iput-object p2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;->receiver$inlined:Lvc/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;->$this_unsafeTransform$inlined:Lcd/d;

    new-instance v1, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;

    iget-object v2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1;->receiver$inlined:Lvc/j;

    invoke-direct {v1, p1, v2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;-><init>(Lcd/e;Lvc/j;)V

    invoke-interface {v0, v1, p2}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_12

    return-object p1

    :cond_12
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1.AnonymousClass2 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;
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

.field final synthetic receiver$inlined:Lvc/j;


# direct methods
.method public constructor <init>(Lcd/e;Lvc/j;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;->$this_unsafeFlow:Lcd/e;

    iput-object p2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;->receiver$inlined:Lvc/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;

    iget v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;

    invoke-direct {v0, p0, p2}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;-><init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->result:Ljava/lang/Object;

    iget v1, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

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

    iget-object p2, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;->$this_unsafeFlow:Lcd/e;

    check-cast p1, Lcom/unity3d/ads/core/domain/LifecycleEvent;

    iget-object v1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;->receiver$inlined:Lvc/j;

    invoke-interface {v1, p1}, Lvc/j;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput v2, v0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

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

###### Class com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1.AnonymousClass2.AnonymousClass1 (com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2$1)
.class public final Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2"
    f = "OrientationRepository.kt"
    l = {
        0xdf
    }
    m = "emit"
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->label:I

    iget-object p1, p0, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2$1;->this$0:Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/unity3d/ads/core/data/repository/OrientationRepository$invoke$$inlined$map$1$2;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
