###### Class c5.y0 (c5.y0)
.class public final Lc5/y0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lc5/q1$b;

.field public final b:Lc5/q1$c;

.field public final c:Ld5/a;

.field public final d:Landroid/os/Handler;

.field public e:J

.field public f:I

.field public g:Z

.field public h:Lc5/v0;

.field public i:Lc5/v0;

.field public j:Lc5/v0;

.field public k:I

.field public l:Ljava/lang/Object;

.field public m:J


# direct methods
.method public constructor <init>(Ld5/a;Landroid/os/Handler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/y0;->c:Ld5/a;

    iput-object p2, p0, Lc5/y0;->d:Landroid/os/Handler;

    new-instance p1, Lc5/q1$b;

    invoke-direct {p1}, Lc5/q1$b;-><init>()V

    iput-object p1, p0, Lc5/y0;->a:Lc5/q1$b;

    new-instance p1, Lc5/q1$c;

    invoke-direct {p1}, Lc5/q1$c;-><init>()V

    iput-object p1, p0, Lc5/y0;->b:Lc5/q1$c;

    return-void
.end method

.method public static m(Lc5/q1;Ljava/lang/Object;JJLc5/q1$b;)Lg6/q$a;
    .registers 18

    move-object/from16 v4, p6

    invoke-virtual {p0, p1, v4}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v0, v4, Lc5/q1$b;->g:Lh6/a;

    iget v5, v0, Lh6/a;->a:I

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    :goto_b
    if-ltz v5, :cond_24

    const-wide/high16 v7, -0x8000000000000000L

    cmp-long v9, p2, v7

    if-nez v9, :cond_14

    goto :goto_24

    :cond_14
    invoke-virtual {v0, v5}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v7, 0x0

    cmp-long v9, p2, v7

    if-gez v9, :cond_24

    add-int/lit8 v5, v5, -0x1

    goto :goto_b

    :cond_24
    :goto_24
    const/4 v7, -0x1

    if-ltz v5, :cond_3f

    invoke-virtual {v0, v5}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v0

    iget v8, v0, Lh6/a$a;->a:I

    if-ne v8, v7, :cond_30

    goto :goto_40

    :cond_30
    const/4 v9, 0x0

    :goto_31
    if-ge v9, v8, :cond_3f

    iget-object v10, v0, Lh6/a$a;->c:[I

    aget v10, v10, v9

    if-eqz v10, :cond_40

    if-ne v10, v6, :cond_3c

    goto :goto_40

    :cond_3c
    add-int/lit8 v9, v9, 0x1

    goto :goto_31

    :cond_3f
    const/4 v5, -0x1

    :cond_40
    :goto_40
    if-ne v5, v7, :cond_4d

    invoke-virtual {v4, p2, p3}, Lc5/q1$b;->b(J)I

    move-result v0

    new-instance v2, Lg6/q$a;

    move-wide v6, p4

    invoke-direct {v2, p1, v6, v7, v0}, Lg6/q$a;-><init>(Ljava/lang/Object;JI)V

    return-object v2

    :cond_4d
    move-wide v6, p4

    invoke-virtual {v4, v5}, Lc5/q1$b;->c(I)I

    move-result v3

    new-instance v0, Lg6/q$a;

    const/4 v6, -0x1

    move-object v1, p1

    move v2, v5

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lg6/p;-><init>(Ljava/lang/Object;IIJI)V

    return-object v0
.end method


# virtual methods
.method public final a()Lc5/v0;
    .registers 4

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    iget-object v2, p0, Lc5/y0;->i:Lc5/v0;

    if-ne v0, v2, :cond_e

    iget-object v2, v0, Lc5/v0;->l:Lc5/v0;

    iput-object v2, p0, Lc5/y0;->i:Lc5/v0;

    :cond_e
    invoke-virtual {v0}, Lc5/v0;->f()V

    iget v0, p0, Lc5/y0;->k:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lc5/y0;->k:I

    if-nez v0, :cond_29

    iput-object v1, p0, Lc5/y0;->j:Lc5/v0;

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    iget-object v1, v0, Lc5/v0;->b:Ljava/lang/Object;

    iput-object v1, p0, Lc5/y0;->l:Ljava/lang/Object;

    iget-object v0, v0, Lc5/v0;->f:Lc5/w0;

    iget-object v0, v0, Lc5/w0;->a:Lg6/q$a;

    iget-wide v0, v0, Lg6/p;->d:J

    iput-wide v0, p0, Lc5/y0;->m:J

    :cond_29
    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    iget-object v0, v0, Lc5/v0;->l:Lc5/v0;

    iput-object v0, p0, Lc5/y0;->h:Lc5/v0;

    invoke-virtual {p0}, Lc5/y0;->j()V

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    return-object v0
.end method

.method public final b()V
    .registers 4

    iget v0, p0, Lc5/y0;->k:I

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v1, v0, Lc5/v0;->b:Ljava/lang/Object;

    iput-object v1, p0, Lc5/y0;->l:Ljava/lang/Object;

    iget-object v1, v0, Lc5/v0;->f:Lc5/w0;

    iget-object v1, v1, Lc5/w0;->a:Lg6/q$a;

    iget-wide v1, v1, Lg6/p;->d:J

    iput-wide v1, p0, Lc5/y0;->m:J

    :goto_16
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lc5/v0;->f()V

    iget-object v0, v0, Lc5/v0;->l:Lc5/v0;

    goto :goto_16

    :cond_1e
    const/4 v0, 0x0

    iput-object v0, p0, Lc5/y0;->h:Lc5/v0;

    iput-object v0, p0, Lc5/y0;->j:Lc5/v0;

    iput-object v0, p0, Lc5/y0;->i:Lc5/v0;

    const/4 v0, 0x0

    iput v0, p0, Lc5/y0;->k:I

    invoke-virtual {p0}, Lc5/y0;->j()V

    return-void
.end method

.method public final c(Lc5/q1;Lc5/v0;J)Lc5/w0;
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v9, p2

    iget-object v8, v9, Lc5/v0;->f:Lc5/w0;

    iget-wide v2, v9, Lc5/v0;->o:J

    iget-wide v4, v8, Lc5/w0;->e:J

    iget-object v10, v8, Lc5/w0;->a:Lg6/q$a;

    add-long/2addr v2, v4

    sub-long v11, v2, p3

    iget-boolean v2, v8, Lc5/w0;->g:Z

    const/4 v7, -0x1

    const-wide/16 v3, 0x0

    iget-object v15, v0, Lc5/y0;->a:Lc5/q1$b;

    if-eqz v2, :cond_a0

    iget-object v2, v10, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v2

    iget v5, v0, Lc5/y0;->f:I

    iget-boolean v6, v0, Lc5/y0;->g:Z

    move-wide/from16 v16, v3

    iget-object v3, v0, Lc5/y0;->a:Lc5/q1$b;

    iget-object v4, v0, Lc5/y0;->b:Lc5/q1$c;

    move-wide/from16 v13, v16

    const-wide p3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual/range {v1 .. v6}, Lc5/q1;->d(ILc5/q1$b;Lc5/q1$c;IZ)I

    move-result v2

    if-ne v2, v7, :cond_39

    goto/16 :goto_fa

    :cond_39
    const/4 v3, 0x1

    invoke-virtual {v1, v2, v15, v3}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v3

    iget v4, v3, Lc5/q1$b;->c:I

    iget-object v3, v15, Lc5/q1$b;->b:Ljava/lang/Object;

    iget-wide v5, v10, Lg6/p;->d:J

    iget-object v7, v0, Lc5/y0;->b:Lc5/q1$c;

    invoke-virtual {v1, v4, v7, v13, v14}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v7

    iget v7, v7, Lc5/q1$c;->o:I

    if-ne v7, v2, :cond_8f

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iget-object v2, v0, Lc5/y0;->b:Lc5/q1$c;

    iget-object v3, v0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual/range {v1 .. v8}, Lc5/q1;->j(Lc5/q1$c;Lc5/q1$b;IJJ)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_63

    goto/16 :goto_fa

    :cond_63
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v4, v9, Lc5/v0;->l:Lc5/v0;

    if-eqz v4, :cond_81

    iget-object v5, v4, Lc5/v0;->b:Ljava/lang/Object;

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_81

    iget-object v4, v4, Lc5/v0;->f:Lc5/w0;

    iget-object v4, v4, Lc5/w0;->a:Lg6/q$a;

    iget-wide v4, v4, Lg6/p;->d:J

    :goto_7f
    move-wide v5, v4

    goto :goto_89

    :cond_81
    iget-wide v4, v0, Lc5/y0;->e:J

    const-wide/16 v6, 0x1

    add-long/2addr v6, v4

    iput-wide v6, v0, Lc5/y0;->e:J

    goto :goto_7f

    :goto_89
    move-wide v13, v1

    move-object v2, v3

    move-wide v3, v13

    move-wide/from16 v13, p3

    goto :goto_91

    :cond_8f
    move-object v2, v3

    move-wide v3, v13

    :goto_91
    iget-object v7, v0, Lc5/y0;->a:Lc5/q1$b;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Lc5/y0;->m(Lc5/q1;Ljava/lang/Object;JJLc5/q1$b;)Lg6/q$a;

    move-result-object v2

    move-wide v5, v3

    move-wide v3, v13

    invoke-virtual/range {v0 .. v6}, Lc5/y0;->d(Lc5/q1;Lg6/q$a;JJ)Lc5/w0;

    move-result-object v1

    return-object v1

    :cond_a0
    move-wide v13, v3

    const-wide p3, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v9, v10, Lg6/p;->a:Ljava/lang/Object;

    iget v0, v10, Lg6/p;->e:I

    invoke-virtual {v1, v9, v15}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    invoke-virtual {v10}, Lg6/p;->a()Z

    move-result v2

    if-eqz v2, :cond_136

    iget v3, v10, Lg6/p;->b:I

    iget-object v0, v15, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0, v3}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v0

    iget v0, v0, Lh6/a$a;->a:I

    if-ne v0, v7, :cond_c0

    goto :goto_fa

    :cond_c0
    iget v2, v10, Lg6/p;->c:I

    iget-object v4, v15, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v4, v3}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v4

    invoke-virtual {v4, v2}, Lh6/a$a;->a(I)I

    move-result v4

    if-ge v4, v0, :cond_db

    iget-object v2, v10, Lg6/p;->a:Ljava/lang/Object;

    iget-wide v5, v8, Lc5/w0;->c:J

    iget-wide v7, v10, Lg6/p;->d:J

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lc5/y0;->e(Lc5/q1;Ljava/lang/Object;IIJJ)Lc5/w0;

    move-result-object v1

    return-object v1

    :cond_db
    move-object/from16 v0, p0

    iget-wide v1, v8, Lc5/w0;->c:J

    cmp-long v3, v1, p3

    if-nez v3, :cond_105

    iget v3, v15, Lc5/q1$b;->c:I

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iget-object v1, v0, Lc5/y0;->b:Lc5/q1$c;

    move-object/from16 v0, p1

    move-object v2, v15

    invoke-virtual/range {v0 .. v7}, Lc5/q1;->j(Lc5/q1$c;Lc5/q1$b;IJJ)Landroid/util/Pair;

    move-result-object v1

    move-object v3, v2

    if-nez v1, :cond_fc

    :goto_fa
    const/4 v0, 0x0

    return-object v0

    :cond_fc
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_108

    :cond_105
    move-object/from16 v0, p1

    move-object v3, v15

    :goto_108
    iget v4, v10, Lg6/p;->b:I

    invoke-virtual {v0, v9, v3}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v5, v3, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v5, v4}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v3, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v3, v4}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v10, Lg6/p;->a:Ljava/lang/Object;

    invoke-static {v13, v14, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iget-wide v5, v8, Lc5/w0;->c:J

    iget-wide v7, v10, Lg6/p;->d:J

    move-wide/from16 v18, v1

    move-object v2, v3

    move-wide/from16 v3, v18

    move-object v1, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lc5/y0;->f(Lc5/q1;Ljava/lang/Object;JJJ)Lc5/w0;

    move-result-object v1

    return-object v1

    :cond_136
    move-object v3, v15

    invoke-virtual {v3, v0}, Lc5/q1$b;->c(I)I

    move-result v4

    iget-object v2, v3, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v2, v0}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v2

    iget v2, v2, Lh6/a$a;->a:I

    if-ne v4, v2, :cond_169

    invoke-virtual {v1, v9, v3}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v2, v3, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v2, v0}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v3, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v2, v0}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v10, Lg6/p;->a:Ljava/lang/Object;

    iget-wide v5, v8, Lc5/w0;->e:J

    iget-wide v7, v10, Lg6/p;->d:J

    const-wide/16 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lc5/y0;->f(Lc5/q1;Ljava/lang/Object;JJJ)Lc5/w0;

    move-result-object v1

    return-object v1

    :cond_169
    iget-object v2, v10, Lg6/p;->a:Ljava/lang/Object;

    iget v3, v10, Lg6/p;->e:I

    iget-wide v5, v8, Lc5/w0;->e:J

    iget-wide v7, v10, Lg6/p;->d:J

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v8}, Lc5/y0;->e(Lc5/q1;Ljava/lang/Object;IIJJ)Lc5/w0;

    move-result-object v1

    return-object v1
