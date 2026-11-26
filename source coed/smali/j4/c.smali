###### Class j4.c (j4.c)
.class public final Lj4/c;
.super Lj4/d;


# direct methods
.method public static a(ILb5/m;)Ljava/io/Serializable;
    .registers 6

    if-eqz p0, :cond_76

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_6a

    const/4 v1, 0x2

    if-eq p0, v1, :cond_65

    const/4 v2, 0x3

    if-eq p0, v2, :cond_4b

    const/16 v2, 0x8

    if-eq p0, v2, :cond_46

    const/16 v2, 0xa

    if-eq p0, v2, :cond_2c

    const/16 v0, 0xb

    if-eq p0, v0, :cond_1a

    const/4 p0, 0x0

    return-object p0

    :cond_1a
    new-instance p0, Ljava/util/Date;

    invoke-virtual {p1}, Lb5/m;->j()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    double-to-long v2, v2

    invoke-direct {p0, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, v1}, Lb5/m;->x(I)V

    return-object p0

    :cond_2c
    invoke-virtual {p1}, Lb5/m;->q()I

    move-result p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(I)V

    :goto_35
    if-ge v0, p0, :cond_45

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v2

    invoke-static {v2, p1}, Lj4/c;->a(ILb5/m;)Ljava/io/Serializable;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_45
    return-object v1

    :cond_46
    invoke-static {p1}, Lj4/c;->b(Lb5/m;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0

    :cond_4b
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    :goto_50
    invoke-static {p1}, Lj4/c;->c(Lb5/m;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_5d

    return-object p0

    :cond_5d
    invoke-static {v1, p1}, Lj4/c;->a(ILb5/m;)Ljava/io/Serializable;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_50

    :cond_65
    invoke-static {p1}, Lj4/c;->c(Lb5/m;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6a
    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    if-ne p0, v1, :cond_71

    const/4 v0, 0x1

    :cond_71
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_76
    invoke-virtual {p1}, Lb5/m;->j()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lb5/m;)Ljava/util/HashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lb5/m;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lb5/m;->q()I

    move-result v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_1e

    invoke-static {p0}, Lj4/c;->c(Lb5/m;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v4

    invoke-static {v4, p0}, Lj4/c;->a(ILb5/m;)Ljava/io/Serializable;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1e
    return-object v1
.end method

.method public static c(Lb5/m;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lb5/m;->s()I

    move-result v0

    iget v1, p0, Lb5/m;->b:I

    invoke-virtual {p0, v0}, Lb5/m;->x(I)V

    new-instance v2, Ljava/lang/String;

    iget-object p0, p0, Lb5/m;->a:[B

    invoke-direct {v2, p0, v1, v0}, Ljava/lang/String;-><init>([BII)V

    return-object v2
.end method
