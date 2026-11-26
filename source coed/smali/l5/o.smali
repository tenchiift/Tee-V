###### Class l5.o (l5.o)
.class public final Ll5/o;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# instance fields
.field public final a:Ll5/p;

.field public final b:J


# direct methods
.method public constructor <init>(Ll5/p;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/o;->a:Ll5/p;

    iput-wide p2, p0, Ll5/o;->b:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-object v0, p0, Ll5/o;->a:Ll5/p;

    invoke-virtual {v0}, Ll5/p;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 16

    iget-object v0, p0, Ll5/o;->a:Ll5/p;

    iget-object v1, v0, Ll5/p;->k:Ll5/p$a;

    invoke-static {v1}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v1, v0, Ll5/p;->k:Ll5/p$a;

    iget-object v2, v1, Ll5/p$a;->a:[J

    iget-object v1, v1, Ll5/p$a;->b:[J

    iget v3, v0, Ll5/p;->e:I

    int-to-long v3, v3

    mul-long v3, v3, p1

    const-wide/32 v5, 0xf4240

    div-long v7, v3, v5

    iget-wide v3, v0, Ll5/p;->j:J

    const-wide/16 v9, 0x1

    sub-long v11, v3, v9

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Ld7/j0;->l(JJJ)J

    move-result-wide v3

    const/4 v7, 0x0

    invoke-static {v2, v3, v4, v7}, Ld7/j0;->f([JJZ)I

    move-result v3

    const-wide/16 v7, 0x0

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2f

    move-wide v9, v7

    goto :goto_31

    :cond_2f
    aget-wide v9, v2, v3

    :goto_31
    if-ne v3, v4, :cond_34

    goto :goto_36

    :cond_34
    aget-wide v7, v1, v3

    :goto_36
    mul-long v9, v9, v5

    iget v0, v0, Ll5/p;->e:I

    int-to-long v11, v0

    div-long/2addr v9, v11

    iget-wide v11, p0, Ll5/o;->b:J

    add-long/2addr v7, v11

    new-instance v4, Ll5/v;

    invoke-direct {v4, v9, v10, v7, v8}, Ll5/v;-><init>(JJ)V

    cmp-long v7, v9, p1

    if-eqz v7, :cond_64

    array-length p1, v2

    add-int/lit8 p1, p1, -0x1

    if-ne v3, p1, :cond_4e

    goto :goto_64

    :cond_4e
    add-int/lit8 v3, v3, 0x1

    aget-wide p1, v2, v3

    aget-wide v2, v1, v3

    mul-long p1, p1, v5

    int-to-long v0, v0

    div-long/2addr p1, v0

    add-long/2addr v11, v2

    new-instance v0, Ll5/v;

    invoke-direct {v0, p1, p2, v11, v12}, Ll5/v;-><init>(JJ)V

    new-instance p1, Ll5/u$a;

    invoke-direct {p1, v4, v0}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1

    :cond_64
    :goto_64
    new-instance p1, Ll5/u$a;

    invoke-direct {p1, v4, v4}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1
.end method
