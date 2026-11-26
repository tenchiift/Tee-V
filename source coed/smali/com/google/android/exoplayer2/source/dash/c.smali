###### Class com.google.android.exoplayer2.source.dash.c (com.google.android.exoplayer2.source.dash.c)
.class public final Lcom/google/android/exoplayer2/source/dash/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/dash/a;


# instance fields
.field public final a:Lc7/y;

.field public final b:Lj6/a;

.field public final c:[I

.field public final d:I

.field public final e:Lc7/i;

.field public final f:J

.field public final g:Lcom/google/android/exoplayer2/source/dash/d$c;

.field public final h:[Lcom/google/android/exoplayer2/source/dash/c$b;

.field public i:Lcom/google/android/exoplayer2/trackselection/b;

.field public j:Lk6/c;

.field public k:I

.field public l:Lg6/b;

.field public m:Z


# direct methods
.method public constructor <init>(Lc7/y;Lk6/c;Lj6/a;I[ILcom/google/android/exoplayer2/trackselection/b;ILc7/i;JZLjava/util/ArrayList;Lcom/google/android/exoplayer2/source/dash/d$c;)V
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v5, p7

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v6, p1

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->a:Lc7/y;

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iput-object v2, v0, Lcom/google/android/exoplayer2/source/dash/c;->b:Lj6/a;

    move-object/from16 v6, p5

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->c:[I

    iput-object v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iput v5, v0, Lcom/google/android/exoplayer2/source/dash/c;->d:I

    move-object/from16 v6, p8

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->e:Lc7/i;

    iput v3, v0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    move-wide/from16 v6, p9

    iput-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->f:J

    move-object/from16 v11, p13

    iput-object v11, v0, Lcom/google/android/exoplayer2/source/dash/c;->g:Lcom/google/android/exoplayer2/source/dash/d$c;

    invoke-virtual {v1, v3}, Lk6/c;->d(I)J

    move-result-wide v12

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/dash/c;->k()Ljava/util/ArrayList;

    move-result-object v1

    invoke-interface {v4}, Lb7/f;->length()I

    move-result v3

    new-array v3, v3, [Lcom/google/android/exoplayer2/source/dash/c$b;

    iput-object v3, v0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    const/4 v3, 0x0

    const/4 v15, 0x0

    :goto_3f
    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    array-length v6, v6

    if-ge v15, v6, :cond_ff

    invoke-interface {v4, v15}, Lb7/f;->e(I)I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, Lk6/j;

    iget-object v6, v14, Lk6/j;->b:Lq9/r;

    invoke-virtual {v2, v6}, Lj6/a;->c(Ljava/util/List;)Lk6/b;

    move-result-object v6

    iget-object v7, v0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    new-instance v16, Lcom/google/android/exoplayer2/source/dash/c$b;

    if-eqz v6, :cond_5e

    :goto_5b
    move-object/from16 v17, v6

    goto :goto_67

    :cond_5e
    iget-object v6, v14, Lk6/j;->b:Lq9/r;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lk6/b;

    goto :goto_5b

    :goto_67
    iget-object v6, v14, Lk6/j;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v8, v6, Lcom/google/android/exoplayer2/Format;->k:Ljava/lang/String;

    invoke-static {v8}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8a

    const-string v9, "application/x-rawcc"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    new-instance v8, Lu5/a;

    invoke-direct {v8, v6}, Lu5/a;-><init>(Lcom/google/android/exoplayer2/Format;)V

    move-object v3, v6

    move-object/from16 v18, v7

    goto/16 :goto_e1

    :cond_83
    const/4 v6, 0x0

    move-object/from16 v18, v7

    :goto_86
    move-object v11, v6

    move-wide v7, v12

    goto/16 :goto_e7

    :cond_8a
    if-nez v8, :cond_8d

    goto :goto_c1

    :cond_8d
    const-string v9, "video/webm"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bd

    const-string v9, "audio/webm"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bd

    const-string v9, "application/webm"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bd

    const-string v9, "video/x-matroska"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bd

    const-string v9, "audio/x-matroska"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bd

    const-string v9, "application/x-matroska"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c1

    :cond_bd
    move-object v3, v6

    move-object/from16 v18, v7

    goto :goto_db

    :cond_c1
    :goto_c1
    if-eqz p11, :cond_c6

    const/4 v8, 0x4

    :goto_c4
    move-object v9, v6

    goto :goto_c8

    :cond_c6
    const/4 v8, 0x0

    goto :goto_c4

    :goto_c8
    new-instance v6, Ls5/d;

    move-object v10, v7

    move v7, v8

    const/4 v8, 0x0

    move-object/from16 v18, v9

    const/4 v9, 0x0

    move-object/from16 v3, v18

    move-object/from16 v18, v10

    move-object/from16 v10, p12

    invoke-direct/range {v6 .. v11}, Ls5/d;-><init>(ILd7/g0;Ls5/j;Ljava/util/List;Lcom/google/android/exoplayer2/source/dash/d$c;)V

    move-object v8, v6

    goto :goto_e1

    :goto_db
    new-instance v8, Lq5/b;

    const/4 v6, 0x1

    invoke-direct {v8, v6}, Lq5/b;-><init>(I)V

    :goto_e1
    new-instance v6, Li6/d;

    invoke-direct {v6, v8, v5, v3}, Li6/d;-><init>(Ll5/h;ILcom/google/android/exoplayer2/Format;)V

    goto :goto_86

    :goto_e7
    const-wide/16 v12, 0x0

    move-object v9, v14

    invoke-virtual {v9}, Lk6/j;->h()Lj6/c;

    move-result-object v14

    move-object/from16 v6, v16

    move-object/from16 v10, v17

    invoke-direct/range {v6 .. v14}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    aput-object v6, v18, v15

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v11, p13

    move-wide v12, v7

    const/4 v3, 0x0

    goto/16 :goto_3f

    :cond_ff
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->a:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void

    :cond_a
    throw v0
.end method

.method public final b(Lcom/google/android/exoplayer2/trackselection/b;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    return-void
.end method

.method public final c(JLi6/e;Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Li6/e;",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public final d(Lk6/c;I)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    :try_start_2
    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iput p2, p0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    invoke-virtual {p1, p2}, Lk6/c;->d(I)J

    move-result-wide p1

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/dash/c;->k()Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_1a

    new-instance p1, Lg6/b;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    return-void

    :catch_18
    move-exception p1

    goto :goto_44

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    array-length v3, v0

    if-ge v2, v3, :cond_43

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v3, v2}, Lb7/f;->e(I)I

    move-result v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v3, v4, :cond_32

    new-instance p1, Lg6/b;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    return-void

    :cond_32
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk6/j;

    aget-object v4, v0, v2

    invoke-virtual {v4, p1, p2, v3}, Lcom/google/android/exoplayer2/source/dash/c$b;->a(JLk6/j;)Lcom/google/android/exoplayer2/source/dash/c$b;

    move-result-object v3

    aput-object v3, v0, v2
    :try_end_40
    .catch Lg6/b; {:try_start_2 .. :try_end_40} :catch_18

    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_43
    return-void

    :goto_44
    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 23

    move-wide/from16 v1, p1

    move-object/from16 v7, p0

    iget-object v0, v7, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    array-length v3, v0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_51

    aget-object v5, v0, v4

    iget-object v6, v5, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    iget-object v8, v5, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    iget-wide v9, v5, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-wide v11, v5, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    if-eqz v6, :cond_4c

    invoke-interface {v6, v1, v2, v11, v12}, Lj6/c;->b(JJ)J

    move-result-wide v3

    add-long/2addr v3, v9

    move-wide v13, v3

    invoke-virtual {v5, v13, v14}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v3

    invoke-interface {v8, v11, v12}, Lj6/c;->k(J)J

    move-result-wide v11

    cmp-long v0, v3, v1

    if-gez v0, :cond_45

    const-wide/16 v15, -0x1

    const-wide/16 v17, 0x1

    cmp-long v0, v11, v15

    if-eqz v0, :cond_3c

    invoke-interface {v8}, Lj6/c;->d()J

    move-result-wide v15

    add-long/2addr v15, v9

    add-long/2addr v15, v11

    sub-long v15, v15, v17

    cmp-long v0, v13, v15

    if-gez v0, :cond_45

    :cond_3c
    add-long v8, v13, v17

    invoke-virtual {v5, v8, v9}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v5

    :goto_42
    move-object/from16 v0, p3

    goto :goto_47

    :cond_45
    move-wide v5, v3

    goto :goto_42

    :goto_47
    invoke-virtual/range {v0 .. v6}, Lc5/m1;->a(JJJ)J

    move-result-wide v0

    return-wide v0

    :cond_4c
    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v1, p1

    goto :goto_8

    :cond_51
    return-wide p1
.end method

.method public final g(Li6/e;ZLc7/w$c;Lc7/w;)Z
    .registers 16

    const/4 v0, 0x0

    if-nez p2, :cond_5

    goto/16 :goto_1a9

    :cond_5
    const/4 p2, 0x1

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->g:Lcom/google/android/exoplayer2/source/dash/d$c;

    if-eqz v1, :cond_4a

    iget-wide v2, v1, Lcom/google/android/exoplayer2/source/dash/d$c;->d:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1d

    iget-wide v4, p1, Li6/e;->g:J

    cmp-long v6, v2, v4

    if-gez v6, :cond_1d

    const/4 v2, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x0

    :goto_1e
    iget-object v1, v1, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/dash/d;->f:Lk6/c;

    iget-boolean v3, v3, Lk6/c;->d:Z

    if-nez v3, :cond_27

    goto :goto_4a

    :cond_27
    iget-boolean v3, v1, Lcom/google/android/exoplayer2/source/dash/d;->h:Z

    if-eqz v3, :cond_2d

    goto/16 :goto_bb

    :cond_2d
    if-eqz v2, :cond_4a

    iget-boolean p1, v1, Lcom/google/android/exoplayer2/source/dash/d;->g:Z

    if-nez p1, :cond_35

    goto/16 :goto_bb

    :cond_35
    iput-boolean p2, v1, Lcom/google/android/exoplayer2/source/dash/d;->h:Z

    iput-boolean v0, v1, Lcom/google/android/exoplayer2/source/dash/d;->g:Z

    iget-object p1, v1, Lcom/google/android/exoplayer2/source/dash/d;->b:Lcom/google/android/exoplayer2/source/dash/d$b;

    check-cast p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object p3, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object p4, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v:Lah/c2;

    invoke-virtual {p3, p4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z()V

    return p2

    :cond_4a
    :goto_4a
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget-boolean v1, v1, Lk6/c;->d:Z

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    if-nez v1, :cond_9d

    instance-of v1, p1, Li6/m;

    if-eqz v1, :cond_9d

    iget-object v1, p3, Lc7/w$c;->a:Ljava/io/IOException;

    instance-of v3, v1, Lc7/u$c;

    if-eqz v3, :cond_9d

    check-cast v1, Lc7/u$c;

    iget v1, v1, Lc7/u$c;->b:I

    const/16 v3, 0x194

    if-ne v1, v3, :cond_9d

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v3, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v1, v3}, Lb7/f;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    aget-object v1, v2, v1

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    iget-wide v4, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    invoke-interface {v3, v4, v5}, Lj6/c;->k(J)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_9d

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_9d

    iget-object v5, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    invoke-interface {v5}, Lj6/c;->d()J

    move-result-wide v5

    iget-wide v7, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    add-long/2addr v5, v7

    add-long/2addr v5, v3

    const-wide/16 v3, 0x1

    sub-long/2addr v5, v3

    move-object v1, p1

    check-cast v1, Li6/m;

    invoke-virtual {v1}, Li6/m;->c()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-lez v1, :cond_9d

    iput-boolean p2, p0, Lcom/google/android/exoplayer2/source/dash/c;->m:Z

    return p2

    :cond_9d
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v3, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v1, v3}, Lb7/f;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    aget-object v1, v2, v1

    iget-object v2, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    iget-object v2, v2, Lk6/j;->b:Lq9/r;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/dash/c;->b:Lj6/a;

    invoke-virtual {v4, v2}, Lj6/a;->c(Ljava/util/List;)Lk6/b;

    move-result-object v2

    if-eqz v2, :cond_bc

    invoke-virtual {v3, v2}, Lk6/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_bc

    :goto_bb
    return p2

    :cond_bc
    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iget-object v1, v1, Lk6/j;->b:Lq9/r;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-interface {v2}, Lb7/f;->length()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_cc
    if-ge v8, v7, :cond_d9

    invoke-interface {v2, v8, v5, v6}, Lcom/google/android/exoplayer2/trackselection/b;->d(IJ)Z

    move-result v10

    if-eqz v10, :cond_d6

    add-int/lit8 v9, v9, 0x1

    :cond_d6
    add-int/lit8 v8, v8, 0x1

    goto :goto_cc

    :cond_d9
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v5, 0x0

    :goto_df
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_f7

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lk6/b;

    iget v6, v6, Lk6/b;->c:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_df

    :cond_f7
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    new-instance v5, Lc7/w$a;

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v4, v1}, Lj6/a;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v8, 0x0

    :goto_107
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v8, v10, :cond_11f

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lk6/b;

    iget v10, v10, Lk6/b;->c:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_107

    :cond_11f
    invoke-virtual {v6}, Ljava/util/HashSet;->size()I

    move-result v1

    sub-int v1, v2, v1

    invoke-direct {v5, v2, v1, v7, v9}, Lc7/w$a;-><init>(IIII)V

    const/4 v1, 0x2

    invoke-virtual {v5, v1}, Lc7/w$a;->a(I)Z

    move-result v2

    if-nez v2, :cond_137

    invoke-virtual {v5, p2}, Lc7/w$a;->a(I)Z

    move-result v2

    if-nez v2, :cond_137

    goto/16 :goto_1a9

    :cond_137
    check-cast p4, Lc7/s;

    invoke-virtual {p4, v5, p3}, Lc7/s;->a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;

    move-result-object p3

    if-eqz p3, :cond_1a9

    iget-wide v6, p3, Lc7/w$b;->b:J

    iget p3, p3, Lc7/w$b;->a:I

    invoke-virtual {v5, p3}, Lc7/w$a;->a(I)Z

    move-result p4

    if-nez p4, :cond_14a

    goto :goto_1a9

    :cond_14a
    if-ne p3, v1, :cond_159

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object p1, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p2, p1}, Lb7/f;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    invoke-interface {p2, p1, v6, v7}, Lcom/google/android/exoplayer2/trackselection/b;->c(IJ)Z

    move-result p1

    return p1

    :cond_159
    if-ne p3, p2, :cond_1a9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    add-long/2addr p3, v6

    iget-object p1, v3, Lk6/b;->b:Ljava/lang/String;

    iget-object v0, v4, Lj6/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17b

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    sget v2, Ld7/j0;->a:I

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {p3, p4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_17c

    :cond_17b
    move-wide v1, p3

    :goto_17c
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, v3, Lk6/b;->c:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, v4, Lj6/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    sget v2, Ld7/j0;->a:I

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {p3, p4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    :cond_1a1
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return p2

    :cond_1a9
    :goto_1a9
    return v0
.end method

.method public final h(Li6/e;)V
    .registers 15

    instance-of v0, p1, Li6/l;

    if-eqz v0, :cond_3e

    move-object v0, p1

    check-cast v0, Li6/l;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v0, v0, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v1, v0}, Lb7/f;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    aget-object v2, v1, v0

    iget-object v3, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    if-nez v3, :cond_3e

    iget-object v9, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    move-object v3, v9

    check-cast v3, Li6/d;

    iget-object v3, v3, Li6/d;->h:Ll5/u;

    instance-of v4, v3, Ll5/c;

    if-eqz v4, :cond_25

    check-cast v3, Ll5/c;

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    :goto_26
    if-eqz v3, :cond_3e

    new-instance v12, Lj6/e;

    iget-object v7, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iget-wide v4, v7, Lk6/j;->c:J

    invoke-direct {v12, v3, v4, v5}, Lj6/e;-><init>(Ll5/c;J)V

    new-instance v4, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-wide v5, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    iget-object v8, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    iget-wide v10, v2, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    invoke-direct/range {v4 .. v12}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    aput-object v4, v1, v0

    :cond_3e
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->g:Lcom/google/android/exoplayer2/source/dash/d$c;

    if-eqz v0, :cond_5c

    iget-wide v1, v0, Lcom/google/android/exoplayer2/source/dash/d$c;->d:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    if-eqz v5, :cond_53

    iget-wide v3, p1, Li6/e;->h:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_57

    :cond_53
    iget-wide v1, p1, Li6/e;->h:J

    iput-wide v1, v0, Lcom/google/android/exoplayer2/source/dash/d$c;->d:J

    :cond_57
    iget-object p1, v0, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/google/android/exoplayer2/source/dash/d;->g:Z

    :cond_5c
    return-void
.end method

.method public final i(JJLjava/util/List;Li6/g;)V
    .registers 66
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;",
            "Li6/g;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    move-object/from16 v3, p6

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    if-eqz v4, :cond_c

    goto/16 :goto_9d

    :cond_c
    sub-long v6, v1, p1

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget-wide v4, v4, Lk6/c;->a:J

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v4

    iget-object v8, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget v9, v0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    invoke-virtual {v8, v9}, Lk6/c;->b(I)Lk6/g;

    move-result-object v8

    iget-wide v8, v8, Lk6/g;->b:J

    invoke-static {v8, v9}, Lc5/f;->b(J)J

    move-result-wide v8

    add-long/2addr v8, v4

    add-long/2addr v8, v1

    const/4 v4, 0x0

    const/4 v14, 0x1

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c;->g:Lcom/google/android/exoplayer2/source/dash/d$c;

    if-eqz v5, :cond_9e

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    iget-object v10, v5, Lcom/google/android/exoplayer2/source/dash/d;->f:Lk6/c;

    iget-object v11, v5, Lcom/google/android/exoplayer2/source/dash/d;->b:Lcom/google/android/exoplayer2/source/dash/d$b;

    iget-boolean v15, v10, Lk6/c;->d:Z

    if-nez v15, :cond_3d

    const/4 v8, 0x0

    :goto_37
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_9b

    :cond_3d
    iget-boolean v15, v5, Lcom/google/android/exoplayer2/source/dash/d;->h:Z

    if-eqz v15, :cond_43

    const/4 v8, 0x1

    goto :goto_37

    :cond_43
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v12, v10, Lk6/c;->h:J

    iget-object v10, v5, Lcom/google/android/exoplayer2/source/dash/d;->e:Ljava/util/TreeMap;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/TreeMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v10

    if-eqz v10, :cond_81

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    cmp-long v17, v12, v8

    if-gez v17, :cond_81

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    move-object v10, v11

    check-cast v10, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    iget-object v10, v10, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-wide v12, v10, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    cmp-long v17, v12, v15

    if-eqz v17, :cond_7d

    cmp-long v17, v12, v8

    if-gez v17, :cond_7f

    :cond_7d
    iput-wide v8, v10, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    :cond_7f
    const/4 v8, 0x1

    goto :goto_82

    :cond_81
    const/4 v8, 0x0

    :goto_82
    if-eqz v8, :cond_9b

    iget-boolean v9, v5, Lcom/google/android/exoplayer2/source/dash/d;->g:Z

    if-nez v9, :cond_89

    goto :goto_9b

    :cond_89
    iput-boolean v14, v5, Lcom/google/android/exoplayer2/source/dash/d;->h:Z

    iput-boolean v4, v5, Lcom/google/android/exoplayer2/source/dash/d;->g:Z

    check-cast v11, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    iget-object v5, v11, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object v9, v5, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v10, v5, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v:Lah/c2;

    invoke-virtual {v9, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v5}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z()V

    :cond_9b
    :goto_9b
    if-eqz v8, :cond_a3

    :goto_9d
    return-void

    :cond_9e
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    :cond_a3
    iget-wide v8, v0, Lcom/google/android/exoplayer2/source/dash/c;->f:J

    invoke-static {v8, v9}, Ld7/j0;->u(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lc5/f;->b(J)J

    move-result-wide v12

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget-wide v8, v5, Lk6/c;->a:J

    cmp-long v10, v8, v15

    if-nez v10, :cond_b8

    move-wide/from16 v17, v15

    goto :goto_c9

    :cond_b8
    iget v10, v0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    invoke-virtual {v5, v10}, Lk6/c;->b(I)Lk6/g;

    move-result-object v5

    iget-wide v10, v5, Lk6/g;->b:J

    add-long/2addr v8, v10

    invoke-static {v8, v9}, Lc5/f;->b(J)J

    move-result-wide v8

    sub-long v8, v12, v8

    move-wide/from16 v17, v8

    :goto_c9
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/16 v19, 0x0

    if-eqz v5, :cond_d6

    move-object/from16 v10, p5

    move-object/from16 v20, v19

    goto :goto_e5

    :cond_d6
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v14

    move-object/from16 v10, p5

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Li6/m;

    move-object/from16 v20, v5

    :goto_e5
    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v5}, Lb7/f;->length()I

    move-result v5

    new-array v11, v5, [Li6/n;

    const/4 v8, 0x0

    :goto_ee
    iget-object v9, v0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    if-ge v8, v5, :cond_148

    aget-object v9, v9, v8

    move-wide/from16 v27, v15

    iget-object v15, v9, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    move/from16 v29, v5

    const/16 v16, 0x0

    iget-wide v4, v9, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    move-object/from16 v21, v15

    iget-wide v14, v9, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    sget-object v22, Li6/n;->a:Li6/n$a;

    if-nez v21, :cond_109

    aput-object v22, v11, v8

    goto :goto_13f

    :cond_109
    move-wide/from16 v23, v4

    move-object/from16 v4, v21

    invoke-interface {v4, v14, v15, v12, v13}, Lj6/c;->f(JJ)J

    move-result-wide v4

    add-long v33, v4, v23

    invoke-virtual {v9, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->b(J)J

    move-result-wide v25

    if-eqz v20, :cond_120

    invoke-virtual/range {v20 .. v20}, Li6/m;->c()J

    move-result-wide v4

    :goto_11d
    move-wide/from16 v23, v4

    goto :goto_12f

    :cond_120
    iget-object v4, v9, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    invoke-interface {v4, v1, v2, v14, v15}, Lj6/c;->b(JJ)J

    move-result-wide v4

    add-long v31, v4, v23

    move-wide/from16 v35, v25

    invoke-static/range {v31 .. v36}, Ld7/j0;->l(JJJ)J

    move-result-wide v4

    goto :goto_11d

    :goto_12f
    cmp-long v4, v23, v33

    if-gez v4, :cond_136

    aput-object v22, v11, v8

    goto :goto_13f

    :cond_136
    new-instance v21, Lcom/google/android/exoplayer2/source/dash/c$c;

    move-object/from16 v22, v9

    invoke-direct/range {v21 .. v26}, Lcom/google/android/exoplayer2/source/dash/c$c;-><init>(Lcom/google/android/exoplayer2/source/dash/c$b;JJ)V

    aput-object v21, v11, v8

    :goto_13f
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v15, v27

    move/from16 v5, v29

    const/4 v4, 0x0

    const/4 v14, 0x1

    goto :goto_ee

    :cond_148
    move-wide/from16 v27, v15

    const/16 v16, 0x0

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget-boolean v4, v4, Lk6/c;->d:Z

    if-nez v4, :cond_157

    move-wide/from16 v23, v6

    move-wide/from16 v4, v27

    goto :goto_18d

    :cond_157
    aget-object v4, v9, v16

    invoke-virtual {v4, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->b(J)J

    move-result-wide v4

    aget-object v8, v9, v16

    invoke-virtual {v8, v4, v5}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v4

    iget-object v8, v0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget-wide v14, v8, Lk6/c;->a:J

    cmp-long v23, v14, v27

    if-nez v23, :cond_170

    move-wide/from16 v23, v6

    move-wide/from16 v6, v27

    goto :goto_181

    :cond_170
    move-wide/from16 v23, v6

    iget v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    invoke-virtual {v8, v6}, Lk6/c;->b(I)Lk6/g;

    move-result-object v6

    iget-wide v6, v6, Lk6/g;->b:J

    add-long/2addr v14, v6

    invoke-static {v14, v15}, Lc5/f;->b(J)J

    move-result-wide v6

    sub-long v6, v12, v6

    :goto_181
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    sub-long v4, v4, p1

    const-wide/16 v6, 0x0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :goto_18d
    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    move-wide/from16 v57, v4

    move-object v4, v9

    move-wide/from16 v8, v57

    move-object v5, v6

    move-wide/from16 v6, v23

    invoke-interface/range {v5 .. v11}, Lcom/google/android/exoplayer2/trackselection/b;->j(JJLjava/util/List;[Li6/n;)V

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v5}, Lcom/google/android/exoplayer2/trackselection/b;->a()I

    move-result v5

    aget-object v6, v4, v5

    iget-object v7, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iget-object v7, v7, Lk6/j;->b:Lq9/r;

    iget-object v8, v0, Lcom/google/android/exoplayer2/source/dash/c;->b:Lj6/a;

    invoke-virtual {v8, v7}, Lj6/a;->c(Ljava/util/List;)Lk6/b;

    move-result-object v7

    if-eqz v7, :cond_1d5

    iget-object v8, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    invoke-virtual {v7, v8}, Lk6/b;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d5

    new-instance v31, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-wide v8, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    iget-object v10, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iget-object v11, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-wide v14, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    move-object/from16 v39, v6

    move-object/from16 v35, v7

    move-wide/from16 v32, v8

    move-object/from16 v34, v10

    move-object/from16 v36, v11

    move-wide/from16 v37, v14

    invoke-direct/range {v31 .. v39}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    aput-object v31, v4, v5

    move-object/from16 v6, v31

    :cond_1d5
    iget-wide v4, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-wide v7, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    iget-object v9, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    iget-object v10, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    iget-object v11, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-object v14, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    if-eqz v11, :cond_239

    move-object v15, v11

    check-cast v15, Li6/d;

    iget-object v15, v15, Li6/d;->i:[Lcom/google/android/exoplayer2/Format;

    if-nez v15, :cond_1ed

    iget-object v15, v14, Lk6/j;->e:Lk6/i;

    goto :goto_1ef

    :cond_1ed
    move-object/from16 v15, v19

    :goto_1ef
    if-nez v9, :cond_1f5

    invoke-virtual {v14}, Lk6/j;->l()Lk6/i;

    move-result-object v19

    :cond_1f5
    move-wide/from16 v23, v4

    move-object/from16 v4, v19

    if-nez v15, :cond_200

    if-eqz v4, :cond_1fe

    goto :goto_200

    :cond_1fe
    :goto_1fe
    const/4 v4, 0x0

    goto :goto_23c

    :cond_200
    :goto_200
    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->o()Lcom/google/android/exoplayer2/Format;

    move-result-object v20

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->p()I

    move-result v21

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->g()Ljava/lang/Object;

    move-result-object v22

    if-eqz v15, :cond_21f

    iget-object v1, v10, Lk6/b;->a:Ljava/lang/String;

    invoke-virtual {v15, v4, v1}, Lk6/i;->a(Lk6/i;Ljava/lang/String;)Lk6/i;

    move-result-object v1

    if-nez v1, :cond_21d

    goto :goto_220

    :cond_21d
    move-object v15, v1

    goto :goto_220

    :cond_21f
    move-object v15, v4

    :goto_220
    iget-object v1, v10, Lk6/b;->a:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v14, v1, v15, v4}, Lj6/d;->a(Lk6/j;Ljava/lang/String;Lk6/i;I)Lc7/l;

    move-result-object v19

    new-instance v17, Li6/l;

    iget-object v1, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/c;->e:Lc7/i;

    move-object/from16 v23, v1

    move-object/from16 v18, v2

    invoke-direct/range {v17 .. v23}, Li6/l;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;Li6/f;)V

    move-object/from16 v1, v17

    iput-object v1, v3, Li6/g;->a:Li6/e;

    return-void

    :cond_239
    move-wide/from16 v23, v4

    goto :goto_1fe

    :goto_23c
    cmp-long v5, v7, v27

    if-eqz v5, :cond_242

    const/4 v15, 0x1

    goto :goto_243

    :cond_242
    const/4 v15, 0x0

    :goto_243
    invoke-interface {v9, v7, v8}, Lj6/c;->k(J)J

    move-result-wide v25

    const-wide/16 v21, 0x0

    cmp-long v16, v25, v21

    if-nez v16, :cond_250

    iput-boolean v15, v3, Li6/g;->b:Z

    return-void

    :cond_250
    invoke-interface {v9, v7, v8, v12, v13}, Lj6/c;->f(JJ)J

    move-result-wide v21

    add-long v33, v21, v23

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->b(J)J

    move-result-wide v35

    if-eqz v20, :cond_261

    invoke-virtual/range {v20 .. v20}, Li6/m;->c()J

    move-result-wide v12

    goto :goto_26b

    :cond_261
    invoke-interface {v9, v1, v2, v7, v8}, Lj6/c;->b(JJ)J

    move-result-wide v12

    add-long v31, v12, v23

    invoke-static/range {v31 .. v36}, Ld7/j0;->l(JJJ)J

    move-result-wide v12

    :goto_26b
    cmp-long v16, v12, v33

    if-gez v16, :cond_277

    new-instance v1, Lg6/b;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    return-void

    :cond_277
    cmp-long v16, v12, v35

    if-gtz v16, :cond_385

    iget-boolean v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->m:Z

    if-eqz v4, :cond_283

    if-ltz v16, :cond_283

    goto/16 :goto_385

    :cond_283
    if-eqz v15, :cond_291

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v15

    cmp-long v4, v15, v7

    if-ltz v4, :cond_291

    const/4 v4, 0x1

    iput-boolean v4, v3, Li6/g;->b:Z

    return-void

    :cond_291
    const/4 v4, 0x1

    int-to-long v1, v4

    sub-long v35, v35, v12

    const-wide/16 v15, 0x1

    move/from16 p1, v5

    add-long v4, v35, v15

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    if-eqz p1, :cond_2b3

    :goto_2a2
    const/4 v4, 0x1

    if-le v2, v4, :cond_2b3

    int-to-long v4, v2

    add-long/2addr v4, v12

    sub-long/2addr v4, v15

    invoke-virtual {v6, v4, v5}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v4

    cmp-long v1, v4, v7

    if-ltz v1, :cond_2b3

    add-int/lit8 v2, v2, -0x1

    goto :goto_2a2

    :cond_2b3
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2bc

    move-wide/from16 v47, p3

    goto :goto_2be

    :cond_2bc
    move-wide/from16 v47, v27

    :goto_2be
    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->o()Lcom/google/android/exoplayer2/Format;

    move-result-object v40

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->p()I

    move-result v41

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/trackselection/b;->g()Ljava/lang/Object;

    move-result-object v42

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v43

    sub-long v4, v12, v23

    invoke-interface {v9, v4, v5}, Lj6/c;->j(J)Lk6/i;

    move-result-object v1

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/c;->e:Lc7/i;

    const/16 v5, 0x8

    if-nez v11, :cond_319

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v45

    invoke-interface {v9}, Lj6/c;->c()Z

    move-result v2

    if-eqz v2, :cond_2eb

    goto :goto_2fb

    :cond_2eb
    cmp-long v2, v17, v27

    if-eqz v2, :cond_2fb

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v6

    cmp-long v2, v6, v17

    if-gtz v2, :cond_2f8

    goto :goto_2fb

    :cond_2f8
    const/16 v30, 0x0

    goto :goto_2fd

    :cond_2fb
    :goto_2fb
    const/16 v30, 0x1

    :goto_2fd
    if-eqz v30, :cond_300

    const/4 v5, 0x0

    :cond_300
    iget-object v2, v10, Lk6/b;->a:Ljava/lang/String;

    invoke-static {v14, v2, v1, v5}, Lj6/d;->a(Lk6/j;Ljava/lang/String;Lk6/i;I)Lc7/l;

    move-result-object v39

    new-instance v37, Li6/o;

    iget v1, v0, Lcom/google/android/exoplayer2/source/dash/c;->d:I

    move-object/from16 v50, v40

    move/from16 v49, v1

    move-object/from16 v38, v4

    move-wide/from16 v47, v12

    invoke-direct/range {v37 .. v50}, Li6/o;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJILcom/google/android/exoplayer2/Format;)V

    :goto_315
    move-object/from16 v1, v37

    goto/16 :goto_382

    :cond_319
    move-object/from16 v38, v4

    move-wide/from16 v51, v12

    const/4 v4, 0x1

    const/4 v11, 0x1

    :goto_31f
    if-ge v4, v2, :cond_339

    int-to-long v12, v4

    add-long v12, v51, v12

    sub-long v12, v12, v23

    invoke-interface {v9, v12, v13}, Lj6/c;->j(J)Lk6/i;

    move-result-object v12

    iget-object v13, v10, Lk6/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v12, v13}, Lk6/i;->a(Lk6/i;Ljava/lang/String;)Lk6/i;

    move-result-object v12

    if-nez v12, :cond_333

    goto :goto_339

    :cond_333
    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v4, v4, 0x1

    move-object v1, v12

    goto :goto_31f

    :cond_339
    :goto_339
    int-to-long v12, v11

    add-long v12, v51, v12

    sub-long/2addr v12, v15

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v45

    if-eqz p1, :cond_34a

    cmp-long v2, v7, v45

    if-gtz v2, :cond_34a

    move-wide/from16 v49, v7

    goto :goto_34c

    :cond_34a
    move-wide/from16 v49, v27

    :goto_34c
    invoke-interface {v9}, Lj6/c;->c()Z

    move-result v2

    if-eqz v2, :cond_353

    goto :goto_363

    :cond_353
    cmp-long v2, v17, v27

    if-eqz v2, :cond_363

    invoke-virtual {v6, v12, v13}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v7

    cmp-long v2, v7, v17

    if-gtz v2, :cond_360

    goto :goto_363

    :cond_360
    const/16 v30, 0x0

    goto :goto_365

    :cond_363
    :goto_363
    const/16 v30, 0x1

    :goto_365
    if-eqz v30, :cond_369

    const/4 v4, 0x0

    goto :goto_36b

    :cond_369
    const/16 v4, 0x8

    :goto_36b
    iget-object v2, v10, Lk6/b;->a:Ljava/lang/String;

    invoke-static {v14, v2, v1, v4}, Lj6/d;->a(Lk6/j;Ljava/lang/String;Lk6/i;I)Lc7/l;

    move-result-object v39

    iget-wide v1, v14, Lk6/j;->c:J

    neg-long v1, v1

    new-instance v37, Li6/j;

    iget-object v4, v6, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    move-wide/from16 v54, v1

    move-object/from16 v56, v4

    move/from16 v53, v11

    invoke-direct/range {v37 .. v56}, Li6/j;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJIJLi6/f;)V

    goto :goto_315

    :goto_382
    iput-object v1, v3, Li6/g;->a:Li6/e;

    return-void

    :cond_385
    :goto_385
    iput-boolean v15, v3, Li6/g;->b:Z

    return-void
.end method

.method public final j(JLjava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)I"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->l:Lg6/b;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v0}, Lb7/f;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_e

    goto :goto_15

    :cond_e
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->i:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v0, p1, p2, p3}, Lcom/google/android/exoplayer2/trackselection/b;->l(JLjava/util/List;)I

    move-result p1

    return p1

    :cond_15
    :goto_15
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public final k()Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lk6/j;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->j:Lk6/c;

    iget v1, p0, Lcom/google/android/exoplayer2/source/dash/c;->k:I

    invoke-virtual {v0, v1}, Lk6/c;->b(I)Lk6/g;

    move-result-object v0

    iget-object v0, v0, Lk6/g;->c:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/c;->c:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_13
    if-ge v4, v3, :cond_2d

    aget v5, v2, v4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lt v5, v6, :cond_1f

    const/4 v0, 0x0

    return-object v0

    :cond_1f
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk6/a;

    iget-object v5, v5, Lk6/a;->c:Ljava/util/List;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_2d
    return-object v1
.end method

.method public final release()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c;->h:[Lcom/google/android/exoplayer2/source/dash/c$b;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget-object v3, v0, v2

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    if-eqz v3, :cond_13

    check-cast v3, Li6/d;

    iget-object v3, v3, Li6/d;->a:Ll5/h;

    invoke-interface {v3}, Ll5/h;->release()V

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.c.a (com.google.android.exoplayer2.source.dash.c$a)
.class public final Lcom/google/android/exoplayer2/source/dash/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/dash/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lc7/i$a;


# direct methods
.method public constructor <init>(Lc7/i$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c$a;->a:Lc7/i$a;

    return-void
.end method


# virtual methods
.method public final a(Lc7/y;Lk6/c;Lj6/a;I[ILcom/google/android/exoplayer2/trackselection/b;IJZLjava/util/ArrayList;Lcom/google/android/exoplayer2/source/dash/d$c;Lc7/c0;)Lcom/google/android/exoplayer2/source/dash/c;
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v1, p13

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/c$a;->a:Lc7/i$a;

    invoke-interface {v2}, Lc7/i$a;->a()Lc7/i;

    move-result-object v11

    if-eqz v1, :cond_f

    invoke-interface {v11, v1}, Lc7/i;->h(Lc7/c0;)V

    :cond_f
    new-instance v3, Lcom/google/android/exoplayer2/source/dash/c;

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    move-wide/from16 v12, p8

    move/from16 v14, p10

    move-object/from16 v15, p11

    move-object/from16 v16, p12

    invoke-direct/range {v3 .. v16}, Lcom/google/android/exoplayer2/source/dash/c;-><init>(Lc7/y;Lk6/c;Lj6/a;I[ILcom/google/android/exoplayer2/trackselection/b;ILc7/i;JZLjava/util/ArrayList;Lcom/google/android/exoplayer2/source/dash/d$c;)V

    return-object v3
.end method

###### Class com.google.android.exoplayer2.source.dash.c.b (com.google.android.exoplayer2.source.dash.c$b)
.class public final Lcom/google/android/exoplayer2/source/dash/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Li6/f;

.field public final b:Lk6/j;

.field public final c:Lk6/b;

.field public final d:Lj6/c;

.field public final e:J

.field public final f:J


# direct methods
.method public constructor <init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    iput-wide p6, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iput-object p8, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    return-void
.end method


# virtual methods
.method public final a(JLk6/j;)Lcom/google/android/exoplayer2/source/dash/c$b;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lg6/b;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->b:Lk6/j;

    invoke-virtual {v1}, Lk6/j;->h()Lj6/c;

    move-result-object v9

    move-object v1, v9

    invoke-virtual/range {p3 .. p3}, Lk6/j;->h()Lj6/c;

    move-result-object v9

    if-nez v1, :cond_20

    move-object v9, v1

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-wide v7, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    return-object v1

    :cond_20
    move-object/from16 v20, v9

    move-object v9, v1

    move-object/from16 v1, v20

    invoke-interface {v9}, Lj6/c;->c()Z

    move-result v2

    if-nez v2, :cond_3c

    move-object v9, v1

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-wide v7, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    return-object v1

    :cond_3c
    move-object v2, v9

    move-object v9, v1

    move-object v1, v2

    move-wide/from16 v2, p1

    invoke-interface {v1, v2, v3}, Lj6/c;->k(J)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-nez v8, :cond_59

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    iget-wide v7, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    return-object v1

    :cond_59
    invoke-interface {v1}, Lj6/c;->d()J

    move-result-wide v6

    invoke-interface {v1, v6, v7}, Lj6/c;->a(J)J

    move-result-wide v10

    add-long/2addr v4, v6

    const-wide/16 v12, 0x1

    sub-long v12, v4, v12

    invoke-interface {v1, v12, v13}, Lj6/c;->a(J)J

    move-result-wide v14

    invoke-interface {v1, v12, v13, v2, v3}, Lj6/c;->e(JJ)J

    move-result-wide v12

    add-long/2addr v12, v14

    invoke-interface {v9}, Lj6/c;->d()J

    move-result-wide v14

    move-wide/from16 v16, v4

    invoke-interface {v9, v14, v15}, Lj6/c;->a(J)J

    move-result-wide v4

    move-wide/from16 v18, v6

    iget-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    cmp-long v8, v12, v4

    if-nez v8, :cond_86

    sub-long v4, v16, v14

    :goto_83
    add-long/2addr v4, v6

    :goto_84
    move-wide v7, v4

    goto :goto_9b

    :cond_86
    if-ltz v8, :cond_a7

    cmp-long v8, v4, v10

    if-gez v8, :cond_95

    invoke-interface {v9, v10, v11, v2, v3}, Lj6/c;->b(JJ)J

    move-result-wide v4

    sub-long v4, v4, v18

    sub-long v4, v6, v4

    goto :goto_84

    :cond_95
    invoke-interface {v1, v4, v5, v2, v3}, Lj6/c;->b(JJ)J

    move-result-wide v4

    sub-long/2addr v4, v14

    goto :goto_83

    :goto_9b
    new-instance v1, Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->c:Lk6/b;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/c$b;->a:Li6/f;

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/google/android/exoplayer2/source/dash/c$b;-><init>(JLk6/j;Lk6/b;Li6/f;JLj6/c;)V

    return-object v1

    :cond_a7
    new-instance v1, Lg6/b;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1
.end method

.method public final b(J)J
    .registers 10

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    iget-wide v1, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    invoke-interface {v0, v1, v2, p1, p2}, Lj6/c;->f(JJ)J

    move-result-wide v3

    iget-wide v5, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    add-long/2addr v3, v5

    invoke-interface {v0, v1, v2, p1, p2}, Lj6/c;->n(JJ)J

    move-result-wide p1

    add-long/2addr p1, v3

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method public final c(J)J
    .registers 8

    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    sub-long/2addr p1, v2

    iget-wide v2, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->e:J

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    invoke-interface {v4, p1, p2, v2, v3}, Lj6/c;->e(JJ)J

    move-result-wide p1

    add-long/2addr p1, v0

    return-wide p1
.end method

.method public final d(J)J
    .registers 5

    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->f:J

    sub-long/2addr p1, v0

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c$b;->d:Lj6/c;

    invoke-interface {v0, p1, p2}, Lj6/c;->a(J)J

    move-result-wide p1

    return-wide p1
.end method

###### Class com.google.android.exoplayer2.source.dash.c.C0086c (com.google.android.exoplayer2.source.dash.c$c)
.class public final Lcom/google/android/exoplayer2/source/dash/c$c;
.super Li6/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final e:Lcom/google/android/exoplayer2/source/dash/c$b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/c$b;JJ)V
    .registers 6

    invoke-direct {p0, p2, p3, p4, p5}, Li6/b;-><init>(JJ)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/c$c;->e:Lcom/google/android/exoplayer2/source/dash/c$b;

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 4

    invoke-virtual {p0}, Li6/b;->c()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c$c;->e:Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-wide v1, p0, Li6/b;->d:J

    invoke-virtual {v0, v1, v2}, Lcom/google/android/exoplayer2/source/dash/c$b;->d(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final b()J
    .registers 4

    invoke-virtual {p0}, Li6/b;->c()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/c$c;->e:Lcom/google/android/exoplayer2/source/dash/c$b;

    iget-wide v1, p0, Li6/b;->d:J

    invoke-virtual {v0, v1, v2}, Lcom/google/android/exoplayer2/source/dash/c$b;->c(J)J

    move-result-wide v0

    return-wide v0
.end method
