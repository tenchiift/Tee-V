###### Class g6.d (g6.d)
.class public final Lg6/d;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Lg6/o$a;


# instance fields
.field public final a:Lg6/o;

.field public b:Lg6/o$a;

.field public c:[Lg6/d$a;

.field public d:J

.field public e:J

.field public f:J


# direct methods
.method public constructor <init>(Lg6/o;ZJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/d;->a:Lg6/o;

    const/4 p1, 0x0

    new-array p1, p1, [Lg6/d$a;

    iput-object p1, p0, Lg6/d;->c:[Lg6/d$a;

    if-eqz p2, :cond_e

    move-wide p1, p3

    goto :goto_13

    :cond_e
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    :goto_13
    iput-wide p1, p0, Lg6/d;->d:J

    iput-wide p3, p0, Lg6/d;->e:J

    iput-wide p5, p0, Lg6/d;->f:J

    return-void
.end method


# virtual methods
.method public final a(Lg6/b0;)V
    .registers 2

    check-cast p1, Lg6/o;

    iget-object p1, p0, Lg6/d;->b:Lg6/o$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final b()Z
    .registers 6

    iget-wide v0, p0, Lg6/d;->d:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final c(J)J
    .registers 9

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lg6/d;->d:J

    iget-object v0, p0, Lg6/d;->c:[Lg6/d$a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v1, :cond_17

    aget-object v4, v0, v3

    if-eqz v4, :cond_14

    iput-boolean v2, v4, Lg6/d$a;->b:Z

    :cond_14
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_17
    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0, p1, p2}, Lg6/o;->c(J)J

    move-result-wide v0

    cmp-long v3, v0, p1

    if-eqz v3, :cond_33

    iget-wide p1, p0, Lg6/d;->e:J

    cmp-long v3, v0, p1

    if-ltz v3, :cond_34

    iget-wide p1, p0, Lg6/d;->f:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v5, p1, v3

    if-eqz v5, :cond_33

    cmp-long v3, v0, p1

    if-gtz v3, :cond_34

    :cond_33
    const/4 v2, 0x1

    :cond_34
    invoke-static {v2}, Ld7/a;->d(Z)V

    return-wide v0
.end method

.method public final e(Lg6/o;)V
    .registers 2

    iget-object p1, p0, Lg6/d;->b:Lg6/o$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 13

    iget-wide v0, p0, Lg6/d;->e:J

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    return-wide v0

    :cond_7
    iget-wide v3, p3, Lc5/m1;->a:J

    const-wide/16 v5, 0x0

    sub-long v7, p1, v0

    invoke-static/range {v3 .. v8}, Ld7/j0;->l(JJJ)J

    move-result-wide v0

    iget-wide v2, p3, Lc5/m1;->b:J

    iget-wide v4, p0, Lg6/d;->f:J

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v4, v6

    if-nez v8, :cond_22

    const-wide v4, 0x7fffffffffffffffL

    :goto_20
    move-wide v6, v4

    goto :goto_24

    :cond_22
    sub-long/2addr v4, p1

    goto :goto_20

    :goto_24
    const-wide/16 v4, 0x0

    invoke-static/range {v2 .. v7}, Ld7/j0;->l(JJJ)J

    move-result-wide v2

    iget-wide v4, p3, Lc5/m1;->a:J

    cmp-long v6, v0, v4

    if-nez v6, :cond_37

    iget-wide v4, p3, Lc5/m1;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_37

    goto :goto_3c

    :cond_37
    new-instance p3, Lc5/m1;

    invoke-direct {p3, v0, v1, v2, v3}, Lc5/m1;-><init>(JJ)V

    :goto_3c
    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0, p1, p2, p3}, Lg6/o;->f(JLc5/m1;)J

    move-result-wide p1

    return-wide p1
.end method

.method public final g()J
    .registers 8

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/b0;->g()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_18

    iget-wide v4, p0, Lg6/d;->f:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_17

    cmp-long v6, v0, v4

    if-ltz v6, :cond_17

    goto :goto_18

    :cond_17
    return-wide v0

    :cond_18
    :goto_18
    return-wide v2
.end method

.method public final h(Lg6/o$a;J)V
    .registers 4

    iput-object p1, p0, Lg6/d;->b:Lg6/o$a;

    iget-object p1, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {p1, p0, p2, p3}, Lg6/o;->h(Lg6/o$a;J)V

    return-void
.end method

.method public final i()J
    .registers 8

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/b0;->i()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_18

    iget-wide v4, p0, Lg6/d;->f:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_17

    cmp-long v6, v0, v4

    if-ltz v6, :cond_17

    goto :goto_18

    :cond_17
    return-wide v0

    :cond_18
    :goto_18
    return-wide v2
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/b0;->isLoading()Z

    move-result v0

    return v0
.end method

.method public final k()J
    .registers 10

    invoke-virtual {p0}, Lg6/d;->b()Z

    move-result v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_19

    iget-wide v3, p0, Lg6/d;->d:J

    iput-wide v1, p0, Lg6/d;->d:J

    invoke-virtual {p0}, Lg6/d;->k()J

    move-result-wide v5

    cmp-long v0, v5, v1

    if-eqz v0, :cond_18

    return-wide v5

    :cond_18
    return-wide v3

    :cond_19
    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/o;->k()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_24

    return-wide v1

    :cond_24
    iget-wide v0, p0, Lg6/d;->e:J

    const/4 v2, 0x0

    const/4 v5, 0x1

    cmp-long v6, v3, v0

    if-ltz v6, :cond_2e

    const/4 v0, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-wide v0, p0, Lg6/d;->f:J

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v0, v6

    if-eqz v8, :cond_3e

    cmp-long v6, v3, v0

    if-gtz v6, :cond_3f

    :cond_3e
    const/4 v2, 0x1

    :cond_3f
    invoke-static {v2}, Ld7/a;->d(Z)V

    return-wide v3
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 21

    move-object/from16 v0, p3

    array-length v1, v0

    new-array v1, v1, [Lg6/d$a;

    iput-object v1, p0, Lg6/d;->c:[Lg6/d$a;

    array-length v1, v0

    new-array v5, v1, [Lg6/a0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    array-length v3, v0

    const/4 v9, 0x0

    if-ge v2, v3, :cond_21

    iget-object v3, p0, Lg6/d;->c:[Lg6/d$a;

    aget-object v4, v0, v2

    check-cast v4, Lg6/d$a;

    aput-object v4, v3, v2

    if-eqz v4, :cond_1c

    iget-object v9, v4, Lg6/d$a;->a:Lg6/a0;

    :cond_1c
    aput-object v9, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_21
    iget-object v2, p0, Lg6/d;->a:Lg6/o;

    move-object v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p4

    move-wide/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lg6/o;->l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J

    move-result-wide v10

    invoke-virtual {p0}, Lg6/d;->b()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_103

    iget-wide v6, p0, Lg6/d;->e:J

    cmp-long v2, p5, v6

    if-nez v2, :cond_103

    const-wide/16 v12, 0x0

    cmp-long v2, v6, v12

    if-eqz v2, :cond_103

    array-length v2, p1

    const/4 v6, 0x0

    :goto_43
    if-ge v6, v2, :cond_103

    aget-object v7, p1, v6

    if-eqz v7, :cond_ff

    invoke-interface {v7}, Lcom/google/android/exoplayer2/trackselection/b;->o()Lcom/google/android/exoplayer2/Format;

    move-result-object v7

    iget-object v8, v7, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v7, v7, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    sget-object v12, Ld7/s;->a:Ljava/util/ArrayList;

    if-nez v8, :cond_57

    goto/16 :goto_fd

    :cond_57
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v12

    const/4 v13, -0x1

    sparse-switch v12, :sswitch_data_14c

    goto/16 :goto_e2

    :sswitch_61
    const-string v12, "audio/g711-mlaw"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6b

    goto/16 :goto_e2

    :cond_6b
    const/16 v13, 0xa

    goto/16 :goto_e2

    :sswitch_6f
    const-string v12, "audio/g711-alaw"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_79

    goto/16 :goto_e2

    :cond_79
    const/16 v13, 0x9

    goto/16 :goto_e2

    :sswitch_7d
    const-string v12, "audio/mpeg"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_87

    goto/16 :goto_e2

    :cond_87
    const/16 v13, 0x8

    goto/16 :goto_e2

    :sswitch_8b
    const-string v12, "audio/flac"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    goto :goto_e2

    :cond_94
    const/4 v13, 0x7

    goto :goto_e2

    :sswitch_96
    const-string v12, "audio/eac3"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9f

    goto :goto_e2

    :cond_9f
    const/4 v13, 0x6

    goto :goto_e2

    :sswitch_a1
    const-string v12, "audio/raw"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_aa

    goto :goto_e2

    :cond_aa
    const/4 v13, 0x5

    goto :goto_e2

    :sswitch_ac
    const-string v12, "audio/ac3"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b5

    goto :goto_e2

    :cond_b5
    const/4 v13, 0x4

    goto :goto_e2

    :sswitch_b7
    const-string v12, "audio/mp4a-latm"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_c0

    goto :goto_e2

    :cond_c0
    const/4 v13, 0x3

    goto :goto_e2

    :sswitch_c2
    const-string v12, "audio/mpeg-L2"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_cb

    goto :goto_e2

    :cond_cb
    const/4 v13, 0x2

    goto :goto_e2

    :sswitch_cd
    const-string v12, "audio/mpeg-L1"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d6

    goto :goto_e2

    :cond_d6
    const/4 v13, 0x1

    goto :goto_e2

    :sswitch_d8
    const-string v12, "audio/eac3-joc"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_e1

    goto :goto_e2

    :cond_e1
    const/4 v13, 0x0

    :goto_e2
    packed-switch v13, :pswitch_data_17a

    goto :goto_fd

    :pswitch_e6
    if-nez v7, :cond_e9

    goto :goto_fd

    :cond_e9
    invoke-static {v7}, Ld7/s;->f(Ljava/lang/String;)Ld7/s$b;

    move-result-object v7

    if-nez v7, :cond_f0

    goto :goto_fd

    :cond_f0
    iget v7, v7, Ld7/s$b;->b:I

    invoke-static {v7}, Le5/a;->c(I)I

    move-result v7

    if-eqz v7, :cond_fd

    const/16 v8, 0x10

    if-eq v7, v8, :cond_fd

    goto :goto_ff

    :cond_fd
    :goto_fd
    move-wide v2, v10

    goto :goto_108

    :cond_ff
    :goto_ff
    :pswitch_ff
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_43

    :cond_103
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    :goto_108
    iput-wide v2, p0, Lg6/d;->d:J

    cmp-long p1, v10, p5

    if-eqz p1, :cond_122

    iget-wide v2, p0, Lg6/d;->e:J

    cmp-long p1, v10, v2

    if-ltz p1, :cond_121

    iget-wide v2, p0, Lg6/d;->f:J

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long p1, v2, v6

    if-eqz p1, :cond_122

    cmp-long p1, v10, v2

    if-gtz p1, :cond_121

    goto :goto_122

    :cond_121
    const/4 v4, 0x0

    :cond_122
    :goto_122
    invoke-static {v4}, Ld7/a;->d(Z)V

    :goto_125
    array-length p1, v0

    if-ge v1, p1, :cond_14b

    aget-object p1, v5, v1

    if-nez p1, :cond_131

    iget-object p1, p0, Lg6/d;->c:[Lg6/d$a;

    aput-object v9, p1, v1

    goto :goto_142

    :cond_131
    iget-object v2, p0, Lg6/d;->c:[Lg6/d$a;

    aget-object v3, v2, v1

    if-eqz v3, :cond_13b

    iget-object v3, v3, Lg6/d$a;->a:Lg6/a0;

    if-eq v3, p1, :cond_142

    :cond_13b
    new-instance v3, Lg6/d$a;

    invoke-direct {v3, p0, p1}, Lg6/d$a;-><init>(Lg6/d;Lg6/a0;)V

    aput-object v3, v2, v1

    :cond_142
    :goto_142
    iget-object p1, p0, Lg6/d;->c:[Lg6/d$a;

    aget-object p1, p1, v1

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_125

    :cond_14b
    return-wide v10

    :sswitch_data_14c
    .sparse-switch
        -0x7e929daa -> :sswitch_d8
        -0x19cc928c -> :sswitch_cd
        -0x19cc928b -> :sswitch_c2
        -0x3313c2e -> :sswitch_b7
        0xb269698 -> :sswitch_ac
        0xb26d66f -> :sswitch_a1
        0x59ae0c65 -> :sswitch_96
        0x59aeaa01 -> :sswitch_8b
        0x59b1e81e -> :sswitch_7d
        0x71710385 -> :sswitch_6f
        0x717677f9 -> :sswitch_61
    .end sparse-switch

    :pswitch_data_17a
    .packed-switch 0x0
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
        :pswitch_e6
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
        :pswitch_ff
    .end packed-switch
.end method

.method public final n()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/o;->n()V

    return-void
.end method

.method public final o(J)Z
    .registers 4

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0, p1, p2}, Lg6/b0;->o(J)Z

    move-result p1

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0}, Lg6/o;->q()Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public final s(JZ)V
    .registers 5

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0, p1, p2, p3}, Lg6/o;->s(JZ)V

    return-void
.end method

.method public final t(J)V
    .registers 4

    iget-object v0, p0, Lg6/d;->a:Lg6/o;

    invoke-interface {v0, p1, p2}, Lg6/b0;->t(J)V

    return-void
.end method

###### Class g6.d.a (g6.d$a)
.class public final Lg6/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Lg6/a0;

.field public b:Z

.field public final synthetic c:Lg6/d;


# direct methods
.method public constructor <init>(Lg6/d;Lg6/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/d$a;->c:Lg6/d;

    iput-object p2, p0, Lg6/d$a;->a:Lg6/a0;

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

    iget-object v0, p0, Lg6/d$a;->a:Lg6/a0;

    invoke-interface {v0}, Lg6/a0;->a()V

    return-void
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 15

    iget-object v0, p0, Lg6/d$a;->c:Lg6/d;

    invoke-virtual {v0}, Lg6/d;->b()Z

    move-result v1

    const/4 v2, -0x3

    if-eqz v1, :cond_a

    return v2

    :cond_a
    iget-boolean v1, p0, Lg6/d$a;->b:Z

    const/4 v3, 0x4

    const/4 v4, -0x4

    if-eqz v1, :cond_13

    iput v3, p2, Lf5/a;->a:I

    return v4

    :cond_13
    iget-object v1, p0, Lg6/d$a;->a:Lg6/a0;

    invoke-interface {v1, p1, p2, p3}, Lg6/a0;->b(Lc5/p0;Lf5/g;I)I

    move-result p3

    const/4 v1, -0x5

    const-wide/high16 v5, -0x8000000000000000L

    if-ne p3, v1, :cond_4e

    iget-object p2, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p3, p2, Lcom/google/android/exoplayer2/Format;->C:I

    iget v2, p2, Lcom/google/android/exoplayer2/Format;->B:I

    if-nez v2, :cond_2d

    if-eqz p3, :cond_2c

    goto :goto_2d

    :cond_2c
    return v1

    :cond_2d
    :goto_2d
    iget-wide v3, v0, Lg6/d;->e:J

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    cmp-long v10, v3, v7

    if-eqz v10, :cond_37

    const/4 v2, 0x0

    :cond_37
    iget-wide v3, v0, Lg6/d;->f:J

    cmp-long v0, v3, v5

    if-eqz v0, :cond_3e

    const/4 p3, 0x0

    :cond_3e
    invoke-virtual {p2}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object p2

    iput v2, p2, Lcom/google/android/exoplayer2/Format$b;->A:I

    iput p3, p2, Lcom/google/android/exoplayer2/Format$b;->B:I

    new-instance p3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p3, p2}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p3, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    return v1

    :cond_4e
    iget-wide v7, v0, Lg6/d;->f:J

    cmp-long p1, v7, v5

    if-eqz p1, :cond_73

    if-ne p3, v4, :cond_5c

    iget-wide v9, p2, Lf5/g;->e:J

    cmp-long p1, v9, v7

    if-gez p1, :cond_6a

    :cond_5c
    if-ne p3, v2, :cond_73

    invoke-virtual {v0}, Lg6/d;->g()J

    move-result-wide v0

    cmp-long p1, v0, v5

    if-nez p1, :cond_73

    iget-boolean p1, p2, Lf5/g;->d:Z

    if-nez p1, :cond_73

    :cond_6a
    invoke-virtual {p2}, Lf5/g;->f()V

    iput v3, p2, Lf5/a;->a:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/d$a;->b:Z

    return v4

    :cond_73
    return p3
.end method

.method public final e(J)I
    .registers 4

    iget-object v0, p0, Lg6/d$a;->c:Lg6/d;

    invoke-virtual {v0}, Lg6/d;->b()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, -0x3

    return p1

    :cond_a
    iget-object v0, p0, Lg6/d$a;->a:Lg6/a0;

    invoke-interface {v0, p1, p2}, Lg6/a0;->e(J)I

    move-result p1

    return p1
.end method

.method public final isReady()Z
    .registers 2

    iget-object v0, p0, Lg6/d$a;->c:Lg6/d;

    invoke-virtual {v0}, Lg6/d;->b()Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lg6/d$a;->a:Lg6/a0;

    invoke-interface {v0}, Lg6/a0;->isReady()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method
