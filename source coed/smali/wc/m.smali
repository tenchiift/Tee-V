###### Class wc.m (wc.m)
.class public Lwc/m;
.super Lag/w;


# direct methods
.method public static varargs y([Ljava/lang/Object;)Lwc/h;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    array-length v0, p0

    if-nez v0, :cond_6

    sget-object p0, Lwc/e;->a:Lwc/e;

    return-object p0

    :cond_6
    new-instance v0, Ldc/j;

    invoke-direct {v0, p0}, Ldc/j;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method
