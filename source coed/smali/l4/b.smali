###### Class l4.b (l4.b)
.class public final Ll4/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "cenc"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/b;->a:I

    return-void
.end method

.method public static a(ILb5/m;)Landroid/util/Pair;
    .registers 6

    const/16 v0, 0xc

    add-int/2addr p0, v0

    invoke-virtual {p1, p0}, Lb5/m;->w(I)V

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lb5/m;->x(I)V

    invoke-static {p1}, Ll4/b;->b(Lb5/m;)I

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lb5/m;->x(I)V

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v2

    and-int/lit16 v3, v2, 0x80

    if-eqz v3, :cond_1c

    invoke-virtual {p1, v1}, Lb5/m;->x(I)V

    :cond_1c
    and-int/lit8 v3, v2, 0x40

    if-eqz v3, :cond_27

    invoke-virtual {p1}, Lb5/m;->s()I

    move-result v3

    invoke-virtual {p1, v3}, Lb5/m;->x(I)V

    :cond_27
    const/16 v3, 0x20

    and-int/2addr v2, v3

    if-eqz v2, :cond_2f

    invoke-virtual {p1, v1}, Lb5/m;->x(I)V

    :cond_2f
    invoke-virtual {p1, p0}, Lb5/m;->x(I)V

    invoke-static {p1}, Ll4/b;->b(Lb5/m;)I

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v1

    if-eq v1, v3, :cond_7f

    const/16 v2, 0x21

    if-eq v1, v2, :cond_7c

    const/16 v2, 0x23

    if-eq v1, v2, :cond_79

    const/16 v2, 0x40

    if-eq v1, v2, :cond_76

    const/16 v2, 0x6b

    const/4 v3, 0x0

    if-eq v1, v2, :cond_6f

    const/16 v2, 0xa5

    if-eq v1, v2, :cond_6c

    const/16 v2, 0xa6

    if-eq v1, v2, :cond_69

    packed-switch v1, :pswitch_data_96

    packed-switch v1, :pswitch_data_a0

    goto :goto_81

    :pswitch_5b
    const-string p0, "audio/vnd.dts.hd"

    invoke-static {p0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :pswitch_62
    const-string p0, "audio/vnd.dts"

    invoke-static {p0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_69
    const-string v3, "audio/eac3"

    goto :goto_81

    :cond_6c
    const-string v3, "audio/ac3"

    goto :goto_81

    :cond_6f
    const-string p0, "audio/mpeg"

    invoke-static {p0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_76
    :pswitch_76
    const-string v3, "audio/mp4a-latm"

    goto :goto_81

    :cond_79
    const-string v3, "video/hevc"

    goto :goto_81

    :cond_7c
    const-string v3, "video/avc"

    goto :goto_81

    :cond_7f
    const-string v3, "video/mp4v-es"

    :goto_81
    invoke-virtual {p1, v0}, Lb5/m;->x(I)V

    invoke-virtual {p1, p0}, Lb5/m;->x(I)V

    invoke-static {p1}, Ll4/b;->b(Lb5/m;)I

    move-result p0

    new-array v0, p0, [B

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, p0}, Lb5/m;->c(I[BI)V

    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :pswitch_data_96
    .packed-switch 0x66
        :pswitch_76
        :pswitch_76
        :pswitch_76
    .end packed-switch

    :pswitch_data_a0
    .packed-switch 0xa9
        :pswitch_62
        :pswitch_5b
        :pswitch_5b
        :pswitch_62
    .end packed-switch
.end method

.method public static b(Lb5/m;)I
    .registers 4

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    :goto_6
    const/16 v2, 0x80

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_15

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v0

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_6

    :cond_15
    return v1
.end method

.method public static c(Lb5/m;IILl4/b$c;I)I
    .registers 19

    iget v0, p0, Lb5/m;->b:I

    :goto_2
    sub-int v1, v0, p1

    const/4 v2, 0x0

    move/from16 v3, p2

    if-ge v1, v3, :cond_c2

    invoke-virtual {p0, v0}, Lb5/m;->w(I)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v1

    const/4 v4, 0x1

    if-lez v1, :cond_15

    const/4 v5, 0x1

    goto :goto_16

    :cond_15
    const/4 v5, 0x0

    :goto_16
    const-string v6, "childAtomSize should be positive"

    invoke-static {v6, v5}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v5

    sget v6, Ll4/a;->W:I

    if-ne v5, v6, :cond_bd

    add-int/lit8 v5, v0, 0x8

    const/4 v6, 0x0

    move-object v8, v6

    move-object v9, v8

    const/4 v7, 0x0

    :goto_29
    sub-int v10, v5, v0

    if-ge v10, v1, :cond_90

    invoke-virtual {p0, v5}, Lb5/m;->w(I)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v10

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v11

    sget v12, Ll4/a;->c0:I

    if-ne v11, v12, :cond_45

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    goto :goto_8e

    :cond_45
    sget v12, Ll4/a;->X:I

    if-ne v11, v12, :cond_59

    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Lb5/m;->x(I)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v7

    sget v11, Ll4/b;->a:I

    if-ne v7, v11, :cond_57

    const/4 v7, 0x1

    goto :goto_8e

    :cond_57
    const/4 v7, 0x0

    goto :goto_8e

    :cond_59
    sget v12, Ll4/a;->Y:I

    if-ne v11, v12, :cond_8e

    add-int/lit8 v9, v5, 0x8

    :goto_5f
    sub-int v11, v9, v5

    if-ge v11, v10, :cond_8d

    invoke-virtual {p0, v9}, Lb5/m;->w(I)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v11

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v12

    sget v13, Ll4/a;->Z:I

    if-ne v12, v13, :cond_8b

    const/4 v9, 0x6

    invoke-virtual {p0, v9}, Lb5/m;->x(I)V

    invoke-virtual {p0}, Lb5/m;->n()I

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v9

    const/16 v11, 0x10

    new-array v12, v11, [B

    invoke-virtual {p0, v2, v12, v11}, Lb5/m;->c(I[BI)V

    new-instance v11, Ll4/h;

    invoke-direct {v11, v9, v12}, Ll4/h;-><init>(I[B)V

    move-object v9, v11

    goto :goto_8e

    :cond_8b
    add-int/2addr v9, v11

    goto :goto_5f

    :cond_8d
    move-object v9, v6

    :cond_8e
    :goto_8e
    add-int/2addr v5, v10

    goto :goto_29

    :cond_90
    if-eqz v7, :cond_a8

    if-eqz v8, :cond_96

    const/4 v5, 0x1

    goto :goto_97

    :cond_96
    const/4 v5, 0x0

    :goto_97
    const-string v6, "frma atom is mandatory"

    invoke-static {v6, v5}, La1/h;->c(Ljava/lang/String;Z)V

    if-eqz v9, :cond_9f

    const/4 v2, 0x1

    :cond_9f
    const-string v4, "schi->tenc atom is mandatory"

    invoke-static {v4, v2}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-static {v8, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    :cond_a8
    if-eqz v6, :cond_bd

    move-object/from16 v4, p3

    iget-object p0, v4, Ll4/b$c;->a:[Ll4/h;

    iget-object v0, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ll4/h;

    aput-object v0, p0, p4

    iget-object p0, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_bd
    move-object/from16 v4, p3

    add-int/2addr v0, v1

    goto/16 :goto_2

    :cond_c2
    return v2
.end method

.method public static d(Ll4/a$a;Ll4/a$b;JZ)Ll4/g;
    .registers 61

    move-object/from16 v0, p0

    sget v1, Ll4/a;->F:I

    invoke-virtual {v0, v1}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v1

    sget v2, Ll4/a;->T:I

    invoke-virtual {v1, v2}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v2

    iget-object v2, v2, Ll4/a$b;->O0:Lb5/m;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v6

    sget v2, Ll4/g;->k:I

    if-eq v6, v2, :cond_34

    sget v2, Ll4/g;->j:I

    if-eq v6, v2, :cond_34

    sget v2, Ll4/g;->l:I

    if-eq v6, v2, :cond_34

    sget v2, Ll4/g;->m:I

    if-eq v6, v2, :cond_34

    sget v2, Ll4/g;->n:I

    if-eq v6, v2, :cond_34

    sget v2, Ll4/g;->o:I

    if-eq v6, v2, :cond_34

    const/4 v0, 0x0

    goto/16 :goto_868

    :cond_34
    sget v2, Ll4/a;->P:I

    invoke-virtual {v0, v2}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v2

    iget-object v2, v2, Ll4/a$b;->O0:Lb5/m;

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v7

    invoke-static {v7}, Ll4/a;->b(I)I

    move-result v7

    if-nez v7, :cond_4e

    const/16 v8, 0x8

    goto :goto_50

    :cond_4e
    const/16 v8, 0x10

    :goto_50
    invoke-virtual {v2, v8}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v8

    const/4 v9, 0x4

    invoke-virtual {v2, v9}, Lb5/m;->x(I)V

    iget v10, v2, Lb5/m;->b:I

    if-nez v7, :cond_61

    const/4 v11, 0x4

    goto :goto_63

    :cond_61
    const/16 v11, 0x8

    :goto_63
    const/4 v13, 0x0

    :goto_64
    const/4 v14, -0x1

    if-ge v13, v11, :cond_88

    const-wide/16 v17, -0x1

    iget-object v15, v2, Lb5/m;->a:[B

    add-int v16, v10, v13

    aget-byte v15, v15, v16

    if-eq v15, v14, :cond_85

    if-nez v7, :cond_78

    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v10

    goto :goto_7c

    :cond_78
    invoke-virtual {v2}, Lb5/m;->r()J

    move-result-wide v10

    :goto_7c
    const-wide/16 v15, 0x0

    cmp-long v7, v10, v15

    if-nez v7, :cond_8e

    :goto_82
    move-wide/from16 v10, v17

    goto :goto_8e

    :cond_85
    add-int/lit8 v13, v13, 0x1

    goto :goto_64

    :cond_88
    const-wide/16 v17, -0x1

    invoke-virtual {v2, v11}, Lb5/m;->x(I)V

    goto :goto_82

    :cond_8e
    :goto_8e
    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v7

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v13

    invoke-virtual {v2, v9}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v15

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v2

    const/high16 v4, -0x10000

    const/16 v19, 0x4

    const/high16 v9, 0x10000

    if-nez v7, :cond_b7

    if-ne v13, v9, :cond_b7

    if-ne v15, v4, :cond_b7

    if-nez v2, :cond_b7

    const/16 v2, 0x5a

    const/16 v29, 0x5a

    goto :goto_d3

    :cond_b7
    if-nez v7, :cond_c4

    if-ne v13, v4, :cond_c4

    if-ne v15, v9, :cond_c4

    if-nez v2, :cond_c4

    const/16 v2, 0x10e

    const/16 v29, 0x10e

    goto :goto_d3

    :cond_c4
    if-ne v7, v4, :cond_d1

    if-nez v13, :cond_d1

    if-nez v15, :cond_d1

    if-ne v2, v4, :cond_d1

    const/16 v2, 0xb4

    const/16 v29, 0xb4

    goto :goto_d3

    :cond_d1
    const/16 v29, 0x0

    :goto_d3
    cmp-long v2, p2, v17

    if-nez v2, :cond_dc

    move-wide/from16 v20, v10

    :goto_d9
    move-object/from16 v2, p1

    goto :goto_df

    :cond_dc
    move-wide/from16 v20, p2

    goto :goto_d9

    :goto_df
    iget-object v2, v2, Ll4/a$b;->O0:Lb5/m;

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v4

    invoke-static {v4}, Ll4/a;->b(I)I

    move-result v4

    if-nez v4, :cond_f1

    const/16 v4, 0x8

    goto :goto_f3

    :cond_f1
    const/16 v4, 0x10

    :goto_f3
    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v24

    cmp-long v2, v20, v17

    if-nez v2, :cond_103

    move-wide/from16 v34, v17

    :goto_100
    move-wide/from16 v17, v24

    goto :goto_10d

    :cond_103
    const-wide/32 v22, 0xf4240

    invoke-static/range {v20 .. v25}, Lb5/r;->m(JJJ)J

    move-result-wide v9

    move-wide/from16 v34, v9

    goto :goto_100

    :goto_10d
    sget v2, Ll4/a;->G:I

    invoke-virtual {v1, v2}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v2

    sget v4, Ll4/a;->H:I

    invoke-virtual {v2, v4}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v2

    sget v4, Ll4/a;->S:I

    invoke-virtual {v1, v4}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v1

    iget-object v1, v1, Ll4/a$b;->O0:Lb5/m;

    invoke-virtual {v1, v5}, Lb5/m;->w(I)V

    invoke-virtual {v1}, Lb5/m;->e()I

    move-result v4

    invoke-static {v4}, Ll4/a;->b(I)I

    move-result v4

    if-nez v4, :cond_131

    const/16 v7, 0x8

    goto :goto_133

    :cond_131
    const/16 v7, 0x10

    :goto_133
    invoke-virtual {v1, v7}, Lb5/m;->x(I)V

    invoke-virtual {v1}, Lb5/m;->o()J

    move-result-wide v9

    if-nez v4, :cond_13e

    const/4 v4, 0x4

    goto :goto_140

    :cond_13e
    const/16 v4, 0x8

    :goto_140
    invoke-virtual {v1, v4}, Lb5/m;->x(I)V

    invoke-virtual {v1}, Lb5/m;->s()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, ""

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    shr-int/lit8 v7, v1, 0xa

    and-int/lit8 v7, v7, 0x1f

    add-int/lit8 v7, v7, 0x60

    int-to-char v7, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    shr-int/lit8 v7, v1, 0x5

    and-int/lit8 v7, v7, 0x1f

    add-int/lit8 v7, v7, 0x60

    int-to-char v7, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v1, v1, 0x1f

    add-int/lit8 v1, v1, 0x60

    int-to-char v1, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v4, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    sget v4, Ll4/a;->U:I

    invoke-virtual {v2, v4}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v2

    iget-object v2, v2, Ll4/a$b;->O0:Lb5/m;

    iget-object v4, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v27, v4

    check-cast v27, Ljava/lang/String;

    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v4

    new-instance v7, Ll4/b$c;

    invoke-direct {v7, v4}, Ll4/b$c;-><init>(I)V

    const/4 v9, 0x0

    :goto_193
    if-ge v9, v4, :cond_7e0

    iget v13, v2, Lb5/m;->b:I

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v15

    if-lez v15, :cond_19f

    const/4 v12, 0x1

    goto :goto_1a0

    :cond_19f
    const/4 v12, 0x0

    :goto_1a0
    const-string v14, "childAtomSize should be positive"

    invoke-static {v14, v12}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v12

    sget v10, Ll4/a;->c:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->d:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->a0:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->l0:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->e:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->f:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->g:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->J0:I

    if-eq v12, v10, :cond_1cd

    sget v10, Ll4/a;->K0:I

    if-ne v12, v10, :cond_1da

    :cond_1cd
    move/from16 v42, v4

    move/from16 v44, v6

    move-object/from16 v39, v27

    const/16 p3, 0x3

    const/4 v3, -0x1

    const/16 v41, 0x8

    goto/16 :goto_52d

    :cond_1da
    sget v10, Ll4/a;->j:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->b0:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->o:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->q:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->s:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->v:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->t:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->u:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->x0:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->y0:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->m:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->n:I

    if-eq v12, v10, :cond_2c9

    sget v10, Ll4/a;->k:I

    if-ne v12, v10, :cond_210

    goto/16 :goto_2c9

    :cond_210
    sget v10, Ll4/a;->k0:I

    if-ne v12, v10, :cond_238

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v25

    const/16 v20, -0x1

    const-wide v23, 0x7fffffffffffffffL

    const-string v26, "application/ttml+xml"

    move-wide/from16 v21, v34

    invoke-static/range {v20 .. v27}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v10

    iput-object v10, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    :cond_229
    :goto_229
    move/from16 v42, v4

    move/from16 v44, v6

    move/from16 v36, v8

    move/from16 v19, v9

    move-object/from16 v39, v27

    const/4 v9, 0x4

    const/16 v41, 0x8

    goto/16 :goto_7c8

    :cond_238
    sget v10, Ll4/a;->u0:I

    if-ne v12, v10, :cond_252

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v25

    const/16 v20, -0x1

    const-wide v23, 0x7fffffffffffffffL

    const-string v26, "application/x-quicktime-tx3g"

    move-wide/from16 v21, v34

    invoke-static/range {v20 .. v27}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v10

    iput-object v10, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto :goto_229

    :cond_252
    sget v10, Ll4/a;->v0:I

    if-ne v12, v10, :cond_26c

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v25

    const/16 v20, -0x1

    const-wide v23, 0x7fffffffffffffffL

    const-string v26, "application/x-mp4vtt"

    move-wide/from16 v21, v34

    invoke-static/range {v20 .. v27}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v10

    iput-object v10, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto :goto_229

    :cond_26c
    sget v10, Ll4/a;->w0:I

    if-ne v12, v10, :cond_283

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v25

    const/16 v20, -0x1

    const-wide/16 v23, 0x0

    const-string v26, "application/ttml+xml"

    move-wide/from16 v21, v34

    invoke-static/range {v20 .. v27}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v10

    iput-object v10, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto :goto_229

    :cond_283
    sget v10, Ll4/a;->M0:I

    if-ne v12, v10, :cond_229

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v31

    new-instance v30, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v54, -0x1

    const/16 v55, 0x0

    const-string v32, "application/x-camera-motion"

    const/16 v33, -0x1

    move-wide/from16 v21, v34

    const/16 v34, -0x1

    const/16 v37, -0x1

    const/16 v38, -0x1

    const/16 v39, -0x1

    const/high16 v40, -0x40800000    # -1.0f

    const/16 v41, -0x1

    const/16 v42, -0x1

    const/16 v43, 0x0

    const-wide v44, 0x7fffffffffffffffL

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, -0x1

    const/16 v49, -0x1

    const/16 v50, -0x1

    const/16 v51, -0x1

    const/16 v52, -0x1

    const/16 v53, 0x0

    move-wide/from16 v35, v21

    invoke-direct/range {v30 .. v55}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object/from16 v10, v30

    move-wide/from16 v34, v35

    iput-object v10, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto/16 :goto_229

    :cond_2c9
    :goto_2c9
    add-int/lit8 v10, v13, 0x8

    invoke-virtual {v2, v10}, Lb5/m;->w(I)V

    const/4 v10, 0x6

    if-eqz p4, :cond_2e0

    invoke-virtual {v2, v5}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v20

    invoke-virtual {v2, v10}, Lb5/m;->x(I)V

    move/from16 v5, v20

    :goto_2dd
    const/16 v41, 0x8

    goto :goto_2e5

    :cond_2e0
    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    const/4 v5, 0x0

    goto :goto_2dd

    :goto_2e5
    const/16 p3, 0x3

    if-eqz v5, :cond_2ec

    const/4 v11, 0x1

    if-ne v5, v11, :cond_2ef

    :cond_2ec
    move/from16 v42, v4

    goto :goto_31b

    :cond_2ef
    const/4 v11, 0x2

    if-ne v5, v11, :cond_312

    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->j()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v20

    move/from16 v42, v4

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v4, v3

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v3

    const/16 v5, 0x14

    invoke-virtual {v2, v5}, Lb5/m;->x(I)V

    const/16 v11, 0x10

    const/16 v20, 0x6

    goto :goto_351

    :cond_312
    move/from16 v42, v4

    move/from16 v44, v6

    move-object/from16 v39, v27

    const/4 v3, -0x1

    goto/16 :goto_526

    :goto_31b
    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v3

    invoke-virtual {v2, v10}, Lb5/m;->x(I)V

    iget-object v4, v2, Lb5/m;->a:[B

    const/16 v20, 0x6

    iget v10, v2, Lb5/m;->b:I

    add-int/lit8 v11, v10, 0x1

    iput v11, v2, Lb5/m;->b:I

    move/from16 v22, v3

    aget-byte v3, v4, v10

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    move/from16 v23, v3

    add-int/lit8 v3, v10, 0x2

    iput v3, v2, Lb5/m;->b:I

    aget-byte v3, v4, v11

    and-int/lit16 v3, v3, 0xff

    or-int v4, v23, v3

    add-int/lit8 v10, v10, 0x4

    iput v10, v2, Lb5/m;->b:I

    const/4 v11, 0x1

    if-ne v5, v11, :cond_34d

    const/16 v11, 0x10

    invoke-virtual {v2, v11}, Lb5/m;->x(I)V

    goto :goto_34f

    :cond_34d
    const/16 v11, 0x10

    :goto_34f
    move/from16 v3, v22

    :goto_351
    iget v5, v2, Lb5/m;->b:I

    sget v10, Ll4/a;->b0:I

    if-ne v12, v10, :cond_35e

    invoke-static {v2, v13, v15, v7, v9}, Ll4/b;->c(Lb5/m;IILl4/b$c;I)I

    move-result v12

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    :cond_35e
    sget v10, Ll4/a;->o:I

    const-string v11, "audio/raw"

    if-ne v12, v10, :cond_367

    const-string v10, "audio/ac3"

    goto :goto_3a9

    :cond_367
    sget v10, Ll4/a;->q:I

    if-ne v12, v10, :cond_36e

    const-string v10, "audio/eac3"

    goto :goto_3a9

    :cond_36e
    sget v10, Ll4/a;->s:I

    if-ne v12, v10, :cond_375

    const-string v10, "audio/vnd.dts"

    goto :goto_3a9

    :cond_375
    sget v10, Ll4/a;->t:I

    if-eq v12, v10, :cond_3a7

    sget v10, Ll4/a;->u:I

    if-ne v12, v10, :cond_37e

    goto :goto_3a7

    :cond_37e
    sget v10, Ll4/a;->v:I

    if-ne v12, v10, :cond_385

    const-string v10, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_3a9

    :cond_385
    sget v10, Ll4/a;->x0:I

    if-ne v12, v10, :cond_38c

    const-string v10, "audio/3gpp"

    goto :goto_3a9

    :cond_38c
    sget v10, Ll4/a;->y0:I

    if-ne v12, v10, :cond_393

    const-string v10, "audio/amr-wb"

    goto :goto_3a9

    :cond_393
    sget v10, Ll4/a;->m:I

    if-eq v12, v10, :cond_3a5

    sget v10, Ll4/a;->n:I

    if-ne v12, v10, :cond_39c

    goto :goto_3a5

    :cond_39c
    sget v10, Ll4/a;->k:I

    if-ne v12, v10, :cond_3a3

    const-string v10, "audio/mpeg"

    goto :goto_3a9

    :cond_3a3
    const/4 v10, 0x0

    goto :goto_3a9

    :cond_3a5
    :goto_3a5
    move-object v10, v11

    goto :goto_3a9

    :cond_3a7
    :goto_3a7
    const-string v10, "audio/vnd.dts.hd"

    :goto_3a9
    move/from16 v21, v3

    const/4 v12, 0x0

    :goto_3ac
    sub-int v3, v5, v13

    if-ge v3, v15, :cond_4ee

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    move/from16 v22, v4

    if-lez v3, :cond_3bd

    const/4 v4, 0x1

    goto :goto_3be

    :cond_3bd
    const/4 v4, 0x0

    :goto_3be
    invoke-static {v14, v4}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v4

    move/from16 v23, v5

    sget v5, Ll4/a;->K:I

    move/from16 v44, v6

    if-eq v4, v5, :cond_3d3

    if-eqz p4, :cond_3d9

    sget v6, Ll4/a;->l:I

    if-ne v4, v6, :cond_3d9

    :cond_3d3
    move/from16 v36, v21

    move/from16 v37, v22

    goto/16 :goto_484

    :cond_3d9
    sget v5, Ll4/a;->p:I

    sget-object v6, Lb5/a;->d:[I

    sget-object v24, Lb5/a;->b:[I

    if-ne v4, v5, :cond_41d

    add-int/lit8 v5, v23, 0x8

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    and-int/lit16 v4, v4, 0xc0

    shr-int/lit8 v4, v4, 0x6

    aget v37, v24, v4

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    and-int/lit8 v5, v4, 0x38

    shr-int/lit8 v5, v5, 0x3

    aget v5, v6, v5

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_404

    add-int/lit8 v5, v5, 0x1

    :cond_404
    move/from16 v36, v5

    const/16 v38, 0x0

    const/16 v40, -0x1

    const-string v31, "audio/ac3"

    const/16 v32, -0x1

    const/16 v33, -0x1

    move-object/from16 v39, v27

    invoke-static/range {v30 .. v40}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v4

    iput-object v4, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    :cond_418
    :goto_418
    move/from16 v36, v21

    move/from16 v37, v22

    goto :goto_47d

    :cond_41d
    sget v5, Ll4/a;->r:I

    if-ne v4, v5, :cond_45f

    add-int/lit8 v5, v23, 0x8

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    and-int/lit16 v4, v4, 0xc0

    shr-int/lit8 v4, v4, 0x6

    aget v37, v24, v4

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    and-int/lit8 v5, v4, 0xe

    const/16 v24, 0x1

    shr-int/lit8 v5, v5, 0x1

    aget v5, v6, v5

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_44a

    add-int/lit8 v5, v5, 0x1

    :cond_44a
    move/from16 v36, v5

    const/16 v38, 0x0

    const/16 v40, -0x1

    const-string v31, "audio/eac3"

    const/16 v32, -0x1

    const/16 v33, -0x1

    move-object/from16 v39, v27

    invoke-static/range {v30 .. v40}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v4

    iput-object v4, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto :goto_418

    :cond_45f
    sget v5, Ll4/a;->w:I

    if-ne v4, v5, :cond_418

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    const/16 v38, 0x0

    const/16 v40, -0x1

    const/16 v32, -0x1

    const/16 v33, -0x1

    move-object/from16 v31, v10

    move/from16 v36, v21

    move/from16 v37, v22

    move-object/from16 v39, v27

    invoke-static/range {v30 .. v40}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v4

    iput-object v4, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    :goto_47d
    move/from16 v21, v3

    move/from16 v4, v37

    const/4 v3, -0x1

    goto/16 :goto_4e6

    :goto_484
    if-ne v4, v5, :cond_48c

    move/from16 v21, v3

    move/from16 v4, v23

    :goto_48a
    const/4 v3, -0x1

    goto :goto_4b4

    :cond_48c
    iget v4, v2, Lb5/m;->b:I

    :goto_48e
    sub-int v5, v4, v23

    if-ge v5, v3, :cond_4b0

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v5

    if-lez v5, :cond_49d

    const/4 v6, 0x1

    goto :goto_49e

    :cond_49d
    const/4 v6, 0x0

    :goto_49e
    invoke-static {v14, v6}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v6

    move/from16 v21, v3

    sget v3, Ll4/a;->K:I

    if-ne v6, v3, :cond_4ac

    goto :goto_48a

    :cond_4ac
    add-int/2addr v4, v5

    move/from16 v3, v21

    goto :goto_48e

    :cond_4b0
    move/from16 v21, v3

    const/4 v4, -0x1

    goto :goto_48a

    :goto_4b4
    if-eq v4, v3, :cond_4e4

    invoke-static {v4, v2}, Ll4/b;->a(ILb5/m;)Landroid/util/Pair;

    move-result-object v4

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v10, v5

    check-cast v10, Ljava/lang/String;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v12, v4

    check-cast v12, [B

    const-string v4, "audio/mp4a-latm"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4e4

    invoke-static {v12}, Lb5/b;->a([B)Landroid/util/Pair;

    move-result-object v4

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move/from16 v36, v4

    move v4, v5

    goto :goto_4e6

    :cond_4e4
    move/from16 v4, v37

    :goto_4e6
    add-int v5, v23, v21

    move/from16 v21, v36

    move/from16 v6, v44

    goto/16 :goto_3ac

    :cond_4ee
    move/from16 v37, v4

    move/from16 v44, v6

    move/from16 v36, v21

    const/4 v3, -0x1

    iget-object v4, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    if-nez v4, :cond_524

    if-eqz v10, :cond_524

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_504

    const/16 v40, 0x2

    goto :goto_506

    :cond_504
    const/16 v40, -0x1

    :goto_506
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    if-nez v12, :cond_50f

    const/16 v38, 0x0

    goto :goto_515

    :cond_50f
    invoke-static {v12}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move-object/from16 v38, v4

    :goto_515
    const/16 v32, -0x1

    const/16 v33, -0x1

    move-object/from16 v31, v10

    move-object/from16 v39, v27

    invoke-static/range {v30 .. v40}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v4

    iput-object v4, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    goto :goto_526

    :cond_524
    move-object/from16 v39, v27

    :goto_526
    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v9, 0x4

    goto/16 :goto_7c8

    :goto_52d
    add-int/lit8 v4, v13, 0x8

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    const/16 v4, 0x18

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v26

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v27

    const/16 v4, 0x32

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    iget v4, v2, Lb5/m;->b:I

    sget v5, Ll4/a;->a0:I

    if-ne v12, v5, :cond_550

    invoke-static {v2, v13, v15, v7, v9}, Ll4/b;->c(Lb5/m;IILl4/b$c;I)I

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    :cond_550
    move v6, v4

    const/4 v4, 0x0

    const/16 v21, 0x0

    const/16 v28, 0x0

    const/high16 v30, 0x3f800000    # 1.0f

    const/16 v31, 0x0

    const/16 v32, -0x1

    :goto_55c
    sub-int v10, v6, v13

    if-ge v10, v15, :cond_570

    invoke-virtual {v2, v6}, Lb5/m;->w(I)V

    iget v10, v2, Lb5/m;->b:I

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v11

    if-nez v11, :cond_577

    iget v3, v2, Lb5/m;->b:I

    sub-int/2addr v3, v13

    if-ne v3, v15, :cond_577

    :cond_570
    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v9, 0x4

    goto/16 :goto_7b3

    :cond_577
    if-lez v11, :cond_57b

    const/4 v3, 0x1

    goto :goto_57c

    :cond_57b
    const/4 v3, 0x0

    :goto_57c
    invoke-static {v14, v3}, La1/h;->c(Ljava/lang/String;Z)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    sget v5, Ll4/a;->I:I

    if-ne v3, v5, :cond_615

    if-nez v21, :cond_58b

    const/4 v3, 0x1

    goto :goto_58c

    :cond_58b
    const/4 v3, 0x0

    :goto_58c
    invoke-static {v3}, La1/h;->f(Z)V

    add-int/lit8 v10, v10, 0xc

    invoke-virtual {v2, v10}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    and-int/lit8 v3, v3, 0x3

    add-int/lit8 v5, v3, 0x1

    const/4 v10, 0x3

    if-eq v5, v10, :cond_60f

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v21

    move/from16 v22, v3

    and-int/lit8 v3, v21, 0x1f

    move/from16 v23, v4

    const/4 v4, 0x0

    :goto_5af
    if-ge v4, v3, :cond_5bf

    move/from16 v21, v3

    invoke-static {v2}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v21

    goto :goto_5af

    :cond_5bf
    move/from16 v21, v3

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    const/4 v4, 0x0

    :goto_5c6
    if-ge v4, v3, :cond_5d6

    move/from16 v24, v3

    invoke-static {v2}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v24

    goto :goto_5c6

    :cond_5d6
    if-lez v21, :cond_5f7

    new-instance v3, Lb5/l;

    const/4 v4, 0x0

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v4, v21

    check-cast v4, [B

    move/from16 v24, v6

    array-length v6, v4

    invoke-direct {v3, v4, v6}, Lb5/l;-><init>([BI)V

    add-int/lit8 v4, v22, 0x2

    mul-int/lit8 v4, v4, 0x8

    invoke-virtual {v3, v4}, Lb5/l;->i(I)V

    invoke-static {v3}, Lb5/k;->d(Lb5/l;)Lb5/k$b;

    move-result-object v3

    iget v3, v3, Lb5/k$b;->d:F

    goto :goto_5fb

    :cond_5f7
    move/from16 v24, v6

    const/high16 v3, 0x3f800000    # 1.0f

    :goto_5fb
    iput v5, v7, Ll4/b$c;->c:I

    if-nez v23, :cond_601

    move/from16 v30, v3

    :cond_601
    const-string v21, "video/avc"

    move/from16 v36, v8

    move/from16 v19, v9

    move-object/from16 v28, v10

    move/from16 v4, v23

    const/4 v9, 0x4

    :goto_60c
    const/4 v10, 0x3

    goto/16 :goto_7a6

    :cond_60f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_615
    move/from16 v23, v4

    move/from16 v24, v6

    sget v4, Ll4/a;->J:I

    if-ne v3, v4, :cond_6e7

    if-nez v21, :cond_621

    const/4 v3, 0x1

    goto :goto_622

    :cond_621
    const/4 v3, 0x0

    :goto_622
    invoke-static {v3}, La1/h;->f(Z)V

    add-int/lit8 v10, v10, 0x1d

    invoke-virtual {v2, v10}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    const/4 v10, 0x3

    and-int/2addr v3, v10

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v4

    iget v5, v2, Lb5/m;->b:I

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_638
    if-ge v6, v4, :cond_662

    move/from16 v21, v3

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v3

    move/from16 v22, v10

    const/4 v10, 0x0

    :goto_647
    if-ge v10, v3, :cond_65b

    move/from16 v25, v3

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v3

    add-int/lit8 v28, v3, 0x4

    add-int v22, v28, v22

    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    add-int/lit8 v10, v10, 0x1

    move/from16 v3, v25

    goto :goto_647

    :cond_65b
    add-int/lit8 v6, v6, 0x1

    move/from16 v3, v21

    move/from16 v10, v22

    goto :goto_638

    :cond_662
    move/from16 v21, v3

    invoke-virtual {v2, v5}, Lb5/m;->w(I)V

    new-array v3, v10, [B

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_66b
    if-ge v5, v4, :cond_6b8

    move/from16 v22, v4

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v4

    move/from16 v25, v5

    move v5, v6

    const/4 v6, 0x0

    :goto_67b
    if-ge v6, v4, :cond_6a8

    move/from16 v28, v4

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v4

    move/from16 v33, v6

    sget-object v6, Lb5/k;->a:[B

    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v8, 0x0

    const/4 v9, 0x4

    invoke-static {v6, v8, v3, v5, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x4

    iget-object v6, v2, Lb5/m;->a:[B

    iget v8, v2, Lb5/m;->b:I

    invoke-static {v6, v8, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v4

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    add-int/lit8 v6, v33, 0x1

    move/from16 v9, v19

    move/from16 v4, v28

    move/from16 v8, v36

    const/16 v19, 0x4

    goto :goto_67b

    :cond_6a8
    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v9, 0x4

    add-int/lit8 v4, v25, 0x1

    move v6, v5

    move/from16 v9, v19

    const/16 v19, 0x4

    move v5, v4

    move/from16 v4, v22

    goto :goto_66b

    :cond_6b8
    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v9, 0x4

    if-nez v10, :cond_6c2

    const/4 v3, 0x0

    :goto_6c0
    const/4 v4, 0x1

    goto :goto_6c7

    :cond_6c2
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    goto :goto_6c0

    :goto_6c7
    add-int/lit8 v5, v21, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object/from16 v28, v4

    check-cast v28, Ljava/util/List;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v7, Ll4/b$c;->c:I

    const-string v21, "video/hevc"

    :goto_6e3
    move/from16 v4, v23

    goto/16 :goto_60c

    :cond_6e7
    move/from16 v36, v8

    move/from16 v19, v9

    const/4 v9, 0x4

    sget v4, Ll4/a;->h:I

    if-ne v3, v4, :cond_6fb

    if-nez v21, :cond_6f4

    const/4 v3, 0x1

    goto :goto_6f5

    :cond_6f4
    const/4 v3, 0x0

    :goto_6f5
    invoke-static {v3}, La1/h;->f(Z)V

    const-string v21, "video/3gpp"

    goto :goto_6e3

    :cond_6fb
    sget v4, Ll4/a;->K:I

    if-ne v3, v4, :cond_718

    if-nez v21, :cond_703

    const/4 v3, 0x1

    goto :goto_704

    :cond_703
    const/4 v3, 0x0

    :goto_704
    invoke-static {v3}, La1/h;->f(Z)V

    invoke-static {v10, v2}, Ll4/b;->a(ILb5/m;)Landroid/util/Pair;

    move-result-object v3

    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object/from16 v21, v4

    check-cast v21, Ljava/lang/String;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v28

    goto :goto_6e3

    :cond_718
    sget v4, Ll4/a;->j0:I

    if-ne v3, v4, :cond_730

    add-int/lit8 v10, v10, 0x8

    invoke-virtual {v2, v10}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v3

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v4

    int-to-float v3, v3

    int-to-float v4, v4

    div-float v30, v3, v4

    const/4 v4, 0x1

    goto/16 :goto_60c

    :cond_730
    sget v4, Ll4/a;->L0:I

    if-ne v3, v4, :cond_748

    if-nez v21, :cond_738

    const/4 v3, 0x1

    goto :goto_739

    :cond_738
    const/4 v3, 0x0

    :goto_739
    invoke-static {v3}, La1/h;->f(Z)V

    sget v3, Ll4/a;->J0:I

    if-ne v12, v3, :cond_745

    const-string v3, "video/x-vnd.on2.vp8"

    :goto_742
    move-object/from16 v21, v3

    goto :goto_6e3

    :cond_745
    const-string v3, "video/x-vnd.on2.vp9"

    goto :goto_742

    :cond_748
    sget v4, Ll4/a;->H0:I

    if-ne v3, v4, :cond_772

    add-int/lit8 v3, v10, 0x8

    :goto_74e
    sub-int v4, v3, v10

    if-ge v4, v11, :cond_76e

    invoke-virtual {v2, v3}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v4

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v5

    sget v6, Ll4/a;->I0:I

    if-ne v5, v6, :cond_76c

    iget-object v5, v2, Lb5/m;->a:[B

    add-int/2addr v4, v3

    invoke-static {v5, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    move-object/from16 v31, v3

    goto/16 :goto_6e3

    :cond_76c
    add-int/2addr v3, v4

    goto :goto_74e

    :cond_76e
    const/16 v31, 0x0

    goto/16 :goto_6e3

    :cond_772
    sget v4, Ll4/a;->G0:I

    if-ne v3, v4, :cond_7a3

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    const/4 v10, 0x3

    invoke-virtual {v2, v10}, Lb5/m;->x(I)V

    if-nez v3, :cond_7a4

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    if-eqz v3, :cond_79e

    const/4 v4, 0x1

    if-eq v3, v4, :cond_799

    const/4 v4, 0x2

    if-eq v3, v4, :cond_794

    if-eq v3, v10, :cond_78f

    goto :goto_7a4

    :cond_78f
    move/from16 v4, v23

    const/16 v32, 0x3

    goto :goto_7a6

    :cond_794
    move/from16 v4, v23

    const/16 v32, 0x2

    goto :goto_7a6

    :cond_799
    move/from16 v4, v23

    const/16 v32, 0x1

    goto :goto_7a6

    :cond_79e
    move/from16 v4, v23

    const/16 v32, 0x0

    goto :goto_7a6

    :cond_7a3
    const/4 v10, 0x3

    :cond_7a4
    :goto_7a4
    move/from16 v4, v23

    :goto_7a6
    add-int v6, v24, v11

    move/from16 v9, v19

    move/from16 v8, v36

    const/16 p3, 0x3

    const/4 v3, -0x1

    const/16 v19, 0x4

    goto/16 :goto_55c

    :goto_7b3
    if-nez v21, :cond_7b6

    goto :goto_7c8

    :cond_7b6
    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v20

    const/16 v23, -0x1

    const/16 v33, 0x0

    const/16 v22, -0x1

    move-wide/from16 v24, v34

    invoke-static/range {v20 .. v33}, Lcom/google/android/exoplayer/MediaFormat;->i(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF[BILcom/google/android/exoplayer/ColorInfo;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v3

    iput-object v3, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    :goto_7c8
    add-int/2addr v13, v15

    invoke-virtual {v2, v13}, Lb5/m;->w(I)V

    add-int/lit8 v3, v19, 0x1

    move v9, v3

    move/from16 v8, v36

    move-object/from16 v27, v39

    move/from16 v4, v42

    move/from16 v6, v44

    const/16 v3, 0x10

    const/16 v5, 0x8

    const/4 v14, -0x1

    const/16 v19, 0x4

    goto/16 :goto_193

    :cond_7e0
    move/from16 v44, v6

    move/from16 v36, v8

    const/16 v41, 0x8

    sget v2, Ll4/a;->Q:I

    invoke-virtual {v0, v2}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v0

    if-eqz v0, :cond_7f6

    sget v2, Ll4/a;->R:I

    invoke-virtual {v0, v2}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v0

    if-nez v0, :cond_7f8

    :cond_7f6
    const/4 v0, 0x0

    goto :goto_860

    :cond_7f8
    iget-object v0, v0, Ll4/a$b;->O0:Lb5/m;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v2

    invoke-static {v2}, Ll4/a;->b(I)I

    move-result v2

    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v3

    new-array v4, v3, [J

    new-array v5, v3, [J

    const/4 v12, 0x0

    :goto_810
    if-ge v12, v3, :cond_859

    const/4 v11, 0x1

    if-ne v2, v11, :cond_81a

    invoke-virtual {v0}, Lb5/m;->r()J

    move-result-wide v8

    goto :goto_81e

    :cond_81a
    invoke-virtual {v0}, Lb5/m;->o()J

    move-result-wide v8

    :goto_81e
    aput-wide v8, v4, v12

    if-ne v2, v11, :cond_827

    invoke-virtual {v0}, Lb5/m;->j()J

    move-result-wide v8

    goto :goto_82c

    :cond_827
    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v6

    int-to-long v8, v6

    :goto_82c
    aput-wide v8, v5, v12

    iget-object v6, v0, Lb5/m;->a:[B

    iget v8, v0, Lb5/m;->b:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lb5/m;->b:I

    aget-byte v10, v6, v8

    and-int/lit16 v10, v10, 0xff

    const/16 v41, 0x8

    shl-int/lit8 v10, v10, 0x8

    const/4 v11, 0x2

    add-int/2addr v8, v11

    iput v8, v0, Lb5/m;->b:I

    aget-byte v6, v6, v9

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v6, v10

    int-to-short v6, v6

    const/4 v8, 0x1

    if-ne v6, v8, :cond_851

    invoke-virtual {v0, v11}, Lb5/m;->x(I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_810

    :cond_851
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported media rate."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_859
    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    move-object v2, v0

    const/4 v0, 0x0

    goto :goto_864

    :goto_860
    invoke-static {v0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    :goto_864
    iget-object v3, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    if-nez v3, :cond_869

    :goto_868
    return-object v0

    :cond_869
    new-instance v4, Ll4/g;

    iget-object v0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object v11, v7, Ll4/b$c;->b:Lcom/google/android/exoplayer/MediaFormat;

    iget v13, v7, Ll4/b$c;->c:I

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v14, v3

    check-cast v14, [J

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v15, v2

    check-cast v15, [J

    iget-object v12, v7, Ll4/b$c;->a:[Ll4/h;

    move-wide v7, v0

    move-wide/from16 v9, v17

    move/from16 v5, v36

    move/from16 v6, v44

    invoke-direct/range {v4 .. v15}, Ll4/g;-><init>(IIJJLcom/google/android/exoplayer/MediaFormat;[Ll4/h;I[J[J)V

    return-object v4
.end method

###### Class l4.b.a (l4.b$a)
.class public final Ll4/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:J

.field public final e:Z

.field public final f:Lb5/m;

.field public final g:Lb5/m;

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>(Lb5/m;Lb5/m;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll4/b$a;->g:Lb5/m;

    iput-object p2, p0, Ll4/b$a;->f:Lb5/m;

    iput-boolean p3, p0, Ll4/b$a;->e:Z

    const/16 p3, 0xc

    invoke-virtual {p2, p3}, Lb5/m;->w(I)V

    invoke-virtual {p2}, Lb5/m;->q()I

    move-result p2

    iput p2, p0, Ll4/b$a;->a:I

    invoke-virtual {p1, p3}, Lb5/m;->w(I)V

    invoke-virtual {p1}, Lb5/m;->q()I

    move-result p2

    iput p2, p0, Ll4/b$a;->i:I

    invoke-virtual {p1}, Lb5/m;->e()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_25

    goto :goto_26

    :cond_25
    const/4 p2, 0x0

    :goto_26
    if-eqz p2, :cond_2c

    const/4 p1, -0x1

    iput p1, p0, Ll4/b$a;->b:I

    return-void

    :cond_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "first_chunk must be 1"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Z
    .registers 5

    iget v0, p0, Ll4/b$a;->b:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ll4/b$a;->b:I

    iget v2, p0, Ll4/b$a;->a:I

    if-ne v0, v2, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-boolean v0, p0, Ll4/b$a;->e:Z

    iget-object v2, p0, Ll4/b$a;->f:Lb5/m;

    if-eqz v0, :cond_17

    invoke-virtual {v2}, Lb5/m;->r()J

    move-result-wide v2

    goto :goto_1b

    :cond_17
    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v2

    :goto_1b
    iput-wide v2, p0, Ll4/b$a;->d:J

    iget v0, p0, Ll4/b$a;->b:I

    iget v2, p0, Ll4/b$a;->h:I

    if-ne v0, v2, :cond_3f

    iget-object v0, p0, Ll4/b$a;->g:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v2

    iput v2, p0, Ll4/b$a;->c:I

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lb5/m;->x(I)V

    iget v2, p0, Ll4/b$a;->i:I

    sub-int/2addr v2, v1

    iput v2, p0, Ll4/b$a;->i:I

    if-lez v2, :cond_3c

    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v0

    sub-int/2addr v0, v1

    goto :goto_3d

    :cond_3c
    const/4 v0, -0x1

    :goto_3d
    iput v0, p0, Ll4/b$a;->h:I

    :cond_3f
    return v1
.end method

###### Class l4.b.InterfaceC0269b (l4.b$b)
.class public interface abstract Ll4/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()I
.end method

.method public abstract c()Z
.end method

###### Class l4.b.c (l4.b$c)
.class public final Ll4/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:[Ll4/h;

.field public b:Lcom/google/android/exoplayer/MediaFormat;

.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, p1, [Ll4/h;

    iput-object p1, p0, Ll4/b$c;->a:[Ll4/h;

    const/4 p1, -0x1

    iput p1, p0, Ll4/b$c;->c:I

    return-void
.end method

###### Class l4.b.d (l4.b$d)
.class public final Ll4/b$d;
.super Ljava/lang/Object;

# interfaces
.implements Ll4/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Lb5/m;


# direct methods
.method public constructor <init>(Ll4/a$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Ll4/a$b;->O0:Lb5/m;

    iput-object p1, p0, Ll4/b$d;->c:Lb5/m;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Lb5/m;->w(I)V

    invoke-virtual {p1}, Lb5/m;->q()I

    move-result v0

    iput v0, p0, Ll4/b$d;->a:I

    invoke-virtual {p1}, Lb5/m;->q()I

    move-result p1

    iput p1, p0, Ll4/b$d;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ll4/b$d;->a:I

    if-nez v0, :cond_a

    iget-object v0, p0, Ll4/b$d;->c:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v0

    :cond_a
    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ll4/b$d;->b:I

    return v0
.end method

.method public final c()Z
    .registers 2

    iget v0, p0, Ll4/b$d;->a:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class l4.b.e (l4.b$e)
.class public final Ll4/b$e;
.super Ljava/lang/Object;

# interfaces
.implements Ll4/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Lb5/m;

.field public final b:I

.field public final c:I

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>(Ll4/a$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Ll4/a$b;->O0:Lb5/m;

    iput-object p1, p0, Ll4/b$e;->a:Lb5/m;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Lb5/m;->w(I)V

    invoke-virtual {p1}, Lb5/m;->q()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Ll4/b$e;->c:I

    invoke-virtual {p1}, Lb5/m;->q()I

    move-result p1

    iput p1, p0, Ll4/b$e;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 4

    const/16 v0, 0x8

    iget-object v1, p0, Ll4/b$e;->a:Lb5/m;

    iget v2, p0, Ll4/b$e;->c:I

    if-ne v2, v0, :cond_d

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v0

    return v0

    :cond_d
    const/16 v0, 0x10

    if-ne v2, v0, :cond_16

    invoke-virtual {v1}, Lb5/m;->s()I

    move-result v0

    return v0

    :cond_16
    iget v0, p0, Ll4/b$e;->d:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Ll4/b$e;->d:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_2b

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v0

    iput v0, p0, Ll4/b$e;->e:I

    and-int/lit16 v0, v0, 0xf0

    shr-int/lit8 v0, v0, 0x4

    return v0

    :cond_2b
    iget v0, p0, Ll4/b$e;->e:I

    and-int/lit8 v0, v0, 0xf

    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ll4/b$e;->b:I

    return v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
