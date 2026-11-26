###### Class v4.e (v4.e)
.class public final Lv4/e;
.super Lc4/e0;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final h:Lv4/d;

.field public final i:Lu4/h;

.field public final j:Landroid/os/Handler;

.field public final k:Lc4/a0;

.field public final l:Lc4/c0;

.field public final m:Ljava/lang/StringBuilder;

.field public final n:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lv4/b;",
            ">;"
        }
    .end annotation
.end field

.field public o:Z

.field public p:I

.field public q:I

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Lv4/a;


# direct methods
.method public constructor <init>(Lq4/p;Lu4/h;Landroid/os/Looper;)V
    .registers 7

    const/4 v0, 0x1

    new-array v1, v0, [Lc4/d0;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-direct {p0, v1}, Lc4/e0;-><init>([Lc4/d0;)V

    iput-object p2, p0, Lv4/e;->i:Lu4/h;

    if-nez p3, :cond_f

    const/4 p1, 0x0

    goto :goto_14

    :cond_f
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p3, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    :goto_14
    iput-object p1, p0, Lv4/e;->j:Landroid/os/Handler;

    new-instance p1, Lv4/d;

    invoke-direct {p1}, Lv4/d;-><init>()V

    iput-object p1, p0, Lv4/e;->h:Lv4/d;

    new-instance p1, Lc4/a0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv4/e;->k:Lc4/a0;

    new-instance p1, Lc4/c0;

    invoke-direct {p1, v0}, Lc4/c0;-><init>(I)V

    iput-object p1, p0, Lv4/e;->l:Lc4/c0;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lv4/e;->m:Ljava/lang/StringBuilder;

    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    iput-object p1, p0, Lv4/e;->n:Ljava/util/TreeSet;

    return-void
.end method


# virtual methods
.method public final c()J
    .registers 3

    const-wide/16 v0, -0x3

    return-wide v0
.end method

.method public final h()Z
    .registers 2

    iget-boolean v0, p0, Lv4/e;->o:Z

    return v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 4

    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lv4/e;->i:Lu4/h;

    if-nez p1, :cond_14

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {v0, p1}, Lu4/h;->e(Ljava/util/List;)V

    goto :goto_20

    :cond_14
    new-instance v1, Lu4/b;

    invoke-direct {v1, p1}, Lu4/b;-><init>(Ljava/lang/CharSequence;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Lu4/h;->e(Ljava/util/List;)V

    :goto_20
    const/4 p1, 0x1

    return p1
.end method

.method public final i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final q(JJZ)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lv4/e;->l:Lc4/c0;

    iget-wide v1, v1, Lc4/c0;->e:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_f

    invoke-virtual/range {p0 .. p2}, Lv4/e;->u(J)V

    :cond_f
    iget-boolean v1, v0, Lv4/e;->o:Z

    const/4 v2, -0x1

    const/4 v5, -0x3

    if-eqz v1, :cond_17

    const/4 v1, -0x1

    goto :goto_18

    :cond_17
    const/4 v1, -0x3

    :cond_18
    :goto_18
    iget-object v11, v0, Lv4/e;->l:Lc4/c0;

    iget-wide v6, v11, Lc4/c0;->e:J

    const/4 v12, 0x1

    cmp-long v8, v6, v3

    if-eqz v8, :cond_22

    goto :goto_3b

    :cond_22
    if-ne v1, v5, :cond_3b

    iget-object v6, v0, Lc4/e0;->e:Lc4/d0$a;

    iget v7, v0, Lc4/e0;->f:I

    iget-object v10, v0, Lv4/e;->k:Lc4/a0;

    move-wide/from16 v8, p1

    invoke-interface/range {v6 .. v11}, Lc4/d0$a;->p(IJLc4/a0;Lc4/c0;)I

    move-result v1

    if-ne v1, v5, :cond_36

    invoke-virtual/range {p0 .. p2}, Lv4/e;->u(J)V

    goto :goto_18

    :cond_36
    if-ne v1, v2, :cond_18

    iput-boolean v12, v0, Lv4/e;->o:Z

    goto :goto_18

    :cond_3b
    :goto_3b
    iget-object v1, v0, Lv4/e;->n:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_191

    invoke-virtual {v1}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv4/b;

    iget-wide v2, v2, Lv4/b;->a:J

    cmp-long v4, v2, p1

    if-lez v4, :cond_51

    goto/16 :goto_191

    :cond_51
    invoke-virtual {v1}, Ljava/util/TreeSet;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv4/b;

    iget-object v2, v1, Lv4/b;->c:[Lf5/a;

    array-length v2, v2

    const/4 v3, 0x0

    if-nez v2, :cond_5f

    goto/16 :goto_159

    :cond_5f
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_61
    const/4 v6, 0x3

    const/4 v7, 0x0

    if-ge v4, v2, :cond_149

    iget-object v8, v1, Lv4/b;->c:[Lf5/a;

    aget-object v8, v8, v4

    iget v9, v8, Lf5/a;->a:I

    iget-object v10, v0, Lv4/e;->m:Ljava/lang/StringBuilder;

    if-nez v9, :cond_13a

    check-cast v8, Lv4/a;

    iget-byte v5, v8, Lv4/a;->c:B

    iget-byte v9, v8, Lv4/a;->b:B

    const/16 v11, 0x1f

    const/16 v13, 0x10

    if-ne v2, v12, :cond_81

    if-lt v9, v13, :cond_81

    if-gt v9, v11, :cond_81

    const/4 v14, 0x1

    goto :goto_82

    :cond_81
    const/4 v14, 0x0

    :goto_82
    if-eqz v14, :cond_94

    iget-object v15, v0, Lv4/e;->t:Lv4/a;

    if-eqz v15, :cond_94

    iget-byte v11, v15, Lv4/a;->b:B

    if-ne v11, v9, :cond_94

    iget-byte v11, v15, Lv4/a;->c:B

    if-ne v11, v5, :cond_94

    iput-object v7, v0, Lv4/e;->t:Lv4/a;

    goto/16 :goto_138

    :cond_94
    if-eqz v14, :cond_98

    iput-object v8, v0, Lv4/e;->t:Lv4/a;

    :cond_98
    const/16 v8, 0x14

    const/16 v11, 0xa

    if-eq v9, v8, :cond_a2

    const/16 v8, 0x1c

    if-ne v9, v8, :cond_119

    :cond_a2
    const/16 v8, 0x20

    if-lt v5, v8, :cond_119

    const/16 v15, 0x2f

    if-gt v5, v15, :cond_119

    const/4 v9, 0x2

    if-eq v5, v8, :cond_115

    const/16 v8, 0x29

    if-eq v5, v8, :cond_111

    packed-switch v5, :pswitch_data_192

    iget v8, v0, Lv4/e;->p:I

    if-nez v8, :cond_ba

    goto/16 :goto_138

    :cond_ba
    const/16 v9, 0x21

    if-eq v5, v9, :cond_ef

    packed-switch v5, :pswitch_data_19c

    goto/16 :goto_138

    :pswitch_c3
    invoke-virtual {v0}, Lv4/e;->t()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lv4/e;->r:Ljava/lang/String;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto/16 :goto_138

    :pswitch_ce
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto/16 :goto_138

    :pswitch_d3
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_138

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    if-eq v5, v11, :cond_138

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_138

    :pswitch_e5
    iput-object v7, v0, Lv4/e;->r:Ljava/lang/String;

    if-eq v8, v12, :cond_eb

    if-ne v8, v6, :cond_138

    :cond_eb
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_138

    :cond_ef
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_138

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    sub-int/2addr v5, v12

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_138

    :pswitch_fe
    const/4 v5, 0x4

    iput v5, v0, Lv4/e;->q:I

    invoke-virtual {v0, v12}, Lv4/e;->v(I)V

    goto :goto_138

    :pswitch_105
    iput v6, v0, Lv4/e;->q:I

    invoke-virtual {v0, v12}, Lv4/e;->v(I)V

    goto :goto_138

    :pswitch_10b
    iput v9, v0, Lv4/e;->q:I

    invoke-virtual {v0, v12}, Lv4/e;->v(I)V

    goto :goto_138

    :cond_111
    invoke-virtual {v0, v6}, Lv4/e;->v(I)V

    goto :goto_138

    :cond_115
    invoke-virtual {v0, v9}, Lv4/e;->v(I)V

    goto :goto_138

    :cond_119
    if-lt v9, v13, :cond_138

    const/16 v6, 0x1f

    if-gt v9, v6, :cond_138

    const/16 v6, 0x40

    if-lt v5, v6, :cond_138

    const/16 v6, 0x7f

    if-gt v5, v6, :cond_138

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_138

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    if-eq v5, v11, :cond_138

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_138
    :goto_138
    move v5, v14

    goto :goto_145

    :cond_13a
    check-cast v8, Lv4/c;

    iget v6, v0, Lv4/e;->p:I

    if-eqz v6, :cond_145

    iget-object v6, v8, Lv4/c;->b:Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_145
    :goto_145
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_61

    :cond_149
    if-nez v5, :cond_14d

    iput-object v7, v0, Lv4/e;->t:Lv4/a;

    :cond_14d
    iget v2, v0, Lv4/e;->p:I

    if-eq v2, v12, :cond_153

    if-ne v2, v6, :cond_159

    :cond_153
    invoke-virtual {v0}, Lv4/e;->t()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lv4/e;->r:Ljava/lang/String;

    :cond_159
    :goto_159
    iget-boolean v1, v1, Lv4/b;->b:Z

    if-nez v1, :cond_3b

    iget-object v1, v0, Lv4/e;->r:Ljava/lang/String;

    iget-object v2, v0, Lv4/e;->s:Ljava/lang/String;

    invoke-static {v2, v1}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_169

    goto/16 :goto_3b

    :cond_169
    iput-object v1, v0, Lv4/e;->s:Ljava/lang/String;

    iget-object v2, v0, Lv4/e;->j:Landroid/os/Handler;

    if-eqz v2, :cond_178

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_3b

    :cond_178
    iget-object v2, v0, Lv4/e;->i:Lu4/h;

    if-nez v1, :cond_183

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {v2, v1}, Lu4/h;->e(Ljava/util/List;)V

    goto/16 :goto_3b

    :cond_183
    new-instance v3, Lu4/b;

    invoke-direct {v3, v1}, Lu4/b;-><init>(Ljava/lang/CharSequence;)V

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v2, v1}, Lu4/h;->e(Ljava/util/List;)V

    goto/16 :goto_3b

    :cond_191
    :goto_191
    return-void

    :pswitch_data_192
    .packed-switch 0x25
        :pswitch_10b
        :pswitch_105
        :pswitch_fe
    .end packed-switch

    :pswitch_data_19c
    .packed-switch 0x2c
        :pswitch_e5
        :pswitch_d3
        :pswitch_ce
        :pswitch_c3
    .end packed-switch
.end method

.method public final r(Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 3

    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget-object v0, p0, Lv4/e;->h:Lv4/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "application/eia-608"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final s(J)V
    .registers 6

    const/4 p1, 0x0

    iput-boolean p1, p0, Lv4/e;->o:Z

    const/4 p2, 0x0

    iput-object p2, p0, Lv4/e;->t:Lv4/a;

    iget-object v0, p0, Lv4/e;->n:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    const-wide/16 v0, -0x1

    iget-object v2, p0, Lv4/e;->l:Lc4/c0;

    iput-wide v0, v2, Lc4/c0;->e:J

    invoke-virtual {v2}, Lc4/c0;->a()V

    const/4 v0, 0x4

    iput v0, p0, Lv4/e;->q:I

    invoke-virtual {p0, p1}, Lv4/e;->v(I)V

    iget-object v0, p0, Lv4/e;->s:Ljava/lang/String;

    invoke-static {v0, p2}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    return-void

    :cond_23
    iput-object p2, p0, Lv4/e;->s:Ljava/lang/String;

    iget-object v0, p0, Lv4/e;->j:Landroid/os/Handler;

    if-eqz v0, :cond_31

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_31
    iget-object p1, p0, Lv4/e;->i:Lu4/h;

    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {p1, p2}, Lu4/h;->e(Ljava/util/List;)V

    return-void
.end method

.method public final t()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lv4/e;->m:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_9

    goto :goto_1c

    :cond_9
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v4, :cond_17

    const/4 v3, 0x1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    if-ne v1, v6, :cond_1e

    if-eqz v3, :cond_1e

    :goto_1c
    const/4 v0, 0x0

    return-object v0

    :cond_1e
    if-eqz v3, :cond_21

    move v1, v2

    :cond_21
    iget v2, p0, Lv4/e;->p:I

    if-eq v2, v6, :cond_2a

    invoke-virtual {v0, v5, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2a
    move v3, v1

    const/4 v2, 0x0

    :goto_2c
    iget v4, p0, Lv4/e;->q:I

    const/4 v7, -0x1

    if-ge v2, v4, :cond_3e

    if-eq v3, v7, :cond_3e

    add-int/lit8 v3, v3, -0x1

    const-string v4, "\n"

    invoke-virtual {v0, v4, v3}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_3e
    if-eq v3, v7, :cond_42

    add-int/2addr v3, v6

    goto :goto_43

    :cond_42
    const/4 v3, 0x0

    :goto_43
    invoke-virtual {v0, v5, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v3

    invoke-virtual {v0, v5, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u(J)V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lv4/e;->l:Lc4/c0;

    iget-wide v2, v1, Lc4/c0;->e:J

    const-wide/32 v4, 0x4c4b40

    add-long v4, p1, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_11

    goto/16 :goto_185

    :cond_11
    iget-object v2, v0, Lv4/e;->h:Lv4/d;

    iget-object v3, v2, Lv4/d;->c:Ljava/util/ArrayList;

    iget-object v4, v2, Lv4/d;->c:Ljava/util/ArrayList;

    iget-object v5, v2, Lv4/d;->b:Ljava/lang/StringBuilder;

    iget-object v2, v2, Lv4/d;->a:Lb5/l;

    iget v6, v1, Lc4/c0;->c:I

    const/16 v7, 0xa

    const/4 v8, 0x0

    if-ge v6, v7, :cond_24

    goto/16 :goto_177

    :cond_24
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    iget-object v7, v1, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    array-length v9, v7

    iput-object v7, v2, Lb5/l;->b:[B

    iput v6, v2, Lb5/l;->c:I

    iput v6, v2, Lb5/l;->d:I

    iput v9, v2, Lb5/l;->e:I

    const/16 v7, 0x43

    invoke-virtual {v2, v7}, Lb5/l;->l(I)V

    const/4 v7, 0x5

    invoke-virtual {v2, v7}, Lb5/l;->f(I)I

    move-result v9

    const/16 v10, 0x8

    invoke-virtual {v2, v10}, Lb5/l;->l(I)V

    const/4 v10, 0x0

    :goto_4a
    const/4 v11, 0x1

    if-ge v10, v9, :cond_143

    invoke-virtual {v2, v7}, Lb5/l;->l(I)V

    invoke-virtual {v2}, Lb5/l;->e()Z

    move-result v12

    const/16 v13, 0x12

    if-nez v12, :cond_5d

    invoke-virtual {v2, v13}, Lb5/l;->l(I)V

    goto/16 :goto_13e

    :cond_5d
    const/4 v12, 0x2

    invoke-virtual {v2, v12}, Lb5/l;->f(I)I

    move-result v12

    if-eqz v12, :cond_6b

    const/16 v11, 0x10

    invoke-virtual {v2, v11}, Lb5/l;->l(I)V

    goto/16 :goto_13e

    :cond_6b
    invoke-virtual {v2, v11}, Lb5/l;->l(I)V

    const/4 v12, 0x7

    invoke-virtual {v2, v12}, Lb5/l;->f(I)I

    move-result v14

    int-to-byte v14, v14

    invoke-virtual {v2, v11}, Lb5/l;->l(I)V

    invoke-virtual {v2, v12}, Lb5/l;->f(I)I

    move-result v11

    int-to-byte v11, v11

    if-nez v14, :cond_82

    if-nez v11, :cond_82

    goto/16 :goto_13e

    :cond_82
    const/16 v12, 0x11

    if-eq v14, v12, :cond_8a

    const/16 v12, 0x19

    if-ne v14, v12, :cond_9c

    :cond_8a
    and-int/lit8 v12, v11, 0x70

    const/16 v15, 0x30

    if-ne v12, v15, :cond_9c

    and-int/lit8 v11, v11, 0xf

    sget-object v12, Lv4/d;->e:[I

    aget v11, v12, v11

    int-to-char v11, v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_13e

    :cond_9c
    const/16 v12, 0x21

    const/16 v15, 0x14

    const/16 v7, 0x20

    if-eq v14, v13, :cond_a8

    const/16 v13, 0x1a

    if-ne v14, v13, :cond_d4

    :cond_a8
    and-int/lit8 v13, v11, 0x60

    if-ne v13, v7, :cond_d4

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_c1

    new-instance v7, Lv4/c;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v7, v13}, Lv4/c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_c1
    new-instance v7, Lv4/a;

    invoke-direct {v7, v15, v12}, Lv4/a;-><init>(BB)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    and-int/lit8 v7, v11, 0x1f

    sget-object v11, Lv4/d;->f:[I

    aget v7, v11, v7

    int-to-char v7, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13e

    :cond_d4
    const/16 v13, 0x13

    if-eq v14, v13, :cond_dc

    const/16 v13, 0x1b

    if-ne v14, v13, :cond_108

    :cond_dc
    and-int/lit8 v13, v11, 0x60

    if-ne v13, v7, :cond_108

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_f5

    new-instance v7, Lv4/c;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v7, v13}, Lv4/c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_f5
    new-instance v7, Lv4/a;

    invoke-direct {v7, v15, v12}, Lv4/a;-><init>(BB)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    and-int/lit8 v7, v11, 0x1f

    sget-object v11, Lv4/d;->g:[I

    aget v7, v11, v7

    int-to-char v7, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13e

    :cond_108
    if-ge v14, v7, :cond_128

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_11f

    new-instance v7, Lv4/c;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v7, v12}, Lv4/c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_11f
    new-instance v7, Lv4/a;

    invoke-direct {v7, v14, v11}, Lv4/a;-><init>(BB)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13e

    :cond_128
    and-int/lit8 v12, v14, 0x7f

    sub-int/2addr v12, v7

    sget-object v13, Lv4/d;->d:[I

    aget v12, v13, v12

    int-to-char v12, v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-lt v11, v7, :cond_13e

    and-int/lit8 v11, v11, 0x7f

    sub-int/2addr v11, v7

    aget v7, v13, v11

    int-to-char v7, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_13e
    :goto_13e
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x5

    goto/16 :goto_4a

    :cond_143
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_158

    new-instance v2, Lv4/c;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Lv4/c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_158
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15f

    goto :goto_177

    :cond_15f
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lf5/a;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v8, Lv4/b;

    iget-wide v3, v1, Lc4/c0;->e:J

    iget v5, v1, Lc4/c0;->d:I

    const/high16 v7, 0x8000000

    and-int/2addr v5, v7

    if-eqz v5, :cond_174

    const/4 v6, 0x1

    :cond_174
    invoke-direct {v8, v3, v4, v6, v2}, Lv4/b;-><init>(JZ[Lf5/a;)V

    :goto_177
    const-wide/16 v2, -0x1

    iput-wide v2, v1, Lc4/c0;->e:J

    invoke-virtual {v1}, Lc4/c0;->a()V

    if-eqz v8, :cond_185

    iget-object v1, v0, Lv4/e;->n:Ljava/util/TreeSet;

    invoke-virtual {v1, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_185
    :goto_185
    return-void
.end method

.method public final v(I)V
    .registers 4

    iget v0, p0, Lv4/e;->p:I

    if-ne v0, p1, :cond_5

    goto :goto_13

    :cond_5
    iput p1, p0, Lv4/e;->p:I

    iget-object v0, p0, Lv4/e;->m:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_14

    if-nez p1, :cond_13

    goto :goto_14

    :cond_13
    :goto_13
    return-void

    :cond_14
    :goto_14
    const/4 p1, 0x0

    iput-object p1, p0, Lv4/e;->r:Ljava/lang/String;

    return-void
.end method
