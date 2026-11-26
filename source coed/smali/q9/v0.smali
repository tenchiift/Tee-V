###### Class q9.v0 (q9.v0)
.class public abstract Lq9/v0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# virtual methods
.method public final remove()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
