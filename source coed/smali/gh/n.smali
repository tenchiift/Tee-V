###### Class gh.n (gh.n)
.class public final Lgh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lgh/l;

.field public final synthetic b:Lag/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/y<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lng/e;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgh/l;Lag/y;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgh/l;",
            "Lag/y<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lng/e;",
            ">;>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/n;->a:Lgh/l;

    iput-object p2, p0, Lgh/n;->b:Lag/y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    check-cast p1, Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v0, 0x1

    if-ltz v0, :cond_46

    check-cast v1, Log/a0$a;

    if-lez v0, :cond_37

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v4, v4, v6

    double-to-long v4, v4

    int-to-double v8, v0

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double v8, v8, v10

    mul-double v8, v8, v6

    double-to-long v6, v8

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    :cond_37
    iget-object v0, p0, Lgh/n;->a:Lgh/l;

    invoke-virtual {v0, v1}, Lgh/l;->b(Log/a0$a;)Lcc/j;

    move-result-object v0

    if-eqz v0, :cond_44

    iget-object v1, p0, Lgh/n;->b:Lag/y;

    invoke-virtual {v1, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_44
    move v0, v3

    goto :goto_9

    :cond_46
    invoke-static {}, Ldc/l;->N()V

    throw v2

    :cond_4a
    return-object v2
.end method
