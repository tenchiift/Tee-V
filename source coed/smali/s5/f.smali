###### Class s5.f (s5.f)
.class public final Ls5/f;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;
.implements Ll5/u;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ld7/x;

.field public final c:Ld7/x;

.field public final d:Ld7/x;

.field public final e:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ls5/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ls5/h;

.field public final g:Ljava/util/ArrayList;

.field public h:I

.field public i:I

.field public j:J

.field public k:I

.field public l:Ld7/x;

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:Ll5/j;

.field public r:[Ls5/f$a;

.field public s:[[J

.field public t:I

.field public u:J

.field public v:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Ls5/f;->h:I

    new-instance p1, Ls5/h;

    invoke-direct {p1}, Ls5/h;-><init>()V

    iput-object p1, p0, Ls5/f;->f:Ls5/h;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ls5/f;->g:Ljava/util/ArrayList;

    new-instance p1, Ld7/x;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Ls5/f;->d:Ld7/x;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Ls5/f;->e:Ljava/util/ArrayDeque;

    new-instance p1, Ld7/x;

    sget-object v0, Ld7/t;->a:[B

    invoke-direct {p1, v0}, Ld7/x;-><init>([B)V

    iput-object p1, p0, Ls5/f;->a:Ld7/x;

    new-instance p1, Ld7/x;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Ls5/f;->b:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Ls5/f;->c:Ld7/x;

    const/4 p1, -0x1

    iput p1, p0, Ls5/f;->m:I

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 12

    iget-object v0, p0, Ls5/f;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Ls5/f;->k:I

    const/4 v1, -0x1

    iput v1, p0, Ls5/f;->m:I

    iput v0, p0, Ls5/f;->n:I

    iput v0, p0, Ls5/f;->o:I

    iput v0, p0, Ls5/f;->p:I

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-nez v4, :cond_30

    iget p1, p0, Ls5/f;->h:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_21

    iput v0, p0, Ls5/f;->h:I

    iput v0, p0, Ls5/f;->k:I

    return-void

    :cond_21
    iget-object p1, p0, Ls5/f;->f:Ls5/h;

    iget-object p2, p1, Ls5/h;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    iput v0, p1, Ls5/h;->b:I

    iget-object p1, p0, Ls5/f;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_30
    iget-object p1, p0, Ls5/f;->r:[Ls5/f$a;

    if-eqz p1, :cond_5c

    array-length p2, p1

    const/4 v2, 0x0

    :goto_36
    if-ge v2, p2, :cond_5c

    aget-object v3, p1, v2

    iget-object v4, v3, Ls5/f$a;->b:Ls5/m;

    iget-object v5, v4, Ls5/m;->f:[J

    invoke-static {v5, p3, p4, v0}, Ld7/j0;->f([JJZ)I

    move-result v5

    :goto_42
    if-ltz v5, :cond_50

    iget-object v6, v4, Ls5/m;->g:[I

    aget v6, v6, v5

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_4d

    goto :goto_51

    :cond_4d
    add-int/lit8 v5, v5, -0x1

    goto :goto_42

    :cond_50
    const/4 v5, -0x1

    :goto_51
    if-ne v5, v1, :cond_57

    invoke-virtual {v4, p3, p4}, Ls5/m;->a(J)I

    move-result v5

    :cond_57
    iput v5, v3, Ls5/f$a;->d:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_5c
    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ls5/f;->u:J

    return-wide v0
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Ls5/f;->q:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p1, v0, v0}, Ls5/i;->a(Ll5/i;ZZ)Z

    move-result p1

    return p1
.end method

.method public final g(J)Ll5/u$a;
    .registers 23

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, Ls5/f;->r:[Ls5/f$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v3, v3

    sget-object v4, Ll5/v;->c:Ll5/v;

    if-nez v3, :cond_14

    new-instance v1, Ll5/u$a;

    invoke-direct {v1, v4, v4}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v1

    :cond_14
    iget v3, v0, Ls5/f;->t:I

    const/4 v5, 0x0

    const/4 v6, -0x1

    const-wide/16 v9, -0x1

    if-eq v3, v6, :cond_62

    iget-object v11, v0, Ls5/f;->r:[Ls5/f$a;

    aget-object v3, v11, v3

    iget-object v3, v3, Ls5/f$a;->b:Ls5/m;

    iget-object v11, v3, Ls5/m;->f:[J

    invoke-static {v11, v1, v2, v5}, Ld7/j0;->f([JJZ)I

    move-result v12

    :goto_28
    if-ltz v12, :cond_36

    iget-object v13, v3, Ls5/m;->g:[I

    aget v13, v13, v12

    and-int/lit8 v13, v13, 0x1

    if-eqz v13, :cond_33

    goto :goto_37

    :cond_33
    add-int/lit8 v12, v12, -0x1

    goto :goto_28

    :cond_36
    const/4 v12, -0x1

    :goto_37
    if-ne v12, v6, :cond_3d

    invoke-virtual {v3, v1, v2}, Ls5/m;->a(J)I

    move-result v12

    :cond_3d
    iget-object v13, v3, Ls5/m;->c:[J

    if-ne v12, v6, :cond_47

    new-instance v1, Ll5/u$a;

    invoke-direct {v1, v4, v4}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v1

    :cond_47
    aget-wide v14, v11, v12

    aget-wide v16, v13, v12

    cmp-long v4, v14, v1

    if-gez v4, :cond_68

    iget v4, v3, Ls5/m;->b:I

    add-int/lit8 v4, v4, -0x1

    if-ge v12, v4, :cond_68

    invoke-virtual {v3, v1, v2}, Ls5/m;->a(J)I

    move-result v1

    if-eq v1, v6, :cond_68

    if-eq v1, v12, :cond_68

    aget-wide v2, v11, v1

    aget-wide v9, v13, v1

    goto :goto_6d

    :cond_62
    const-wide v16, 0x7fffffffffffffffL

    move-wide v14, v1

    :cond_68
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    :goto_6d
    move-wide/from16 v11, v16

    const/4 v1, 0x0

    :goto_70
    iget-object v4, v0, Ls5/f;->r:[Ls5/f$a;

    array-length v13, v4

    if-ge v1, v13, :cond_e3

    iget v13, v0, Ls5/f;->t:I

    if-eq v1, v13, :cond_d8

    aget-object v4, v4, v1

    iget-object v4, v4, Ls5/f$a;->b:Ls5/m;

    iget-object v13, v4, Ls5/m;->c:[J

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v7, v4, Ls5/m;->g:[I

    iget-object v8, v4, Ls5/m;->f:[J

    invoke-static {v8, v14, v15, v5}, Ld7/j0;->f([JJZ)I

    move-result v18

    :goto_8c
    if-ltz v18, :cond_9a

    aget v19, v7, v18

    and-int/lit8 v19, v19, 0x1

    if-eqz v19, :cond_97

    move/from16 v5, v18

    goto :goto_9b

    :cond_97
    add-int/lit8 v18, v18, -0x1

    goto :goto_8c

    :cond_9a
    const/4 v5, -0x1

    :goto_9b
    if-ne v5, v6, :cond_a1

    invoke-virtual {v4, v14, v15}, Ls5/m;->a(J)I

    move-result v5

    :cond_a1
    if-ne v5, v6, :cond_a6

    move-object/from16 p1, v7

    goto :goto_ae

    :cond_a6
    move-object/from16 p1, v7

    aget-wide v6, v13, v5

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    :goto_ae
    cmp-long v5, v2, v16

    if-eqz v5, :cond_d6

    const/4 v5, 0x0

    invoke-static {v8, v2, v3, v5}, Ld7/j0;->f([JJZ)I

    move-result v6

    :goto_b7
    if-ltz v6, :cond_c4

    aget v7, p1, v6

    and-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_c1

    :goto_bf
    const/4 v7, -0x1

    goto :goto_c6

    :cond_c1
    add-int/lit8 v6, v6, -0x1

    goto :goto_b7

    :cond_c4
    const/4 v6, -0x1

    goto :goto_bf

    :goto_c6
    if-ne v6, v7, :cond_cc

    invoke-virtual {v4, v2, v3}, Ls5/m;->a(J)I

    move-result v6

    :cond_cc
    if-ne v6, v7, :cond_cf

    goto :goto_de

    :cond_cf
    aget-wide v5, v13, v6

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    goto :goto_de

    :cond_d6
    const/4 v7, -0x1

    goto :goto_de

    :cond_d8
    const/4 v7, -0x1

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :goto_de
    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    goto :goto_70

    :cond_e3
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    new-instance v1, Ll5/v;

    invoke-direct {v1, v14, v15, v11, v12}, Ll5/v;-><init>(JJ)V

    cmp-long v4, v2, v16

    if-nez v4, :cond_f7

    new-instance v2, Ll5/u$a;

    invoke-direct {v2, v1, v1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v2

    :cond_f7
    new-instance v4, Ll5/v;

    invoke-direct {v4, v2, v3, v9, v10}, Ll5/v;-><init>(JJ)V

    new-instance v2, Ll5/u$a;

    invoke-direct {v2, v1, v4}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v2
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 41
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    :cond_6
    :goto_6
    iget v3, v1, Ls5/f;->h:I

    const v4, 0x66747970

    iget-object v5, v1, Ls5/f;->e:Ljava/util/ArrayDeque;

    iget-object v7, v1, Ls5/f;->c:Ld7/x;

    const/4 v10, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    const-wide/16 v16, -0x1

    const/4 v8, 0x1

    if-eqz v3, :cond_445

    const-wide/32 v18, 0x40000

    const/4 v9, 0x2

    if-eq v3, v8, :cond_3bb

    if-eq v3, v9, :cond_242

    const/4 v7, 0x3

    if-ne v3, v7, :cond_23c

    iget-object v3, v1, Ls5/f;->f:Ls5/h;

    const-wide/16 v20, 0x8

    iget-object v4, v3, Ls5/h;->a:Ljava/util/ArrayList;

    iget v5, v3, Ls5/h;->b:I

    if-eqz v5, :cond_218

    if-eq v5, v8, :cond_1e5

    const/16 v11, 0xb00

    const/16 v8, 0x890

    if-eq v5, v9, :cond_16c

    if-ne v5, v7, :cond_166

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v16

    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v18

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v20

    sub-long v18, v18, v20

    iget v3, v3, Ls5/h;->c:I

    int-to-long v12, v3

    sub-long v12, v18, v12

    long-to-int v3, v12

    new-instance v12, Ld7/x;

    invoke-direct {v12, v3}, Ld7/x;-><init>(I)V

    iget-object v13, v12, Ld7/x;->a:[B

    invoke-interface {v0, v13, v15, v3}, Ll5/i;->readFully([BII)V

    const/4 v0, 0x0

    :goto_55
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_15f

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/h$a;

    iget-wide v5, v3, Ls5/h$a;->a:J

    sub-long v5, v5, v16

    long-to-int v6, v5

    invoke-virtual {v12, v6}, Ld7/x;->A(I)V

    invoke-virtual {v12, v14}, Ld7/x;->B(I)V

    invoke-virtual {v12}, Ld7/x;->f()I

    move-result v5

    sget-object v6, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v12, v5, v6}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v19

    sparse-switch v19, :sswitch_data_5ec

    :goto_7d
    const/4 v13, -0x1

    goto :goto_b5

    :sswitch_7f
    const-string v14, "Super_SlowMotion_BGM"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_88

    goto :goto_7d

    :cond_88
    const/4 v13, 0x4

    goto :goto_b5

    :sswitch_8a
    const-string v14, "Super_SlowMotion_Deflickering_On"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_93

    goto :goto_7d

    :cond_93
    const/4 v13, 0x3

    goto :goto_b5

    :sswitch_95
    const-string v14, "Super_SlowMotion_Data"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_9e

    goto :goto_7d

    :cond_9e
    const/4 v13, 0x2

    goto :goto_b5

    :sswitch_a0
    const-string v14, "Super_SlowMotion_Edit_Data"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_a9

    goto :goto_7d

    :cond_a9
    const/4 v13, 0x1

    goto :goto_b5

    :sswitch_ab
    const-string v14, "SlowMotion_Data"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_b4

    goto :goto_7d

    :cond_b4
    const/4 v13, 0x0

    :goto_b5
    packed-switch v13, :pswitch_data_602

    const-string v0, "Invalid SEF name"

    invoke-static {v10, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_bf
    const/16 v14, 0xb01

    goto :goto_cd

    :pswitch_c2
    const/16 v14, 0xb04

    goto :goto_cd

    :pswitch_c5
    const/16 v14, 0xb00

    goto :goto_cd

    :pswitch_c8
    const/16 v14, 0xb03

    goto :goto_cd

    :pswitch_cb
    const/16 v14, 0x890

    :goto_cd
    iget v3, v3, Ls5/h$a;->b:I

    add-int/lit8 v5, v5, 0x8

    sub-int/2addr v3, v5

    if-eq v14, v8, :cond_e9

    if-eq v14, v11, :cond_15a

    const/16 v13, 0xb01

    if-eq v14, v13, :cond_15a

    const/16 v3, 0xb03

    if-eq v14, v3, :cond_15a

    const/16 v5, 0xb04

    if-ne v14, v5, :cond_e3

    goto :goto_15a

    :cond_e3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_e9
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12, v3, v6}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ls5/h;->e:Lp9/j;

    invoke-virtual {v6, v3}, Lp9/j;->a(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v3

    const/4 v6, 0x0

    :goto_f9
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v6, v5, :cond_150

    sget-object v5, Ls5/h;->d:Lp9/j;

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v13, v19

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v5, v13}, Lp9/j;->a(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v13

    if-ne v13, v7, :cond_14b

    :try_start_113
    invoke-interface {v5, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v28

    const/4 v13, 0x1

    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v30

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/16 v26, 0x1

    add-int/lit8 v5, v5, -0x1

    shl-int v32, v26, v5

    new-instance v27, Lcom/google/android/exoplayer2/metadata/mp4/SlowMotionData$Segment;

    invoke-direct/range {v27 .. v32}, Lcom/google/android/exoplayer2/metadata/mp4/SlowMotionData$Segment;-><init>(JJI)V

    move-object/from16 v5, v27

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_142
    .catch Ljava/lang/NumberFormatException; {:try_start_113 .. :try_end_142} :catch_145

    add-int/lit8 v6, v6, 0x1

    goto :goto_f9

    :catch_145
    move-exception v0

    invoke-static {v0, v10}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_14b
    invoke-static {v10, v10}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_150
    new-instance v3, Lcom/google/android/exoplayer2/metadata/mp4/SlowMotionData;

    invoke-direct {v3, v14}, Lcom/google/android/exoplayer2/metadata/mp4/SlowMotionData;-><init>(Ljava/util/ArrayList;)V

    iget-object v5, v1, Ls5/f;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_15a
    :goto_15a
    add-int/lit8 v0, v0, 0x1

    const/4 v14, 0x4

    goto/16 :goto_55

    :cond_15f
    const-wide/16 v5, 0x0

    iput-wide v5, v2, Ll5/t;->a:J

    :goto_163
    const/4 v13, 0x1

    goto/16 :goto_22f

    :cond_166
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_16c
    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v5

    iget v10, v3, Ls5/h;->c:I

    add-int/lit8 v10, v10, -0x14

    new-instance v12, Ld7/x;

    invoke-direct {v12, v10}, Ld7/x;-><init>(I)V

    iget-object v13, v12, Ld7/x;->a:[B

    invoke-interface {v0, v13, v15, v10}, Ll5/i;->readFully([BII)V

    const/4 v0, 0x0

    :goto_17f
    div-int/lit8 v13, v10, 0xc

    if-ge v0, v13, :cond_1cc

    invoke-virtual {v12, v9}, Ld7/x;->B(I)V

    invoke-virtual {v12}, Ld7/x;->g()S

    move-result v13

    if-eq v13, v8, :cond_1a5

    if-eq v13, v11, :cond_1a5

    const/16 v14, 0xb01

    if-eq v13, v14, :cond_1a2

    const/16 v8, 0xb03

    if-eq v13, v8, :cond_1a2

    const/16 v8, 0xb04

    if-eq v13, v8, :cond_1a9

    const/16 v13, 0x8

    invoke-virtual {v12, v13}, Ld7/x;->B(I)V

    move-object/from16 v18, v12

    goto :goto_1c2

    :cond_1a2
    const/16 v8, 0xb04

    goto :goto_1a9

    :cond_1a5
    const/16 v8, 0xb04

    const/16 v14, 0xb01

    :cond_1a9
    :goto_1a9
    iget v13, v3, Ls5/h;->c:I

    move-object/from16 v18, v12

    int-to-long v11, v13

    sub-long v11, v5, v11

    invoke-virtual/range {v18 .. v18}, Ld7/x;->f()I

    move-result v13

    int-to-long v8, v13

    sub-long/2addr v11, v8

    invoke-virtual/range {v18 .. v18}, Ld7/x;->f()I

    move-result v8

    new-instance v9, Ls5/h$a;

    invoke-direct {v9, v8, v11, v12}, Ls5/h$a;-><init>(IJ)V

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1c2
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v12, v18

    const/16 v8, 0x890

    const/4 v9, 0x2

    const/16 v11, 0xb00

    goto :goto_17f

    :cond_1cc
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d7

    const-wide/16 v5, 0x0

    iput-wide v5, v2, Ll5/t;->a:J

    goto :goto_163

    :cond_1d7
    iput v7, v3, Ls5/h;->b:I

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls5/h$a;

    iget-wide v3, v0, Ls5/h$a;->a:J

    iput-wide v3, v2, Ll5/t;->a:J

    goto/16 :goto_163

    :cond_1e5
    new-instance v4, Ld7/x;

    const/16 v13, 0x8

    invoke-direct {v4, v13}, Ld7/x;-><init>(I)V

    iget-object v5, v4, Ld7/x;->a:[B

    invoke-interface {v0, v5, v15, v13}, Ll5/i;->readFully([BII)V

    invoke-virtual {v4}, Ld7/x;->f()I

    move-result v5

    add-int/2addr v5, v13

    iput v5, v3, Ls5/h;->c:I

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v4

    const v5, 0x53454654

    if-eq v4, v5, :cond_207

    const-wide/16 v5, 0x0

    iput-wide v5, v2, Ll5/t;->a:J

    goto/16 :goto_163

    :cond_207
    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v4

    iget v0, v3, Ls5/h;->c:I

    add-int/lit8 v0, v0, -0xc

    int-to-long v6, v0

    sub-long/2addr v4, v6

    iput-wide v4, v2, Ll5/t;->a:J

    const/4 v0, 0x2

    iput v0, v3, Ls5/h;->b:I

    goto/16 :goto_163

    :cond_218
    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v4

    cmp-long v0, v4, v16

    if-eqz v0, :cond_228

    cmp-long v0, v4, v20

    if-gez v0, :cond_225

    goto :goto_228

    :cond_225
    sub-long v4, v4, v20

    goto :goto_22a

    :cond_228
    :goto_228
    const-wide/16 v4, 0x0

    :goto_22a
    iput-wide v4, v2, Ll5/t;->a:J

    const/4 v13, 0x1

    iput v13, v3, Ls5/h;->b:I

    :goto_22f
    iget-wide v2, v2, Ll5/t;->a:J

    const-wide/16 v24, 0x0

    cmp-long v0, v2, v24

    if-nez v0, :cond_444

    iput v15, v1, Ls5/f;->h:I

    iput v15, v1, Ls5/f;->k:I

    return v13

    :cond_23c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_242
    const-wide/16 v20, 0x8

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v3

    iget v5, v1, Ls5/f;->m:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_2c3

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x0

    const-wide v16, 0x7fffffffffffffffL

    const-wide v28, 0x7fffffffffffffffL

    const-wide v30, 0x7fffffffffffffffL

    :goto_261
    iget-object v14, v1, Ls5/f;->r:[Ls5/f$a;

    sget v23, Ld7/j0;->a:I

    const-wide v32, 0x7fffffffffffffffL

    array-length v5, v14

    if-ge v13, v5, :cond_2ad

    aget-object v5, v14, v13

    iget v6, v5, Ls5/f$a;->d:I

    iget-object v5, v5, Ls5/f$a;->b:Ls5/m;

    iget v14, v5, Ls5/m;->b:I

    if-ne v6, v14, :cond_278

    goto :goto_2aa

    :cond_278
    iget-object v5, v5, Ls5/m;->c:[J

    aget-wide v34, v5, v6

    iget-object v5, v1, Ls5/f;->s:[[J

    aget-object v5, v5, v13

    aget-wide v36, v5, v6

    sub-long v34, v34, v3

    const-wide/16 v24, 0x0

    cmp-long v5, v34, v24

    if-ltz v5, :cond_291

    cmp-long v5, v34, v18

    if-ltz v5, :cond_28f

    goto :goto_291

    :cond_28f
    const/4 v5, 0x0

    goto :goto_292

    :cond_291
    :goto_291
    const/4 v5, 0x1

    :goto_292
    if-nez v5, :cond_296

    if-nez v12, :cond_29c

    :cond_296
    if-ne v5, v12, :cond_2a2

    cmp-long v6, v34, v30

    if-gez v6, :cond_2a2

    :cond_29c
    move v12, v5

    move v9, v13

    move-wide/from16 v30, v34

    move-wide/from16 v28, v36

    :cond_2a2
    cmp-long v6, v36, v16

    if-gez v6, :cond_2aa

    move v11, v5

    move v8, v13

    move-wide/from16 v16, v36

    :cond_2aa
    :goto_2aa
    add-int/lit8 v13, v13, 0x1

    goto :goto_261

    :cond_2ad
    cmp-long v5, v16, v32

    if-eqz v5, :cond_2bc

    if-eqz v11, :cond_2bc

    const-wide/32 v5, 0xa00000

    add-long v16, v16, v5

    cmp-long v5, v28, v16

    if-gez v5, :cond_2bd

    :cond_2bc
    move v8, v9

    :cond_2bd
    iput v8, v1, Ls5/f;->m:I

    const/4 v6, -0x1

    if-ne v8, v6, :cond_2c3

    return v6

    :cond_2c3
    iget-object v5, v1, Ls5/f;->r:[Ls5/f$a;

    sget v6, Ld7/j0;->a:I

    iget v6, v1, Ls5/f;->m:I

    aget-object v5, v5, v6

    iget-object v6, v5, Ls5/f$a;->c:Ll5/w;

    iget-object v8, v5, Ls5/f$a;->a:Ls5/j;

    iget-object v9, v5, Ls5/f$a;->b:Ls5/m;

    iget v11, v5, Ls5/f$a;->d:I

    iget-object v12, v9, Ls5/m;->c:[J

    aget-wide v13, v12, v11

    iget-object v12, v9, Ls5/m;->d:[I

    aget v12, v12, v11

    sub-long v3, v13, v3

    iget v10, v1, Ls5/f;->n:I

    move-wide/from16 v16, v3

    int-to-long v3, v10

    add-long v3, v16, v3

    const-wide/16 v24, 0x0

    cmp-long v10, v3, v24

    if-ltz v10, :cond_2ee

    cmp-long v10, v3, v18

    if-ltz v10, :cond_2f2

    :cond_2ee
    const/16 v26, 0x1

    goto/16 :goto_3b8

    :cond_2f2
    iget v2, v8, Ls5/j;->g:I

    const/4 v13, 0x1

    if-ne v2, v13, :cond_2fb

    add-long v3, v3, v20

    add-int/lit8 v12, v12, -0x8

    :cond_2fb
    long-to-int v2, v3

    invoke-interface {v0, v2}, Ll5/i;->n(I)V

    iget v2, v8, Ls5/j;->j:I

    if-eqz v2, :cond_35d

    iget-object v3, v1, Ls5/f;->b:Ld7/x;

    iget-object v4, v3, Ld7/x;->a:[B

    aput-byte v15, v4, v15

    const/16 v26, 0x1

    aput-byte v15, v4, v26

    const/16 v27, 0x2

    aput-byte v15, v4, v27

    rsub-int/lit8 v7, v2, 0x4

    :goto_313
    iget v8, v1, Ls5/f;->o:I

    if-ge v8, v12, :cond_35a

    iget v8, v1, Ls5/f;->p:I

    if-nez v8, :cond_346

    invoke-interface {v0, v4, v7, v2}, Ll5/i;->readFully([BII)V

    iget v8, v1, Ls5/f;->n:I

    add-int/2addr v8, v2

    iput v8, v1, Ls5/f;->n:I

    invoke-virtual {v3, v15}, Ld7/x;->A(I)V

    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v8

    if-ltz v8, :cond_33e

    iput v8, v1, Ls5/f;->p:I

    iget-object v8, v1, Ls5/f;->a:Ld7/x;

    invoke-virtual {v8, v15}, Ld7/x;->A(I)V

    const/4 v10, 0x4

    invoke-interface {v6, v10, v8}, Ll5/w;->a(ILd7/x;)V

    iget v8, v1, Ls5/f;->o:I

    add-int/2addr v8, v10

    iput v8, v1, Ls5/f;->o:I

    add-int/2addr v12, v7

    goto :goto_313

    :cond_33e
    const-string v0, "Invalid NAL length"

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_346
    invoke-interface {v6, v0, v8, v15}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v8

    iget v10, v1, Ls5/f;->n:I

    add-int/2addr v10, v8

    iput v10, v1, Ls5/f;->n:I

    iget v10, v1, Ls5/f;->o:I

    add-int/2addr v10, v8

    iput v10, v1, Ls5/f;->o:I

    iget v10, v1, Ls5/f;->p:I

    sub-int/2addr v10, v8

    iput v10, v1, Ls5/f;->p:I

    goto :goto_313

    :cond_35a
    move/from16 v32, v12

    goto :goto_395

    :cond_35d
    iget-object v2, v8, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    iget-object v2, v2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v3, "audio/ac4"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37b

    iget v2, v1, Ls5/f;->o:I

    if-nez v2, :cond_379

    invoke-static {v12, v7}, Le5/c;->a(ILd7/x;)V

    const/4 v2, 0x7

    invoke-interface {v6, v2, v7}, Ll5/w;->a(ILd7/x;)V

    iget v3, v1, Ls5/f;->o:I

    add-int/2addr v3, v2

    iput v3, v1, Ls5/f;->o:I

    :cond_379
    add-int/lit8 v12, v12, 0x7

    :cond_37b
    :goto_37b
    iget v2, v1, Ls5/f;->o:I

    if-ge v2, v12, :cond_35a

    sub-int v2, v12, v2

    invoke-interface {v6, v0, v2, v15}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v2

    iget v3, v1, Ls5/f;->n:I

    add-int/2addr v3, v2

    iput v3, v1, Ls5/f;->n:I

    iget v3, v1, Ls5/f;->o:I

    add-int/2addr v3, v2

    iput v3, v1, Ls5/f;->o:I

    iget v3, v1, Ls5/f;->p:I

    sub-int/2addr v3, v2

    iput v3, v1, Ls5/f;->p:I

    goto :goto_37b

    :goto_395
    iget-object v0, v9, Ls5/m;->f:[J

    aget-wide v29, v0, v11

    iget-object v0, v9, Ls5/m;->g:[I

    aget v31, v0, v11

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v28, v6

    invoke-interface/range {v28 .. v34}, Ll5/w;->d(JIIILl5/w$a;)V

    iget v0, v5, Ls5/f$a;->d:I

    const/16 v26, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v5, Ls5/f$a;->d:I

    const/4 v6, -0x1

    iput v6, v1, Ls5/f;->m:I

    iput v15, v1, Ls5/f;->n:I

    iput v15, v1, Ls5/f;->o:I

    iput v15, v1, Ls5/f;->p:I

    return v15

    :goto_3b8
    iput-wide v13, v2, Ll5/t;->a:J

    return v26

    :cond_3bb
    iget-wide v6, v1, Ls5/f;->j:J

    iget v3, v1, Ls5/f;->k:I

    int-to-long v8, v3

    sub-long/2addr v6, v8

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v8

    add-long/2addr v8, v6

    iget-object v3, v1, Ls5/f;->l:Ld7/x;

    if-eqz v3, :cond_428

    iget-object v10, v3, Ld7/x;->a:[B

    iget v11, v1, Ls5/f;->k:I

    long-to-int v7, v6

    invoke-interface {v0, v10, v11, v7}, Ll5/i;->readFully([BII)V

    iget v6, v1, Ls5/f;->i:I

    if-ne v6, v4, :cond_40f

    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Ld7/x;->A(I)V

    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v4

    const v5, 0x71742020

    const v6, 0x68656963

    if-eq v4, v6, :cond_3ed

    if-eq v4, v5, :cond_3eb

    const/4 v4, 0x0

    goto :goto_3ee

    :cond_3eb
    const/4 v4, 0x1

    goto :goto_3ee

    :cond_3ed
    const/4 v4, 0x2

    :goto_3ee
    if-eqz v4, :cond_3f1

    goto :goto_40c

    :cond_3f1
    const/4 v10, 0x4

    invoke-virtual {v3, v10}, Ld7/x;->B(I)V

    :cond_3f5
    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v4

    if-lez v4, :cond_40b

    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v4

    if-eq v4, v6, :cond_407

    if-eq v4, v5, :cond_405

    const/4 v4, 0x0

    goto :goto_408

    :cond_405
    const/4 v4, 0x1

    goto :goto_408

    :cond_407
    const/4 v4, 0x2

    :goto_408
    if-eqz v4, :cond_3f5

    goto :goto_40c

    :cond_40b
    const/4 v4, 0x0

    :goto_40c
    iput v4, v1, Ls5/f;->v:I

    goto :goto_439

    :cond_40f
    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_439

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ls5/a$a;

    new-instance v5, Ls5/a$b;

    iget v6, v1, Ls5/f;->i:I

    invoke-direct {v5, v6, v3}, Ls5/a$b;-><init>(ILd7/x;)V

    iget-object v3, v4, Ls5/a$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_439

    :cond_428
    cmp-long v3, v6, v18

    if-gez v3, :cond_431

    long-to-int v3, v6

    invoke-interface {v0, v3}, Ll5/i;->n(I)V

    goto :goto_439

    :cond_431
    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v3

    add-long/2addr v3, v6

    iput-wide v3, v2, Ll5/t;->a:J

    const/4 v15, 0x1

    :cond_439
    :goto_439
    invoke-virtual {v1, v8, v9}, Ls5/f;->j(J)V

    if-eqz v15, :cond_6

    iget v3, v1, Ls5/f;->h:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_6

    const/4 v13, 0x1

    :cond_444
    return v13

    :cond_445
    const/4 v13, 0x1

    iget v3, v1, Ls5/f;->k:I

    iget-object v6, v1, Ls5/f;->d:Ld7/x;

    if-nez v3, :cond_46a

    iget-object v3, v6, Ld7/x;->a:[B

    const/16 v8, 0x8

    invoke-interface {v0, v3, v15, v8, v13}, Ll5/i;->e([BIIZ)Z

    move-result v3

    if-nez v3, :cond_459

    const/16 v22, -0x1

    return v22

    :cond_459
    iput v8, v1, Ls5/f;->k:I

    invoke-virtual {v6, v15}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v8

    iput-wide v8, v1, Ls5/f;->j:J

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v3

    iput v3, v1, Ls5/f;->i:I

    :cond_46a
    iget-wide v8, v1, Ls5/f;->j:J

    const-wide/16 v10, 0x1

    cmp-long v3, v8, v10

    if-nez v3, :cond_485

    iget-object v3, v6, Ld7/x;->a:[B

    const/16 v13, 0x8

    invoke-interface {v0, v3, v13, v13}, Ll5/i;->readFully([BII)V

    iget v3, v1, Ls5/f;->k:I

    add-int/2addr v3, v13

    iput v3, v1, Ls5/f;->k:I

    invoke-virtual {v6}, Ld7/x;->u()J

    move-result-wide v8

    iput-wide v8, v1, Ls5/f;->j:J

    goto :goto_4ac

    :cond_485
    const-wide/16 v24, 0x0

    cmp-long v3, v8, v24

    if-nez v3, :cond_4ac

    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v8

    cmp-long v3, v8, v16

    if-nez v3, :cond_49d

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/a$a;

    if-eqz v3, :cond_49d

    iget-wide v8, v3, Ls5/a$a;->b:J

    :cond_49d
    cmp-long v3, v8, v16

    if-eqz v3, :cond_4ac

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v10

    sub-long/2addr v8, v10

    iget v3, v1, Ls5/f;->k:I

    int-to-long v10, v3

    add-long/2addr v8, v10

    iput-wide v8, v1, Ls5/f;->j:J

    :cond_4ac
    :goto_4ac
    iget-wide v8, v1, Ls5/f;->j:J

    iget v3, v1, Ls5/f;->k:I

    int-to-long v10, v3

    cmp-long v12, v8, v10

    if-ltz v12, :cond_5e5

    iget v8, v1, Ls5/f;->i:I

    const v9, 0x6d6f6f76

    const v10, 0x68646c72    # 4.3148E24f

    const v11, 0x6d657461

    if-eq v8, v9, :cond_58f

    const v9, 0x7472616b

    if-eq v8, v9, :cond_58f

    const v9, 0x6d646961

    if-eq v8, v9, :cond_58f

    const v9, 0x6d696e66

    if-eq v8, v9, :cond_58f

    const v9, 0x7374626c

    if-eq v8, v9, :cond_58f

    const v9, 0x65647473

    if-eq v8, v9, :cond_58f

    if-ne v8, v11, :cond_4df

    goto/16 :goto_58f

    :cond_4df
    const v5, 0x6d646864

    if-eq v8, v5, :cond_533

    const v5, 0x6d766864

    if-eq v8, v5, :cond_533

    if-eq v8, v10, :cond_533

    const v5, 0x73747364

    if-eq v8, v5, :cond_533

    const v5, 0x73747473

    if-eq v8, v5, :cond_533

    const v5, 0x73747373

    if-eq v8, v5, :cond_533

    const v5, 0x63747473

    if-eq v8, v5, :cond_533

    const v5, 0x656c7374

    if-eq v8, v5, :cond_533

    const v5, 0x73747363

    if-eq v8, v5, :cond_533

    const v5, 0x7374737a

    if-eq v8, v5, :cond_533

    const v5, 0x73747a32

    if-eq v8, v5, :cond_533

    const v5, 0x7374636f

    if-eq v8, v5, :cond_533

    const v5, 0x636f3634

    if-eq v8, v5, :cond_533

    const v5, 0x746b6864

    if-eq v8, v5, :cond_533

    if-eq v8, v4, :cond_533

    const v4, 0x75647461

    if-eq v8, v4, :cond_533

    const v4, 0x6b657973

    if-eq v8, v4, :cond_533

    const v4, 0x696c7374

    if-ne v8, v4, :cond_536

    :cond_533
    const/16 v13, 0x8

    goto :goto_560

    :cond_536
    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v3

    iget v5, v1, Ls5/f;->k:I

    int-to-long v5, v5

    sub-long v10, v3, v5

    iget v3, v1, Ls5/f;->i:I

    const v4, 0x6d707664

    if-ne v3, v4, :cond_558

    new-instance v7, Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

    add-long v14, v10, v5

    iget-wide v3, v1, Ls5/f;->j:J

    sub-long v16, v3, v5

    const-wide/16 v8, 0x0

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v7 .. v17}, Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;-><init>(JJJJJ)V

    :cond_558
    const/4 v3, 0x0

    iput-object v3, v1, Ls5/f;->l:Ld7/x;

    const/4 v13, 0x1

    iput v13, v1, Ls5/f;->h:I

    goto/16 :goto_6

    :goto_560
    if-ne v3, v13, :cond_564

    const/4 v13, 0x1

    goto :goto_565

    :cond_564
    const/4 v13, 0x0

    :goto_565
    invoke-static {v13}, Ld7/a;->d(Z)V

    iget-wide v3, v1, Ls5/f;->j:J

    const-wide/32 v7, 0x7fffffff

    cmp-long v5, v3, v7

    if-gtz v5, :cond_573

    const/4 v13, 0x1

    goto :goto_574

    :cond_573
    const/4 v13, 0x0

    :goto_574
    invoke-static {v13}, Ld7/a;->d(Z)V

    new-instance v3, Ld7/x;

    iget-wide v4, v1, Ls5/f;->j:J

    long-to-int v5, v4

    invoke-direct {v3, v5}, Ld7/x;-><init>(I)V

    iget-object v4, v6, Ld7/x;->a:[B

    iget-object v5, v3, Ld7/x;->a:[B

    const/16 v13, 0x8

    invoke-static {v4, v15, v5, v15, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, v1, Ls5/f;->l:Ld7/x;

    const/4 v13, 0x1

    iput v13, v1, Ls5/f;->h:I

    goto/16 :goto_6

    :cond_58f
    :goto_58f
    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v3

    iget-wide v8, v1, Ls5/f;->j:J

    add-long/2addr v3, v8

    iget v6, v1, Ls5/f;->k:I

    int-to-long v12, v6

    sub-long/2addr v3, v12

    cmp-long v6, v8, v12

    if-eqz v6, :cond_5c7

    iget v6, v1, Ls5/f;->i:I

    if-ne v6, v11, :cond_5c7

    const/16 v13, 0x8

    invoke-virtual {v7, v13}, Ld7/x;->x(I)V

    iget-object v6, v7, Ld7/x;->a:[B

    invoke-interface {v0, v15, v6, v13}, Ll5/i;->f(I[BI)V

    sget-object v6, Ls5/b;->a:[B

    iget v6, v7, Ld7/x;->b:I

    const/4 v8, 0x4

    invoke-virtual {v7, v8}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    if-eq v8, v10, :cond_5bc

    add-int/lit8 v6, v6, 0x4

    :cond_5bc
    invoke-virtual {v7, v6}, Ld7/x;->A(I)V

    iget v6, v7, Ld7/x;->b:I

    invoke-interface {v0, v6}, Ll5/i;->n(I)V

    invoke-interface {v0}, Ll5/i;->d()V

    :cond_5c7
    new-instance v6, Ls5/a$a;

    iget v7, v1, Ls5/f;->i:I

    invoke-direct {v6, v7, v3, v4}, Ls5/a$a;-><init>(IJ)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v5, v1, Ls5/f;->j:J

    iget v7, v1, Ls5/f;->k:I

    int-to-long v7, v7

    cmp-long v9, v5, v7

    if-nez v9, :cond_5df

    invoke-virtual {v1, v3, v4}, Ls5/f;->j(J)V

    goto/16 :goto_6

    :cond_5df
    iput v15, v1, Ls5/f;->h:I

    iput v15, v1, Ls5/f;->k:I

    goto/16 :goto_6

    :cond_5e5
    const-string v0, "Atom size less than header length (unsupported)."

    invoke-static {v0}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :sswitch_data_5ec
    .sparse-switch
        -0x6604662e -> :sswitch_ab
        -0x4f6659e5 -> :sswitch_a0
        -0x4a96a712 -> :sswitch_95
        -0x3182f331 -> :sswitch_8a
        0x68f2d704 -> :sswitch_7f
    .end sparse-switch

    :pswitch_data_602
    .packed-switch 0x0
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
    .end packed-switch
.end method

.method public final j(J)V
    .registers 34
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v1, p0

    :cond_2
    :goto_2
    iget-object v0, v1, Ls5/f;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_68a

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls5/a$a;

    iget-wide v5, v2, Ls5/a$a;->b:J

    cmp-long v2, v5, p1

    if-nez v2, :cond_68a

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ls5/a$a;

    iget v2, v5, Ls5/a;->a:I

    const v6, 0x6d6f6f76

    if-ne v2, v6, :cond_675

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget v6, v1, Ls5/f;->v:I

    const/4 v13, 0x1

    if-ne v6, v13, :cond_30

    const/4 v11, 0x1

    goto :goto_31

    :cond_30
    const/4 v11, 0x0

    :goto_31
    new-instance v6, Ll5/q;

    invoke-direct {v6}, Ll5/q;-><init>()V

    const v7, 0x75647461

    invoke-virtual {v5, v7}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v7

    const v8, 0x68646c72    # 4.3148E24f

    const/4 v10, 0x4

    const v15, 0x696c7374

    const v4, 0x6d657461

    const/16 v9, 0x8

    const/4 v14, 0x0

    if-eqz v7, :cond_391

    sget-object v18, Ls5/b;->a:[B

    iget-object v7, v7, Ls5/a$b;->b:Ld7/x;

    invoke-virtual {v7, v9}, Ld7/x;->A(I)V

    move-object/from16 v19, v14

    move-object/from16 v20, v19

    :goto_57
    invoke-virtual {v7}, Ld7/x;->a()I

    move-result v12

    if-lt v12, v9, :cond_374

    iget v12, v7, Ld7/x;->b:I

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v21

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v3

    if-ne v3, v4, :cond_2f9

    invoke-virtual {v7, v12}, Ld7/x;->A(I)V

    add-int v3, v12, v21

    invoke-virtual {v7, v9}, Ld7/x;->B(I)V

    iget v4, v7, Ld7/x;->b:I

    invoke-virtual {v7, v10}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v10

    if-eq v10, v8, :cond_7e

    add-int/lit8 v4, v4, 0x4

    :cond_7e
    invoke-virtual {v7, v4}, Ld7/x;->A(I)V

    :goto_81
    iget v4, v7, Ld7/x;->b:I

    if-ge v4, v3, :cond_2f4

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v10

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    if-ne v8, v15, :cond_2e0

    invoke-virtual {v7, v4}, Ld7/x;->A(I)V

    add-int/2addr v4, v10

    invoke-virtual {v7, v9}, Ld7/x;->B(I)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_9b
    iget v8, v7, Ld7/x;->b:I

    if-ge v8, v4, :cond_2c9

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v10

    add-int/2addr v10, v8

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    const/16 v26, 0x8

    shr-int/lit8 v9, v8, 0x18

    and-int/lit16 v9, v9, 0xff

    const/16 v15, 0xa9

    const-string v13, "TCON"

    if-eq v9, v15, :cond_b8

    const/16 v15, 0xfd

    if-ne v9, v15, :cond_be

    :cond_b8
    move-object/from16 v29, v0

    move/from16 v30, v4

    goto/16 :goto_223

    :cond_be
    const v9, 0x676e7265

    if-ne v8, v9, :cond_ee

    :try_start_c3
    invoke-static {v7}, Ls5/e;->f(Ld7/x;)I

    move-result v8

    if-lez v8, :cond_d4

    sget-object v9, Ls5/e;->a:[Ljava/lang/String;

    const/16 v15, 0xc0

    if-gt v8, v15, :cond_d4

    add-int/lit8 v8, v8, -0x1

    aget-object v8, v9, v8

    goto :goto_d5

    :cond_d4
    move-object v8, v14

    :goto_d5
    if-eqz v8, :cond_dd

    new-instance v9, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    invoke-direct {v9, v13, v14, v8}, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e5

    :cond_dd
    const-string v8, "MetadataUtil"

    const-string v9, "Failed to parse standard genre code"

    invoke-static {v8, v9}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e4
    .catchall {:try_start_c3 .. :try_end_e4} :catchall_fa

    move-object v9, v14

    :goto_e5
    invoke-virtual {v7, v10}, Ld7/x;->A(I)V

    move-object/from16 v29, v0

    move/from16 v30, v4

    goto/16 :goto_2b3

    :cond_ee
    const v9, 0x6469736b

    if-ne v8, v9, :cond_fd

    :try_start_f3
    const-string v9, "TPOS"

    invoke-static {v8, v7, v9}, Ls5/e;->c(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :catchall_fa
    move-exception v0

    goto/16 :goto_2c5

    :cond_fd
    const v9, 0x74726b6e

    if-ne v8, v9, :cond_109

    const-string v9, "TRCK"

    invoke-static {v8, v7, v9}, Ls5/e;->c(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :cond_109
    const v9, 0x746d706f

    if-ne v8, v9, :cond_117

    const-string v9, "TBPM"

    const/4 v13, 0x1

    const/4 v15, 0x0

    invoke-static {v8, v9, v7, v13, v15}, Ls5/e;->e(ILjava/lang/String;Ld7/x;ZZ)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v9

    goto :goto_e5

    :cond_117
    const v9, 0x6370696c

    if-ne v8, v9, :cond_124

    const-string v9, "TCMP"

    const/4 v13, 0x1

    invoke-static {v8, v9, v7, v13, v13}, Ls5/e;->e(ILjava/lang/String;Ld7/x;ZZ)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v9

    goto :goto_e5

    :cond_124
    const v9, 0x636f7672

    if-ne v8, v9, :cond_12e

    invoke-static {v7}, Ls5/e;->b(Ld7/x;)Lcom/google/android/exoplayer2/metadata/id3/ApicFrame;

    move-result-object v9

    goto :goto_e5

    :cond_12e
    const v9, 0x61415254

    if-ne v8, v9, :cond_13a

    const-string v9, "TPE2"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :cond_13a
    const v9, 0x736f6e6d

    if-ne v8, v9, :cond_146

    const-string v9, "TSOT"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :cond_146
    const v9, 0x736f616c

    if-ne v8, v9, :cond_152

    const-string v9, "TSO2"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :cond_152
    const v9, 0x736f6172

    if-ne v8, v9, :cond_15e

    const-string v9, "TSOA"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_e5

    :cond_15e
    const v9, 0x736f6161

    if-ne v8, v9, :cond_16b

    const-string v9, "TSOP"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_16b
    const v9, 0x736f636f

    if-ne v8, v9, :cond_178

    const-string v9, "TSOC"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_178
    const v9, 0x72746e67

    if-ne v8, v9, :cond_186

    const-string v9, "ITUNESADVISORY"

    const/4 v15, 0x0

    invoke-static {v8, v9, v7, v15, v15}, Ls5/e;->e(ILjava/lang/String;Ld7/x;ZZ)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_186
    const v9, 0x70676170

    if-ne v8, v9, :cond_195

    const-string v9, "ITUNESGAPLESS"

    const/4 v13, 0x1

    const/4 v15, 0x0

    invoke-static {v8, v9, v7, v15, v13}, Ls5/e;->e(ILjava/lang/String;Ld7/x;ZZ)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_195
    const v9, 0x736f736e

    if-ne v8, v9, :cond_1a2

    const-string v9, "TVSHOWSORT"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_1a2
    const v9, 0x74767368

    if-ne v8, v9, :cond_1af

    const-string v9, "TVSHOW"

    invoke-static {v8, v7, v9}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_e5

    :cond_1af
    const v9, 0x2d2d2d2d

    if-ne v8, v9, :cond_21d

    move-object v13, v14

    move-object v15, v13

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_1b8
    iget v14, v7, Ld7/x;->b:I

    if-ge v14, v10, :cond_1f6

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v19

    move-object/from16 v29, v0

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v0

    move/from16 v30, v4

    const/4 v4, 0x4

    invoke-virtual {v7, v4}, Ld7/x;->B(I)V

    const v4, 0x6d65616e

    if-ne v0, v4, :cond_1d8

    add-int/lit8 v0, v19, -0xc

    invoke-virtual {v7, v0}, Ld7/x;->m(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_1f1

    :cond_1d8
    const v4, 0x6e616d65

    if-ne v0, v4, :cond_1e4

    add-int/lit8 v0, v19, -0xc

    invoke-virtual {v7, v0}, Ld7/x;->m(I)Ljava/lang/String;

    move-result-object v15

    goto :goto_1f1

    :cond_1e4
    const v4, 0x64617461

    if-ne v0, v4, :cond_1ec

    move v8, v14

    move/from16 v9, v19

    :cond_1ec
    add-int/lit8 v0, v19, -0xc

    invoke-virtual {v7, v0}, Ld7/x;->B(I)V

    :goto_1f1
    move-object/from16 v0, v29

    move/from16 v4, v30

    goto :goto_1b8

    :cond_1f6
    move-object/from16 v29, v0

    move/from16 v30, v4

    if-eqz v13, :cond_217

    if-eqz v15, :cond_217

    const/4 v0, -0x1

    if-ne v8, v0, :cond_202

    goto :goto_217

    :cond_202
    invoke-virtual {v7, v8}, Ld7/x;->A(I)V

    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Ld7/x;->B(I)V

    add-int/lit8 v9, v9, -0x10

    invoke-virtual {v7, v9}, Ld7/x;->m(I)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lcom/google/android/exoplayer2/metadata/id3/InternalFrame;

    invoke-direct {v4, v13, v15, v0}, Lcom/google/android/exoplayer2/metadata/id3/InternalFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_215
    .catchall {:try_start_f3 .. :try_end_215} :catchall_fa

    move-object v9, v4

    goto :goto_218

    :cond_217
    :goto_217
    const/4 v9, 0x0

    :goto_218
    invoke-virtual {v7, v10}, Ld7/x;->A(I)V

    goto/16 :goto_2b3

    :cond_21d
    move-object/from16 v29, v0

    move/from16 v30, v4

    goto/16 :goto_29b

    :goto_223
    const v0, 0xffffff

    and-int/2addr v0, v8

    const v4, 0x636d74

    if-ne v0, v4, :cond_231

    :try_start_22c
    invoke-static {v8, v7}, Ls5/e;->a(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/CommentFrame;

    move-result-object v9

    goto :goto_218

    :cond_231
    const v4, 0x6e616d

    if-eq v0, v4, :cond_2ab

    const v4, 0x74726b

    if-ne v0, v4, :cond_23d

    goto/16 :goto_2ab

    :cond_23d
    const v4, 0x636f6d

    if-eq v0, v4, :cond_2a3

    const v4, 0x777274

    if-ne v0, v4, :cond_248

    goto :goto_2a3

    :cond_248
    const v4, 0x646179

    if-ne v0, v4, :cond_254

    const-string v0, "TDRC"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_254
    const v4, 0x415254

    if-ne v0, v4, :cond_260

    const-string v0, "TPE1"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_260
    const v4, 0x746f6f

    if-ne v0, v4, :cond_26c

    const-string v0, "TSSE"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_26c
    const v4, 0x616c62

    if-ne v0, v4, :cond_278

    const-string v0, "TALB"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_278
    const v4, 0x6c7972

    if-ne v0, v4, :cond_284

    const-string v0, "USLT"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_284
    const v4, 0x67656e

    if-ne v0, v4, :cond_28e

    invoke-static {v8, v7, v13}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto :goto_218

    :cond_28e
    const v4, 0x677270

    if-ne v0, v4, :cond_29b

    const-string v0, "TIT1"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_218

    :cond_29b
    :goto_29b
    invoke-static {v8}, Ls5/a;->a(I)Ljava/lang/String;
    :try_end_29e
    .catchall {:try_start_22c .. :try_end_29e} :catchall_fa

    invoke-virtual {v7, v10}, Ld7/x;->A(I)V

    const/4 v9, 0x0

    goto :goto_2b3

    :cond_2a3
    :goto_2a3
    :try_start_2a3
    const-string v0, "TCOM"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9

    goto/16 :goto_218

    :cond_2ab
    :goto_2ab
    const-string v0, "TIT2"

    invoke-static {v8, v7, v0}, Ls5/e;->d(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v9
    :try_end_2b1
    .catchall {:try_start_2a3 .. :try_end_2b1} :catchall_fa

    goto/16 :goto_218

    :goto_2b3
    if-eqz v9, :cond_2b8

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2b8
    move-object/from16 v0, v29

    move/from16 v4, v30

    const/16 v9, 0x8

    const/4 v13, 0x1

    const/4 v14, 0x0

    const v15, 0x696c7374

    goto/16 :goto_9b

    :goto_2c5
    invoke-virtual {v7, v10}, Ld7/x;->A(I)V

    throw v0

    :cond_2c9
    move-object/from16 v29, v0

    const/16 v26, 0x8

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d7

    :goto_2d3
    const/16 v19, 0x0

    goto/16 :goto_35d

    :cond_2d7
    new-instance v0, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v0, v3}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    move-object/from16 v19, v0

    goto/16 :goto_35d

    :cond_2e0
    move-object/from16 v29, v0

    const/16 v26, 0x8

    add-int/2addr v4, v10

    invoke-virtual {v7, v4}, Ld7/x;->A(I)V

    const v8, 0x68646c72    # 4.3148E24f

    const/16 v9, 0x8

    const/4 v13, 0x1

    const/4 v14, 0x0

    const v15, 0x696c7374

    goto/16 :goto_81

    :cond_2f4
    move-object/from16 v29, v0

    const/16 v26, 0x8

    goto :goto_2d3

    :cond_2f9
    move-object/from16 v29, v0

    const/16 v26, 0x8

    const v0, 0x736d7461

    if-ne v3, v0, :cond_35d

    invoke-virtual {v7, v12}, Ld7/x;->A(I)V

    add-int v0, v12, v21

    const/16 v3, 0xc

    invoke-virtual {v7, v3}, Ld7/x;->B(I)V

    :goto_30c
    iget v3, v7, Ld7/x;->b:I

    if-ge v3, v0, :cond_321

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v4

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    const v9, 0x73617574

    if-ne v8, v9, :cond_358

    const/16 v0, 0xe

    if-ge v4, v0, :cond_324

    :cond_321
    :goto_321
    const/16 v20, 0x0

    goto :goto_35d

    :cond_324
    const/4 v0, 0x5

    invoke-virtual {v7, v0}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->q()I

    move-result v0

    const/16 v3, 0xc

    if-eq v0, v3, :cond_335

    const/16 v4, 0xd

    if-eq v0, v4, :cond_335

    goto :goto_321

    :cond_335
    if-ne v0, v3, :cond_33b

    const/high16 v0, 0x43700000    # 240.0f

    :goto_339
    const/4 v13, 0x1

    goto :goto_33e

    :cond_33b
    const/high16 v0, 0x42f00000    # 120.0f

    goto :goto_339

    :goto_33e
    invoke-virtual {v7, v13}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->q()I

    move-result v3

    new-instance v4, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v8, Lcom/google/android/exoplayer2/metadata/mp4/SmtaMetadataEntry;

    invoke-direct {v8, v3, v0}, Lcom/google/android/exoplayer2/metadata/mp4/SmtaMetadataEntry;-><init>(IF)V

    new-array v0, v13, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/16 v22, 0x0

    aput-object v8, v0, v22

    invoke-direct {v4, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object/from16 v20, v4

    goto :goto_35d

    :cond_358
    add-int/2addr v3, v4

    invoke-virtual {v7, v3}, Ld7/x;->A(I)V

    goto :goto_30c

    :cond_35d
    :goto_35d
    add-int v12, v12, v21

    invoke-virtual {v7, v12}, Ld7/x;->A(I)V

    move-object/from16 v0, v29

    const v4, 0x6d657461

    const v8, 0x68646c72    # 4.3148E24f

    const/16 v9, 0x8

    const/4 v10, 0x4

    const/4 v13, 0x1

    const/4 v14, 0x0

    const v15, 0x696c7374

    goto/16 :goto_57

    :cond_374
    move-object/from16 v29, v0

    move-object/from16 v14, v19

    move-object/from16 v0, v20

    const/16 v26, 0x8

    invoke-static {v14, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz v3, :cond_38d

    invoke-virtual {v6, v3}, Ll5/q;->b(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    :cond_38d
    const v4, 0x6d657461

    goto :goto_397

    :cond_391
    move-object/from16 v29, v0

    const/16 v26, 0x8

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_397
    invoke-virtual {v5, v4}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v4

    if-eqz v4, :cond_48c

    sget-object v7, Ls5/b;->a:[B

    const v7, 0x68646c72    # 4.3148E24f

    invoke-virtual {v4, v7}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v7

    const v8, 0x6b657973

    invoke-virtual {v4, v8}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v8

    const v9, 0x696c7374

    invoke-virtual {v4, v9}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    if-eqz v7, :cond_48c

    if-eqz v8, :cond_48c

    if-eqz v4, :cond_48c

    iget-object v7, v7, Ls5/a$b;->b:Ld7/x;

    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v7

    const v9, 0x6d647461

    if-eq v7, v9, :cond_3cc

    goto/16 :goto_48c

    :cond_3cc
    iget-object v7, v8, Ls5/a$b;->b:Ld7/x;

    const/16 v8, 0xc

    invoke-virtual {v7, v8}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    new-array v9, v8, [Ljava/lang/String;

    const/4 v10, 0x0

    :goto_3da
    if-ge v10, v8, :cond_3f1

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v12

    const/4 v13, 0x4

    invoke-virtual {v7, v13}, Ld7/x;->B(I)V

    add-int/lit8 v12, v12, -0x8

    sget-object v14, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v12, v14}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_3da

    :cond_3f1
    iget-object v4, v4, Ls5/a$b;->b:Ld7/x;

    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Ld7/x;->A(I)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    :goto_3fd
    invoke-virtual {v4}, Ld7/x;->a()I

    move-result v12

    if-le v12, v7, :cond_479

    iget v12, v4, Ld7/x;->b:I

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v13

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v14

    const/16 v28, 0x1

    add-int/lit8 v14, v14, -0x1

    if-ltz v14, :cond_45f

    if-ge v14, v8, :cond_45f

    aget-object v14, v9, v14

    add-int v15, v12, v13

    :goto_419
    iget v7, v4, Ld7/x;->b:I

    if-ge v7, v15, :cond_452

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v16

    move-object/from16 v17, v0

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v0

    move-object/from16 v19, v3

    const v3, 0x64617461

    if-ne v0, v3, :cond_446

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v0

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v7

    add-int/lit8 v15, v16, -0x10

    new-array v3, v15, [B

    move-object/from16 v20, v5

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3, v15}, Ld7/x;->c(I[BI)V

    new-instance v5, Lcom/google/android/exoplayer2/metadata/mp4/MdtaMetadataEntry;

    invoke-direct {v5, v7, v0, v14, v3}, Lcom/google/android/exoplayer2/metadata/mp4/MdtaMetadataEntry;-><init>(IILjava/lang/String;[B)V

    goto :goto_459

    :cond_446
    move-object/from16 v20, v5

    add-int v7, v7, v16

    invoke-virtual {v4, v7}, Ld7/x;->A(I)V

    move-object/from16 v0, v17

    move-object/from16 v3, v19

    goto :goto_419

    :cond_452
    move-object/from16 v17, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v5

    const/4 v5, 0x0

    :goto_459
    if-eqz v5, :cond_46c

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_46c

    :cond_45f
    move-object/from16 v17, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v5

    const-string v0, "AtomParsers"

    const-string v3, "Skipped metadata with unknown key index: "

    invoke-static {v14, v3, v0}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_46c
    :goto_46c
    add-int/2addr v12, v13

    invoke-virtual {v4, v12}, Ld7/x;->A(I)V

    move-object/from16 v0, v17

    move-object/from16 v3, v19

    move-object/from16 v5, v20

    const/16 v7, 0x8

    goto :goto_3fd

    :cond_479
    move-object/from16 v17, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v5

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_486

    goto :goto_492

    :cond_486
    new-instance v0, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v0, v10}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    goto :goto_493

    :cond_48c
    :goto_48c
    move-object/from16 v17, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v5

    :goto_492
    const/4 v0, 0x0

    :goto_493
    new-instance v12, Landroidx/appcompat/widget/y;

    const/16 v3, 0xf

    invoke-direct {v12, v3}, Landroidx/appcompat/widget/y;-><init>(I)V

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v5, v20

    invoke-static/range {v5 .. v12}, Ls5/b;->e(Ls5/a$a;Ll5/q;JLcom/google/android/exoplayer2/drm/DrmInitData;ZZLp9/d;)Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, v1, Ls5/f;->q:Ll5/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v9, -0x1

    const/4 v10, 0x0

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    :goto_4b7
    if-ge v10, v5, :cond_5e6

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ls5/m;

    const-wide v20, -0x7fffffffffffffffL    # -4.9E-324

    iget v7, v15, Ls5/m;->b:I

    if-nez v7, :cond_4d5

    move-object/from16 v26, v0

    move-object/from16 v16, v3

    move/from16 v18, v5

    move-object/from16 v25, v6

    move/from16 v27, v10

    const/4 v13, -0x1

    goto/16 :goto_5da

    :cond_4d5
    iget-object v7, v15, Ls5/m;->a:Ls5/j;

    const-wide/16 v23, 0x0

    iget-wide v13, v7, Ls5/j;->e:J

    iget v8, v7, Ls5/j;->b:I

    cmp-long v16, v13, v20

    if-eqz v16, :cond_4e2

    goto :goto_4e4

    :cond_4e2
    iget-wide v13, v15, Ls5/m;->h:J

    :goto_4e4
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    move-object/from16 v16, v3

    new-instance v3, Ls5/f$a;

    move/from16 v18, v5

    invoke-interface {v4, v10, v8}, Ll5/j;->b(II)Ll5/w;

    move-result-object v5

    invoke-direct {v3, v7, v15, v5}, Ls5/f$a;-><init>(Ls5/j;Ls5/m;Ll5/w;)V

    iget v5, v15, Ls5/m;->e:I

    add-int/lit8 v5, v5, 0x1e

    iget-object v7, v7, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v7}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v7

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->l:I

    const/4 v5, 0x2

    if-ne v8, v5, :cond_517

    cmp-long v5, v13, v23

    if-lez v5, :cond_517

    iget v5, v15, Ls5/m;->b:I

    const/4 v15, 0x1

    if-le v5, v15, :cond_518

    int-to-float v5, v5

    long-to-float v13, v13

    const v14, 0x49742400    # 1000000.0f

    div-float/2addr v13, v14

    div-float/2addr v5, v13

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->r:F

    goto :goto_518

    :cond_517
    const/4 v15, 0x1

    :cond_518
    :goto_518
    if-ne v8, v15, :cond_527

    iget v5, v6, Ll5/q;->a:I

    const/4 v13, -0x1

    if-eq v5, v13, :cond_527

    iget v14, v6, Ll5/q;->b:I

    if-eq v14, v13, :cond_527

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->A:I

    iput v14, v7, Lcom/google/android/exoplayer2/Format$b;->B:I

    :cond_527
    iget-object v5, v1, Ls5/f;->g:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_532

    const/4 v13, 0x0

    :goto_530
    const/4 v5, 0x2

    goto :goto_538

    :cond_532
    new-instance v13, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v13, v5}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    goto :goto_530

    :goto_538
    new-array v14, v5, [Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v15, 0x0

    aput-object v17, v14, v15

    const/4 v5, 0x1

    aput-object v13, v14, v5

    new-instance v13, Lcom/google/android/exoplayer2/metadata/Metadata;

    move-object/from16 v25, v6

    new-array v6, v15, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v13, v6}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    if-ne v8, v5, :cond_555

    if-eqz v19, :cond_552

    move-object/from16 v26, v0

    move-object/from16 v13, v19

    goto :goto_588

    :cond_552
    move-object/from16 v26, v0

    goto :goto_588

    :cond_555
    const/4 v5, 0x2

    if-ne v8, v5, :cond_552

    if-eqz v0, :cond_552

    const/4 v5, 0x0

    :goto_55b
    iget-object v6, v0, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v15, v6

    if-ge v5, v15, :cond_552

    aget-object v6, v6, v5

    instance-of v15, v6, Lcom/google/android/exoplayer2/metadata/mp4/MdtaMetadataEntry;

    if-eqz v15, :cond_581

    check-cast v6, Lcom/google/android/exoplayer2/metadata/mp4/MdtaMetadataEntry;

    const-string v15, "com.android.capture.fps"

    move-object/from16 v26, v0

    iget-object v0, v6, Lcom/google/android/exoplayer2/metadata/mp4/MdtaMetadataEntry;->a:Ljava/lang/String;

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_583

    new-instance v13, Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v15, 0x1

    new-array v0, v15, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/16 v22, 0x0

    aput-object v6, v0, v22

    invoke-direct {v13, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    goto :goto_588

    :cond_581
    move-object/from16 v26, v0

    :cond_583
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v26

    goto :goto_55b

    :goto_588
    const/4 v0, 0x0

    :goto_589
    iget-object v5, v13, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/4 v6, 0x2

    if-ge v0, v6, :cond_5bc

    aget-object v6, v14, v0

    if-nez v6, :cond_593

    goto :goto_598

    :cond_593
    iget-object v6, v6, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v15, v6

    if-nez v15, :cond_59d

    :goto_598
    move/from16 v23, v0

    move/from16 v27, v10

    goto :goto_5b7

    :cond_59d
    new-instance v13, Lcom/google/android/exoplayer2/metadata/Metadata;

    sget v15, Ld7/j0;->a:I

    array-length v15, v5

    move/from16 v23, v0

    array-length v0, v6

    add-int/2addr v15, v0

    invoke-static {v5, v15}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    array-length v5, v5

    array-length v15, v6

    move/from16 v27, v10

    const/4 v10, 0x0

    invoke-static {v6, v10, v0, v5, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v0, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v13, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    :goto_5b7
    add-int/lit8 v0, v23, 0x1

    move/from16 v10, v27

    goto :goto_589

    :cond_5bc
    move/from16 v27, v10

    array-length v0, v5

    if-lez v0, :cond_5c3

    iput-object v13, v7, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    :cond_5c3
    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v7}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v5, v3, Ls5/f$a;->c:Ll5/w;

    invoke-interface {v5, v0}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    const/4 v5, 0x2

    const/4 v13, -0x1

    if-ne v8, v5, :cond_5d7

    if-ne v9, v13, :cond_5d7

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v9

    :cond_5d7
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5da
    add-int/lit8 v10, v27, 0x1

    move-object/from16 v3, v16

    move/from16 v5, v18

    move-object/from16 v6, v25

    move-object/from16 v0, v26

    goto/16 :goto_4b7

    :cond_5e6
    const/4 v13, -0x1

    const-wide/16 v23, 0x0

    iput v9, v1, Ls5/f;->t:I

    iput-wide v11, v1, Ls5/f;->u:J

    const/4 v15, 0x0

    new-array v0, v15, [Ls5/f$a;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ls5/f$a;

    iput-object v0, v1, Ls5/f;->r:[Ls5/f$a;

    array-length v2, v0

    new-array v2, v2, [[J

    array-length v3, v0

    new-array v3, v3, [I

    array-length v5, v0

    new-array v5, v5, [J

    array-length v6, v0

    new-array v6, v6, [Z

    const/4 v15, 0x0

    :goto_605
    array-length v7, v0

    if-ge v15, v7, :cond_621

    aget-object v7, v0, v15

    iget-object v7, v7, Ls5/f$a;->b:Ls5/m;

    iget v7, v7, Ls5/m;->b:I

    new-array v7, v7, [J

    aput-object v7, v2, v15

    aget-object v7, v0, v15

    iget-object v7, v7, Ls5/f$a;->b:Ls5/m;

    iget-object v7, v7, Ls5/m;->f:[J

    const/16 v22, 0x0

    aget-wide v8, v7, v22

    aput-wide v8, v5, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_605

    :cond_621
    const/4 v15, 0x0

    :goto_622
    array-length v7, v0

    if-ge v15, v7, :cond_665

    const-wide v7, 0x7fffffffffffffffL

    move-wide v8, v7

    const/4 v7, -0x1

    const/4 v10, 0x0

    :goto_62d
    array-length v11, v0

    if-ge v10, v11, :cond_63f

    aget-boolean v11, v6, v10

    if-nez v11, :cond_63c

    aget-wide v11, v5, v10

    cmp-long v14, v11, v8

    if-gtz v14, :cond_63c

    move v7, v10

    move-wide v8, v11

    :cond_63c
    add-int/lit8 v10, v10, 0x1

    goto :goto_62d

    :cond_63f
    aget v8, v3, v7

    aget-object v9, v2, v7

    aput-wide v23, v9, v8

    aget-object v10, v0, v7

    iget-object v10, v10, Ls5/f$a;->b:Ls5/m;

    iget-object v11, v10, Ls5/m;->d:[I

    aget v11, v11, v8

    int-to-long v11, v11

    add-long v23, v23, v11

    const/16 v28, 0x1

    add-int/lit8 v8, v8, 0x1

    aput v8, v3, v7

    array-length v9, v9

    if-ge v8, v9, :cond_660

    iget-object v9, v10, Ls5/m;->f:[J

    aget-wide v8, v9, v8

    aput-wide v8, v5, v7

    goto :goto_622

    :cond_660
    aput-boolean v28, v6, v7

    add-int/lit8 v15, v15, 0x1

    goto :goto_622

    :cond_665
    iput-object v2, v1, Ls5/f;->s:[[J

    invoke-interface {v4}, Ll5/j;->e()V

    invoke-interface {v4, v1}, Ll5/j;->a(Ll5/u;)V

    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->clear()V

    const/4 v5, 0x2

    iput v5, v1, Ls5/f;->h:I

    goto/16 :goto_2

    :cond_675
    move-object/from16 v29, v0

    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls5/a$a;

    iget-object v0, v0, Ls5/a$a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_68a
    iget v0, v1, Ls5/f;->h:I

    const/4 v5, 0x2

    if-eq v0, v5, :cond_694

    const/4 v15, 0x0

    iput v15, v1, Ls5/f;->h:I

    iput v15, v1, Ls5/f;->k:I

    :cond_694
    return-void
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class s5.f.a (s5.f$a)
.class public final Ls5/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ls5/j;

.field public final b:Ls5/m;

.field public final c:Ll5/w;

.field public d:I


# direct methods
.method public constructor <init>(Ls5/j;Ls5/m;Ll5/w;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls5/f$a;->a:Ls5/j;

    iput-object p2, p0, Ls5/f$a;->b:Ls5/m;

    iput-object p3, p0, Ls5/f$a;->c:Ll5/w;

    return-void
.end method