.end method

.method public final d(Lc5/q1;Lg6/q$a;JJ)Lc5/w0;
    .registers 17

    iget-object v0, p2, Lg6/p;->a:Ljava/lang/Object;

    iget-object v1, p0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual {p1, v0, v1}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    invoke-virtual {p2}, Lg6/p;->a()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v3, p2, Lg6/p;->a:Ljava/lang/Object;

    iget v4, p2, Lg6/p;->b:I

    iget v5, p2, Lg6/p;->c:I

    iget-wide v8, p2, Lg6/p;->d:J

    move-object v1, p0

    move-object v2, p1

    move-wide v6, p3

    invoke-virtual/range {v1 .. v9}, Lc5/y0;->e(Lc5/q1;Ljava/lang/Object;IIJJ)Lc5/w0;

    move-result-object p1

    return-object p1

    :cond_1d
    iget-object v2, p2, Lg6/p;->a:Ljava/lang/Object;

    iget-wide v7, p2, Lg6/p;->d:J

    move-object v0, p0

    move-object v1, p1

    move-wide v5, p3

    move-wide v3, p5

    invoke-virtual/range {v0 .. v8}, Lc5/y0;->f(Lc5/q1;Ljava/lang/Object;JJJ)Lc5/w0;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lc5/q1;Ljava/lang/Object;IIJJ)Lc5/w0;
    .registers 23

    new-instance v0, Lg6/q$a;

    const/4 v6, -0x1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-wide/from16 v4, p7

    invoke-direct/range {v0 .. v6}, Lg6/p;-><init>(Ljava/lang/Object;IIJI)V

    iget-object v1, p0, Lc5/y0;->a:Lc5/q1$b;

    move-object/from16 v4, p2

    invoke-virtual {p1, v4, v1}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Lc5/q1$b;->a(II)J

    move-result-wide v8

    invoke-virtual {v1, v2}, Lc5/q1$b;->c(I)I

    move-result p1

    if-ne v3, p1, :cond_25

    iget-object p1, v1, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_25
    invoke-virtual {v1, v2}, Lc5/q1$b;->d(I)Z

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v3, 0x0

    cmp-long p1, v8, v1

    if-eqz p1, :cond_3f

    cmp-long p1, v3, v8

    if-ltz p1, :cond_3f

    const-wide/16 v1, 0x1

    sub-long v1, v8, v1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :cond_3f
    move-object v1, v0

    move-wide v2, v3

    new-instance v0, Lc5/w0;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v13}, Lc5/w0;-><init>(Lg6/q$a;JJJJZZZZ)V

    return-object v0
