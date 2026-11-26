###### Class t5.a (t5.a)
.class public final Lt5/a;
.super Ljava/lang/Object;

# interfaces
.implements Lt5/f;


# instance fields
.field public final a:Lt5/e;

.field public final b:J

.field public final c:J

.field public final d:Lt5/h;

.field public e:I

.field public f:J

.field public g:J

.field public h:J

.field public i:J

.field public j:J

.field public k:J

.field public l:J


# direct methods
.method public constructor <init>(Lt5/h;JJJJZ)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p2, v0

    if-ltz v3, :cond_10

    cmp-long v0, p4, p2

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput-object p1, p0, Lt5/a;->d:Lt5/h;

    iput-wide p2, p0, Lt5/a;->b:J

    iput-wide p4, p0, Lt5/a;->c:J

    sub-long/2addr p4, p2

    cmp-long p1, p6, p4

    if-eqz p1, :cond_25

    if-eqz p10, :cond_22

    goto :goto_25

    :cond_22
    iput v2, p0, Lt5/a;->e:I

    goto :goto_2a

    :cond_25
    :goto_25
    iput-wide p8, p0, Lt5/a;->f:J

    const/4 p1, 0x4

    iput p1, p0, Lt5/a;->e:I

    :goto_2a
    new-instance p1, Lt5/e;

    invoke-direct {p1}, Lt5/e;-><init>()V

    iput-object p1, p0, Lt5/a;->a:Lt5/e;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)J
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lt5/a;->e:I

    iget-wide v5, v0, Lt5/a;->c:J

    const/4 v7, 0x0

    iget-object v8, v0, Lt5/a;->a:Lt5/e;

    const/4 v9, 0x1

    const-wide/16 v10, -0x1

    const/4 v12, 0x4

    if-eqz v2, :cond_f7

    if-eq v2, v9, :cond_f4

    const/4 v5, 0x2

    const/4 v6, 0x3

    if-eq v2, v5, :cond_26

    if-eq v2, v6, :cond_22

    if-ne v2, v12, :cond_1c

    return-wide v10

    :cond_1c
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_22
    const-wide/16 v19, 0x2

    goto/16 :goto_c7

    :cond_26
    const-wide/16 v15, 0x2

    iget-wide v13, v0, Lt5/a;->i:J

    const-wide/16 v17, 0x0

    iget-wide v3, v0, Lt5/a;->j:J

    cmp-long v2, v13, v3

    if-nez v2, :cond_37

    move-wide v4, v10

    :goto_33
    move-wide/from16 v19, v15

    goto/16 :goto_c0

    :cond_37
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iget-wide v4, v0, Lt5/a;->j:J

    invoke-virtual {v8, v1, v4, v5}, Lt5/e;->b(Ll5/i;J)Z

    move-result v4

    if-nez v4, :cond_52

    iget-wide v4, v0, Lt5/a;->i:J

    cmp-long v9, v4, v2

    if-eqz v9, :cond_4a

    goto :goto_33

    :cond_4a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "No ogg page can be found."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_52
    invoke-virtual {v8, v1, v7}, Lt5/e;->a(Ll5/i;Z)Z

    invoke-interface {v1}, Ll5/i;->d()V

    iget-wide v4, v0, Lt5/a;->h:J

    iget-wide v13, v8, Lt5/e;->b:J

    sub-long/2addr v4, v13

    iget v9, v8, Lt5/e;->d:I

    move-wide/from16 v19, v15

    iget v15, v8, Lt5/e;->e:I

    add-int/2addr v9, v15

    cmp-long v15, v17, v4

    if-gtz v15, :cond_71

    const-wide/32 v15, 0x11940

    cmp-long v21, v4, v15

    if-gez v21, :cond_71

    move-wide v4, v10

    goto :goto_c0

    :cond_71
    cmp-long v15, v4, v17

    if-gez v15, :cond_7a

    iput-wide v2, v0, Lt5/a;->j:J

    iput-wide v13, v0, Lt5/a;->l:J

    goto :goto_86

    :cond_7a
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    int-to-long v13, v9

    add-long/2addr v2, v13

    iput-wide v2, v0, Lt5/a;->i:J

    iget-wide v2, v8, Lt5/e;->b:J

    iput-wide v2, v0, Lt5/a;->k:J

    :goto_86
    iget-wide v2, v0, Lt5/a;->j:J

    iget-wide v13, v0, Lt5/a;->i:J

    sub-long/2addr v2, v13

    const-wide/32 v16, 0x186a0

    cmp-long v18, v2, v16

    if-gez v18, :cond_96

    iput-wide v13, v0, Lt5/a;->j:J

    move-wide v4, v13

    goto :goto_c0

    :cond_96
    int-to-long v2, v9

    if-gtz v15, :cond_9c

    move-wide/from16 v15, v19

    goto :goto_9e

    :cond_9c
    const-wide/16 v15, 0x1

    :goto_9e
    mul-long v2, v2, v15

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v15

    sub-long/2addr v15, v2

    iget-wide v2, v0, Lt5/a;->j:J

    const-wide/16 v17, 0x1

    iget-wide v13, v0, Lt5/a;->i:J

    sub-long v21, v2, v13

    mul-long v21, v21, v4

    iget-wide v4, v0, Lt5/a;->l:J

    move-wide/from16 v23, v13

    iget-wide v12, v0, Lt5/a;->k:J

    sub-long/2addr v4, v12

    div-long v21, v21, v4

    add-long v21, v21, v15

    sub-long v25, v2, v17

    invoke-static/range {v21 .. v26}, Ld7/j0;->l(JJJ)J

    move-result-wide v4

    :goto_c0
    cmp-long v2, v4, v10

    if-eqz v2, :cond_c5

    return-wide v4

    :cond_c5
    iput v6, v0, Lt5/a;->e:I

    :goto_c7
    invoke-virtual {v8, v1, v10, v11}, Lt5/e;->b(Ll5/i;J)Z

    invoke-virtual {v8, v1, v7}, Lt5/e;->a(Ll5/i;Z)Z

    iget-wide v2, v8, Lt5/e;->b:J

    iget-wide v4, v0, Lt5/a;->h:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_e1

    invoke-interface {v1}, Ll5/i;->d()V

    const/4 v1, 0x4

    iput v1, v0, Lt5/a;->e:I

    iget-wide v1, v0, Lt5/a;->k:J

    add-long v1, v1, v19

    neg-long v1, v1

    return-wide v1

    :cond_e1
    iget v2, v8, Lt5/e;->d:I

    iget v3, v8, Lt5/e;->e:I

    add-int/2addr v2, v3

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iput-wide v2, v0, Lt5/a;->i:J

    iget-wide v2, v8, Lt5/e;->b:J

    iput-wide v2, v0, Lt5/a;->k:J

    goto :goto_c7

    :cond_f4
    const-wide/16 v17, 0x0

    goto :goto_10b

    :cond_f7
    const-wide/16 v17, 0x0

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iput-wide v2, v0, Lt5/a;->g:J

    iput v9, v0, Lt5/a;->e:I

    const-wide/32 v12, 0xff1b

    sub-long v12, v5, v12

    cmp-long v4, v12, v2

    if-lez v4, :cond_10b

    return-wide v12

    :cond_10b
    :goto_10b
    iput v7, v8, Lt5/e;->a:I

    move-wide/from16 v2, v17

    iput-wide v2, v8, Lt5/e;->b:J

    iput v7, v8, Lt5/e;->c:I

    iput v7, v8, Lt5/e;->d:I

    iput v7, v8, Lt5/e;->e:I

    invoke-virtual {v8, v1, v10, v11}, Lt5/e;->b(Ll5/i;J)Z

    move-result v2

    if-eqz v2, :cond_157

    invoke-virtual {v8, v1, v7}, Lt5/e;->a(Ll5/i;Z)Z

    iget v2, v8, Lt5/e;->d:I

    iget v3, v8, Lt5/e;->e:I

    add-int/2addr v2, v3

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    iget-wide v2, v8, Lt5/e;->b:J

    :goto_12a
    iget v4, v8, Lt5/e;->a:I

    const/4 v7, 0x4

    and-int/2addr v4, v7

    if-eq v4, v7, :cond_14f

    invoke-virtual {v8, v1, v10, v11}, Lt5/e;->b(Ll5/i;J)Z

    move-result v4

    if-eqz v4, :cond_14f

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v12

    cmp-long v4, v12, v5

    if-gez v4, :cond_14f

    invoke-virtual {v8, v1, v9}, Lt5/e;->a(Ll5/i;Z)Z

    move-result v4

    if-eqz v4, :cond_14f

    iget v4, v8, Lt5/e;->d:I

    iget v7, v8, Lt5/e;->e:I

    add-int/2addr v4, v7

    :try_start_149
    invoke-interface {v1, v4}, Ll5/i;->n(I)V
    :try_end_14c
    .catch Ljava/io/EOFException; {:try_start_149 .. :try_end_14c} :catch_14f

    iget-wide v2, v8, Lt5/e;->b:J

    goto :goto_12a

    :catch_14f
    :cond_14f
    iput-wide v2, v0, Lt5/a;->f:J

    const/4 v1, 0x4

    iput v1, v0, Lt5/a;->e:I

    iget-wide v1, v0, Lt5/a;->g:J

    return-wide v1

    :cond_157
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1
.end method

