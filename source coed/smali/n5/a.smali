###### Class n5.a (n5.a)
.class public final Ln5/a;
.super Ll5/a;

###### Class n5.a.C0285a (n5.a$a)
.class public final Ln5/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/a$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll5/p;

.field public final b:I

.field public final c:Ll5/m$a;


# direct methods
.method public constructor <init>(Ll5/p;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln5/a$a;->a:Ll5/p;

    iput p2, p0, Ln5/a$a;->b:I

    new-instance p1, Ll5/m$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln5/a$a;->c:Ll5/m$a;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;J)Ll5/a$e;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface/range {p1 .. p1}, Ll5/i;->getPosition()J

    move-result-wide v4

    invoke-virtual/range {p0 .. p1}, Ln5/a$a;->c(Ll5/i;)J

    move-result-wide v2

    invoke-interface/range {p1 .. p1}, Ll5/i;->i()J

    move-result-wide v10

    move-object/from16 v12, p0

    iget-object v0, v12, Ln5/a$a;->a:Ll5/p;

    iget v0, v0, Ll5/p;->c:I

    const/4 v1, 0x6

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Ll5/i;->k(I)V

    invoke-virtual/range {p0 .. p1}, Ln5/a$a;->c(Ll5/i;)J

    move-result-wide v15

    invoke-interface {v1}, Ll5/i;->i()J

    move-result-wide v17

    cmp-long v0, v2, p2

    if-gtz v0, :cond_38

    cmp-long v0, v15, p2

    if-lez v0, :cond_38

    new-instance v6, Ll5/a$e;

    const/4 v7, 0x0

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v6 .. v11}, Ll5/a$e;-><init>(IJJ)V

    return-object v6

    :cond_38
    cmp-long v0, v15, p2

    if-gtz v0, :cond_43

    new-instance v13, Ll5/a$e;

    const/4 v14, -0x2

    invoke-direct/range {v13 .. v18}, Ll5/a$e;-><init>(IJJ)V

    return-object v13

    :cond_43
    new-instance v0, Ll5/a$e;

    const/4 v1, -0x1

    invoke-direct/range {v0 .. v5}, Ll5/a$e;-><init>(IJJ)V

    return-object v0
.end method

.method public final synthetic b()V
    .registers 1

    return-void
.end method

.method public final c(Ll5/i;)J
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v0

    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v2

    const-wide/16 v4, 0x6

    sub-long/2addr v2, v4

    iget-object v6, p0, Ln5/a$a;->c:Ll5/m$a;

    iget-object v7, p0, Ln5/a$a;->a:Ll5/p;

    cmp-long v8, v0, v2

    if-gez v8, :cond_74

    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v0

    const/4 v2, 0x2

    new-array v3, v2, [B

    const/4 v8, 0x0

    invoke-interface {p1, v8, v3, v2}, Ll5/i;->f(I[BI)V

    aget-byte v9, v3, v8

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    const/4 v10, 0x1

    aget-byte v11, v3, v10

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v9, v11

    iget v11, p0, Ln5/a$a;->b:I

    if-eq v9, v11, :cond_3b

    invoke-interface {p1}, Ll5/i;->d()V

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ll5/i;->k(I)V

    goto :goto_6e

    :cond_3b
    new-instance v9, Ld7/x;

    const/16 v12, 0x10

    invoke-direct {v9, v12}, Ld7/x;-><init>(I)V

    iget-object v12, v9, Ld7/x;->a:[B

    invoke-static {v3, v8, v12, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v9, Ld7/x;->a:[B

    :goto_49
    const/16 v12, 0xe

    if-ge v8, v12, :cond_5b

    add-int v12, v2, v8

    rsub-int/lit8 v13, v8, 0xe

    invoke-interface {p1, v12, v3, v13}, Ll5/i;->l(I[BI)I

    move-result v12

    const/4 v13, -0x1

    if-ne v12, v13, :cond_59

    goto :goto_5b

    :cond_59
    add-int/2addr v8, v12

    goto :goto_49

    :cond_5b
    :goto_5b
    invoke-virtual {v9, v8}, Ld7/x;->z(I)V

    invoke-interface {p1}, Ll5/i;->d()V

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ll5/i;->k(I)V

    invoke-static {v9, v7, v11, v6}, Ll5/m;->a(Ld7/x;Ll5/p;ILl5/m$a;)Z

    move-result v8

    :goto_6e
    if-nez v8, :cond_74

    invoke-interface {p1, v10}, Ll5/i;->k(I)V

    goto :goto_0

    :cond_74
    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v0

    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v2

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_91

    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v0

    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ll5/i;->k(I)V

    iget-wide v0, v7, Ll5/p;->j:J

    return-wide v0

    :cond_91
    iget-wide v0, v6, Ll5/m$a;->a:J

    return-wide v0
.end method