.end method

.method public final f(Lc5/q1;Ljava/lang/Object;JJJ)Lc5/w0;
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    iget-object v5, v0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual {v1, v2, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    invoke-virtual {v5, v3, v4}, Lc5/q1$b;->b(J)I

    move-result v6

    new-instance v8, Lg6/q$a;

    move-wide/from16 v9, p7

    invoke-direct {v8, v2, v9, v10, v6}, Lg6/q$a;-><init>(Ljava/lang/Object;JI)V

    invoke-virtual {v8}, Lg6/p;->a()Z

    move-result v2

    const/4 v7, -0x1

    if-nez v2, :cond_23

    if-ne v6, v7, :cond_23

    const/4 v2, 0x1

    goto :goto_24

    :cond_23
    const/4 v2, 0x0

    :goto_24
    invoke-virtual {v0, v1, v8}, Lc5/y0;->i(Lc5/q1;Lg6/q$a;)Z

    move-result v19

    invoke-virtual {v0, v1, v8, v2}, Lc5/y0;->h(Lc5/q1;Lg6/q$a;Z)Z

    move-result v20

    if-eq v6, v7, :cond_31

    invoke-virtual {v5, v6}, Lc5/q1$b;->d(I)Z

    :cond_31
    const-wide/16 v9, 0x0

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v6, v7, :cond_45

    iget-object v1, v5, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v1, v6}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-wide v13, v9

    goto :goto_46

    :cond_45
    move-wide v13, v11

    :goto_46
    cmp-long v1, v13, v11

    if-eqz v1, :cond_53

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v1, v13, v6

    if-nez v1, :cond_51

    goto :goto_53

    :cond_51
    move-wide v15, v13

    goto :goto_56

    :cond_53
    :goto_53
    iget-wide v5, v5, Lc5/q1$b;->d:J

    move-wide v15, v5

    :goto_56
    cmp-long v1, v15, v11

    if-eqz v1, :cond_66

    cmp-long v1, v3, v15

    if-ltz v1, :cond_66

    const-wide/16 v3, 0x1

    sub-long v3, v15, v3

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :cond_66
    move-wide v9, v3

    new-instance v7, Lc5/w0;

    const/16 v17, 0x0

    move-wide/from16 v11, p5

    move/from16 v18, v2

    invoke-direct/range {v7 .. v20}, Lc5/w0;-><init>(Lg6/q$a;JJJJZZZZ)V

    return-object v7
