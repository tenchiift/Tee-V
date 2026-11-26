###### Class q9.e0 (q9.e0)
.class public abstract Lq9/e0;
.super Ljava/util/AbstractMap;


# instance fields
.field public transient a:Lq9/e$a$a;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient b:Lq9/d0;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field


# virtual methods
.method public final entrySet()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/e0;->a:Lq9/e$a$a;

    if-nez v0, :cond_f

    move-object v0, p0

    check-cast v0, Lq9/e$a;

    new-instance v1, Lq9/e$a$a;

    invoke-direct {v1, v0}, Lq9/e$a$a;-><init>(Lq9/e$a;)V

    iput-object v1, p0, Lq9/e0;->a:Lq9/e$a$a;

    return-object v1

    :cond_f
    return-object v0
.end method

.method public final values()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/e0;->b:Lq9/d0;

    if-nez v0, :cond_b

    new-instance v0, Lq9/d0;

    invoke-direct {v0, p0}, Lq9/d0;-><init>(Lq9/e0;)V

    iput-object v0, p0, Lq9/e0;->b:Lq9/d0;

    :cond_b
    return-object v0
.end method
