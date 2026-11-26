###### Class c7.e (c7.e)
.class public abstract Lc7/e;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;


# instance fields
.field public final a:Z

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc7/c0;",
            ">;"
        }
    .end annotation
.end field

.field public c:I

.field public d:Lc7/l;


# direct methods
.method public constructor <init>(Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lc7/e;->a:Z

    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lc7/e;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public c()Ljava/util/Map;
    .registers 2

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc7/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p1, p0, Lc7/e;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lc7/e;->c:I

    :cond_14
    return-void
.end method

.method public final q(I)V
    .registers 6

    iget-object v0, p0, Lc7/e;->d:Lc7/l;

    sget v1, Ld7/j0;->a:I

    const/4 v1, 0x0

    :goto_5
    iget v2, p0, Lc7/e;->c:I

    if-ge v1, v2, :cond_19

    iget-object v2, p0, Lc7/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc7/c0;

    iget-boolean v3, p0, Lc7/e;->a:Z

    invoke-interface {v2, v0, v3, p1}, Lc7/c0;->e(Lc7/l;ZI)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_19
    return-void
.end method

.method public final r()V
    .registers 5

    iget-object v0, p0, Lc7/e;->d:Lc7/l;

    sget v1, Ld7/j0;->a:I

    const/4 v1, 0x0

    :goto_5
    iget v2, p0, Lc7/e;->c:I

    if-ge v1, v2, :cond_19

    iget-object v2, p0, Lc7/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc7/c0;

    iget-boolean v3, p0, Lc7/e;->a:Z

    invoke-interface {v2, v0, v3}, Lc7/c0;->d(Lc7/l;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_19
    const/4 v0, 0x0

    iput-object v0, p0, Lc7/e;->d:Lc7/l;

    return-void
.end method

.method public final s(Lc7/l;)V
    .registers 3

    const/4 p1, 0x0

    :goto_1
    iget v0, p0, Lc7/e;->c:I

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Lc7/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc7/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method public final t(Lc7/l;)V
    .registers 5

    iput-object p1, p0, Lc7/e;->d:Lc7/l;

    const/4 v0, 0x0

    :goto_3
    iget v1, p0, Lc7/e;->c:I

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lc7/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc7/c0;

    iget-boolean v2, p0, Lc7/e;->a:Z

    invoke-interface {v1, p0, p1, v2}, Lc7/c0;->b(Lc7/e;Lc7/l;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_17
    return-void
.end method
