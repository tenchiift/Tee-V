###### Class a3.e (a3.e)
.class public final La3/e;
.super Lvd/l;


# instance fields
.field public final b:Lvd/l;


# direct methods
.method public constructor <init>(Lvd/l;)V
    .registers 2

    invoke-direct {p0}, Lvd/l;-><init>()V

    iput-object p1, p0, La3/e;->b:Lvd/l;

    return-void
.end method


# virtual methods
.method public final a(Lvd/z;)Lvd/g0;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->a(Lvd/z;)Lvd/g0;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lvd/z;Lvd/z;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1, p2}, Lvd/l;->b(Lvd/z;Lvd/z;)V

    return-void
.end method

.method public final c(Lvd/z;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->c(Lvd/z;)V

    return-void
.end method

.method public final d(Lvd/z;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->d(Lvd/z;)V

    return-void
.end method

.method public final f(Lvd/z;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->f(Lvd/z;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvd/z;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_21
    invoke-static {v0}, Ldc/p;->R(Ljava/util/List;)V

    return-object v0
.end method

.method public final h(Lvd/z;)Lvd/k;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->h(Lvd/z;)Lvd/k;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object v3, p1, Lvd/k;->c:Lvd/z;

    if-nez v3, :cond_f

    return-object p1

    :cond_f
    iget-boolean v1, p1, Lvd/k;->a:Z

    iget-boolean v2, p1, Lvd/k;->b:Z

    iget-object v4, p1, Lvd/k;->d:Ljava/lang/Long;

    iget-object v5, p1, Lvd/k;->e:Ljava/lang/Long;

    iget-object v6, p1, Lvd/k;->f:Ljava/lang/Long;

    iget-object v7, p1, Lvd/k;->g:Ljava/lang/Long;

    iget-object v8, p1, Lvd/k;->h:Ljava/util/Map;

    new-instance v0, Lvd/k;

    invoke-direct/range {v0 .. v8}, Lvd/k;-><init>(ZZLvd/z;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/util/Map;)V

    return-object v0
.end method

.method public final i(Lvd/z;)Lvd/j;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->i(Lvd/z;)Lvd/j;

    move-result-object p1

    return-object p1
.end method

.method public final j(Lvd/z;)Lvd/g0;
    .registers 5

    invoke-virtual {p1}, Lvd/z;->b()Lvd/z;

    move-result-object v0

    if-eqz v0, :cond_2f

    new-instance v1, Ldc/i;

    invoke-direct {v1}, Ldc/i;-><init>()V

    :goto_b
    if-eqz v0, :cond_1b

    invoke-virtual {p0, v0}, Lvd/l;->e(Lvd/z;)Z

    move-result v2

    if-nez v2, :cond_1b

    invoke-virtual {v1, v0}, Ldc/i;->addFirst(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lvd/z;->b()Lvd/z;

    move-result-object v0

    goto :goto_b

    :cond_1b
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvd/z;

    invoke-virtual {p0, v1}, La3/e;->c(Lvd/z;)V

    goto :goto_1f

    :cond_2f
    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->j(Lvd/z;)Lvd/g0;

    move-result-object p1

    return-object p1
.end method

.method public final k(Lvd/z;)Lvd/i0;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, p1}, Lvd/l;->k(Lvd/z;)Lvd/i0;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/b0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/jvm/internal/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, La3/e;->b:Lvd/l;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
