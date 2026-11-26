###### Class v5.t (v5.t)
.class public final Lv5/t;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/d0;


# instance fields
.field public final a:Lv5/j;

.field public final b:Ld7/w;

.field public c:I

.field public d:I

.field public e:Ld7/g0;

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:I

.field public j:I

.field public k:Z

.field public l:J


# direct methods
.method public constructor <init>(Lv5/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/t;->a:Lv5/j;

    new-instance p1, Ld7/w;

    const/16 v0, 0xa

    new-array v1, v0, [B

    invoke-direct {p1, v1, v0}, Ld7/w;-><init>([BI)V

    iput-object p1, p0, Lv5/t;->b:Ld7/w;

    const/4 p1, 0x0

    iput p1, p0, Lv5/t;->c:I

    return-void
.end method


# virtual methods
.method public final a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
    .registers 4

    iput-object p1, p0, Lv5/t;->e:Ld7/g0;

    iget-object p1, p0, Lv5/t;->a:Lv5/j;

    invoke-interface {p1, p2, p3}, Lv5/j;->d(Ll5/j;Lv5/d0$c;)V

    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lv5/t;->c:I

    iput v0, p0, Lv5/t;->d:I

    iput-boolean v0, p0, Lv5/t;->h:Z

    iget-object v0, p0, Lv5/t;->a:Lv5/j;

    invoke-interface {v0}, Lv5/j;->b()V

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lv5/t;->e:Ld7/g0;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    and-int/lit8 v2, p1, 0x1

    const-string v3, "PesReader"

    iget-object v4, v0, Lv5/t;->a:Lv5/j;

    const/4 v5, -0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v2, :cond_4f

    iget v2, v0, Lv5/t;->c:I

    if-eqz v2, :cond_4b

    if-eq v2, v9, :cond_4b

    if-eq v2, v7, :cond_46

    if-ne v2, v6, :cond_40

    iget v2, v0, Lv5/t;->j:I

    if-eq v2, v5, :cond_3c

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, "Unexpected start indicator: expected "

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v0, Lv5/t;->j:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " more bytes"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    invoke-interface {v4}, Lv5/j;->e()V

    goto :goto_4b

    :cond_40
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_46
    const-string v2, "Unexpected start indicator reading extended header"

    invoke-static {v3, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4b
    :goto_4b
    iput v9, v0, Lv5/t;->c:I

    iput v8, v0, Lv5/t;->d:I

    :cond_4f
    move/from16 v2, p1

    :goto_51
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v10

    if-lez v10, :cond_1b5

    iget v10, v0, Lv5/t;->c:I

    if-eqz v10, :cond_1aa

    iget-object v11, v0, Lv5/t;->b:Ld7/w;

    if-eq v10, v9, :cond_133

    if-eq v10, v7, :cond_95

    if-ne v10, v6, :cond_8f

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v10

    iget v11, v0, Lv5/t;->j:I

    if-ne v11, v5, :cond_6d

    const/4 v11, 0x0

    goto :goto_6f

    :cond_6d
    sub-int v11, v10, v11

    :goto_6f
    if-lez v11, :cond_78

    sub-int/2addr v10, v11

    iget v11, v1, Ld7/x;->b:I

    add-int/2addr v11, v10

    invoke-virtual {v1, v11}, Ld7/x;->z(I)V

    :cond_78
    invoke-interface {v4, v1}, Lv5/j;->c(Ld7/x;)V

    iget v11, v0, Lv5/t;->j:I

    if-eq v11, v5, :cond_8b

    sub-int/2addr v11, v10

    iput v11, v0, Lv5/t;->j:I

    if-nez v11, :cond_8b

    invoke-interface {v4}, Lv5/j;->e()V

    iput v9, v0, Lv5/t;->c:I

    iput v8, v0, Lv5/t;->d:I

    :cond_8b
    const/4 v7, 0x0

    :cond_8c
    const/4 v10, 0x2

    goto/16 :goto_12f

    :cond_8f
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_95
    const/16 v10, 0xa

    iget v12, v0, Lv5/t;->i:I

    invoke-static {v10, v12}, Ljava/lang/Math;->min(II)I

    move-result v10

    iget-object v12, v11, Ld7/w;->a:[B

    invoke-virtual {v0, v1, v12, v10}, Lv5/t;->d(Ld7/x;[BI)Z

    move-result v10

    if-eqz v10, :cond_8b

    const/4 v10, 0x0

    iget v12, v0, Lv5/t;->i:I

    invoke-virtual {v0, v1, v10, v12}, Lv5/t;->d(Ld7/x;[BI)Z

    move-result v10

    if-eqz v10, :cond_8b

    invoke-virtual {v11, v8}, Ld7/w;->j(I)V

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v12, v0, Lv5/t;->l:J

    iget-boolean v10, v0, Lv5/t;->f:Z

    const/4 v12, 0x4

    if-eqz v10, :cond_11d

    invoke-virtual {v11, v12}, Ld7/w;->l(I)V

    invoke-virtual {v11, v6}, Ld7/w;->f(I)I

    move-result v10

    int-to-long v13, v10

    const/16 v10, 0x1e

    shl-long/2addr v13, v10

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    const/16 v15, 0xf

    invoke-virtual {v11, v15}, Ld7/w;->f(I)I

    move-result v16

    const/16 p1, 0x1e

    shl-int/lit8 v10, v16, 0xf

    int-to-long v7, v10

    or-long/2addr v7, v13

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    invoke-virtual {v11, v15}, Ld7/w;->f(I)I

    move-result v10

    int-to-long v13, v10

    or-long/2addr v7, v13

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    iget-boolean v10, v0, Lv5/t;->h:Z

    if-nez v10, :cond_115

    iget-boolean v10, v0, Lv5/t;->g:Z

    if-eqz v10, :cond_115

    invoke-virtual {v11, v12}, Ld7/w;->l(I)V

    invoke-virtual {v11, v6}, Ld7/w;->f(I)I

    move-result v10

    int-to-long v13, v10

    shl-long v13, v13, p1

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    invoke-virtual {v11, v15}, Ld7/w;->f(I)I

    move-result v10

    shl-int/2addr v10, v15

    move-wide/from16 v17, v13

    int-to-long v12, v10

    or-long v12, v17, v12

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    invoke-virtual {v11, v15}, Ld7/w;->f(I)I

    move-result v10

    int-to-long v14, v10

    or-long/2addr v12, v14

    invoke-virtual {v11, v9}, Ld7/w;->l(I)V

    iget-object v10, v0, Lv5/t;->e:Ld7/g0;

    invoke-virtual {v10, v12, v13}, Ld7/g0;->b(J)J

    iput-boolean v9, v0, Lv5/t;->h:Z

    :cond_115
    iget-object v10, v0, Lv5/t;->e:Ld7/g0;

    invoke-virtual {v10, v7, v8}, Ld7/g0;->b(J)J

    move-result-wide v7

    iput-wide v7, v0, Lv5/t;->l:J

    :cond_11d
    iget-boolean v7, v0, Lv5/t;->k:Z

    if-eqz v7, :cond_123

    const/4 v12, 0x4

    goto :goto_124

    :cond_123
    const/4 v12, 0x0

    :goto_124
    or-int/2addr v2, v12

    iget-wide v7, v0, Lv5/t;->l:J

    invoke-interface {v4, v2, v7, v8}, Lv5/j;->f(IJ)V

    iput v6, v0, Lv5/t;->c:I

    const/4 v7, 0x0

    iput v7, v0, Lv5/t;->d:I

    :goto_12f
    const/4 v7, 0x2

    const/4 v8, 0x0

    goto/16 :goto_51

    :cond_133
    const/4 v7, 0x0

    iget-object v8, v11, Ld7/w;->a:[B

    const/16 v10, 0x9

    invoke-virtual {v0, v1, v8, v10}, Lv5/t;->d(Ld7/x;[BI)Z

    move-result v8

    if-eqz v8, :cond_8c

    invoke-virtual {v11, v7}, Ld7/w;->j(I)V

    const/16 v7, 0x18

    invoke-virtual {v11, v7}, Ld7/w;->f(I)I

    move-result v7

    if-eq v7, v9, :cond_153

    const-string v8, "Unexpected start code prefix: "

    invoke-static {v7, v8, v3}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    iput v5, v0, Lv5/t;->j:I

    const/4 v7, 0x0

    const/4 v10, 0x2

    goto :goto_1a4

    :cond_153
    const/16 v7, 0x8

    invoke-virtual {v11, v7}, Ld7/w;->l(I)V

    const/16 v8, 0x10

    invoke-virtual {v11, v8}, Ld7/w;->f(I)I

    move-result v8

    const/4 v10, 0x5

    invoke-virtual {v11, v10}, Ld7/w;->l(I)V

    invoke-virtual {v11}, Ld7/w;->e()Z

    move-result v10

    iput-boolean v10, v0, Lv5/t;->k:Z

    const/4 v10, 0x2

    invoke-virtual {v11, v10}, Ld7/w;->l(I)V

    invoke-virtual {v11}, Ld7/w;->e()Z

    move-result v12

    iput-boolean v12, v0, Lv5/t;->f:Z

    invoke-virtual {v11}, Ld7/w;->e()Z

    move-result v12

    iput-boolean v12, v0, Lv5/t;->g:Z

    const/4 v12, 0x6

    invoke-virtual {v11, v12}, Ld7/w;->l(I)V

    invoke-virtual {v11, v7}, Ld7/w;->f(I)I

    move-result v7

    iput v7, v0, Lv5/t;->i:I

    if-nez v8, :cond_187

    iput v5, v0, Lv5/t;->j:I

    goto :goto_1a3

    :cond_187
    add-int/lit8 v8, v8, -0x3

    sub-int/2addr v8, v7

    iput v8, v0, Lv5/t;->j:I

    if-gez v8, :cond_1a3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Found negative packet payload size: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, v0, Lv5/t;->j:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput v5, v0, Lv5/t;->j:I

    :cond_1a3
    :goto_1a3
    const/4 v7, 0x2

    :goto_1a4
    iput v7, v0, Lv5/t;->c:I

    const/4 v7, 0x0

    iput v7, v0, Lv5/t;->d:I

    goto :goto_12f

    :cond_1aa
    const/4 v7, 0x0

    const/4 v10, 0x2

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    invoke-virtual {v1, v8}, Ld7/x;->B(I)V

    goto/16 :goto_12f

    :cond_1b5
    return-void
.end method

.method public final d(Ld7/x;[BI)Z
    .registers 7

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    iget v1, p0, Lv5/t;->d:I

    sub-int v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    if-gtz v0, :cond_10

    return v1

    :cond_10
    if-nez p2, :cond_16

    invoke-virtual {p1, v0}, Ld7/x;->B(I)V

    goto :goto_1b

    :cond_16
    iget v2, p0, Lv5/t;->d:I

    invoke-virtual {p1, v2, p2, v0}, Ld7/x;->c(I[BI)V

    :goto_1b
    iget p1, p0, Lv5/t;->d:I

    add-int/2addr p1, v0

    iput p1, p0, Lv5/t;->d:I

    if-ne p1, p3, :cond_23

    return v1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method
