###### Class j$.util.stream.v6 (j$.util.stream.v6)
.class public abstract Lj$/util/stream/v6;
.super Lj$/util/stream/c;

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public e:Ljava/lang/Object;

.field public f:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lj$/util/stream/c;-><init>()V

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->newArray(I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0, p1}, Lj$/util/stream/c;-><init>(I)V

    const/4 p1, 0x1

    iget v0, p0, Lj$/util/stream/c;->a:I

    shl-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lj$/util/stream/v6;->newArray(I)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public b()Ljava/lang/Object;
    .registers 6

    invoke-virtual {p0}, Lj$/util/stream/c;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    long-to-int v1, v0

    invoke-virtual {p0, v1}, Lj$/util/stream/v6;->newArray(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lj$/util/stream/v6;->f(ILjava/lang/Object;)V

    return-object v0

    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Stream size exceeds max array size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final clear()V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    aget-object v0, v0, v1

    iput-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    iput-object v0, p0, Lj$/util/stream/c;->d:[J

    :cond_e
    iput v1, p0, Lj$/util/stream/c;->b:I

    iput v1, p0, Lj$/util/stream/c;->c:I

    return-void
.end method

.method public f(ILjava/lang/Object;)V
    .registers 10

    int-to-long v0, p1

    invoke-virtual {p0}, Lj$/util/stream/c;->count()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-virtual {p0, p2}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-gtz v6, :cond_46

    cmp-long v4, v2, v0

    if-ltz v4, :cond_46

    iget v0, p0, Lj$/util/stream/c;->c:I

    const/4 v1, 0x0

    if-nez v0, :cond_20

    iget-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    iget v2, p0, Lj$/util/stream/c;->b:I

    invoke-static {v0, v1, p2, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_20
    const/4 v0, 0x0

    :goto_21
    iget v2, p0, Lj$/util/stream/c;->c:I

    if-ge v0, v2, :cond_3c

    iget-object v2, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-virtual {p0, v2}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v2, v1, p2, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-virtual {p0, v2}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_3c
    iget v0, p0, Lj$/util/stream/c;->b:I

    if-lez v0, :cond_45

    iget-object v2, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    invoke-static {v2, v1, p2, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_45
    return-void

    :cond_46
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "does not fit"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public g(Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Lj$/util/stream/c;->c:I

    if-ge v1, v2, :cond_14

    iget-object v2, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p0, v2, v0, v3, p1}, Lj$/util/stream/v6;->p(Ljava/lang/Object;IILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_14
    iget-object v1, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    iget v2, p0, Lj$/util/stream/c;->b:I

    invoke-virtual {p0, v1, v0, v2, p1}, Lj$/util/stream/v6;->p(Ljava/lang/Object;IILjava/lang/Object;)V

    return-void
.end method

.method public abstract newArray(I)Ljava/lang/Object;
.end method

.method public abstract p(Ljava/lang/Object;IILjava/lang/Object;)V
.end method

.method public abstract q(Ljava/lang/Object;)I
.end method

.method public final r(J)I
    .registers 9

    iget v0, p0, Lj$/util/stream/c;->c:I

    const/4 v1, 0x0

    if-nez v0, :cond_17

    iget v0, p0, Lj$/util/stream/c;->b:I

    int-to-long v2, v0

    cmp-long v0, p1, v2

    if-gez v0, :cond_d

    return v1

    :cond_d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    invoke-virtual {p0}, Lj$/util/stream/c;->count()J

    move-result-wide v2

    cmp-long v0, p1, v2

    if-gez v0, :cond_43

    :goto_1f
    iget v0, p0, Lj$/util/stream/c;->c:I

    if-gt v1, v0, :cond_39

    iget-object v0, p0, Lj$/util/stream/c;->d:[J

    aget-wide v2, v0, v1

    iget-object v0, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    cmp-long v0, p1, v2

    if-gez v0, :cond_36

    return v1

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_39
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_43
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final s(J)V
    .registers 14

    iget v0, p0, Lj$/util/stream/c;->c:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    goto :goto_1a

    :cond_c
    iget-object v1, p0, Lj$/util/stream/c;->d:[J

    aget-wide v2, v1, v0

    iget-object v1, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v0, v2

    :goto_1a
    cmp-long v2, p1, v0

    if-lez v2, :cond_81

    iget-object v2, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    if-nez v2, :cond_33

    invoke-virtual {p0}, Lj$/util/stream/v6;->t()[Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    const/16 v3, 0x8

    new-array v3, v3, [J

    iput-object v3, p0, Lj$/util/stream/c;->d:[J

    const/4 v3, 0x0

    iget-object v4, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    aput-object v4, v2, v3

    :cond_33
    iget v2, p0, Lj$/util/stream/c;->c:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    :goto_37
    cmp-long v4, p1, v0

    if-lez v4, :cond_81

    iget-object v4, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    array-length v5, v4

    if-lt v2, v5, :cond_51

    array-length v5, v4

    mul-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    iget-object v4, p0, Lj$/util/stream/c;->d:[J

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    iput-object v4, p0, Lj$/util/stream/c;->d:[J

    :cond_51
    iget v4, p0, Lj$/util/stream/c;->a:I

    if-eqz v2, :cond_60

    if-ne v2, v3, :cond_58

    goto :goto_60

    :cond_58
    add-int/2addr v4, v2

    sub-int/2addr v4, v3

    const/16 v5, 0x1e

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    :cond_60
    :goto_60
    shl-int v4, v3, v4

    iget-object v5, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    invoke-virtual {p0, v4}, Lj$/util/stream/v6;->newArray(I)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v5, v2

    iget-object v5, p0, Lj$/util/stream/c;->d:[J

    add-int/lit8 v6, v2, -0x1

    aget-wide v7, v5, v6

    iget-object v9, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v6, v9, v6

    invoke-virtual {p0, v6}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v6

    int-to-long v9, v6

    add-long/2addr v7, v9

    aput-wide v7, v5, v2

    int-to-long v4, v4

    add-long/2addr v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    :cond_81
    return-void
.end method

.method public abstract spliterator()Lj$/util/Spliterator;
.end method

.method public final synthetic spliterator()Ljava/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/v6;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Spliterator$Wrapper;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public abstract t()[Ljava/lang/Object;
.end method

.method public final u()V
    .registers 7

    iget v0, p0, Lj$/util/stream/c;->b:I

    iget-object v1, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    invoke-virtual {p0, v1}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v1

    if-ne v0, v1, :cond_56

    iget-object v0, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Lj$/util/stream/v6;->t()[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    const/16 v2, 0x8

    new-array v2, v2, [J

    iput-object v2, p0, Lj$/util/stream/c;->d:[J

    iget-object v2, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    aput-object v2, v0, v1

    :cond_1f
    iget v0, p0, Lj$/util/stream/c;->c:I

    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    array-length v4, v3

    if-ge v2, v4, :cond_2c

    aget-object v2, v3, v2

    if-nez v2, :cond_48

    :cond_2c
    if-nez v0, :cond_36

    iget-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    int-to-long v2, v0

    goto :goto_42

    :cond_36
    iget-object v2, p0, Lj$/util/stream/c;->d:[J

    aget-wide v4, v2, v0

    aget-object v0, v3, v0

    invoke-virtual {p0, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    int-to-long v2, v0

    add-long/2addr v2, v4

    :goto_42
    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-virtual {p0, v2, v3}, Lj$/util/stream/v6;->s(J)V

    :cond_48
    iput v1, p0, Lj$/util/stream/c;->b:I

    iget v0, p0, Lj$/util/stream/c;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj$/util/stream/c;->c:I

    iget-object v1, p0, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v0, v1, v0

    iput-object v0, p0, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    :cond_56
    return-void
.end method