.end method

.method public final g(Lc5/q1;Lc5/w0;)Lc5/w0;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v3}, Lg6/p;->a()Z

    move-result v4

    iget v5, v3, Lg6/p;->e:I

    const/4 v6, -0x1

    if-nez v4, :cond_16

    if-ne v5, v6, :cond_16

    const/4 v4, 0x1

    const/4 v12, 0x1

    goto :goto_18

    :cond_16
    const/4 v4, 0x0

    const/4 v12, 0x0

    :goto_18
    iget v4, v3, Lg6/p;->b:I

    invoke-virtual {v0, v1, v3}, Lc5/y0;->i(Lc5/q1;Lg6/q$a;)Z

    move-result v13

    invoke-virtual {v0, v1, v3, v12}, Lc5/y0;->h(Lc5/q1;Lg6/q$a;Z)Z

    move-result v14

    iget-object v7, v3, Lg6/p;->a:Ljava/lang/Object;

    iget-object v8, v0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual {v1, v7, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    invoke-virtual {v3}, Lg6/p;->a()Z

    move-result v1

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v1, :cond_43

    if-ne v5, v6, :cond_37

    goto :goto_43

    :cond_37
    iget-object v1, v8, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v1, v5}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v15, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    move-wide v15, v9

    :goto_44
    invoke-virtual {v3}, Lg6/p;->a()Z

    move-result v1

    if-eqz v1, :cond_51

    iget v1, v3, Lg6/p;->c:I

    invoke-virtual {v8, v4, v1}, Lc5/q1$b;->a(II)J

    move-result-wide v9

    goto :goto_60

    :cond_51
    cmp-long v1, v15, v9

    if-eqz v1, :cond_5e

    const-wide/high16 v9, -0x8000000000000000L

    cmp-long v1, v15, v9

    if-nez v1, :cond_5c

    goto :goto_5e

    :cond_5c
    move-wide v9, v15

    goto :goto_60

    :cond_5e
    :goto_5e
    iget-wide v9, v8, Lc5/q1$b;->d:J

    :goto_60
    invoke-virtual {v3}, Lg6/p;->a()Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-virtual {v8, v4}, Lc5/q1$b;->d(I)Z

    goto :goto_6f

    :cond_6a
    if-eq v5, v6, :cond_6f

    invoke-virtual {v8, v5}, Lc5/q1$b;->d(I)Z

    :cond_6f
    :goto_6f
    new-instance v1, Lc5/w0;

    move-object v5, v3

    iget-wide v3, v2, Lc5/w0;->b:J

    iget-wide v6, v2, Lc5/w0;->c:J

    const/4 v11, 0x0

    move-object v2, v5

    move-wide v5, v6

    move-wide v7, v15

    invoke-direct/range {v1 .. v14}, Lc5/w0;-><init>(Lg6/q$a;JJJJZZZZ)V

    return-object v1
