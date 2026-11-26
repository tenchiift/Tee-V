###### Class dc.e (dc.e)
.class public abstract Ldc/e;
.super Ljava/util/AbstractCollection;

# interfaces
.implements Ljava/util/Collection;
.implements Lqc/b;


# virtual methods
.method public final size()I
    .registers 2

    move-object v0, p0

    check-cast v0, Lec/f;

    iget-object v0, v0, Lec/f;->a:Lec/c;

    iget v0, v0, Lec/c;->i:I

    return v0
.end method
