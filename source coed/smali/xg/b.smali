###### Class xg.b (xg.b)
.class public final Lxg/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lxg/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lxg/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Log/h0;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0, p1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final a(J)Ljava/util/ArrayList;
    .registers 13

    iget-object v0, p0, Lxg/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_7c

    :cond_a
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    :goto_13
    if-gt v3, v1, :cond_36

    sub-int v5, v1, v3

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lxg/b$a;

    iget-wide v7, v6, Lxg/b$a;->a:J

    cmp-long v9, p1, v7

    if-gez v9, :cond_29

    add-int/lit8 v1, v5, -0x1

    goto :goto_13

    :cond_29
    iget-wide v6, v6, Lxg/b$a;->b:J

    cmp-long v8, p1, v6

    if-lez v8, :cond_32

    add-int/lit8 v3, v5, 0x1

    goto :goto_13

    :cond_32
    add-int/lit8 v1, v5, -0x1

    move v4, v5

    goto :goto_13

    :cond_36
    if-ne v4, v2, :cond_39

    goto :goto_7c

    :cond_39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_3e
    if-lez v4, :cond_51

    add-int/lit8 v2, v4, -0x1

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lxg/b$a;

    iget-wide v2, v2, Lxg/b$a;->b:J

    cmp-long v5, v2, p1

    if-ltz v5, :cond_51

    add-int/lit8 v4, v4, -0x1

    goto :goto_3e

    :cond_51
    :goto_51
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    if-ge v4, v2, :cond_76

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lxg/b$a;

    iget-wide v5, v2, Lxg/b$a;->a:J

    cmp-long v3, v5, p1

    if-lez v3, :cond_64

    goto :goto_76

    :cond_64
    iget-wide v5, v2, Lxg/b$a;->b:J

    cmp-long v7, p1, v5

    if-gtz v7, :cond_73

    if-gtz v3, :cond_73

    iget-object v2, v2, Lxg/b$a;->c:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_73
    add-int/lit8 v4, v4, 0x1

    goto :goto_51

    :cond_76
    :goto_76
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7e

    :goto_7c
    const/4 p1, 0x0

    return-object p1

    :cond_7e
    return-object v1
.end method

.method public final b(Ljava/lang/String;)V
    .registers 7

    invoke-static {p1}, Lxc/n;->M(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lxg/j;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lxg/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x2

    new-array v3, v3, [Lxg/f;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lxg/f;

    invoke-interface {v2, v0}, Lxg/f;->b(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_3f

    :cond_3a
    new-instance v2, Lxg/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    :goto_3f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    :try_start_49
    new-instance p1, Lxg/a;

    invoke-direct {p1, v0}, Lxg/a;-><init>(Ljava/util/ArrayList;)V

    invoke-interface {v2, v1, p1}, Lxg/f;->a(Ljava/io/StringReader;Lxg/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_53
    .catchall {:try_start_49 .. :try_end_53} :catchall_5c

    invoke-virtual {v1}, Ljava/io/StringReader;->close()V

    iget-object p1, p0, Lxg/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :catchall_5c
    move-exception p1

    :try_start_5d
    throw p1
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5e

    :catchall_5e
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class xg.b.a (xg.b$a)
.class public final Lxg/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lxg/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JJLjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lxg/e;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lxg/b$a;->a:J

    iput-wide p3, p0, Lxg/b$a;->b:J

    iput-object p5, p0, Lxg/b$a;->c:Ljava/util/List;

    return-void
.end method