.method public final b()Ll5/u;
    .registers 6

    iget-wide v0, p0, Lt5/a;->f:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_e

    new-instance v0, Lt5/a$a;

    invoke-direct {v0, p0}, Lt5/a$a;-><init>(Lt5/a;)V

    return-object v0

    :cond_e
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c(J)V
    .registers 13

    iget-wide v0, p0, Lt5/a;->f:J

    const-wide/16 v2, 0x1

    sub-long v8, v0, v2

    const-wide/16 v6, 0x0

    move-wide v4, p1

    invoke-static/range {v4 .. v9}, Ld7/j0;->l(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lt5/a;->h:J

    const/4 p1, 0x2

    iput p1, p0, Lt5/a;->e:I

    iget-wide p1, p0, Lt5/a;->b:J

    iput-wide p1, p0, Lt5/a;->i:J

    iget-wide p1, p0, Lt5/a;->c:J

    iput-wide p1, p0, Lt5/a;->j:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lt5/a;->k:J

    iget-wide p1, p0, Lt5/a;->f:J

    iput-wide p1, p0, Lt5/a;->l:J

    return-void
.end method

###### Class t5.a.C0361a (t5.a$a)
.class public final Lt5/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lt5/a;


# direct methods
.method public constructor <init>(Lt5/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt5/a$a;->a:Lt5/a;

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 7

    iget-object v0, p0, Lt5/a$a;->a:Lt5/a;

    iget-object v1, v0, Lt5/a;->d:Lt5/h;

    iget-wide v2, v0, Lt5/a;->f:J

    const-wide/32 v4, 0xf4240

    mul-long v2, v2, v4

    iget v0, v1, Lt5/h;->i:I

    int-to-long v0, v0

    div-long/2addr v2, v0

    return-wide v2
.end method

.method public final g(J)Ll5/u$a;
    .registers 14

    iget-object v0, p0, Lt5/a$a;->a:Lt5/a;

    iget-object v1, v0, Lt5/a;->d:Lt5/h;

    iget v1, v1, Lt5/h;->i:I

    int-to-long v1, v1

    mul-long v1, v1, p1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    iget-wide v5, v0, Lt5/a;->b:J

    iget-wide v3, v0, Lt5/a;->c:J

    sub-long v7, v3, v5

    mul-long v7, v7, v1

    iget-wide v0, v0, Lt5/a;->f:J

    div-long/2addr v7, v0

    add-long/2addr v7, v5

    const-wide/16 v0, 0x7530

    sub-long/2addr v7, v0

    const-wide/16 v0, 0x1

    sub-long/2addr v3, v0

    move-wide v9, v7

    move-wide v7, v3

    move-wide v3, v9

    invoke-static/range {v3 .. v8}, Ld7/j0;->l(JJJ)J

    move-result-wide v0

    new-instance v2, Ll5/u$a;

    new-instance v3, Ll5/v;

    invoke-direct {v3, p1, p2, v0, v1}, Ll5/v;-><init>(JJ)V

    invoke-direct {v2, v3, v3}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v2
.end method
