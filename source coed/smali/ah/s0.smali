###### Class ah.s0 (ah.s0)
.class public Lah/s0;
.super Ljava/lang/Object;


# static fields
.field public static a:Lfg/b;


# direct methods
.method public static final a(III)I
    .registers 4

    if-lez p2, :cond_18

    if-lt p0, p1, :cond_5

    goto :goto_1c

    :cond_5
    rem-int v0, p1, p2

    if-ltz v0, :cond_a

    goto :goto_b

    :cond_a
    add-int/2addr v0, p2

    :goto_b
    rem-int/2addr p0, p2

    if-ltz p0, :cond_f

    goto :goto_10

    :cond_f
    add-int/2addr p0, p2

    :goto_10
    sub-int/2addr v0, p0

    rem-int/2addr v0, p2

    if-ltz v0, :cond_15

    goto :goto_16

    :cond_15
    add-int/2addr v0, p2

    :goto_16
    sub-int/2addr p1, v0

    return p1

    :cond_18
    if-gez p2, :cond_31

    if-gt p0, p1, :cond_1d

    :goto_1c
    return p1

    :cond_1d
    neg-int p2, p2

    rem-int/2addr p0, p2

    if-ltz p0, :cond_22

    goto :goto_23

    :cond_22
    add-int/2addr p0, p2

    :goto_23
    rem-int v0, p1, p2

    if-ltz v0, :cond_28

    goto :goto_29

    :cond_28
    add-int/2addr v0, p2

    :goto_29
    sub-int/2addr p0, v0

    rem-int/2addr p0, p2

    if-ltz p0, :cond_2e

    goto :goto_2f

    :cond_2e
    add-int/2addr p0, p2

    :goto_2f
    add-int/2addr p0, p1

    return p0

    :cond_31
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Step is zero."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final b(Lbd/x;Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;)V
    .registers 4

    invoke-interface {p0, p1}, Lbd/x;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lbd/k$b;

    if-nez v1, :cond_d

    check-cast v0, Lcc/r;

    sget-object p0, Lcc/r;->a:Lcc/r;

    return-void

    :cond_d
    new-instance v0, Lbd/m;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lbd/m;-><init>(Lbd/x;Lcom/unity3d/ads/core/data/datasource/VolumeSettingsChange;Lgc/d;)V

    sget-object p0, Lgc/g;->a:Lgc/g;

    invoke-static {p0, v0}, Lzc/f;->c(Lgc/f;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbd/k;

    iget-object p0, p0, Lbd/k;->a:Ljava/lang/Object;

    return-void
.end method
