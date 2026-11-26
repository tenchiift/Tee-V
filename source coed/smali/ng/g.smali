###### Class ng.g (ng.g)
.class public final Lng/g;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lng/f;)J
    .registers 5

    if-nez p0, :cond_5

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_5
    sget-object v0, Lkg/g3;->o3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    int-to-long v0, v1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iget p0, p0, Lng/f;->a:I

    int-to-long v2, p0

    mul-long v0, v0, v2

    return-wide v0
.end method
