###### Class o5.c (o5.c)
.class public final Lo5/c;
.super Lo5/d;


# instance fields
.field public b:J

.field public c:[J

.field public d:[J


# direct methods
.method public static a(ILd7/x;)Ljava/io/Serializable;
    .registers 6

    if-eqz p0, :cond_7a

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_6e

    const/4 v1, 0x2

    if-eq p0, v1, :cond_69

    const/4 v2, 0x3

    if-eq p0, v2, :cond_4d

    const/16 v2, 0x8

    if-eq p0, v2, :cond_48

    const/16 v2, 0xa

    if-eq p0, v2, :cond_2c

    const/16 v0, 0xb

    if-eq p0, v0, :cond_1a

    const/4 p0, 0x0

    return-object p0

    :cond_1a
    new-instance p0, Ljava/util/Date;

    invoke-virtual {p1}, Ld7/x;->k()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    double-to-long v2, v2

    invoke-direct {p0, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, v1}, Ld7/x;->B(I)V

    return-object p0

    :cond_2c
    invoke-virtual {p1}, Ld7/x;->t()I

    move-result p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(I)V

    :goto_35
    if-ge v0, p0, :cond_47

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v2

    invoke-static {v2, p1}, Lo5/c;->a(ILd7/x;)Ljava/io/Serializable;

    move-result-object v2

    if-eqz v2, :cond_44

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_47
    return-object v1

    :cond_48
    invoke-static {p1}, Lo5/c;->b(Ld7/x;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0

    :cond_4d
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    :cond_52
    :goto_52
    invoke-static {p1}, Lo5/c;->c(Ld7/x;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_5f

    return-object p0

    :cond_5f
    invoke-static {v1, p1}, Lo5/c;->a(ILd7/x;)Ljava/io/Serializable;

    move-result-object v1

    if-eqz v1, :cond_52

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    :cond_69
    invoke-static {p1}, Lo5/c;->c(Ld7/x;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6e
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    if-ne p0, v1, :cond_75

    const/4 v0, 0x1

    :cond_75
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_7a
    invoke-virtual {p1}, Ld7/x;->k()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ld7/x;)Ljava/util/HashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld7/x;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Ld7/x;->t()I

    move-result v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_20

    invoke-static {p0}, Lo5/c;->c(Ld7/x;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v4

    invoke-static {v4, p0}, Lo5/c;->a(ILd7/x;)Ljava/io/Serializable;

    move-result-object v4

    if-eqz v4, :cond_1d

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_20
    return-object v1
.end method

.method public static c(Ld7/x;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Ld7/x;->v()I

    move-result v0

    iget v1, p0, Ld7/x;->b:I

    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    new-instance v2, Ljava/lang/String;

    iget-object p0, p0, Ld7/x;->a:[B

    invoke-direct {v2, p0, v1, v0}, Ljava/lang/String;-><init>([BII)V

    return-object v2
.end method