.end method

.method public final h(Lc5/q1;Lg6/q$a;Z)Z
    .registers 11

    iget-object p2, p2, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {p1, p2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v1

    iget-object p2, p0, Lc5/y0;->a:Lc5/q1$b;

    const/4 v6, 0x0

    invoke-virtual {p1, v1, p2, v6}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object p2

    iget p2, p2, Lc5/q1$b;->c:I

    iget-object v0, p0, Lc5/y0;->b:Lc5/q1$c;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, p2, v0, v2, v3}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p2

    iget-boolean p2, p2, Lc5/q1$c;->i:Z

    if-nez p2, :cond_2f

    iget v4, p0, Lc5/y0;->f:I

    iget-boolean v5, p0, Lc5/y0;->g:Z

    iget-object v2, p0, Lc5/y0;->a:Lc5/q1$b;

    iget-object v3, p0, Lc5/y0;->b:Lc5/q1$c;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lc5/q1;->d(ILc5/q1$b;Lc5/q1$c;IZ)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_2f

    if-eqz p3, :cond_2f

    const/4 p1, 0x1

    return p1

    :cond_2f
    return v6
.end method

.method public final i(Lc5/q1;Lg6/q$a;)Z
    .registers 9

    invoke-virtual {p2}, Lg6/p;->a()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_f

    iget v0, p2, Lg6/p;->e:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iget-object p2, p2, Lg6/p;->a:Ljava/lang/Object;

    if-nez v0, :cond_15

    goto :goto_2e

    :cond_15
    iget-object v0, p0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget v0, v0, Lc5/q1$b;->c:I

    invoke-virtual {p1, p2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p2

    iget-object v3, p0, Lc5/y0;->b:Lc5/q1$c;

    const-wide/16 v4, 0x0

    invoke-virtual {p1, v0, v3, v4, v5}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p1

    iget p1, p1, Lc5/q1$c;->p:I

    if-ne p1, p2, :cond_2e

    return v1

    :cond_2e
    :goto_2e
    return v2
.end method

.method public final j()V
    .registers 5

    iget-object v0, p0, Lc5/y0;->c:Ld5/a;

    if-eqz v0, :cond_2e

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    new-instance v0, Lq9/r$a;

    invoke-direct {v0}, Lq9/r$a;-><init>()V

    iget-object v1, p0, Lc5/y0;->h:Lc5/v0;

    :goto_d
    if-eqz v1, :cond_19

    iget-object v2, v1, Lc5/v0;->f:Lc5/w0;

    iget-object v2, v2, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v0, v2}, Lq9/r$a;->b(Ljava/lang/Object;)V

    iget-object v1, v1, Lc5/v0;->l:Lc5/v0;

    goto :goto_d

    :cond_19
    iget-object v1, p0, Lc5/y0;->i:Lc5/v0;

    if-nez v1, :cond_1f

    const/4 v1, 0x0

    goto :goto_23

    :cond_1f
    iget-object v1, v1, Lc5/v0;->f:Lc5/w0;

    iget-object v1, v1, Lc5/w0;->a:Lg6/q$a;

    :goto_23
    new-instance v2, Lc5/x0;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v1, v3}, Lc5/x0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v0, p0, Lc5/y0;->d:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2e
    return-void
