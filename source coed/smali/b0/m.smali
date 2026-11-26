###### Class b0.m (b0.m)
.class public final Lb0/m;
.super Ljava/lang/Object;


# instance fields
.field public a:Lb0/p;

.field public b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb0/p;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static a(Lb0/f;J)J
    .registers 12

    iget-object v0, p0, Lb0/f;->d:Lb0/p;

    iget-object v1, p0, Lb0/f;->k:Ljava/util/ArrayList;

    instance-of v2, v0, Lb0/k;

    if-eqz v2, :cond_9

    return-wide p1

    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move-wide v4, p1

    :goto_f
    if-ge v3, v2, :cond_31

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lb0/d;

    instance-of v7, v6, Lb0/f;

    if-eqz v7, :cond_2e

    check-cast v6, Lb0/f;

    iget-object v7, v6, Lb0/f;->d:Lb0/p;

    if-ne v7, v0, :cond_22

    goto :goto_2e

    :cond_22
    iget v7, v6, Lb0/f;->f:I

    int-to-long v7, v7

    add-long/2addr v7, p1

    invoke-static {v6, v7, v8}, Lb0/m;->a(Lb0/f;J)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_31
    iget-object v1, v0, Lb0/p;->i:Lb0/f;

    iget-object v2, v0, Lb0/p;->h:Lb0/f;

    if-ne p0, v1, :cond_4d

    invoke-virtual {v0}, Lb0/p;->j()J

    move-result-wide v0

    sub-long/2addr p1, v0

    invoke-static {v2, p1, p2}, Lb0/m;->a(Lb0/f;J)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iget p0, v2, Lb0/f;->f:I

    int-to-long v2, p0

    sub-long/2addr p1, v2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_4d
    return-wide v4
.end method

.method public static b(Lb0/f;J)J
    .registers 12

    iget-object v0, p0, Lb0/f;->d:Lb0/p;

    iget-object v1, p0, Lb0/f;->k:Ljava/util/ArrayList;

    instance-of v2, v0, Lb0/k;

    if-eqz v2, :cond_9

    return-wide p1

    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move-wide v4, p1

    :goto_f
    if-ge v3, v2, :cond_31

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lb0/d;

    instance-of v7, v6, Lb0/f;

    if-eqz v7, :cond_2e

    check-cast v6, Lb0/f;

    iget-object v7, v6, Lb0/f;->d:Lb0/p;

    if-ne v7, v0, :cond_22

    goto :goto_2e

    :cond_22
    iget v7, v6, Lb0/f;->f:I

    int-to-long v7, v7

    add-long/2addr v7, p1

    invoke-static {v6, v7, v8}, Lb0/m;->b(Lb0/f;J)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_31
    iget-object v1, v0, Lb0/p;->h:Lb0/f;

    iget-object v2, v0, Lb0/p;->i:Lb0/f;

    if-ne p0, v1, :cond_4d

    invoke-virtual {v0}, Lb0/p;->j()J

    move-result-wide v0

    add-long/2addr v0, p1

    invoke-static {v2, v0, v1}, Lb0/m;->b(Lb0/f;J)J

    move-result-wide p0

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    iget p2, v2, Lb0/f;->f:I

    int-to-long v2, p2

    sub-long/2addr v0, v2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_4d
    return-wide v4
.end method
