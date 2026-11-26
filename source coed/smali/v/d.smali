###### Class v.d (v.d)
.class public final Lv/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public synthetic a:Z

.field public synthetic b:[J

.field public synthetic c:[Ljava/lang/Object;

.field public synthetic d:I


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    :goto_4
    const/16 v1, 0x20

    const/16 v2, 0x50

    if-ge v0, v1, :cond_15

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    add-int/lit8 v1, v1, -0xc

    if-gt v2, v1, :cond_12

    move v2, v1

    goto :goto_15

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_15
    :goto_15
    div-int/lit8 v2, v2, 0x8

    new-array v0, v2, [J

    iput-object v0, p0, Lv/d;->b:[J

    new-array v0, v2, [Ljava/lang/Object;

    iput-object v0, p0, Lv/d;->c:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Long;J)V
    .registers 13

    iget v0, p0, Lv/d;->d:I

    if-eqz v0, :cond_12

    iget-object v1, p0, Lv/d;->b:[J

    add-int/lit8 v2, v0, -0x1

    aget-wide v2, v1, v2

    cmp-long v1, p2, v2

    if-gtz v1, :cond_12

    invoke-virtual {p0, p1, p2, p3}, Lv/d;->g(Ljava/lang/Object;J)V

    return-void

    :cond_12
    iget-boolean v1, p0, Lv/d;->a:Z

    if-eqz v1, :cond_3c

    iget-object v1, p0, Lv/d;->b:[J

    array-length v2, v1

    if-lt v0, v2, :cond_3c

    iget-object v2, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_20
    if-ge v4, v0, :cond_38

    aget-object v6, v2, v4

    sget-object v7, Lv/e;->a:Ljava/lang/Object;

    if-eq v6, v7, :cond_35

    if-eq v4, v5, :cond_33

    aget-wide v7, v1, v4

    aput-wide v7, v1, v5

    aput-object v6, v2, v5

    const/4 v6, 0x0

    aput-object v6, v2, v4

    :cond_33
    add-int/lit8 v5, v5, 0x1

    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    :cond_38
    iput-boolean v3, p0, Lv/d;->a:Z

    iput v5, p0, Lv/d;->d:I

    :cond_3c
    iget v0, p0, Lv/d;->d:I

    iget-object v1, p0, Lv/d;->b:[J

    array-length v1, v1

    const/4 v2, 0x1

    if-lt v0, v1, :cond_6a

    add-int/lit8 v1, v0, 0x1

    mul-int/lit8 v1, v1, 0x8

    const/4 v3, 0x4

    :goto_49
    const/16 v4, 0x20

    if-ge v3, v4, :cond_58

    shl-int v4, v2, v3

    add-int/lit8 v4, v4, -0xc

    if-gt v1, v4, :cond_55

    move v1, v4

    goto :goto_58

    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    :cond_58
    :goto_58
    div-int/lit8 v1, v1, 0x8

    iget-object v3, p0, Lv/d;->b:[J

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    iput-object v3, p0, Lv/d;->b:[J

    iget-object v3, p0, Lv/d;->c:[Ljava/lang/Object;

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lv/d;->c:[Ljava/lang/Object;

    :cond_6a
    iget-object v1, p0, Lv/d;->b:[J

    aput-wide p2, v1, v0

    iget-object p2, p0, Lv/d;->c:[Ljava/lang/Object;

    aput-object p1, p2, v0

    add-int/2addr v0, v2

    iput v0, p0, Lv/d;->d:I

    return-void
.end method

.method public final b()V
    .registers 6

    iget v0, p0, Lv/d;->d:I

    iget-object v1, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_e

    const/4 v4, 0x0

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_e
    iput v2, p0, Lv/d;->d:I

    iput-boolean v2, p0, Lv/d;->a:Z

    return-void
.end method

.method public final c()Lv/d;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv/d<",
            "TE;>;"
        }
    .end annotation

    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/d;

    iget-object v1, p0, Lv/d;->b:[J

    invoke-virtual {v1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    iput-object v1, v0, Lv/d;->b:[J

    iget-object v1, p0, Lv/d;->c:[Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    iput-object v1, v0, Lv/d;->c:[Ljava/lang/Object;

    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lv/d;->c()Lv/d;

    move-result-object v0

    return-object v0
.end method

.method public final d(J)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TE;"
        }
    .end annotation

    iget-object v0, p0, Lv/d;->b:[J

    iget v1, p0, Lv/d;->d:I

    invoke-static {v0, v1, p1, p2}, Lw/a;->b([JIJ)I

    move-result p1

    if-ltz p1, :cond_14

    iget-object p2, p0, Lv/d;->c:[Ljava/lang/Object;

    aget-object p1, p2, p1

    sget-object p2, Lv/e;->a:Ljava/lang/Object;

    if-ne p1, p2, :cond_13

    goto :goto_14

    :cond_13
    return-object p1

    :cond_14
    :goto_14
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e(J)Ljava/lang/Object;
    .registers 6

    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lv/d;->b:[J

    iget v2, p0, Lv/d;->d:I

    invoke-static {v1, v2, p1, p2}, Lw/a;->b([JIJ)I

    move-result p1

    if-ltz p1, :cond_1a

    iget-object p2, p0, Lv/d;->c:[Ljava/lang/Object;

    aget-object p1, p2, p1

    sget-object p2, Lv/e;->a:Ljava/lang/Object;

    if-ne p1, p2, :cond_19

    goto :goto_1a

    :cond_19
    return-object p1

    :cond_1a
    :goto_1a
    return-object v0
.end method

.method public final f(I)J
    .registers 12

    const/4 v0, 0x0

    if-ltz p1, :cond_32

    iget v1, p0, Lv/d;->d:I

    if-ge p1, v1, :cond_32

    iget-boolean v2, p0, Lv/d;->a:Z

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lv/d;->b:[J

    iget-object v3, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_12
    if-ge v5, v1, :cond_29

    aget-object v7, v3, v5

    sget-object v8, Lv/e;->a:Ljava/lang/Object;

    if-eq v7, v8, :cond_26

    if-eq v5, v6, :cond_24

    aget-wide v8, v2, v5

    aput-wide v8, v2, v6

    aput-object v7, v3, v6

    aput-object v0, v3, v5

    :cond_24
    add-int/lit8 v6, v6, 0x1

    :cond_26
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_29
    iput-boolean v4, p0, Lv/d;->a:Z

    iput v6, p0, Lv/d;->d:I

    :cond_2d
    iget-object v0, p0, Lv/d;->b:[J

    aget-wide v1, v0, p1

    return-wide v1

    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected index to be within 0..size()-1, but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljd/a;->h(Ljava/lang/String;)V

    throw v0
.end method

.method public final g(Ljava/lang/Object;J)V
    .registers 14

    iget-object v0, p0, Lv/d;->b:[J

    iget v1, p0, Lv/d;->d:I

    invoke-static {v0, v1, p2, p3}, Lw/a;->b([JIJ)I

    move-result v0

    if-ltz v0, :cond_f

    iget-object p2, p0, Lv/d;->c:[Ljava/lang/Object;

    aput-object p1, p2, v0

    return-void

    :cond_f
    not-int v0, v0

    iget v1, p0, Lv/d;->d:I

    sget-object v2, Lv/e;->a:Ljava/lang/Object;

    if-ge v0, v1, :cond_23

    iget-object v3, p0, Lv/d;->c:[Ljava/lang/Object;

    aget-object v4, v3, v0

    if-ne v4, v2, :cond_23

    iget-object v1, p0, Lv/d;->b:[J

    aput-wide p2, v1, v0

    aput-object p1, v3, v0

    return-void

    :cond_23
    iget-boolean v3, p0, Lv/d;->a:Z

    if-eqz v3, :cond_52

    iget-object v3, p0, Lv/d;->b:[J

    array-length v4, v3

    if-lt v1, v4, :cond_52

    iget-object v0, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_31
    if-ge v5, v1, :cond_47

    aget-object v7, v0, v5

    if-eq v7, v2, :cond_44

    if-eq v5, v6, :cond_42

    aget-wide v8, v3, v5

    aput-wide v8, v3, v6

    aput-object v7, v0, v6

    const/4 v7, 0x0

    aput-object v7, v0, v5

    :cond_42
    add-int/lit8 v6, v6, 0x1

    :cond_44
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    :cond_47
    iput-boolean v4, p0, Lv/d;->a:Z

    iput v6, p0, Lv/d;->d:I

    iget-object v0, p0, Lv/d;->b:[J

    invoke-static {v0, v6, p2, p3}, Lw/a;->b([JIJ)I

    move-result v0

    not-int v0, v0

    :cond_52
    iget v1, p0, Lv/d;->d:I

    iget-object v2, p0, Lv/d;->b:[J

    array-length v2, v2

    const/4 v3, 0x1

    if-lt v1, v2, :cond_7f

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x8

    const/4 v2, 0x4

    :goto_5e
    const/16 v4, 0x20

    if-ge v2, v4, :cond_6d

    shl-int v4, v3, v2

    add-int/lit8 v4, v4, -0xc

    if-gt v1, v4, :cond_6a

    move v1, v4

    goto :goto_6d

    :cond_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    :cond_6d
    :goto_6d
    div-int/lit8 v1, v1, 0x8

    iget-object v2, p0, Lv/d;->b:[J

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    iput-object v2, p0, Lv/d;->b:[J

    iget-object v2, p0, Lv/d;->c:[Ljava/lang/Object;

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lv/d;->c:[Ljava/lang/Object;

    :cond_7f
    iget v1, p0, Lv/d;->d:I

    sub-int/2addr v1, v0

    if-eqz v1, :cond_92

    iget-object v2, p0, Lv/d;->b:[J

    add-int/lit8 v4, v0, 0x1

    invoke-static {v2, v0, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lv/d;->c:[Ljava/lang/Object;

    iget v2, p0, Lv/d;->d:I

    invoke-static {v4, v0, v2, v1, v1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_92
    iget-object v1, p0, Lv/d;->b:[J

    aput-wide p2, v1, v0

    iget-object p2, p0, Lv/d;->c:[Ljava/lang/Object;

    aput-object p1, p2, v0

    iget p1, p0, Lv/d;->d:I

    add-int/2addr p1, v3

    iput p1, p0, Lv/d;->d:I

    return-void
.end method

.method public final h()I
    .registers 10

    iget-boolean v0, p0, Lv/d;->a:Z

    if-eqz v0, :cond_29

    iget v0, p0, Lv/d;->d:I

    iget-object v1, p0, Lv/d;->b:[J

    iget-object v2, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_d
    if-ge v4, v0, :cond_25

    aget-object v6, v2, v4

    sget-object v7, Lv/e;->a:Ljava/lang/Object;

    if-eq v6, v7, :cond_22

    if-eq v4, v5, :cond_20

    aget-wide v7, v1, v4

    aput-wide v7, v1, v5

    aput-object v6, v2, v5

    const/4 v6, 0x0

    aput-object v6, v2, v4

    :cond_20
    add-int/lit8 v5, v5, 0x1

    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_25
    iput-boolean v3, p0, Lv/d;->a:Z

    iput v5, p0, Lv/d;->d:I

    :cond_29
    iget v0, p0, Lv/d;->d:I

    return v0
.end method

.method public final i(I)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_32

    iget v1, p0, Lv/d;->d:I

    if-ge p1, v1, :cond_32

    iget-boolean v2, p0, Lv/d;->a:Z

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lv/d;->b:[J

    iget-object v3, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_12
    if-ge v5, v1, :cond_29

    aget-object v7, v3, v5

    sget-object v8, Lv/e;->a:Ljava/lang/Object;

    if-eq v7, v8, :cond_26

    if-eq v5, v6, :cond_24

    aget-wide v8, v2, v5

    aput-wide v8, v2, v6

    aput-object v7, v3, v6

    aput-object v0, v3, v5

    :cond_24
    add-int/lit8 v6, v6, 0x1

    :cond_26
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_29
    iput-boolean v4, p0, Lv/d;->a:Z

    iput v6, p0, Lv/d;->d:I

    :cond_2d
    iget-object v0, p0, Lv/d;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1

    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected index to be within 0..size()-1, but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljd/a;->h(Ljava/lang/String;)V

    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Lv/d;->h()I

    move-result v0

    if-gtz v0, :cond_9

    const-string v0, "{}"

    return-object v0

    :cond_9
    iget v0, p0, Lv/d;->d:I

    mul-int/lit8 v0, v0, 0x1c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v0, 0x7b

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lv/d;->d:I

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v0, :cond_41

    if-lez v2, :cond_23

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    invoke-virtual {p0, v2}, Lv/d;->f(I)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Lv/d;->i(I)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_39

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3e

    :cond_39
    const-string v3, "(this Map)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_41
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
