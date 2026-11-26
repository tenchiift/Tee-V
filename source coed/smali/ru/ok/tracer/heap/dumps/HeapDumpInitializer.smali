###### Class ru.ok.tracer.heap.dumps.HeapDumpInitializer (ru.ok.tracer.heap.dumps.HeapDumpInitializer)
.class public final Lru/ok/tracer/heap/dumps/HeapDumpInitializer;
.super Ljava/lang/Object;

# interfaces
.implements Lrf/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Landroid/content/Context;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lcom/applovin/impl/sdk/z;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lcom/applovin/impl/sdk/z;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Ltf/h;->a(Ljava/lang/Runnable;)V

    sget-object p1, Lnf/d;->a:Lnf/d;

    return-object p1
.end method

.method public final dependencies()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lrf/a<",
            "*>;>;>;"
        }
    .end annotation

    const-class v0, Lru/ok/tracer/TracerInitializer;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
