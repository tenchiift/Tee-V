###### Class l5.s (l5.s)
.class public final Ll5/s;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# instance fields
.field public final a:[J

.field public final b:[J

.field public final c:J

.field public final d:Z


# direct methods
.method public constructor <init>(J[J[J)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p3

    array-length v1, p4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-static {v0}, Ld7/a;->b(Z)V

    array-length v0, p4

    if-lez v0, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    iput-boolean v1, p0, Ll5/s;->d:Z

    if-eqz v1, :cond_32

    aget-wide v4, p4, v2

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_32

    add-int/lit8 v1, v0, 0x1

    new-array v4, v1, [J

    iput-object v4, p0, Ll5/s;->a:[J

    new-array v1, v1, [J

    iput-object v1, p0, Ll5/s;->b:[J

    invoke-static {p3, v2, v4, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p4, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_36

    :cond_32
    iput-object p3, p0, Ll5/s;->a:[J

    iput-object p4, p0, Ll5/s;->b:[J

    :goto_36
    iput-wide p1, p0, Ll5/s;->c:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Ll5/s;->d:Z

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ll5/s;->c:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 12

    iget-boolean v0, p0, Ll5/s;->d:Z

    if-nez v0, :cond_c

    new-instance p1, Ll5/u$a;

    sget-object p2, Ll5/v;->c:Ll5/v;

    invoke-direct {p1, p2, p2}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1

    :cond_c
    iget-object v0, p0, Ll5/s;->b:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result v2

    new-instance v3, Ll5/v;

    aget-wide v4, v0, v2

    iget-object v6, p0, Ll5/s;->a:[J

    aget-wide v7, v6, v2

    invoke-direct {v3, v4, v5, v7, v8}, Ll5/v;-><init>(JJ)V

    cmp-long v7, v4, p1

    if-eqz v7, :cond_37

    array-length p1, v0

    sub-int/2addr p1, v1

    if-ne v2, p1, :cond_27

    goto :goto_37

    :cond_27
    new-instance p1, Ll5/v;

    add-int/2addr v2, v1

    aget-wide v4, v0, v2

    aget-wide v0, v6, v2

    invoke-direct {p1, v4, v5, v0, v1}, Ll5/v;-><init>(JJ)V

    new-instance p2, Ll5/u$a;

    invoke-direct {p2, v3, p1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p2

    :cond_37
    :goto_37
    new-instance p1, Ll5/u$a;

    invoke-direct {p1, v3, v3}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1
.end method