.end method

.method public final k(Lc5/v0;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, 0x0

    :goto_7
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-object v2, p0, Lc5/y0;->j:Lc5/v0;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    return v0

    :cond_13
    iput-object p1, p0, Lc5/y0;->j:Lc5/v0;

    :goto_15
    iget-object p1, p1, Lc5/v0;->l:Lc5/v0;

    if-eqz p1, :cond_2b

    iget-object v2, p0, Lc5/y0;->i:Lc5/v0;

    if-ne p1, v2, :cond_22

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    iput-object v0, p0, Lc5/y0;->i:Lc5/v0;

    const/4 v0, 0x1

    :cond_22
    invoke-virtual {p1}, Lc5/v0;->f()V

    iget v2, p0, Lc5/y0;->k:I

    sub-int/2addr v2, v1

    iput v2, p0, Lc5/y0;->k:I

    goto :goto_15

    :cond_2b
    iget-object p1, p0, Lc5/y0;->j:Lc5/v0;

    iget-object v1, p1, Lc5/v0;->l:Lc5/v0;

    if-nez v1, :cond_32

    goto :goto_3b

    :cond_32
    invoke-virtual {p1}, Lc5/v0;->b()V

    const/4 v1, 0x0

    iput-object v1, p1, Lc5/v0;->l:Lc5/v0;

    invoke-virtual {p1}, Lc5/v0;->c()V

    :goto_3b
    invoke-virtual {p0}, Lc5/y0;->j()V

    return v0
.end method

.method public final l(Lc5/q1;Ljava/lang/Object;J)Lg6/q$a;
    .registers 15

    iget-object v0, p0, Lc5/y0;->a:Lc5/q1$b;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v1

    iget v1, v1, Lc5/q1$b;->c:I

    iget-object v2, p0, Lc5/y0;->l:Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v2, :cond_20

    invoke-virtual {p1, v2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v2

    if-eq v2, v4, :cond_20

    invoke-virtual {p1, v2, v0, v3}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v2

    iget v2, v2, Lc5/q1$b;->c:I

    if-ne v2, v1, :cond_20

    iget-wide v0, p0, Lc5/y0;->m:J

    :cond_1e
    :goto_1e
    move-wide v7, v0

    goto :goto_64

    :cond_20
    iget-object v2, p0, Lc5/y0;->h:Lc5/v0;

    :goto_22
    if-eqz v2, :cond_36

    iget-object v5, v2, Lc5/v0;->b:Ljava/lang/Object;

    invoke-virtual {v5, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    iget-object v0, v2, Lc5/v0;->f:Lc5/w0;

    iget-object v0, v0, Lc5/w0;->a:Lg6/q$a;

    iget-wide v0, v0, Lg6/p;->d:J

    goto :goto_1e

    :cond_33
    iget-object v2, v2, Lc5/v0;->l:Lc5/v0;

    goto :goto_22

    :cond_36
    iget-object v2, p0, Lc5/y0;->h:Lc5/v0;

    :goto_38
    if-eqz v2, :cond_54

    iget-object v5, v2, Lc5/v0;->b:Ljava/lang/Object;

    invoke-virtual {p1, v5}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v5

    if-eq v5, v4, :cond_51

    invoke-virtual {p1, v5, v0, v3}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v5

    iget v5, v5, Lc5/q1$b;->c:I

    if-ne v5, v1, :cond_51

    iget-object v0, v2, Lc5/v0;->f:Lc5/w0;

    iget-object v0, v0, Lc5/w0;->a:Lg6/q$a;

    iget-wide v0, v0, Lg6/p;->d:J

    goto :goto_1e

    :cond_51
    iget-object v2, v2, Lc5/v0;->l:Lc5/v0;

    goto :goto_38

    :cond_54
    iget-wide v0, p0, Lc5/y0;->e:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lc5/y0;->e:J

    iget-object v2, p0, Lc5/y0;->h:Lc5/v0;

    if-nez v2, :cond_1e

    iput-object p2, p0, Lc5/y0;->l:Ljava/lang/Object;

    iput-wide v0, p0, Lc5/y0;->m:J

    goto :goto_1e

    :goto_64
    iget-object v9, p0, Lc5/y0;->a:Lc5/q1$b;

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-static/range {v3 .. v9}, Lc5/y0;->m(Lc5/q1;Ljava/lang/Object;JJLc5/q1$b;)Lg6/q$a;

    move-result-object p1

    return-object p1
.end method

.method public final n(Lc5/q1;)Z
    .registers 10

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v2, v0, Lc5/v0;->b:Ljava/lang/Object;

    invoke-virtual {p1, v2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v2

    move v3, v2

    :goto_d
    iget v6, p0, Lc5/y0;->f:I

    iget-boolean v7, p0, Lc5/y0;->g:Z

    iget-object v4, p0, Lc5/y0;->a:Lc5/q1$b;

    iget-object v5, p0, Lc5/y0;->b:Lc5/q1$c;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Lc5/q1;->d(ILc5/q1$b;Lc5/q1$c;IZ)I

    move-result v3

    :goto_1a
    iget-object p1, v0, Lc5/v0;->l:Lc5/v0;

    if-eqz p1, :cond_26

    iget-object v4, v0, Lc5/v0;->f:Lc5/w0;

    iget-boolean v4, v4, Lc5/w0;->g:Z

    if-nez v4, :cond_26

    move-object v0, p1

    goto :goto_1a

    :cond_26
    const/4 v4, -0x1

    if-eq v3, v4, :cond_38

    if-nez p1, :cond_2c

    goto :goto_38

    :cond_2c
    iget-object v4, p1, Lc5/v0;->b:Ljava/lang/Object;

    invoke-virtual {v2, v4}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v4

    if-eq v4, v3, :cond_35

    goto :goto_38

    :cond_35
    move-object v0, p1

    move-object p1, v2

    goto :goto_d

    :cond_38
    :goto_38
    invoke-virtual {p0, v0}, Lc5/y0;->k(Lc5/v0;)Z

    move-result p1

    iget-object v3, v0, Lc5/v0;->f:Lc5/w0;

    invoke-virtual {p0, v2, v3}, Lc5/y0;->g(Lc5/q1;Lc5/w0;)Lc5/w0;

    move-result-object v2

    iput-object v2, v0, Lc5/v0;->f:Lc5/w0;

    xor-int/2addr p1, v1

    return p1
.end method

.method public final o(Lc5/q1;JJ)Z
    .registers 19

    iget-object v0, p0, Lc5/y0;->h:Lc5/v0;

    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x1

    if-eqz v0, :cond_87

    iget-object v3, v0, Lc5/v0;->f:Lc5/w0;

    if-nez v1, :cond_10

    invoke-virtual {p0, p1, v3}, Lc5/y0;->g(Lc5/q1;Lc5/w0;)Lc5/w0;

    move-result-object v1

    move-wide v4, p2

    goto :goto_30

    :cond_10
    move-wide v4, p2

    invoke-virtual {p0, p1, v1, v4, v5}, Lc5/y0;->c(Lc5/q1;Lc5/v0;J)Lc5/w0;

    move-result-object v6

    if-nez v6, :cond_1d

    invoke-virtual {p0, v1}, Lc5/y0;->k(Lc5/v0;)Z

    move-result p1

    :goto_1b
    xor-int/2addr p1, v2

    return p1

    :cond_1d
    iget-wide v7, v3, Lc5/w0;->b:J

    iget-wide v9, v6, Lc5/w0;->b:J

    cmp-long v11, v7, v9

    if-nez v11, :cond_82

    iget-object v7, v3, Lc5/w0;->a:Lg6/q$a;

    iget-object v8, v6, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v7, v8}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_82

    move-object v1, v6

    :goto_30
    iget-wide v6, v1, Lc5/w0;->e:J

    iget-wide v8, v3, Lc5/w0;->c:J

    invoke-virtual {v1, v8, v9}, Lc5/w0;->a(J)Lc5/w0;

    move-result-object v1

    iput-object v1, v0, Lc5/v0;->f:Lc5/w0;

    iget-wide v8, v3, Lc5/w0;->e:J

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v8, v10

    if-eqz v1, :cond_7c

    cmp-long v1, v8, v6

    if-nez v1, :cond_4a

    goto :goto_7c

    :cond_4a
    invoke-virtual {v0}, Lc5/v0;->h()V

    cmp-long p1, v6, v10

    if-nez p1, :cond_57

    const-wide v3, 0x7fffffffffffffffL

    goto :goto_5a

    :cond_57
    iget-wide v3, v0, Lc5/v0;->o:J

    add-long/2addr v3, v6

    :goto_5a
    iget-object p1, p0, Lc5/y0;->i:Lc5/v0;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_71

    iget-object p1, v0, Lc5/v0;->f:Lc5/w0;

    iget-boolean p1, p1, Lc5/w0;->f:Z

    if-nez p1, :cond_71

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long p1, p4, v5

    if-eqz p1, :cond_6f

    cmp-long p1, p4, v3

    if-ltz p1, :cond_71

    :cond_6f
    const/4 p1, 0x1

    goto :goto_72

    :cond_71
    const/4 p1, 0x0

    :goto_72
    invoke-virtual {p0, v0}, Lc5/y0;->k(Lc5/v0;)Z

    move-result v0

    if-nez v0, :cond_7b

    if-nez p1, :cond_7b

    goto :goto_87

    :cond_7b
    return v1

    :cond_7c
    :goto_7c
    iget-object v1, v0, Lc5/v0;->l:Lc5/v0;

    move-object v12, v1

    move-object v1, v0

    move-object v0, v12

    goto :goto_3

    :cond_82
    invoke-virtual {p0, v1}, Lc5/y0;->k(Lc5/v0;)Z

    move-result p1

    goto :goto_1b

    :cond_87
    :goto_87
    return v2
.end method
