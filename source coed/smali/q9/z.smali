###### Class q9.z (q9.z)
.class public final Lq9/z;
.super Ljava/lang/Object;


# direct methods
.method public static varargs a([Ljava/lang/Object;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)",
            "Ljava/util/ArrayList<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    array-length v0, p0

    const-string v1, "arraySize"

    invoke-static {v0, v1}, La4/b;->g(ILjava/lang/String;)V

    const-wide/16 v1, 0x5

    int-to-long v3, v0

    add-long/2addr v3, v1

    div-int/lit8 v0, v0, 0xa

    int-to-long v0, v0

    add-long/2addr v3, v0

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, v3, v0

    if-lez v2, :cond_19

    const v0, 0x7fffffff

    goto :goto_24

    :cond_19
    const-wide/32 v0, -0x80000000

    cmp-long v2, v3, v0

    if-gez v2, :cond_23

    const/high16 v0, -0x80000000

    goto :goto_24

    :cond_23
    long-to-int v0, v3

    :goto_24
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v1, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object v1
.end method
