###### Class o3.j (o3.j)
.class public final Lo3/j;
.super Ljava/lang/Object;


# instance fields
.field public a:Lo3/g;

.field public b:Lo3/g$i0;

.field public c:Z

.field public d:I

.field public e:Z

.field public f:Lo3/j$g;

.field public g:Ljava/lang/StringBuilder;

.field public h:Z

.field public i:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/j;->a:Lo3/g;

    iput-object v0, p0, Lo3/j;->b:Lo3/g$i0;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lo3/j;->c:Z

    iput-boolean v1, p0, Lo3/j;->e:Z

    iput-object v0, p0, Lo3/j;->f:Lo3/j$g;

    iput-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    iput-boolean v1, p0, Lo3/j;->h:Z

    iput-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    return-void
.end method

.method public static A(Ljava/lang/String;)Landroid/graphics/Matrix;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    new-instance v2, Lo3/j$h;

    invoke-direct {v2, v0}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    :goto_f
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v3

    if-nez v3, :cond_24e

    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1e

    goto :goto_58

    :cond_1e
    iget v3, v2, Lo3/j$h;->b:I

    iget-object v6, v2, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    :goto_26
    const/16 v8, 0x61

    if-lt v7, v8, :cond_2e

    const/16 v8, 0x7a

    if-le v7, v8, :cond_36

    :cond_2e
    const/16 v8, 0x41

    if-lt v7, v8, :cond_3b

    const/16 v8, 0x5a

    if-gt v7, v8, :cond_3b

    :cond_36
    invoke-virtual {v2}, Lo3/j$h;->a()I

    move-result v7

    goto :goto_26

    :cond_3b
    iget v8, v2, Lo3/j$h;->b:I

    :goto_3d
    invoke-static {v7}, Lo3/j$h;->g(I)Z

    move-result v9

    if-eqz v9, :cond_48

    invoke-virtual {v2}, Lo3/j$h;->a()I

    move-result v7

    goto :goto_3d

    :cond_48
    const/16 v9, 0x28

    if-ne v7, v9, :cond_56

    iget v5, v2, Lo3/j$h;->b:I

    add-int/2addr v5, v4

    iput v5, v2, Lo3/j$h;->b:I

    invoke-virtual {v6, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_58

    :cond_56
    iput v3, v2, Lo3/j$h;->b:I

    :goto_58
    if-eqz v5, :cond_242

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, -0x1

    sparse-switch v3, :sswitch_data_250

    goto :goto_a9

    :sswitch_68
    const-string v3, "translate"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_71

    goto :goto_a9

    :cond_71
    const/4 v11, 0x5

    goto :goto_a9

    :sswitch_73
    const-string v3, "skewY"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7c

    goto :goto_a9

    :cond_7c
    const/4 v11, 0x4

    goto :goto_a9

    :sswitch_7e
    const-string v3, "skewX"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_87

    goto :goto_a9

    :cond_87
    const/4 v11, 0x3

    goto :goto_a9

    :sswitch_89
    const-string v3, "scale"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_92

    goto :goto_a9

    :cond_92
    const/4 v11, 0x2

    goto :goto_a9

    :sswitch_94
    const-string v3, "rotate"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9d

    goto :goto_a9

    :cond_9d
    const/4 v11, 0x1

    goto :goto_a9

    :sswitch_9f
    const-string v3, "matrix"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a8

    goto :goto_a9

    :cond_a8
    const/4 v11, 0x0

    :goto_a9
    const/4 v3, 0x0

    const/16 v12, 0x29

    const-string v13, "Invalid transform list: "

    packed-switch v11, :pswitch_data_26a

    new-instance v0, Lo3/i;

    const-string v1, "Invalid transform list fn: "

    const-string v2, ")"

    invoke-static {v1, v5, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_bf
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->o()F

    move-result v5

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_e9

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v6

    if-eqz v6, :cond_e9

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-eqz v6, :cond_e4

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    goto/16 :goto_22c

    :cond_e4
    invoke-virtual {v1, v4, v5}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    goto/16 :goto_22c

    :cond_e9
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_f3
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_118

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_118

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->tan(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->preSkew(FF)Z

    goto/16 :goto_22c

    :cond_118
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_122
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_147

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_147

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->tan(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Matrix;->preSkew(FF)Z

    goto/16 :goto_22c

    :cond_147
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_151
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v3

    invoke-virtual {v2}, Lo3/j$h;->o()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_17b

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_17b

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_176

    invoke-virtual {v1, v3, v3}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto/16 :goto_22c

    :cond_176
    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto/16 :goto_22c

    :cond_17b
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_185
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v3

    invoke-virtual {v2}, Lo3/j$h;->o()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->o()F

    move-result v5

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_1c2

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v6

    if-eqz v6, :cond_1c2

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-eqz v6, :cond_1ae

    invoke-virtual {v1, v3}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto/16 :goto_22c

    :cond_1ae
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_1b8

    invoke-virtual {v1, v3, v4, v5}, Landroid/graphics/Matrix;->preRotate(FFF)Z

    goto :goto_22c

    :cond_1b8
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1c2
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_1cc
    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v5

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v11

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v14

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v15

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v16

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v17

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isNaN(F)Z

    move-result v18

    if-nez v18, :cond_238

    invoke-virtual {v2, v12}, Lo3/j$h;->d(C)Z

    move-result v12

    if-eqz v12, :cond_238

    new-instance v12, Landroid/graphics/Matrix;

    invoke-direct {v12}, Landroid/graphics/Matrix;-><init>()V

    const/16 v13, 0x9

    new-array v13, v13, [F

    aput v5, v13, v10

    aput v14, v13, v4

    aput v16, v13, v9

    aput v11, v13, v8

    aput v15, v13, v7

    aput v17, v13, v6

    const/4 v4, 0x6

    aput v3, v13, v4

    const/4 v4, 0x7

    aput v3, v13, v4

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x8

    aput v3, v13, v4

    invoke-virtual {v12, v13}, Landroid/graphics/Matrix;->setValues([F)V

    invoke-virtual {v1, v12}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    :goto_22c
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v3

    if-eqz v3, :cond_233

    goto :goto_24e

    :cond_233
    invoke-virtual {v2}, Lo3/j$h;->p()Z

    goto/16 :goto_f

    :cond_238
    new-instance v1, Lo3/i;

    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_242
    new-instance v1, Lo3/i;

    const-string v2, "Bad transform function encountered in transform list: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_24e
    :goto_24e
    return-object v1

    nop

    :sswitch_data_250
    .sparse-switch
        -0x4072683f -> :sswitch_9f
        -0x372522a5 -> :sswitch_94
        0x683094a -> :sswitch_89
        0x686bc8e -> :sswitch_7e
        0x686bc8f -> :sswitch_73
        0x3ec0f14e -> :sswitch_68
    .end sparse-switch

    :pswitch_data_26a
    .packed-switch 0x0
        :pswitch_1cc
        :pswitch_185
        :pswitch_151
        :pswitch_122
        :pswitch_f3
        :pswitch_bf
    .end packed-switch
.end method

.method public static E(Lo3/g$d0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_6cc

    :cond_c
    const-string v2, "inherit"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto/16 :goto_6cc

    :cond_16
    invoke-static/range {p1 .. p1}, Lo3/j$f;->a(Ljava/lang/String;)Lo3/j$f;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const-string v3, "auto"

    const/4 v4, 0x5

    const/4 v5, 0x1

    if-eq v2, v5, :cond_66a

    const/4 v7, 0x2

    if-eq v2, v7, :cond_65b

    const/4 v8, 0x4

    sget-object v9, Lo3/g$d0$a;->b:Lo3/g$d0$a;

    const-string v10, "evenodd"

    sget-object v11, Lo3/g$d0$a;->a:Lo3/g$d0$a;

    const-string v12, "nonzero"

    if-eq v2, v8, :cond_63b

    if-eq v2, v4, :cond_62d

    const/16 v4, 0x8

    if-eq v2, v4, :cond_606

    const/16 v4, 0x23

    if-eq v2, v4, :cond_5f7

    const/16 v4, 0x28

    if-eq v2, v4, :cond_5e9

    const/16 v4, 0x2a

    const-string v14, "visible"

    const/16 p1, 0x1

    if-eq v2, v4, :cond_5a0

    const/16 v4, 0x4e

    const-string v7, "none"

    if-eq v2, v4, :cond_57b

    const/16 v4, 0x3a

    const-string v8, "SVGParser"

    sget-object v13, Lo3/g$f;->a:Lo3/g$f;

    const-string v15, "currentColor"

    if-eq v2, v4, :cond_557

    const/16 v4, 0x3b

    if-eq v2, v4, :cond_546

    const/16 v4, 0x4a

    if-eq v2, v4, :cond_501

    const/16 v4, 0x4b

    if-eq v2, v4, :cond_4a2

    const-string v4, "italic"

    const-string v5, "oblique"

    const-string v6, "normal"

    sget-object v16, Lo3/g$d0$b;->c:Lo3/g$d0$b;

    sget-object v17, Lo3/g$d0$b;->b:Lo3/g$d0$b;

    sget-object v18, Lo3/g$d0$b;->a:Lo3/g$d0$b;

    move/from16 v19, v2

    const-string v2, "|"

    move-object/from16 v20, v9

    const/16 v9, 0x7c

    packed-switch v19, :pswitch_data_6ce

    packed-switch v19, :pswitch_data_6e4

    const-string v3, "round"

    packed-switch v19, :pswitch_data_6f2

    packed-switch v19, :pswitch_data_70a

    goto/16 :goto_6cc

    :pswitch_88
    invoke-virtual {v1, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_6cc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "|visible|hidden|collapse|"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a7

    goto/16 :goto_6cc

    :cond_a7
    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->B:Ljava/lang/Boolean;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x2000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_ba
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->K:Ljava/lang/Float;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x400000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_cb
    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d4

    iput-object v13, v0, Lo3/g$d0;->J:Lo3/g$n0;

    goto :goto_da

    :cond_d4
    :try_start_d4
    invoke-static {v1}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->J:Lo3/g$n0;
    :try_end_da
    .catch Lo3/i; {:try_start_d4 .. :try_end_da} :catch_e5

    :goto_da
    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x200000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :catch_e5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_6cc

    :pswitch_ef
    :try_start_ef
    invoke-static {v1}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->g:Lo3/g$o;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x20

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J
    :try_end_fc
    .catch Lo3/i; {:try_start_ef .. :try_end_fc} :catch_6cc

    return-void

    :pswitch_fd
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->f:Ljava/lang/Float;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x10

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_10d
    :try_start_10d
    invoke-static {v1}, Lo3/j;->q(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->j:Ljava/lang/Float;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x100

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J
    :try_end_11e
    .catch Lo3/i; {:try_start_10d .. :try_end_11e} :catch_6cc

    return-void

    :pswitch_11f
    const-string v2, "miter"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12a

    sget-object v6, Lo3/g$d0$d;->a:Lo3/g$d0$d;

    goto :goto_13f

    :cond_12a
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_133

    sget-object v6, Lo3/g$d0$d;->b:Lo3/g$d0$d;

    goto :goto_13f

    :cond_133
    const-string v2, "bevel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13e

    sget-object v6, Lo3/g$d0$d;->c:Lo3/g$d0$d;

    goto :goto_13f

    :cond_13e
    const/4 v6, 0x0

    :goto_13f
    iput-object v6, v0, Lo3/g$d0;->i:Lo3/g$d0$d;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x80

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_14b
    const-string v2, "butt"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_156

    sget-object v6, Lo3/g$d0$c;->a:Lo3/g$d0$c;

    goto :goto_16b

    :cond_156
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15f

    sget-object v6, Lo3/g$d0$c;->b:Lo3/g$d0$c;

    goto :goto_16b

    :cond_15f
    const-string v2, "square"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16a

    sget-object v6, Lo3/g$d0$c;->c:Lo3/g$d0$c;

    goto :goto_16b

    :cond_16a
    const/4 v6, 0x0

    :goto_16b
    iput-object v6, v0, Lo3/g$d0;->h:Lo3/g$d0$c;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x40

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_177
    :try_start_177
    invoke-static {v1}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->l:Lo3/g$o;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x400

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J
    :try_end_184
    .catch Lo3/i; {:try_start_177 .. :try_end_184} :catch_6cc

    return-void

    :pswitch_185
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide/16 v3, 0x200

    if-eqz v2, :cond_196

    const/4 v8, 0x0

    iput-object v8, v0, Lo3/g$d0;->k:[Lo3/g$o;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_196
    const/4 v8, 0x0

    new-instance v2, Lo3/j$h;

    invoke-direct {v2, v1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v1

    if-eqz v1, :cond_1a7

    :goto_1a5
    move-object v6, v8

    goto :goto_1f0

    :cond_1a7
    invoke-virtual {v2}, Lo3/j$h;->j()Lo3/g$o;

    move-result-object v1

    if-nez v1, :cond_1ae

    goto :goto_1a5

    :cond_1ae
    invoke-virtual {v1}, Lo3/g$o;->f()Z

    move-result v5

    if-eqz v5, :cond_1b5

    goto :goto_1a5

    :cond_1b5
    iget v5, v1, Lo3/g$o;->a:F

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1bf
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v1

    if-nez v1, :cond_1dd

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->j()Lo3/g$o;

    move-result-object v1

    if-nez v1, :cond_1cf

    goto :goto_1a5

    :cond_1cf
    invoke-virtual {v1}, Lo3/g$o;->f()Z

    move-result v7

    if-eqz v7, :cond_1d6

    goto :goto_1a5

    :cond_1d6
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v1, v1, Lo3/g$o;->a:F

    add-float/2addr v5, v1

    goto :goto_1bf

    :cond_1dd
    const/4 v1, 0x0

    cmpl-float v1, v5, v1

    if-nez v1, :cond_1e3

    goto :goto_1a5

    :cond_1e3
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lo3/g$o;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, [Lo3/g$o;

    :goto_1f0
    iput-object v6, v0, Lo3/g$d0;->k:[Lo3/g$o;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_1fa
    invoke-static {v1}, Lo3/j;->x(Ljava/lang/String;)Lo3/g$n0;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->e:Lo3/g$n0;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x8

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_20a
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->D:Ljava/lang/Float;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x8000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_219
    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_222

    iput-object v13, v0, Lo3/g$d0;->C:Lo3/g$n0;

    goto :goto_228

    :cond_222
    :try_start_222
    invoke-static {v1}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->C:Lo3/g$n0;
    :try_end_228
    .catch Lo3/i; {:try_start_222 .. :try_end_228} :catch_231

    :goto_228
    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x4000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :catch_231
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_6cc

    :pswitch_23b
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->z:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x800000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_24a
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->y:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x400000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_259
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->x:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x200000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_268
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->x:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->y:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->z:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0xe00000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_27b
    const/4 v8, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_714

    :goto_283
    const/4 v5, -0x1

    goto :goto_2a3

    :sswitch_285
    const-string v2, "optimizeSpeed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28e

    goto :goto_283

    :cond_28e
    const/4 v5, 0x2

    goto :goto_2a3

    :sswitch_290
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_297

    goto :goto_283

    :cond_297
    const/4 v5, 0x1

    goto :goto_2a3

    :sswitch_299
    const-string v2, "optimizeQuality"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a2

    goto :goto_283

    :cond_2a2
    const/4 v5, 0x0

    :goto_2a3
    packed-switch v5, :pswitch_data_722

    move-object v6, v8

    goto :goto_2b0

    :pswitch_2a8
    sget-object v6, Lo3/g$d0$e;->c:Lo3/g$d0$e;

    goto :goto_2b0

    :pswitch_2ab
    sget-object v6, Lo3/g$d0$e;->a:Lo3/g$d0$e;

    goto :goto_2b0

    :pswitch_2ae
    sget-object v6, Lo3/g$d0$e;->b:Lo3/g$d0$e;

    :goto_2b0
    iput-object v6, v0, Lo3/g$d0;->M:Lo3/g$d0$e;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x2000000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_2bf
    const/4 v8, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_72c

    :goto_2c7
    const/4 v5, -0x1

    goto :goto_2e3

    :sswitch_2c9
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d0

    goto :goto_2c7

    :cond_2d0
    const/4 v5, 0x2

    goto :goto_2e3

    :sswitch_2d2
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d9

    goto :goto_2c7

    :cond_2d9
    const/4 v5, 0x1

    goto :goto_2e3

    :sswitch_2db
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e2

    goto :goto_2c7

    :cond_2e2
    const/4 v5, 0x0

    :goto_2e3
    packed-switch v5, :pswitch_data_73a

    move-object v6, v8

    goto :goto_2f0

    :pswitch_2e8
    move-object/from16 v6, v18

    goto :goto_2f0

    :pswitch_2eb
    move-object/from16 v6, v17

    goto :goto_2f0

    :pswitch_2ee
    move-object/from16 v6, v16

    :goto_2f0
    iput-object v6, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x10000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_2fd
    sget-object v2, Lo3/j$d;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x8000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_312
    const/4 v8, 0x0

    :try_start_313
    sget-object v2, Lo3/j$c;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/g$o;

    if-nez v2, :cond_324

    invoke-static {v1}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v6
    :try_end_321
    .catch Lo3/i; {:try_start_313 .. :try_end_321} :catch_322

    goto :goto_327

    :catch_322
    nop

    goto :goto_326

    :cond_324
    move-object v6, v2

    goto :goto_327

    :goto_326
    move-object v6, v8

    :goto_327
    iput-object v6, v0, Lo3/g$d0;->p:Lo3/g$o;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x4000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_333
    invoke-static {v1}, Lo3/j;->r(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->o:Ljava/util/ArrayList;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x2000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_343
    const/4 v8, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "|caption|icon|menu|message-box|small-caption|status-bar|"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_35d

    goto/16 :goto_6cc

    :cond_35d
    new-instance v2, Lo3/j$h;

    invoke-direct {v2, v1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    move-object v1, v8

    move-object v3, v1

    move-object v7, v3

    :goto_365
    const/16 v9, 0x2f

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v10}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2}, Lo3/j$h;->q()V

    if-nez v11, :cond_373

    goto/16 :goto_6cc

    :cond_373
    if-eqz v1, :cond_379

    if-eqz v3, :cond_379

    goto/16 :goto_3ce

    :cond_379
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_380

    goto :goto_365

    :cond_380
    if-nez v1, :cond_38d

    sget-object v1, Lo3/j$d;->a:Ljava/util/HashMap;

    invoke-virtual {v1, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_38d

    goto :goto_365

    :cond_38d
    if-nez v3, :cond_3c2

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_744

    :goto_396
    const/4 v3, -0x1

    goto :goto_3b2

    :sswitch_398
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39f

    goto :goto_396

    :cond_39f
    const/4 v3, 0x2

    goto :goto_3b2

    :sswitch_3a1
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a8

    goto :goto_396

    :cond_3a8
    const/4 v3, 0x1

    goto :goto_3b2

    :sswitch_3aa
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b1

    goto :goto_396

    :cond_3b1
    const/4 v3, 0x0

    :goto_3b2
    packed-switch v3, :pswitch_data_752

    move-object v3, v8

    goto :goto_3bf

    :pswitch_3b7
    move-object/from16 v3, v18

    goto :goto_3bf

    :pswitch_3ba
    move-object/from16 v3, v17

    goto :goto_3bf

    :pswitch_3bd
    move-object/from16 v3, v16

    :goto_3bf
    if-eqz v3, :cond_3c2

    goto :goto_365

    :cond_3c2
    if-nez v7, :cond_3ce

    const-string v7, "small-caps"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3ce

    move-object v7, v11

    goto :goto_365

    :cond_3ce
    :goto_3ce
    :try_start_3ce
    sget-object v4, Lo3/j$c;->a:Ljava/util/HashMap;

    invoke-virtual {v4, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo3/g$o;

    if-nez v4, :cond_3df

    invoke-static {v11}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v4
    :try_end_3dc
    .catch Lo3/i; {:try_start_3ce .. :try_end_3dc} :catch_3dd

    goto :goto_3df

    :catch_3dd
    nop

    move-object v4, v8

    :cond_3df
    :goto_3df
    invoke-virtual {v2, v9}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_3f4

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3f1

    :try_start_3ee
    invoke-static {v5}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;
    :try_end_3f1
    .catch Lo3/i; {:try_start_3ee .. :try_end_3f1} :catch_6cc

    :cond_3f1
    invoke-virtual {v2}, Lo3/j$h;->q()V

    :cond_3f4
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v5

    if-eqz v5, :cond_3fc

    move-object v6, v8

    goto :goto_408

    :cond_3fc
    iget v5, v2, Lo3/j$h;->b:I

    iget v6, v2, Lo3/j$h;->c:I

    iput v6, v2, Lo3/j$h;->b:I

    iget-object v2, v2, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :goto_408
    invoke-static {v6}, Lo3/j;->r(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    iput-object v2, v0, Lo3/g$d0;->o:Ljava/util/ArrayList;

    iput-object v4, v0, Lo3/g$d0;->p:Lo3/g$o;

    if-nez v1, :cond_415

    const/16 v1, 0x190

    goto :goto_419

    :cond_415
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_419
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    if-nez v3, :cond_423

    move-object/from16 v3, v18

    :cond_423
    iput-object v3, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x1e000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    goto/16 :goto_6cc

    :pswitch_42f
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->d:Ljava/lang/Float;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x4

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_43f
    const/4 v8, 0x0

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_448

    move-object v6, v11

    goto :goto_452

    :cond_448
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_451

    move-object/from16 v6, v20

    goto :goto_452

    :cond_451
    move-object v6, v8

    :goto_452
    iput-object v6, v0, Lo3/g$d0;->c:Lo3/g$d0$a;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x2

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_45e
    invoke-static {v1}, Lo3/j;->x(Ljava/lang/String;)Lo3/g$n0;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->b:Lo3/g$n0;

    if-eqz v1, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x1

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :pswitch_46e
    invoke-virtual {v1, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_6cc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "|inline|block|list-item|run-in|compact|marker|table|inline-table|table-row-group|table-header-group|table-footer-group|table-row|table-column-group|table-column|table-cell|table-caption|none|"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_48d

    goto/16 :goto_6cc

    :cond_48d
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->A:Ljava/lang/Boolean;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x1000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_4a2
    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_75c

    :goto_4ab
    const/4 v5, -0x1

    goto :goto_4e1

    :sswitch_4ad
    const-string v2, "overline"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4b6

    goto :goto_4ab

    :cond_4b6
    const/4 v5, 0x4

    goto :goto_4e1

    :sswitch_4b8
    const-string v2, "blink"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4c1

    goto :goto_4ab

    :cond_4c1
    const/4 v5, 0x3

    goto :goto_4e1

    :sswitch_4c3
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4ca

    goto :goto_4ab

    :cond_4ca
    const/4 v5, 0x2

    goto :goto_4e1

    :sswitch_4cc
    const-string v2, "underline"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d5

    goto :goto_4ab

    :cond_4d5
    const/4 v5, 0x1

    goto :goto_4e1

    :sswitch_4d7
    const-string v2, "line-through"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e0

    goto :goto_4ab

    :cond_4e0
    const/4 v5, 0x0

    :goto_4e1
    packed-switch v5, :pswitch_data_772

    move-object v6, v8

    goto :goto_4f4

    :pswitch_4e6
    sget-object v6, Lo3/g$d0$g;->c:Lo3/g$d0$g;

    goto :goto_4f4

    :pswitch_4e9
    sget-object v6, Lo3/g$d0$g;->e:Lo3/g$d0$g;

    goto :goto_4f4

    :pswitch_4ec
    sget-object v6, Lo3/g$d0$g;->a:Lo3/g$d0$g;

    goto :goto_4f4

    :pswitch_4ef
    sget-object v6, Lo3/g$d0$g;->b:Lo3/g$d0$g;

    goto :goto_4f4

    :pswitch_4f2
    sget-object v6, Lo3/g$d0$g;->d:Lo3/g$d0$g;

    :goto_4f4
    iput-object v6, v0, Lo3/g$d0;->s:Lo3/g$d0$g;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x20000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_501
    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_780

    :goto_50a
    const/4 v5, -0x1

    goto :goto_52c

    :sswitch_50c
    const-string v2, "start"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_515

    goto :goto_50a

    :cond_515
    const/4 v5, 0x2

    goto :goto_52c

    :sswitch_517
    const-string v2, "end"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_520

    goto :goto_50a

    :cond_520
    const/4 v5, 0x1

    goto :goto_52c

    :sswitch_522
    const-string v2, "middle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_52b

    goto :goto_50a

    :cond_52b
    const/4 v5, 0x0

    :goto_52c
    packed-switch v5, :pswitch_data_78e

    move-object v6, v8

    goto :goto_539

    :pswitch_531
    sget-object v6, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    goto :goto_539

    :pswitch_534
    sget-object v6, Lo3/g$d0$f;->c:Lo3/g$d0$f;

    goto :goto_539

    :pswitch_537
    sget-object v6, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    :goto_539
    iput-object v6, v0, Lo3/g$d0;->u:Lo3/g$d0$f;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x40000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_546
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->I:Ljava/lang/Float;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x100000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_557
    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_560

    iput-object v13, v0, Lo3/g$d0;->H:Lo3/g$n0;

    goto :goto_566

    :cond_560
    :try_start_560
    invoke-static {v1}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->H:Lo3/g$n0;
    :try_end_566
    .catch Lo3/i; {:try_start_560 .. :try_end_566} :catch_571

    :goto_566
    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x80000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :catch_571
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_6cc

    :cond_57b
    const/4 v8, 0x0

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58f

    const-string v2, "non-scaling-stroke"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58c

    move-object v6, v8

    goto :goto_591

    :cond_58c
    sget-object v6, Lo3/g$d0$i;->b:Lo3/g$d0$i;

    goto :goto_591

    :cond_58f
    sget-object v6, Lo3/g$d0$i;->a:Lo3/g$d0$i;

    :goto_591
    iput-object v6, v0, Lo3/g$d0;->L:Lo3/g$d0$i;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x800000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_5a0
    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_798

    :goto_5a9
    const/4 v5, -0x1

    goto :goto_5d2

    :sswitch_5ab
    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b2

    goto :goto_5a9

    :cond_5b2
    const/4 v5, 0x3

    goto :goto_5d2

    :sswitch_5b4
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5bb

    goto :goto_5a9

    :cond_5bb
    const/4 v5, 0x2

    goto :goto_5d2

    :sswitch_5bd
    const-string v2, "scroll"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c6

    goto :goto_5a9

    :cond_5c6
    const/4 v5, 0x1

    goto :goto_5d2

    :sswitch_5c8
    const-string v2, "hidden"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d1

    goto :goto_5a9

    :cond_5d1
    const/4 v5, 0x0

    :goto_5d2
    packed-switch v5, :pswitch_data_7aa

    move-object v6, v8

    goto :goto_5dc

    :pswitch_5d7
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_5dc

    :pswitch_5da
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_5dc
    iput-object v6, v0, Lo3/g$d0;->v:Ljava/lang/Boolean;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x80000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_5e9
    invoke-static {v1}, Lo3/j;->w(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x800

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_5f7
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->G:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x40000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_606
    const/4 v8, 0x0

    const-string v2, "ltr"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_61c

    const-string v2, "rtl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_619

    move-object v6, v8

    goto :goto_61e

    :cond_619
    sget-object v6, Lo3/g$d0$h;->b:Lo3/g$d0$h;

    goto :goto_61e

    :cond_61c
    sget-object v6, Lo3/g$d0$h;->a:Lo3/g$d0$h;

    :goto_61e
    iput-object v6, v0, Lo3/g$d0;->t:Lo3/g$d0$h;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide v3, 0x1000000000L

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_62d
    :try_start_62d
    invoke-static {v1}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->n:Lo3/g$e;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/16 v3, 0x1000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J
    :try_end_63a
    .catch Lo3/i; {:try_start_62d .. :try_end_63a} :catch_6cc

    return-void

    :cond_63b
    move-object/from16 v20, v9

    const/4 v8, 0x0

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_646

    move-object v6, v11

    goto :goto_650

    :cond_646
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64f

    move-object/from16 v6, v20

    goto :goto_650

    :cond_64f
    move-object v6, v8

    :goto_650
    iput-object v6, v0, Lo3/g$d0;->F:Lo3/g$d0$a;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x20000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_65b
    invoke-static {v1}, Lo3/j;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->E:Ljava/lang/String;

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x10000000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    return-void

    :cond_66a
    const/4 v8, 0x0

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_673

    :goto_671
    move-object v6, v8

    goto :goto_6c0

    :cond_673
    const-string v2, "rect("

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_67c

    goto :goto_671

    :cond_67c
    new-instance v2, Lo3/j$h;

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v2}, Lo3/j;->v(Lo3/j$h;)Lo3/g$o;

    move-result-object v1

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-static {v2}, Lo3/j;->v(Lo3/j$h;)Lo3/g$o;

    move-result-object v3

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-static {v2}, Lo3/j;->v(Lo3/j$h;)Lo3/g$o;

    move-result-object v4

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-static {v2}, Lo3/j;->v(Lo3/j$h;)Lo3/g$o;

    move-result-object v5

    invoke-virtual {v2}, Lo3/j$h;->q()V

    const/16 v6, 0x29

    invoke-virtual {v2, v6}, Lo3/j$h;->d(C)Z

    move-result v6

    if-nez v6, :cond_6b3

    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v2

    if-nez v2, :cond_6b3

    goto :goto_671

    :cond_6b3
    new-instance v6, Lo3/g$b;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object v1, v6, Lo3/g$b;->a:Lo3/g$o;

    iput-object v3, v6, Lo3/g$b;->b:Lo3/g$o;

    iput-object v4, v6, Lo3/g$b;->c:Lo3/g$o;

    iput-object v5, v6, Lo3/g$b;->d:Lo3/g$o;

    :goto_6c0
    iput-object v6, v0, Lo3/g$d0;->w:Lo3/g$b;

    if-eqz v6, :cond_6cc

    iget-wide v1, v0, Lo3/g$d0;->a:J

    const-wide/32 v3, 0x100000

    or-long/2addr v1, v3

    iput-wide v1, v0, Lo3/g$d0;->a:J

    :catch_6cc
    :cond_6cc
    :goto_6cc
    return-void

    nop

    :pswitch_data_6ce
    .packed-switch 0xe
        :pswitch_46e
        :pswitch_45e
        :pswitch_43f
        :pswitch_42f
        :pswitch_343
        :pswitch_333
        :pswitch_312
        :pswitch_2fd
        :pswitch_2bf
    .end packed-switch

    :pswitch_data_6e4
    .packed-switch 0x1b
        :pswitch_27b
        :pswitch_268
        :pswitch_259
        :pswitch_24a
        :pswitch_23b
    .end packed-switch

    :pswitch_data_6f2
    .packed-switch 0x3e
        :pswitch_219
        :pswitch_20a
        :pswitch_1fa
        :pswitch_185
        :pswitch_177
        :pswitch_14b
        :pswitch_11f
        :pswitch_10d
        :pswitch_fd
        :pswitch_ef
    .end packed-switch

    :pswitch_data_70a
    .packed-switch 0x58
        :pswitch_cb
        :pswitch_ba
        :pswitch_88
    .end packed-switch

    :sswitch_data_714
    .sparse-switch
        -0x379c7c9e -> :sswitch_299
        0x2dddaf -> :sswitch_290
        0x159eff6a -> :sswitch_285
    .end sparse-switch

    :pswitch_data_722
    .packed-switch 0x0
        :pswitch_2ae
        :pswitch_2ab
        :pswitch_2a8
    .end packed-switch

    :sswitch_data_72c
    .sparse-switch
        -0x62ce05cf -> :sswitch_2db
        -0x4642c5d0 -> :sswitch_2d2
        -0x3df94319 -> :sswitch_2c9
    .end sparse-switch

    :pswitch_data_73a
    .packed-switch 0x0
        :pswitch_2ee
        :pswitch_2eb
        :pswitch_2e8
    .end packed-switch

    :sswitch_data_744
    .sparse-switch
        -0x62ce05cf -> :sswitch_3aa
        -0x4642c5d0 -> :sswitch_3a1
        -0x3df94319 -> :sswitch_398
    .end sparse-switch

    :pswitch_data_752
    .packed-switch 0x0
        :pswitch_3bd
        :pswitch_3ba
        :pswitch_3b7
    .end packed-switch

    :sswitch_data_75c
    .sparse-switch
        -0x45d81614 -> :sswitch_4d7
        -0x3d363934 -> :sswitch_4cc
        0x33af38 -> :sswitch_4c3
        0x597af5c -> :sswitch_4b8
        0x1f9462c8 -> :sswitch_4ad
    .end sparse-switch

    :pswitch_data_772
    .packed-switch 0x0
        :pswitch_4f2
        :pswitch_4ef
        :pswitch_4ec
        :pswitch_4e9
        :pswitch_4e6
    .end packed-switch

    :sswitch_data_780
    .sparse-switch
        -0x4009266b -> :sswitch_522
        0x188db -> :sswitch_517
        0x68ac462 -> :sswitch_50c
    .end sparse-switch

    :pswitch_data_78e
    .packed-switch 0x0
        :pswitch_537
        :pswitch_534
        :pswitch_531
    .end packed-switch

    :sswitch_data_798
    .sparse-switch
        -0x48916256 -> :sswitch_5c8
        -0x361a1933 -> :sswitch_5bd
        0x2dddaf -> :sswitch_5b4
        0x1bd1f072 -> :sswitch_5ab
    .end sparse-switch

    :pswitch_data_7aa
    .packed-switch 0x0
        :pswitch_5da
        :pswitch_5da
        :pswitch_5d7
        :pswitch_5d7
    .end packed-switch
.end method

.method public static b(F)I
    .registers 2

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_7

    const/4 p0, 0x0

    return p0

    :cond_7
    const/high16 v0, 0x437f0000    # 255.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_10

    const/16 p0, 0xff

    return p0

    :cond_10
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static d(FFF)I
    .registers 6

    const/high16 v0, 0x43b40000    # 360.0f

    const/4 v1, 0x0

    cmpl-float v2, p0, v1

    rem-float/2addr p0, v0

    if-ltz v2, :cond_9

    goto :goto_a

    :cond_9
    add-float/2addr p0, v0

    :goto_a
    const/high16 v0, 0x42700000    # 60.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    div-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_19

    const/4 p1, 0x0

    goto :goto_1f

    :cond_19
    cmpl-float v2, p1, v0

    if-lez v2, :cond_1f

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_1f
    :goto_1f
    cmpg-float v2, p2, v1

    if-gez v2, :cond_24

    goto :goto_2c

    :cond_24
    cmpl-float v1, p2, v0

    if-lez v1, :cond_2b

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_2c

    :cond_2b
    move v1, p2

    :goto_2c
    const/high16 p2, 0x3f000000    # 0.5f

    cmpg-float p2, v1, p2

    if-gtz p2, :cond_36

    add-float/2addr p1, v0

    mul-float p1, p1, v1

    goto :goto_3c

    :cond_36
    add-float p2, v1, p1

    mul-float p1, p1, v1

    sub-float p1, p2, p1

    :goto_3c
    const/high16 p2, 0x40000000    # 2.0f

    mul-float v1, v1, p2

    sub-float/2addr v1, p1

    add-float v0, p0, p2

    invoke-static {v1, p1, v0}, Lo3/j;->e(FFF)F

    move-result v0

    invoke-static {v1, p1, p0}, Lo3/j;->e(FFF)F

    move-result v2

    sub-float/2addr p0, p2

    invoke-static {v1, p1, p0}, Lo3/j;->e(FFF)F

    move-result p0

    const/high16 p1, 0x43800000    # 256.0f

    mul-float v0, v0, p1

    invoke-static {v0}, Lo3/j;->b(F)I

    move-result p2

    shl-int/lit8 p2, p2, 0x10

    mul-float v2, v2, p1

    invoke-static {v2}, Lo3/j;->b(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    mul-float p0, p0, p1

    invoke-static {p0}, Lo3/j;->b(F)I

    move-result p0

    or-int/2addr p0, p2

    return p0
.end method

.method public static e(FFF)F
    .registers 5

    const/4 v0, 0x0

    const/high16 v1, 0x40c00000    # 6.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_8

    add-float/2addr p2, v1

    :cond_8
    cmpl-float v0, p2, v1

    if-ltz v0, :cond_d

    sub-float/2addr p2, v1

    :cond_d
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_18

    invoke-static {p1, p0, p2, p0}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result p0

    return p0

    :cond_18
    const/high16 v0, 0x40400000    # 3.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1f

    return p1

    :cond_1f
    const/high16 v0, 0x40800000    # 4.0f

    cmpg-float v1, p2, v0

    if-gez v1, :cond_2a

    sub-float/2addr p1, p0

    invoke-static {v0, p2, p1, p0}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result p0

    :cond_2a
    return p0
.end method

.method public static g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v2

    if-ge v1, v2, :cond_c1

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v3

    const/16 v4, 0x49

    if-eq v3, v4, :cond_87

    packed-switch v3, :pswitch_data_c2

    goto/16 :goto_bd

    :pswitch_1d
    invoke-static {v2}, Lo3/j;->r(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, Ljava/util/HashSet;

    if-eqz v2, :cond_29

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_2c

    :cond_29
    invoke-direct {v3, v0}, Ljava/util/HashSet;-><init>(I)V

    :goto_2c
    invoke-interface {p0, v3}, Lo3/g$f0;->i(Ljava/util/HashSet;)V

    goto/16 :goto_bd

    :pswitch_31
    new-instance v3, Lo3/j$h;

    invoke-direct {v3, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :goto_3b
    invoke-virtual {v3}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_4c

    invoke-virtual {v3}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lo3/j$h;->q()V

    goto :goto_3b

    :cond_4c
    invoke-interface {p0, v2}, Lo3/g$f0;->k(Ljava/util/HashSet;)V

    goto :goto_bd

    :pswitch_50
    invoke-interface {p0, v2}, Lo3/g$f0;->j(Ljava/lang/String;)V

    goto :goto_bd

    :pswitch_54
    new-instance v3, Lo3/j$h;

    invoke-direct {v3, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :goto_5e
    invoke-virtual {v3}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_83

    invoke-virtual {v3}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v4

    const-string v5, "http://www.w3.org/TR/SVG11/feature#"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7a

    const/16 v5, 0x23

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    :cond_7a
    const-string v4, "UNSUPPORTED"

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_7f
    invoke-virtual {v3}, Lo3/j$h;->q()V

    goto :goto_5e

    :cond_83
    invoke-interface {p0, v2}, Lo3/g$f0;->e(Ljava/util/HashSet;)V

    goto :goto_bd

    :cond_87
    new-instance v3, Lo3/j$h;

    invoke-direct {v3, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :goto_91
    invoke-virtual {v3}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_ba

    invoke-virtual {v3}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x2d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_a8

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :cond_a8
    new-instance v5, Ljava/util/Locale;

    const-string v6, ""

    invoke-direct {v5, v4, v6, v6}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lo3/j$h;->q()V

    goto :goto_91

    :cond_ba
    invoke-interface {p0, v2}, Lo3/g$f0;->g(Ljava/util/HashSet;)V

    :goto_bd
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_c1
    return-void

    :pswitch_data_c2
    .packed-switch 0x34
        :pswitch_54
        :pswitch_50
        :pswitch_31
        :pswitch_1d
    .end packed-switch
.end method

.method public static h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_5f

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    const-string v2, "xml:id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    goto :goto_55

    :cond_1c
    const-string v2, "xml:space"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "default"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p1, p0, Lo3/g$k0;->d:Ljava/lang/Boolean;

    return-void

    :cond_39
    const-string v0, "preserve"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lo3/g$k0;->d:Ljava/lang/Boolean;

    return-void

    :cond_46
    new-instance p0, Lo3/i;

    const-string v0, "Invalid value for \"xml:space\" attribute: "

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_55
    :goto_55
    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lo3/g$k0;->c:Ljava/lang/String;

    :cond_5f
    return-void
.end method

.method public static i(Lo3/g$i;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_7f

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v2

    const/16 v3, 0x17

    if-eq v2, v3, :cond_76

    const/16 v3, 0x18

    if-eq v2, v3, :cond_54

    const/16 v3, 0x1a

    if-eq v2, v3, :cond_39

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_24

    goto :goto_7c

    :cond_24
    :try_start_24
    invoke-static {v1}, Lo3/g$j;->valueOf(Ljava/lang/String;)Lo3/g$j;

    move-result-object v2

    iput-object v2, p0, Lo3/g$i;->k:Lo3/g$j;
    :try_end_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_2a} :catch_2b

    goto :goto_7c

    :catch_2b
    new-instance p0, Lo3/i;

    const-string p1, "Invalid spreadMethod attribute. \""

    const-string v0, "\" is not a valid value."

    invoke-static {p1, v1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_39
    const-string v2, ""

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_51

    const-string v2, "http://www.w3.org/1999/xlink"

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7c

    :cond_51
    iput-object v1, p0, Lo3/g$i;->l:Ljava/lang/String;

    goto :goto_7c

    :cond_54
    const-string v2, "objectBoundingBox"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_61

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lo3/g$i;->i:Ljava/lang/Boolean;

    goto :goto_7c

    :cond_61
    const-string v2, "userSpaceOnUse"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, p0, Lo3/g$i;->i:Ljava/lang/Boolean;

    goto :goto_7c

    :cond_6e
    new-instance p0, Lo3/i;

    const-string p1, "Invalid value for attribute gradientUnits"

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_76
    invoke-static {v1}, Lo3/j;->A(Ljava/lang/String;)Landroid/graphics/Matrix;

    move-result-object v1

    iput-object v1, p0, Lo3/g$i;->j:Landroid/graphics/Matrix;

    :cond_7c
    :goto_7c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_7f
    return-void
.end method

.method public static j(Lo3/g$y;Lorg/xml/sax/Attributes;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v2

    if-ge v1, v2, :cond_96

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo3/j$f;->a(Ljava/lang/String;)Lo3/j$f;

    move-result-object v2

    sget-object v3, Lo3/j$f;->b:Lo3/j$f;

    if-ne v2, v3, :cond_92

    new-instance v2, Lo3/j$h;

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    :goto_25
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_6e

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    const-string v6, "Invalid <"

    if-nez v5, :cond_62

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_56

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_56
    new-instance p0, Lo3/i;

    const-string p1, "> points attribute. There should be an even number of coordinates."

    invoke-static {v6, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_62
    new-instance p0, Lo3/i;

    const-string p1, "> points attribute. Non-coordinate content found in list."

    invoke-static {v6, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6e
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [F

    iput-object v2, p0, Lo3/g$y;->o:[F

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_7c
    if-ge v5, v2, :cond_92

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    iget-object v7, p0, Lo3/g$y;->o:[F

    add-int/lit8 v8, v4, 0x1

    aput v6, v7, v4

    move v4, v8

    goto :goto_7c

    :cond_92
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_96
    return-void
.end method

.method public static k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v2

    if-ge v1, v2, :cond_b4

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_18

    goto/16 :goto_b0

    :cond_18
    invoke-static {p1, v1}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v3

    if-eqz v3, :cond_8d

    const/16 v4, 0x48

    if-eq v3, v4, :cond_40

    iget-object v2, p0, Lo3/g$k0;->e:Lo3/g$d0;

    if-nez v2, :cond_2d

    new-instance v2, Lo3/g$d0;

    invoke-direct {v2}, Lo3/g$d0;-><init>()V

    iput-object v2, p0, Lo3/g$k0;->e:Lo3/g$d0;

    :cond_2d
    iget-object v2, p0, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v1}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lo3/j;->E(Lo3/g$d0;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b0

    :cond_40
    new-instance v3, Lo3/j$h;

    const-string v4, "/\\*.*?\\*/"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    :cond_4d
    :goto_4d
    const/16 v2, 0x3a

    invoke-virtual {v3, v2, v0}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lo3/j$h;->q()V

    invoke-virtual {v3, v2}, Lo3/j$h;->d(C)Z

    move-result v2

    if-nez v2, :cond_5d

    goto :goto_b0

    :cond_5d
    invoke-virtual {v3}, Lo3/j$h;->q()V

    const/16 v2, 0x3b

    const/4 v5, 0x1

    invoke-virtual {v3, v2, v5}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6a

    goto :goto_b0

    :cond_6a
    invoke-virtual {v3}, Lo3/j$h;->q()V

    invoke-virtual {v3}, Lo3/j$h;->f()Z

    move-result v6

    if-nez v6, :cond_79

    invoke-virtual {v3, v2}, Lo3/j$h;->d(C)Z

    move-result v2

    if-eqz v2, :cond_4d

    :cond_79
    iget-object v2, p0, Lo3/g$k0;->f:Lo3/g$d0;

    if-nez v2, :cond_84

    new-instance v2, Lo3/g$d0;

    invoke-direct {v2}, Lo3/g$d0;-><init>()V

    iput-object v2, p0, Lo3/g$k0;->f:Lo3/g$d0;

    :cond_84
    iget-object v2, p0, Lo3/g$k0;->f:Lo3/g$d0;

    invoke-static {v2, v4, v5}, Lo3/j;->E(Lo3/g$d0;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lo3/j$h;->q()V

    goto :goto_4d

    :cond_8d
    new-instance v3, Lo3/b$c;

    invoke-direct {v3, v2}, Lo3/b$c;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_93
    invoke-virtual {v3}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_ae

    invoke-virtual {v3}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_a0

    goto :goto_93

    :cond_a0
    if-nez v2, :cond_a7

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_a7
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lo3/j$h;->q()V

    goto :goto_93

    :cond_ae
    iput-object v2, p0, Lo3/g$k0;->g:Ljava/util/ArrayList;

    :goto_b0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_b4
    return-void
.end method

.method public static l(Lo3/g$z0;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_42

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_39

    const/16 v3, 0xa

    if-eq v2, v3, :cond_32

    const/16 v3, 0x52

    if-eq v2, v3, :cond_2b

    const/16 v3, 0x53

    if-eq v2, v3, :cond_24

    goto :goto_3f

    :cond_24
    invoke-static {v1}, Lo3/j;->u(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lo3/g$z0;->o:Ljava/util/ArrayList;

    goto :goto_3f

    :cond_2b
    invoke-static {v1}, Lo3/j;->u(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lo3/g$z0;->n:Ljava/util/ArrayList;

    goto :goto_3f

    :cond_32
    invoke-static {v1}, Lo3/j;->u(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lo3/g$z0;->q:Ljava/util/ArrayList;

    goto :goto_3f

    :cond_39
    invoke-static {v1}, Lo3/j;->u(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lo3/g$z0;->p:Ljava/util/ArrayList;

    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_42
    return-void
.end method

.method public static m(Lo3/g$m;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_21

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo3/j$f;->a(Ljava/lang/String;)Lo3/j$f;

    move-result-object v1

    sget-object v2, Lo3/j$f;->c:Lo3/j$f;

    if-ne v1, v2, :cond_1e

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo3/j;->A(Ljava/lang/String;)Landroid/graphics/Matrix;

    move-result-object v1

    invoke-interface {p0, v1}, Lo3/g$m;->l(Landroid/graphics/Matrix;)V

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    return-void
.end method

.method public static n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v1

    if-ge v0, v1, :cond_85

    invoke-interface {p1, v0}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v2

    const/16 v3, 0x30

    if-eq v2, v3, :cond_7e

    const/16 v3, 0x50

    if-eq v2, v3, :cond_1c

    goto :goto_81

    :cond_1c
    new-instance v2, Lo3/j$h;

    invoke-direct {v2, v1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v1

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v3

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v4

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result v2

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_76

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_76

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_76

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_76

    const/4 v5, 0x0

    cmpg-float v6, v4, v5

    if-ltz v6, :cond_6e

    cmpg-float v5, v2, v5

    if-ltz v5, :cond_66

    new-instance v5, Lo3/g$a;

    invoke-direct {v5, v1, v3, v4, v2}, Lo3/g$a;-><init>(FFFF)V

    iput-object v5, p0, Lo3/g$q0;->o:Lo3/g$a;

    goto :goto_81

    :cond_66
    new-instance p0, Lo3/i;

    const-string p1, "Invalid viewBox. height cannot be negative"

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6e
    new-instance p0, Lo3/i;

    const-string p1, "Invalid viewBox. width cannot be negative"

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_76
    new-instance p0, Lo3/i;

    const-string p1, "Invalid viewBox definition - should have four numbers"

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7e
    invoke-static {p0, v1}, Lo3/j;->y(Lo3/g$o0;Ljava/lang/String;)V

    :goto_81
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_85
    return-void
.end method

.method public static o(Ljava/lang/String;)Lo3/g$e;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x23

    const/4 v2, 0x5

    const/high16 v3, -0x1000000

    const/4 v4, 0x4

    if-ne v0, v1, :cond_de

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v5, 0x0

    if-lt v1, v0, :cond_16

    goto :goto_64

    :cond_16
    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    :goto_19
    if-ge v8, v0, :cond_5c

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x30

    const-wide/16 v11, 0x10

    if-lt v9, v10, :cond_30

    const/16 v10, 0x39

    if-gt v9, v10, :cond_30

    mul-long v6, v6, v11

    add-int/lit8 v9, v9, -0x30

    int-to-long v9, v9

    add-long/2addr v6, v9

    goto :goto_4f

    :cond_30
    const-wide/16 v13, 0xa

    const/16 v10, 0x41

    if-lt v9, v10, :cond_42

    const/16 v10, 0x46

    if-gt v9, v10, :cond_42

    mul-long v6, v6, v11

    add-int/lit8 v9, v9, -0x41

    :goto_3e
    int-to-long v9, v9

    add-long/2addr v6, v9

    add-long/2addr v6, v13

    goto :goto_4f

    :cond_42
    const/16 v10, 0x61

    if-lt v9, v10, :cond_5c

    const/16 v10, 0x66

    if-gt v9, v10, :cond_5c

    mul-long v6, v6, v11

    add-int/lit8 v9, v9, -0x61

    goto :goto_3e

    :goto_4f
    const-wide v9, 0xffffffffL

    cmp-long v11, v6, v9

    if-lez v11, :cond_59

    goto :goto_64

    :cond_59
    add-int/lit8 v8, v8, 0x1

    goto :goto_19

    :cond_5c
    if-ne v8, v1, :cond_5f

    goto :goto_64

    :cond_5f
    new-instance v5, Lo3/c;

    invoke-direct {v5, v8, v6, v7}, Lo3/c;-><init>(IJ)V

    :goto_64
    const-string v0, "Bad hex colour value: "

    if-eqz v5, :cond_d4

    iget-wide v6, v5, Lo3/c;->b:J

    iget v1, v5, Lo3/c;->a:I

    if-eq v1, v4, :cond_b8

    if-eq v1, v2, :cond_95

    const/4 v2, 0x7

    if-eq v1, v2, :cond_8d

    const/16 v2, 0x9

    if-ne v1, v2, :cond_83

    new-instance p0, Lo3/g$e;

    long-to-int v0, v6

    shl-int/lit8 v1, v0, 0x18

    ushr-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_83
    new-instance v1, Lo3/i;

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8d
    new-instance p0, Lo3/g$e;

    long-to-int v0, v6

    or-int/2addr v0, v3

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_95
    long-to-int p0, v6

    const v0, 0xf000

    and-int/2addr v0, p0

    and-int/lit16 v1, p0, 0xf00

    and-int/lit16 v2, p0, 0xf0

    and-int/lit8 p0, p0, 0xf

    new-instance v3, Lo3/g$e;

    shl-int/lit8 v5, p0, 0x1c

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v5

    shl-int/lit8 v5, v0, 0x8

    or-int/2addr p0, v5

    shl-int/2addr v0, v4

    or-int/2addr p0, v0

    shl-int/lit8 v0, v1, 0x4

    or-int/2addr p0, v0

    or-int/2addr p0, v1

    or-int/2addr p0, v2

    shr-int/lit8 v0, v2, 0x4

    or-int/2addr p0, v0

    invoke-direct {v3, p0}, Lo3/g$e;-><init>(I)V

    return-object v3

    :cond_b8
    long-to-int p0, v6

    and-int/lit16 v0, p0, 0xf00

    and-int/lit16 v1, p0, 0xf0

    and-int/lit8 p0, p0, 0xf

    new-instance v2, Lo3/g$e;

    shl-int/lit8 v5, v0, 0xc

    or-int/2addr v3, v5

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v3

    shl-int/lit8 v3, v1, 0x8

    or-int/2addr v0, v3

    shl-int/2addr v1, v4

    or-int/2addr v0, v1

    shl-int/lit8 v1, p0, 0x4

    or-int/2addr v0, v1

    or-int/2addr p0, v0

    invoke-direct {v2, p0}, Lo3/g$e;-><init>(I)V

    return-object v2

    :cond_d4
    new-instance v1, Lo3/i;

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_de
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "rgba("

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v5, 0x29

    const/high16 v6, 0x43800000    # 256.0f

    const/16 v7, 0x25

    if-nez v1, :cond_1b5

    const-string v8, "rgb("

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_fc

    goto/16 :goto_1b5

    :cond_fc
    const-string v1, "hsla("

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12d

    const-string v8, "hsl("

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10d

    goto :goto_12d

    :cond_10d
    sget-object p0, Lo3/j$b;->a:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_121

    new-instance v0, Lo3/g$e;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Lo3/g$e;-><init>(I)V

    return-object v0

    :cond_121
    new-instance p0, Lo3/i;

    const-string v1, "Invalid colour keyword: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12d
    :goto_12d
    new-instance v0, Lo3/j$h;

    if-eqz v1, :cond_132

    goto :goto_133

    :cond_132
    const/4 v2, 0x4

    :goto_133
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->i()F

    move-result v2

    invoke-virtual {v0, v2}, Lo3/j$h;->c(F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_14e

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    :cond_14e
    invoke-virtual {v0, v4}, Lo3/j$h;->c(F)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-nez v9, :cond_15b

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    :cond_15b
    if-eqz v1, :cond_18f

    invoke-virtual {v0, v8}, Lo3/j$h;->c(F)F

    move-result v1

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_183

    invoke-virtual {v0, v5}, Lo3/j$h;->d(C)Z

    move-result v0

    if-eqz v0, :cond_183

    new-instance p0, Lo3/g$e;

    mul-float v1, v1, v6

    invoke-static {v1}, Lo3/j;->b(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-static {v2, v4, v8}, Lo3/j;->d(FFF)I

    move-result v1

    or-int/2addr v0, v1

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_183
    new-instance v0, Lo3/i;

    const-string v1, "Bad hsla() colour value: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18f
    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-static {v8}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1a9

    invoke-virtual {v0, v5}, Lo3/j$h;->d(C)Z

    move-result v0

    if-eqz v0, :cond_1a9

    new-instance p0, Lo3/g$e;

    invoke-static {v2, v4, v8}, Lo3/j;->d(FFF)I

    move-result v0

    or-int/2addr v0, v3

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_1a9
    new-instance v0, Lo3/i;

    const-string v1, "Bad hsl() colour value: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b5
    :goto_1b5
    new-instance v0, Lo3/j$h;

    if-eqz v1, :cond_1ba

    goto :goto_1bb

    :cond_1ba
    const/4 v2, 0x4

    :goto_1bb
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->i()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    const/high16 v8, 0x42c80000    # 100.0f

    if-nez v4, :cond_1da

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    move-result v4

    if-eqz v4, :cond_1da

    mul-float v2, v2, v6

    div-float/2addr v2, v8

    :cond_1da
    invoke-virtual {v0, v2}, Lo3/j$h;->c(F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-nez v9, :cond_1ed

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    move-result v9

    if-eqz v9, :cond_1ed

    mul-float v4, v4, v6

    div-float/2addr v4, v8

    :cond_1ed
    invoke-virtual {v0, v4}, Lo3/j$h;->c(F)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v10

    if-nez v10, :cond_200

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    move-result v7

    if-eqz v7, :cond_200

    mul-float v9, v9, v6

    div-float/2addr v9, v8

    :cond_200
    if-eqz v1, :cond_242

    invoke-virtual {v0, v9}, Lo3/j$h;->c(F)F

    move-result v1

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_236

    invoke-virtual {v0, v5}, Lo3/j$h;->d(C)Z

    move-result v0

    if-eqz v0, :cond_236

    new-instance p0, Lo3/g$e;

    mul-float v1, v1, v6

    invoke-static {v1}, Lo3/j;->b(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-static {v2}, Lo3/j;->b(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    invoke-static {v4}, Lo3/j;->b(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-static {v9}, Lo3/j;->b(F)I

    move-result v1

    or-int/2addr v0, v1

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_236
    new-instance v0, Lo3/i;

    const-string v1, "Bad rgba() colour value: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_242
    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_26a

    invoke-virtual {v0, v5}, Lo3/j$h;->d(C)Z

    move-result v0

    if-eqz v0, :cond_26a

    new-instance p0, Lo3/g$e;

    invoke-static {v2}, Lo3/j;->b(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v3

    invoke-static {v4}, Lo3/j;->b(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-static {v9}, Lo3/j;->b(F)I

    move-result v1

    or-int/2addr v0, v1

    invoke-direct {p0, v0}, Lo3/g$e;-><init>(I)V

    return-object p0

    :cond_26a
    new-instance v0, Lo3/i;

    const-string v1, "Bad rgb() colour value: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static p(ILjava/lang/String;)F
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    new-instance v0, Lo3/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, p1}, Lo3/d;->a(IILjava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_11

    return p0

    :cond_11
    new-instance p0, Lo3/i;

    const-string v0, "Invalid float value: "

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static q(Ljava/lang/String;)F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {v0, p0}, Lo3/j;->p(ILjava/lang/String;)F

    move-result p0

    return p0

    :cond_b
    new-instance p0, Lo3/i;

    const-string v0, "Invalid float value (empty string)"

    invoke-direct {p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static r(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 4

    new-instance v0, Lo3/j$h;

    invoke-direct {v0, p0}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_6
    invoke-virtual {v0}, Lo3/j$h;->k()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    const/16 v1, 0x2c

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v1

    :cond_13
    if-nez v1, :cond_16

    return-object p0

    :cond_16
    if-nez p0, :cond_1d

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :cond_1d
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lo3/j$h;->p()Z

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v1

    if-eqz v1, :cond_6

    return-object p0
.end method

.method public static s(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_11

    :cond_9
    const-string v0, "url("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    :goto_11
    const/4 p0, 0x0

    return-object p0

    :cond_13
    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2b
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static t(Ljava/lang/String;)Lo3/g$o;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_64

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x25

    if-ne v1, v2, :cond_19

    add-int/lit8 v0, v0, -0x1

    sget-object v1, Lo3/g$c1;->e:Lo3/g$c1;

    goto :goto_4d

    :cond_19
    const/4 v2, 0x2

    if-le v0, v2, :cond_4b

    invoke-static {v1}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-eqz v1, :cond_4b

    add-int/lit8 v1, v0, -0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-eqz v1, :cond_4b

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :try_start_34
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo3/g$c1;->valueOf(Ljava/lang/String;)Lo3/g$c1;

    move-result-object v1
    :try_end_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_3e} :catch_3f

    goto :goto_4d

    :catch_3f
    new-instance v0, Lo3/i;

    const-string v1, "Invalid length unit specifier: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    sget-object v1, Lo3/g$c1;->a:Lo3/g$c1;

    :goto_4d
    :try_start_4d
    invoke-static {v0, p0}, Lo3/j;->p(ILjava/lang/String;)F

    move-result v0

    new-instance v2, Lo3/g$o;

    invoke-direct {v2, v0, v1}, Lo3/g$o;-><init>(FLo3/g$c1;)V
    :try_end_56
    .catch Ljava/lang/NumberFormatException; {:try_start_4d .. :try_end_56} :catch_57

    return-object v2

    :catch_57
    move-exception v0

    new-instance v1, Lo3/i;

    const-string v2, "Invalid length value: "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :cond_64
    new-instance p0, Lo3/i;

    const-string v0, "Invalid length value (empty string)"

    invoke-direct {p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static u(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_71

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v2, Lo3/j$h;

    invoke-direct {v2, p0}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    :goto_14
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result p0

    if-nez p0, :cond_70

    invoke-virtual {v2}, Lo3/j$h;->i()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_5c

    new-instance p0, Lo3/i;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Invalid length list value: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v2, Lo3/j$h;->b:I

    :goto_2f
    invoke-virtual {v2}, Lo3/j$h;->f()Z

    move-result v4

    iget-object v5, v2, Lo3/j$h;->a:Ljava/lang/String;

    if-nez v4, :cond_49

    iget v4, v2, Lo3/j$h;->b:I

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lo3/j$h;->g(I)Z

    move-result v4

    if-nez v4, :cond_49

    iget v4, v2, Lo3/j$h;->b:I

    add-int/2addr v4, v1

    iput v4, v2, Lo3/j$h;->b:I

    goto :goto_2f

    :cond_49
    iget v1, v2, Lo3/j$h;->b:I

    invoke-virtual {v5, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput v3, v2, Lo3/j$h;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5c
    invoke-virtual {v2}, Lo3/j$h;->n()Lo3/g$c1;

    move-result-object v3

    if-nez v3, :cond_64

    sget-object v3, Lo3/g$c1;->a:Lo3/g$c1;

    :cond_64
    new-instance v4, Lo3/g$o;

    invoke-direct {v4, p0, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lo3/j$h;->p()Z

    goto :goto_14

    :cond_70
    return-object v0

    :cond_71
    new-instance p0, Lo3/i;

    const-string v0, "Invalid length list (empty string)"

    invoke-direct {p0, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static v(Lo3/j$h;)Lo3/g$o;
    .registers 2

    const-string v0, "auto"

    invoke-virtual {p0, v0}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    new-instance p0, Lo3/g$o;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lo3/g$o;-><init>(F)V

    return-object p0

    :cond_f
    invoke-virtual {p0}, Lo3/j$h;->j()Lo3/g$o;

    move-result-object p0

    return-object p0
.end method

.method public static w(Ljava/lang/String;)Ljava/lang/Float;
    .registers 3

    :try_start_0
    invoke-static {p0}, Lo3/j;->q(Ljava/lang/String;)F

    move-result p0

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_b

    const/4 p0, 0x0

    goto :goto_13

    :cond_b
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_13

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_13
    :goto_13
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0
    :try_end_17
    .catch Lo3/i; {:try_start_0 .. :try_end_17} :catch_18

    return-object p0

    :catch_18
    const/4 p0, 0x0

    return-object p0
.end method

.method public static x(Ljava/lang/String;)Lo3/g$n0;
    .registers 9

    const-string v0, "url("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "currentColor"

    const-string v2, "none"

    sget-object v3, Lo3/g$e;->c:Lo3/g$e;

    sget-object v4, Lo3/g$f;->a:Lo3/g$f;

    const/4 v5, 0x0

    if-eqz v0, :cond_5c

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v6, -0x1

    const/4 v7, 0x4

    if-eq v0, v6, :cond_4e

    invoke-virtual {p0, v7, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_48

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    :try_start_3f
    invoke-static {p0}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object v3
    :try_end_43
    .catch Lo3/i; {:try_start_3f .. :try_end_43} :catch_44

    goto :goto_47

    :catch_44
    move-object v3, v5

    goto :goto_47

    :cond_46
    move-object v3, v4

    :cond_47
    :goto_47
    move-object v5, v3

    :cond_48
    new-instance p0, Lo3/g$t;

    invoke-direct {p0, v6, v5}, Lo3/g$t;-><init>(Ljava/lang/String;Lo3/g$n0;)V

    return-object p0

    :cond_4e
    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lo3/g$t;

    invoke-direct {v0, p0, v5}, Lo3/g$t;-><init>(Ljava/lang/String;Lo3/g$n0;)V

    return-object v0

    :cond_5c
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    :try_start_68
    invoke-static {p0}, Lo3/j;->o(Ljava/lang/String;)Lo3/g$e;

    move-result-object p0
    :try_end_6c
    .catch Lo3/i; {:try_start_68 .. :try_end_6c} :catch_6d

    return-object p0

    :catch_6d
    return-object v5

    :cond_6e
    return-object v4

    :cond_6f
    return-object v3
.end method

.method public static y(Lo3/g$o0;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    new-instance v0, Lo3/j$h;

    invoke-direct {v0, p1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v1

    const-string v2, "defer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v1

    :cond_1b
    sget-object v2, Lo3/j$a;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/e$a;

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v2

    if-nez v2, :cond_55

    invoke-virtual {v0}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "meet"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_52

    const-string v2, "slice"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object p1, Lo3/e$b;->b:Lo3/e$b;

    goto :goto_56

    :cond_46
    new-instance p0, Lo3/i;

    const-string v0, "Invalid preserveAspectRatio definition: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_52
    sget-object p1, Lo3/e$b;->a:Lo3/e$b;

    goto :goto_56

    :cond_55
    const/4 p1, 0x0

    :goto_56
    new-instance v0, Lo3/e;

    invoke-direct {v0, v1, p1}, Lo3/e;-><init>(Lo3/e$a;Lo3/e$b;)V

    iput-object v0, p0, Lo3/g$o0;->n:Lo3/e;

    return-void
.end method

.method public static z(Lo3/j$h;)Ljava/util/HashMap;
    .registers 6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0}, Lo3/j$h;->q()V

    const/16 v1, 0x3d

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v3

    :goto_f
    if-eqz v3, :cond_23

    invoke-virtual {p0, v1}, Lo3/j$h;->d(C)Z

    invoke-virtual {p0}, Lo3/j$h;->k()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lo3/j$h;->q()V

    invoke-virtual {p0, v1, v2}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v3

    goto :goto_f

    :cond_23
    return-object v0
.end method


# virtual methods
.method public final B(Ljava/io/InputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const-string v1, "http://xml.org/sax/features/external-general-entities"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/xml/parsers/SAXParserFactory;->setFeature(Ljava/lang/String;Z)V

    const-string v1, "http://xml.org/sax/features/external-parameter-entities"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/parsers/SAXParserFactory;->setFeature(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    new-instance v1, Lo3/j$e;

    invoke-direct {v1, p0}, Lo3/j$e;-><init>(Lo3/j;)V

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    const-string v2, "http://xml.org/sax/properties/lexical-handler"

    invoke-interface {v0, v2, v1}, Lorg/xml/sax/XMLReader;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/xml/sax/InputSource;

    invoke-direct {v1, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_2c
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_2c} :catch_31
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_2c} :catch_2f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception p1

    goto :goto_33

    :catch_2f
    move-exception p1

    goto :goto_3b

    :catch_31
    move-exception p1

    goto :goto_43

    :goto_33
    new-instance v0, Lo3/i;

    const-string v1, "Stream error"

    invoke-direct {v0, v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :goto_3b
    new-instance v0, Lo3/i;

    const-string v1, "SVG parse error"

    invoke-direct {v0, v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :goto_43
    new-instance v0, Lo3/i;

    const-string v1, "XML parser problem"

    invoke-direct {v0, v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0
.end method

.method public final C(Ljava/io/InputStream;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    :try_start_0
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    new-instance v1, Lo3/j$i;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-docdecl"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v4, 0x1

    invoke-interface {v0, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const/4 v2, 0x0

    invoke-interface {v0, p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_1f
    if-eq v2, v4, :cond_f8

    if-eqz v2, :cond_eb

    const/16 v5, 0x8

    if-eq v2, v5, :cond_d2

    const/16 v5, 0xa

    if-eq v2, v5, :cond_b1

    const/16 v5, 0x3a

    const/4 v6, 0x2

    if-eq v2, v6, :cond_85

    const/4 v7, 0x3

    if-eq v2, v7, :cond_59

    const/4 v5, 0x4

    if-eq v2, v5, :cond_4a

    const/4 v5, 0x5

    if-eq v2, v5, :cond_3b

    goto/16 :goto_f2

    :cond_3b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lo3/j;->G(Ljava/lang/String;)V

    goto/16 :goto_f2

    :catch_44
    move-exception p1

    goto/16 :goto_f9

    :catch_47
    move-exception p1

    goto/16 :goto_101

    :cond_4a
    new-array v2, v6, [I

    invoke-interface {v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getTextCharacters([I)[C

    move-result-object v5

    aget v6, v2, v3

    aget v2, v2, v4

    invoke-virtual {p0, v5, v6, v2}, Lo3/j;->H([CII)V

    goto/16 :goto_f2

    :cond_59
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_79

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_79
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v5, v6, v2}, Lo3/j;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f2

    :cond_85
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_a5
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v5, v6, v2, v1}, Lo3/j;->F(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    goto :goto_f2

    :cond_b1
    iget-object v2, p0, Lo3/j;->a:Lo3/g;

    iget-object v2, v2, Lo3/g;->a:Lo3/g$e0;

    if-nez v2, :cond_f2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    const-string v5, "<!ENTITY "

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_c1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_c1} :catch_47
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c1} :catch_44

    if-eqz v2, :cond_f2

    :try_start_c3
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    invoke-virtual {p0, p1}, Lo3/j;->B(Ljava/io/InputStream;)V
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_c3 .. :try_end_c9} :catch_ca
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c3 .. :try_end_c9} :catch_47

    return-void

    :catch_ca
    :try_start_ca
    const-string p1, "SVGParser"

    const-string v0, "Detected internal entity definitions, but could not parse them."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f8

    :cond_d2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    new-instance v2, Lo3/j$h;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->l()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Lo3/j;->z(Lo3/j$h;)Ljava/util/HashMap;

    const-string v2, "xml-stylesheet"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_f2

    :cond_eb
    new-instance v2, Lo3/g;

    invoke-direct {v2}, Lo3/g;-><init>()V

    iput-object v2, p0, Lo3/j;->a:Lo3/g;

    :cond_f2
    :goto_f2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-result v2
    :try_end_f6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_ca .. :try_end_f6} :catch_47
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_f6} :catch_44

    goto/16 :goto_1f

    :cond_f8
    :goto_f8
    return-void

    :goto_f9
    new-instance v0, Lo3/i;

    const-string v1, "Stream error"

    invoke-direct {v0, v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :goto_101
    new-instance v0, Lo3/i;

    const-string v1, "XML parser problem"

    invoke-direct {v0, v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0
.end method

.method public final D(Lorg/xml/sax/Attributes;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lo3/j;->b:Lo3/g$i0;

    if-eqz v2, :cond_35f

    new-instance v2, Lo3/g$u;

    invoke-direct {v2}, Lo3/g$u;-><init>()V

    iget-object v3, v0, Lo3/j;->a:Lo3/g;

    iput-object v3, v2, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v0, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v2, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v2, v1}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v2, v1}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v2, v1}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v2, v1}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_23
    invoke-interface {v1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v5

    if-ge v4, v5, :cond_359

    invoke-interface {v1, v4}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v4}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v6

    const/16 v7, 0xd

    const/4 v8, 0x0

    if-eq v6, v7, :cond_53

    const/16 v7, 0x2b

    if-eq v6, v7, :cond_42

    :goto_3e
    move/from16 v22, v4

    goto/16 :goto_352

    :cond_42
    invoke-static {v5}, Lo3/j;->q(Ljava/lang/String;)F

    move-result v5

    cmpg-float v5, v5, v8

    if-ltz v5, :cond_4b

    goto :goto_3e

    :cond_4b
    new-instance v1, Lo3/i;

    const-string v2, "Invalid <path> element. pathLength cannot be negative"

    invoke-direct {v1, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_53
    new-instance v6, Lo3/j$h;

    invoke-direct {v6, v5}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    new-instance v9, Lo3/g$v;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput v3, v9, Lo3/g$v;->b:I

    iput v3, v9, Lo3/g$v;->d:I

    const/16 v5, 0x8

    new-array v5, v5, [B

    iput-object v5, v9, Lo3/g$v;->a:[B

    const/16 v5, 0x10

    new-array v5, v5, [F

    iput-object v5, v9, Lo3/g$v;->c:[F

    invoke-virtual {v6}, Lo3/j$h;->f()Z

    move-result v5

    if-eqz v5, :cond_74

    :goto_73
    goto :goto_cc

    :cond_74
    invoke-virtual {v6}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v7, 0x4d

    const/16 v10, 0x6d

    if-eq v5, v7, :cond_85

    if-eq v5, v10, :cond_85

    goto :goto_73

    :cond_85
    const/4 v7, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_8d
    invoke-virtual {v6}, Lo3/j$h;->q()V

    const/16 v15, 0x6c

    const/high16 v16, 0x40000000    # 2.0f

    const-string v3, " path segment"

    const/16 v19, 0x0

    const-string v8, "Bad path coords for "

    const-string v10, "SVGParser"

    sparse-switch v5, :sswitch_data_368

    goto :goto_73

    :sswitch_a0
    invoke-virtual {v9}, Lo3/g$v;->close()V

    move/from16 v22, v4

    move/from16 v7, v17

    move v11, v7

    move/from16 v12, v18

    :goto_aa
    move v13, v12

    :goto_ab
    const/16 v20, 0x6d

    goto/16 :goto_304

    :sswitch_af
    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-static {v13}, Ljava/lang/Float;->isNaN(F)Z

    move-result v15

    if-eqz v15, :cond_d0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_cc
    move/from16 v22, v4

    goto/16 :goto_350

    :cond_d0
    const/16 v3, 0x76

    if-ne v5, v3, :cond_d5

    add-float/2addr v13, v12

    :cond_d5
    move v12, v13

    invoke-virtual {v9, v7, v12}, Lo3/g$v;->e(FF)V

    move/from16 v22, v4

    goto :goto_aa

    :sswitch_dc
    mul-float v15, v7, v16

    sub-float v11, v15, v11

    mul-float v16, v16, v12

    sub-float v13, v16, v13

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v15

    invoke-virtual {v6, v15}, Lo3/j$h;->c(F)F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->isNaN(F)Z

    move-result v21

    if-eqz v21, :cond_106

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cc

    :cond_106
    const/16 v3, 0x74

    if-ne v5, v3, :cond_10d

    add-float/2addr v15, v7

    add-float v16, v16, v12

    :cond_10d
    move v7, v15

    move/from16 v12, v16

    invoke-virtual {v9, v11, v13, v7, v12}, Lo3/g$v;->a(FFFF)V

    move/from16 v22, v4

    goto :goto_ab

    :sswitch_116
    mul-float v15, v7, v16

    sub-float/2addr v15, v11

    mul-float v16, v16, v12

    sub-float v11, v16, v13

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-virtual {v6, v13}, Lo3/j$h;->c(F)F

    move-result v14

    invoke-virtual {v6, v14}, Lo3/j$h;->c(F)F

    move-result v1

    invoke-virtual {v6, v1}, Lo3/j$h;->c(F)F

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isNaN(F)Z

    move-result v22

    if-eqz v22, :cond_147

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cc

    :cond_147
    const/16 v3, 0x73

    if-ne v5, v3, :cond_150

    add-float/2addr v1, v7

    add-float v21, v21, v12

    add-float/2addr v13, v7

    add-float/2addr v14, v12

    :cond_150
    move v12, v13

    move v13, v14

    move v10, v15

    move/from16 v15, v21

    const/16 v20, 0x6d

    move v14, v1

    const/16 v1, 0x61

    invoke-virtual/range {v9 .. v15}, Lo3/g$v;->c(FFFFFF)V

    :goto_15d
    move v11, v12

    move v7, v14

    move v12, v15

    move/from16 v22, v4

    goto/16 :goto_304

    :sswitch_164
    const/16 v1, 0x61

    const/16 v11, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-virtual {v6, v13}, Lo3/j$h;->c(F)F

    move-result v14

    invoke-virtual {v6, v14}, Lo3/j$h;->c(F)F

    move-result v15

    invoke-virtual {v6, v15}, Lo3/j$h;->c(F)F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->isNaN(F)Z

    move-result v20

    if-eqz v20, :cond_193

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cc

    :cond_193
    const/16 v3, 0x71

    if-ne v5, v3, :cond_19c

    add-float/2addr v15, v7

    add-float v16, v16, v12

    add-float/2addr v13, v7

    add-float/2addr v14, v12

    :cond_19c
    move v7, v15

    move/from16 v12, v16

    invoke-virtual {v9, v13, v14, v7, v12}, Lo3/g$v;->a(FFFF)V

    move/from16 v22, v4

    move v11, v13

    move v13, v14

    goto/16 :goto_ab

    :sswitch_1a8
    const/16 v1, 0x61

    const/16 v11, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-virtual {v6, v13}, Lo3/j$h;->c(F)F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->isNaN(F)Z

    move-result v16

    if-eqz v16, :cond_1cf

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cc

    :cond_1cf
    if-ne v5, v11, :cond_1d8

    iget v3, v9, Lo3/g$v;->b:I

    if-nez v3, :cond_1d6

    goto :goto_1d8

    :cond_1d6
    add-float/2addr v13, v7

    add-float/2addr v14, v12

    :cond_1d8
    :goto_1d8
    move v7, v13

    move v12, v14

    invoke-virtual {v9, v7, v12}, Lo3/g$v;->b(FF)V

    if-ne v5, v11, :cond_1e0

    goto :goto_1e2

    :cond_1e0
    const/16 v15, 0x4c

    :goto_1e2
    move/from16 v22, v4

    move v11, v7

    move/from16 v17, v11

    move v13, v12

    move/from16 v18, v13

    move v5, v15

    goto/16 :goto_ab

    :sswitch_1ed
    const/16 v1, 0x61

    const/16 v11, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-virtual {v6, v13}, Lo3/j$h;->c(F)F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->isNaN(F)Z

    move-result v16

    if-eqz v16, :cond_214

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cc

    :cond_214
    if-ne v5, v15, :cond_218

    add-float/2addr v13, v7

    add-float/2addr v14, v12

    :cond_218
    move v7, v13

    move v12, v14

    invoke-virtual {v9, v7, v12}, Lo3/g$v;->e(FF)V

    move/from16 v22, v4

    move v11, v7

    goto/16 :goto_aa

    :sswitch_222
    const/16 v1, 0x61

    const/16 v11, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->isNaN(F)Z

    move-result v15

    if-eqz v15, :cond_245

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cc

    :cond_245
    const/16 v3, 0x68

    if-ne v5, v3, :cond_24a

    add-float/2addr v14, v7

    :cond_24a
    move v7, v14

    invoke-virtual {v9, v7, v12}, Lo3/g$v;->e(FF)V

    move/from16 v22, v4

    move v11, v7

    goto/16 :goto_ab

    :sswitch_253
    const/16 v1, 0x61

    const/16 v11, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v13

    invoke-virtual {v6, v13}, Lo3/j$h;->c(F)F

    move-result v14

    invoke-virtual {v6, v14}, Lo3/j$h;->c(F)F

    move-result v15

    invoke-virtual {v6, v15}, Lo3/j$h;->c(F)F

    move-result v11

    invoke-virtual {v6, v11}, Lo3/j$h;->c(F)F

    move-result v1

    invoke-virtual {v6, v1}, Lo3/j$h;->c(F)F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->isNaN(F)Z

    move-result v22

    if-eqz v22, :cond_28a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cc

    :cond_28a
    const/16 v3, 0x63

    if-ne v5, v3, :cond_295

    add-float/2addr v1, v7

    add-float v16, v16, v12

    add-float/2addr v13, v7

    add-float/2addr v14, v12

    add-float/2addr v15, v7

    add-float/2addr v11, v12

    :cond_295
    move v10, v13

    move v12, v15

    move/from16 v15, v16

    const/16 v20, 0x6d

    move v13, v11

    move v11, v14

    move v14, v1

    invoke-virtual/range {v9 .. v15}, Lo3/g$v;->c(FFFFFF)V

    goto/16 :goto_15d

    :sswitch_2a3
    move-object v1, v10

    const/16 v20, 0x6d

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v10

    invoke-virtual {v6, v10}, Lo3/j$h;->c(F)F

    move-result v11

    move v13, v12

    invoke-virtual {v6, v11}, Lo3/j$h;->c(F)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v6, v14}, Lo3/j$h;->b(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v6, v14}, Lo3/j$h;->b(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v15

    if-nez v15, :cond_2c8

    const/high16 v16, 0x7fc00000    # Float.NaN

    move/from16 v22, v4

    const/high16 v4, 0x7fc00000    # Float.NaN

    goto :goto_2d3

    :cond_2c8
    invoke-virtual {v6}, Lo3/j$h;->p()Z

    invoke-virtual {v6}, Lo3/j$h;->i()F

    move-result v16

    move/from16 v22, v4

    move/from16 v4, v16

    :goto_2d3
    invoke-virtual {v6, v4}, Lo3/j$h;->c(F)F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->isNaN(F)Z

    move-result v23

    if-nez v23, :cond_33d

    cmpg-float v23, v10, v19

    if-ltz v23, :cond_33d

    cmpg-float v23, v11, v19

    if-gez v23, :cond_2e6

    goto :goto_33d

    :cond_2e6
    move/from16 v23, v4

    const/16 v4, 0x61

    if-ne v5, v4, :cond_2f1

    add-float v4, v23, v7

    add-float v16, v16, v13

    goto :goto_2f3

    :cond_2f1
    move/from16 v4, v23

    :goto_2f3
    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    move v15, v4

    invoke-virtual/range {v9 .. v16}, Lo3/g$v;->d(FFFZZFF)V

    move v7, v15

    move v11, v7

    move/from16 v12, v16

    move v13, v12

    :goto_304
    invoke-virtual {v6}, Lo3/j$h;->p()Z

    invoke-virtual {v6}, Lo3/j$h;->f()Z

    move-result v1

    if-eqz v1, :cond_30e

    goto :goto_350

    :cond_30e
    iget v1, v6, Lo3/j$h;->b:I

    iget v3, v6, Lo3/j$h;->c:I

    if-ne v1, v3, :cond_315

    goto :goto_333

    :cond_315
    iget-object v3, v6, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x61

    if-lt v1, v4, :cond_323

    const/16 v3, 0x7a

    if-le v1, v3, :cond_32b

    :cond_323
    const/16 v3, 0x41

    if-lt v1, v3, :cond_333

    const/16 v3, 0x5a

    if-gt v1, v3, :cond_333

    :cond_32b
    invoke-virtual {v6}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_333
    :goto_333
    move-object/from16 v1, p1

    move/from16 v4, v22

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x6d

    goto/16 :goto_8d

    :cond_33d
    :goto_33d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_350
    iput-object v9, v2, Lo3/g$u;->o:Lo3/g$v;

    :goto_352
    add-int/lit8 v4, v22, 0x1

    move-object/from16 v1, p1

    const/4 v3, 0x0

    goto/16 :goto_23

    :cond_359
    iget-object v1, v0, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v1, v2}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_35f
    new-instance v1, Lo3/i;

    const-string v2, "Invalid document. Root element must be <svg>"

    invoke-direct {v1, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :sswitch_data_368
    .sparse-switch
        0x41 -> :sswitch_2a3
        0x43 -> :sswitch_253
        0x48 -> :sswitch_222
        0x4c -> :sswitch_1ed
        0x4d -> :sswitch_1a8
        0x51 -> :sswitch_164
        0x53 -> :sswitch_116
        0x54 -> :sswitch_dc
        0x56 -> :sswitch_af
        0x5a -> :sswitch_a0
        0x61 -> :sswitch_2a3
        0x63 -> :sswitch_253
        0x68 -> :sswitch_222
        0x6c -> :sswitch_1ed
        0x6d -> :sswitch_1a8
        0x71 -> :sswitch_164
        0x73 -> :sswitch_116
        0x74 -> :sswitch_dc
        0x76 -> :sswitch_af
        0x7a -> :sswitch_a0
    .end sparse-switch
.end method

.method public final F(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p4

    iget-boolean v3, v1, Lo3/j;->c:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_11

    iget v0, v1, Lo3/j;->d:I

    add-int/2addr v0, v4

    iput v0, v1, Lo3/j;->d:I

    return-void

    :cond_11
    const-string v3, "http://www.w3.org/2000/svg"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, ""

    if-nez v3, :cond_22

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    return-void

    :cond_22
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2b

    move-object/from16 v0, p2

    goto :goto_2d

    :cond_2b
    move-object/from16 v0, p3

    :goto_2d
    sget-object v3, Lo3/j$g;->e:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/j$g;

    if-eqz v0, :cond_38

    goto :goto_3a

    :cond_38
    sget-object v0, Lo3/j$g;->d:Lo3/j$g;

    :goto_3a
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    const/16 v7, 0x38

    const-string v9, "Invalid <use> element. height cannot be negative"

    const-string v10, "Invalid <use> element. width cannot be negative"

    const/16 v11, 0x25

    const-string v14, "objectBoundingBox"

    const-string v15, "userSpaceOnUse"

    const-string v8, "http://www.w3.org/1999/xlink"

    const/16 v12, 0x1a

    const/16 v13, 0x19

    const-string v6, "Invalid document. Root element must be <svg>"

    packed-switch v3, :pswitch_data_b6a

    iput-boolean v4, v1, Lo3/j;->c:Z

    iput v4, v1, Lo3/j;->d:I

    return-void

    :pswitch_5a
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_7c

    new-instance v0, Lo3/g$e1;

    invoke-direct {v0}, Lo3/g$o0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_7c
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_82
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_10f

    new-instance v0, Lo3/g$d1;

    invoke-direct {v0}, Lo3/g$l;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_a0
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_107

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_f2

    if-eq v4, v12, :cond_db

    packed-switch v4, :pswitch_data_bac

    goto :goto_fe

    :pswitch_ba
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d1;->q:Lo3/g$o;

    goto :goto_fe

    :pswitch_c1
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d1;->p:Lo3/g$o;

    goto :goto_fe

    :pswitch_c8
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d1;->r:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_d5

    goto :goto_fe

    :cond_d5
    new-instance v0, Lo3/i;

    invoke-direct {v0, v10}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_db
    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ef

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fe

    :cond_ef
    iput-object v3, v0, Lo3/g$d1;->o:Ljava/lang/String;

    goto :goto_fe

    :cond_f2
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d1;->s:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_101

    :cond_fe
    :goto_fe
    add-int/lit8 v6, v6, 0x1

    goto :goto_a0

    :cond_101
    new-instance v0, Lo3/i;

    invoke-direct {v0, v9}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_107
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_10f
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_115
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_159

    instance-of v0, v0, Lo3/g$x0;

    if-eqz v0, :cond_151

    new-instance v0, Lo3/g$u0;

    invoke-direct {v0}, Lo3/g$x0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->l(Lo3/g$z0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    iget-object v2, v0, Lo3/g$m0;->b:Lo3/g$i0;

    instance-of v3, v2, Lo3/g$a1;

    if-eqz v3, :cond_148

    check-cast v2, Lo3/g$a1;

    iput-object v2, v0, Lo3/g$u0;->r:Lo3/g$a1;

    return-void

    :cond_148
    check-cast v2, Lo3/g$w0;

    invoke-interface {v2}, Lo3/g$w0;->d()Lo3/g$a1;

    move-result-object v2

    iput-object v2, v0, Lo3/g$u0;->r:Lo3/g$a1;

    return-void

    :cond_151
    new-instance v0, Lo3/i;

    const-string v2, "Invalid document. <tspan> elements are only valid inside <text> or other <tspan> elements."

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_159
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_15f
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_1cd

    instance-of v0, v0, Lo3/g$x0;

    if-eqz v0, :cond_1c5

    new-instance v0, Lo3/g$t0;

    invoke-direct {v0}, Lo3/g$x0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_17e
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_1ac

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v12, :cond_193

    goto :goto_1a9

    :cond_193
    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a7

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a9

    :cond_1a7
    iput-object v3, v0, Lo3/g$t0;->n:Ljava/lang/String;

    :cond_1a9
    :goto_1a9
    add-int/lit8 v6, v6, 0x1

    goto :goto_17e

    :cond_1ac
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iget-object v2, v0, Lo3/g$m0;->b:Lo3/g$i0;

    instance-of v3, v2, Lo3/g$a1;

    if-eqz v3, :cond_1bc

    check-cast v2, Lo3/g$a1;

    iput-object v2, v0, Lo3/g$t0;->o:Lo3/g$a1;

    return-void

    :cond_1bc
    check-cast v2, Lo3/g$w0;

    invoke-interface {v2}, Lo3/g$w0;->d()Lo3/g$a1;

    move-result-object v2

    iput-object v2, v0, Lo3/g$t0;->o:Lo3/g$a1;

    return-void

    :cond_1c5
    new-instance v0, Lo3/i;

    const-string v2, "Invalid document. <tref> elements are only valid inside <text> or <tspan> elements."

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1cd
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1d3
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_242

    new-instance v0, Lo3/g$y0;

    invoke-direct {v0}, Lo3/g$x0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_1ee
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_227

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v12, :cond_20e

    const/16 v7, 0x3d

    if-eq v4, v7, :cond_207

    goto :goto_224

    :cond_207
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$y0;->o:Lo3/g$o;

    goto :goto_224

    :cond_20e
    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_222

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_224

    :cond_222
    iput-object v3, v0, Lo3/g$y0;->n:Ljava/lang/String;

    :cond_224
    :goto_224
    add-int/lit8 v6, v6, 0x1

    goto :goto_1ee

    :cond_227
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    iget-object v2, v0, Lo3/g$m0;->b:Lo3/g$i0;

    instance-of v3, v2, Lo3/g$a1;

    if-eqz v3, :cond_239

    check-cast v2, Lo3/g$a1;

    iput-object v2, v0, Lo3/g$y0;->p:Lo3/g$a1;

    return-void

    :cond_239
    check-cast v2, Lo3/g$w0;

    invoke-interface {v2}, Lo3/g$w0;->d()Lo3/g$a1;

    move-result-object v2

    iput-object v2, v0, Lo3/g$y0;->p:Lo3/g$a1;

    return-void

    :cond_242
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_248
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_270

    new-instance v0, Lo3/g$v0;

    invoke-direct {v0}, Lo3/g$x0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->l(Lo3/g$z0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_270
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_276
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_29b

    new-instance v0, Lo3/g$s0;

    invoke-direct {v0}, Lo3/g$s0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_29b
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_2a1
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_2c6

    new-instance v0, Lo3/g$r0;

    invoke-direct {v0}, Lo3/g$l;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_2c6
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_2cc
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_327

    const-string v0, "all"

    const/4 v3, 0x0

    const/4 v5, 0x1

    :goto_2d4
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v6

    if-ge v3, v6, :cond_2fa

    invoke-interface {v2, v3}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v3}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v7

    const/16 v8, 0x26

    if-eq v7, v8, :cond_2f6

    const/16 v8, 0x4d

    if-eq v7, v8, :cond_2ef

    goto :goto_2f7

    :cond_2ef
    const-string v5, "text/css"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    goto :goto_2f7

    :cond_2f6
    move-object v0, v6

    :goto_2f7
    add-int/lit8 v3, v3, 0x1

    goto :goto_2d4

    :cond_2fa
    if-eqz v5, :cond_322

    new-instance v2, Lo3/b$c;

    invoke-direct {v2, v0}, Lo3/b$c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lo3/j$h;->q()V

    invoke-static {v2}, Lo3/b;->c(Lo3/b$c;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :cond_30d
    if-ge v6, v2, :cond_322

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v6, v6, 0x1

    check-cast v3, Lo3/b$e;

    sget-object v5, Lo3/b$e;->a:Lo3/b$e;

    if-eq v3, v5, :cond_31f

    sget-object v5, Lo3/b$e;->b:Lo3/b$e;

    if-ne v3, v5, :cond_30d

    :cond_31f
    iput-boolean v4, v1, Lo3/j;->h:Z

    return-void

    :cond_322
    iput-boolean v4, v1, Lo3/j;->c:Z

    iput v4, v1, Lo3/j;->d:I

    return-void

    :cond_327
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_32d
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_3be

    instance-of v0, v0, Lo3/g$i;

    if-eqz v0, :cond_3b6

    new-instance v0, Lo3/g$c0;

    invoke-direct {v0}, Lo3/g$c0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    const/4 v3, 0x0

    :goto_349
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v5

    if-ge v3, v5, :cond_3ae

    invoke-interface {v2, v3}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v6

    const/16 v7, 0x27

    if-eq v6, v7, :cond_360

    goto :goto_396

    :cond_360
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_3a6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v11, :cond_379

    add-int/lit8 v6, v6, -0x1

    const/4 v7, 0x1

    goto :goto_37a

    :cond_379
    const/4 v7, 0x0

    :goto_37a
    :try_start_37a
    invoke-static {v6, v5}, Lo3/j;->p(ILjava/lang/String;)F

    move-result v6

    const/high16 v8, 0x42c80000    # 100.0f

    if-eqz v7, :cond_383

    div-float/2addr v6, v8

    :cond_383
    const/4 v7, 0x0

    cmpg-float v9, v6, v7

    if-gez v9, :cond_38a

    const/4 v8, 0x0

    goto :goto_390

    :cond_38a
    cmpl-float v7, v6, v8

    if-lez v7, :cond_38f

    goto :goto_390

    :cond_38f
    move v8, v6

    :goto_390
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5
    :try_end_394
    .catch Ljava/lang/NumberFormatException; {:try_start_37a .. :try_end_394} :catch_399

    iput-object v5, v0, Lo3/g$c0;->h:Ljava/lang/Float;

    :goto_396
    add-int/lit8 v3, v3, 0x1

    goto :goto_349

    :catch_399
    move-exception v0

    new-instance v2, Lo3/i;

    const-string v3, "Invalid offset value in <stop>: "

    invoke-virtual {v3, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v2

    :cond_3a6
    new-instance v0, Lo3/i;

    const-string v2, "Invalid offset value in <stop> (empty string)"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3ae
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_3b6
    new-instance v0, Lo3/i;

    const-string v2, "Invalid document. <stop> elements are only valid inside <linearGradient> or <radialGradient> elements."

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3be
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3c4
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_3e3

    new-instance v0, Lo3/g$b0;

    invoke-direct {v0}, Lo3/g$b0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_3e3
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3e9
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_48f

    new-instance v0, Lo3/g$a0;

    invoke-direct {v0}, Lo3/g$a0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_407
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_489

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_472

    if-eq v4, v7, :cond_45d

    const/16 v5, 0x39

    if-eq v4, v5, :cond_448

    packed-switch v4, :pswitch_data_bb6

    goto :goto_47e

    :pswitch_425
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->p:Lo3/g$o;

    goto :goto_47e

    :pswitch_42c
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->o:Lo3/g$o;

    goto :goto_47e

    :pswitch_433
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->q:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_440

    goto :goto_47e

    :cond_440
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <rect> element. width cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_448
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->t:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_455

    goto :goto_47e

    :cond_455
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <rect> element. ry cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_45d
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->s:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_46a

    goto :goto_47e

    :cond_46a
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <rect> element. rx cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_472
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$a0;->r:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_481

    :goto_47e
    add-int/lit8 v6, v6, 0x1

    goto :goto_407

    :cond_481
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <rect> element. height cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_489
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_48f
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_495
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_510

    new-instance v0, Lo3/g$p0;

    invoke-direct {v0}, Lo3/g$p0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->i(Lo3/g$i;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_4b0
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_508

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    const/4 v5, 0x6

    if-eq v4, v5, :cond_4ff

    const/4 v5, 0x7

    if-eq v4, v5, :cond_4f8

    const/16 v5, 0xb

    if-eq v4, v5, :cond_4f1

    const/16 v5, 0xc

    if-eq v4, v5, :cond_4ea

    const/16 v5, 0x31

    if-eq v4, v5, :cond_4d5

    goto :goto_505

    :cond_4d5
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p0;->o:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_4e2

    goto :goto_505

    :cond_4e2
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <radialGradient> element. r cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4ea
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p0;->q:Lo3/g$o;

    goto :goto_505

    :cond_4f1
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p0;->p:Lo3/g$o;

    goto :goto_505

    :cond_4f8
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p0;->n:Lo3/g$o;

    goto :goto_505

    :cond_4ff
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p0;->m:Lo3/g$o;

    :goto_505
    add-int/lit8 v6, v6, 0x1

    goto :goto_4b0

    :cond_508
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_510
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_516
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_53e

    new-instance v0, Lo3/g$y;

    invoke-direct {v0}, Lo3/g$y;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const-string v3, "polyline"

    invoke-static {v0, v2, v3}, Lo3/j;->j(Lo3/g$y;Lorg/xml/sax/Attributes;Ljava/lang/String;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_53e
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_544
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_56c

    new-instance v0, Lo3/g$z;

    invoke-direct {v0}, Lo3/g$y;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const-string v3, "polygon"

    invoke-static {v0, v2, v3}, Lo3/j;->j(Lo3/g$y;Lorg/xml/sax/Attributes;Ljava/lang/String;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_56c
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_572
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_64e

    new-instance v0, Lo3/g$x;

    invoke-direct {v0}, Lo3/g$x;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_590
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_646

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_62e

    if-eq v4, v12, :cond_617

    packed-switch v4, :pswitch_data_bc0

    packed-switch v4, :pswitch_data_bca

    goto/16 :goto_63a

    :pswitch_5ae
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$x;->t:Lo3/g$o;

    goto/16 :goto_63a

    :pswitch_5b6
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$x;->s:Lo3/g$o;

    goto/16 :goto_63a

    :pswitch_5be
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$x;->u:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_5cc

    goto/16 :goto_63a

    :cond_5cc
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <pattern> element. width cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_5d4
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5df

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$x;->p:Ljava/lang/Boolean;

    goto :goto_63a

    :cond_5df
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5ea

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$x;->p:Ljava/lang/Boolean;

    goto :goto_63a

    :cond_5ea
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute patternUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_5f2
    invoke-static {v3}, Lo3/j;->A(Ljava/lang/String;)Landroid/graphics/Matrix;

    move-result-object v3

    iput-object v3, v0, Lo3/g$x;->r:Landroid/graphics/Matrix;

    goto :goto_63a

    :pswitch_5f9
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_604

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$x;->q:Ljava/lang/Boolean;

    goto :goto_63a

    :cond_604
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60f

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$x;->q:Ljava/lang/Boolean;

    goto :goto_63a

    :cond_60f
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute patternContentUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_617
    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_62b

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63a

    :cond_62b
    iput-object v3, v0, Lo3/g$x;->w:Ljava/lang/String;

    goto :goto_63a

    :cond_62e
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$x;->v:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_63e

    :cond_63a
    :goto_63a
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_590

    :cond_63e
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <pattern> element. height cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_646
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_64e
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_654
    invoke-virtual {v1, v2}, Lo3/j;->D(Lorg/xml/sax/Attributes;)V

    return-void

    :pswitch_658
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_70a

    new-instance v0, Lo3/g$r;

    invoke-direct {v0}, Lo3/g$r;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_673
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_702

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_6ea

    const/16 v5, 0x24

    if-eq v4, v5, :cond_6cc

    if-eq v4, v11, :cond_6ae

    packed-switch v4, :pswitch_data_bd4

    goto :goto_6f6

    :pswitch_691
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    goto :goto_6f6

    :pswitch_695
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    goto :goto_6f6

    :pswitch_699
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$r;->p:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_6a6

    goto :goto_6f6

    :cond_6a6
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <mask> element. width cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6ae
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b9

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$r;->n:Ljava/lang/Boolean;

    goto :goto_6f6

    :cond_6b9
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6c4

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$r;->n:Ljava/lang/Boolean;

    goto :goto_6f6

    :cond_6c4
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute maskUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6cc
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6d7

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$r;->o:Ljava/lang/Boolean;

    goto :goto_6f6

    :cond_6d7
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6e2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$r;->o:Ljava/lang/Boolean;

    goto :goto_6f6

    :cond_6e2
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute maskContentUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6ea
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$r;->q:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_6fa

    :goto_6f6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_673

    :cond_6fa
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <mask> element. height cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_702
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_70a
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_710
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_7d3

    new-instance v0, Lo3/g$q;

    invoke-direct {v0}, Lo3/g$q;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V

    const/4 v3, 0x0

    :goto_72e
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v5

    if-ge v3, v5, :cond_7cb

    invoke-interface {v2, v3}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v6

    const/16 v7, 0x29

    if-eq v6, v7, :cond_7ab

    const/16 v7, 0x32

    if-eq v6, v7, :cond_7a3

    const/16 v7, 0x33

    if-eq v6, v7, :cond_79b

    packed-switch v6, :pswitch_data_bde

    :goto_74f
    const/4 v11, 0x0

    goto/16 :goto_7c7

    :pswitch_752
    invoke-static {v5}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->s:Lo3/g$o;

    invoke-virtual {v5}, Lo3/g$o;->f()Z

    move-result v5

    if-nez v5, :cond_75f

    goto :goto_74f

    :cond_75f
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <marker> element. markerWidth cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_767
    const-string v6, "strokeWidth"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_773

    const/4 v11, 0x0

    iput-boolean v11, v0, Lo3/g$q;->p:Z

    goto :goto_7c7

    :cond_773
    const/4 v11, 0x0

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77d

    iput-boolean v4, v0, Lo3/g$q;->p:Z

    goto :goto_7c7

    :cond_77d
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute markerUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_785
    const/4 v11, 0x0

    invoke-static {v5}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->t:Lo3/g$o;

    invoke-virtual {v5}, Lo3/g$o;->f()Z

    move-result v5

    if-nez v5, :cond_793

    goto :goto_7c7

    :cond_793
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <marker> element. markerHeight cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_79b
    const/4 v11, 0x0

    invoke-static {v5}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->r:Lo3/g$o;

    goto :goto_7c7

    :cond_7a3
    const/4 v11, 0x0

    invoke-static {v5}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->q:Lo3/g$o;

    goto :goto_7c7

    :cond_7ab
    const/4 v11, 0x0

    const-string v6, "auto"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7bd

    const/high16 v5, 0x7fc00000    # Float.NaN

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->u:Ljava/lang/Float;

    goto :goto_7c7

    :cond_7bd
    invoke-static {v5}, Lo3/j;->q(Ljava/lang/String;)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iput-object v5, v0, Lo3/g$q;->u:Ljava/lang/Float;

    :goto_7c7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_72e

    :cond_7cb
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_7d3
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_7d9
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_831

    new-instance v0, Lo3/g$l0;

    invoke-direct {v0}, Lo3/g$l0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->i(Lo3/g$i;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_7f5
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_829

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    packed-switch v4, :pswitch_data_be8

    goto :goto_826

    :pswitch_80b
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$l0;->p:Lo3/g$o;

    goto :goto_826

    :pswitch_812
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$l0;->o:Lo3/g$o;

    goto :goto_826

    :pswitch_819
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$l0;->n:Lo3/g$o;

    goto :goto_826

    :pswitch_820
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$l0;->m:Lo3/g$o;

    :goto_826
    add-int/lit8 v6, v6, 0x1

    goto :goto_7f5

    :cond_829
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_831
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_837
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_890

    new-instance v0, Lo3/g$p;

    invoke-direct {v0}, Lo3/g$k;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_856
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_88a

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    packed-switch v4, :pswitch_data_bf4

    goto :goto_887

    :pswitch_86c
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p;->r:Lo3/g$o;

    goto :goto_887

    :pswitch_873
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p;->q:Lo3/g$o;

    goto :goto_887

    :pswitch_87a
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p;->p:Lo3/g$o;

    goto :goto_887

    :pswitch_881
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$p;->o:Lo3/g$o;

    :goto_887
    add-int/lit8 v6, v6, 0x1

    goto :goto_856

    :cond_88a
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_890
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_896
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_92c

    new-instance v0, Lo3/g$n;

    invoke-direct {v0}, Lo3/g$o0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_8b5
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_924

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_90f

    if-eq v4, v12, :cond_8f8

    const/16 v7, 0x30

    if-eq v4, v7, :cond_8f4

    packed-switch v4, :pswitch_data_c00

    goto :goto_91b

    :pswitch_8d3
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$n;->q:Lo3/g$o;

    goto :goto_91b

    :pswitch_8da
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$n;->p:Lo3/g$o;

    goto :goto_91b

    :pswitch_8e1
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$n;->r:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_8ee

    goto :goto_91b

    :cond_8ee
    new-instance v0, Lo3/i;

    invoke-direct {v0, v10}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8f4
    invoke-static {v0, v3}, Lo3/j;->y(Lo3/g$o0;Ljava/lang/String;)V

    goto :goto_91b

    :cond_8f8
    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_90c

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_91b

    :cond_90c
    iput-object v3, v0, Lo3/g$n;->o:Ljava/lang/String;

    goto :goto_91b

    :cond_90f
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$n;->s:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_91e

    :cond_91b
    :goto_91b
    add-int/lit8 v6, v6, 0x1

    goto :goto_8b5

    :cond_91e
    new-instance v0, Lo3/i;

    invoke-direct {v0, v9}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_924
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_92c
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_932
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_9b6

    new-instance v0, Lo3/g$h;

    invoke-direct {v0}, Lo3/g$h;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_951
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_9b0

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    const/4 v5, 0x6

    if-eq v4, v5, :cond_9a5

    const/4 v5, 0x7

    if-eq v4, v5, :cond_99c

    if-eq v4, v7, :cond_985

    const/16 v5, 0x39

    if-eq v4, v5, :cond_970

    goto :goto_9ad

    :cond_970
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$h;->r:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_97d

    goto :goto_9ad

    :cond_97d
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <ellipse> element. ry cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_985
    const/16 v5, 0x39

    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$h;->q:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_994

    goto :goto_9ad

    :cond_994
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <ellipse> element. rx cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_99c
    const/16 v5, 0x39

    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$h;->p:Lo3/g$o;

    goto :goto_9ad

    :cond_9a5
    const/16 v5, 0x39

    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$h;->o:Lo3/g$o;

    :goto_9ad
    add-int/lit8 v6, v6, 0x1

    goto :goto_951

    :cond_9b0
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_9b6
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_9bc
    iput-boolean v4, v1, Lo3/j;->e:Z

    iput-object v0, v1, Lo3/j;->f:Lo3/j$g;

    return-void

    :pswitch_9c1
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_9e3

    new-instance v0, Lo3/g$g;

    invoke-direct {v0}, Lo3/g$l;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_9e3
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_9e9
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_a46

    new-instance v0, Lo3/g$d;

    invoke-direct {v0}, Lo3/g$d;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_a08
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_a3e

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    const/4 v5, 0x3

    if-eq v4, v5, :cond_a1e

    goto :goto_a33

    :cond_a1e
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a29

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$d;->o:Ljava/lang/Boolean;

    goto :goto_a33

    :cond_a29
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a36

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$d;->o:Ljava/lang/Boolean;

    :goto_a33
    add-int/lit8 v6, v6, 0x1

    goto :goto_a08

    :cond_a36
    new-instance v0, Lo3/i;

    const-string v2, "Invalid value for attribute clipPathUnits"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a3e
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_a46
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_a4c
    const/4 v11, 0x0

    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_ab8

    new-instance v0, Lo3/g$c;

    invoke-direct {v0}, Lo3/g$c;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_a6b
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_ab2

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    const/4 v5, 0x6

    if-eq v4, v5, :cond_aa6

    const/4 v7, 0x7

    if-eq v4, v7, :cond_a9d

    const/16 v8, 0x31

    if-eq v4, v8, :cond_a88

    goto :goto_aaf

    :cond_a88
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$c;->q:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_a95

    goto :goto_aaf

    :cond_a95
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <circle> element. r cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a9d
    const/16 v8, 0x31

    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$c;->p:Lo3/g$o;

    goto :goto_aaf

    :cond_aa6
    const/4 v7, 0x7

    const/16 v8, 0x31

    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$c;->o:Lo3/g$o;

    :goto_aaf
    add-int/lit8 v6, v6, 0x1

    goto :goto_a6b

    :cond_ab2
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void

    :cond_ab8
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_abe
    iget-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    if-eqz v0, :cond_ae3

    new-instance v0, Lo3/g$l;

    invoke-direct {v0}, Lo3/g$l;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->m(Lo3/g$m;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    :cond_ae3
    new-instance v0, Lo3/i;

    invoke-direct {v0, v6}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_ae9
    const/4 v11, 0x0

    new-instance v0, Lo3/g$e0;

    invoke-direct {v0}, Lo3/g$e0;-><init>()V

    iget-object v3, v1, Lo3/j;->a:Lo3/g;

    iput-object v3, v0, Lo3/g$m0;->a:Lo3/g;

    iget-object v3, v1, Lo3/j;->b:Lo3/g$i0;

    iput-object v3, v0, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-static {v0, v2}, Lo3/j;->h(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->k(Lo3/g$k0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->g(Lo3/g$f0;Lorg/xml/sax/Attributes;)V

    invoke-static {v0, v2}, Lo3/j;->n(Lo3/g$q0;Lorg/xml/sax/Attributes;)V

    const/4 v6, 0x0

    :goto_b04
    invoke-interface {v2}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v3

    if-ge v6, v3, :cond_b5a

    invoke-interface {v2, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lcom/applovin/impl/v8;->b(Lorg/xml/sax/Attributes;I)I

    move-result v4

    if-eq v4, v13, :cond_b43

    const/16 v5, 0x4f

    if-eq v4, v5, :cond_b4f

    packed-switch v4, :pswitch_data_c0a

    goto :goto_b4f

    :pswitch_b20
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$e0;->q:Lo3/g$o;

    goto :goto_b4f

    :pswitch_b27
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$e0;->p:Lo3/g$o;

    goto :goto_b4f

    :pswitch_b2e
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$e0;->r:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_b3b

    goto :goto_b4f

    :cond_b3b
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <svg> element. width cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b43
    invoke-static {v3}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$e0;->s:Lo3/g$o;

    invoke-virtual {v3}, Lo3/g$o;->f()Z

    move-result v3

    if-nez v3, :cond_b52

    :cond_b4f
    :goto_b4f
    add-int/lit8 v6, v6, 0x1

    goto :goto_b04

    :cond_b52
    new-instance v0, Lo3/i;

    const-string v2, "Invalid <svg> element. height cannot be negative"

    invoke-direct {v0, v2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b5a
    iget-object v2, v1, Lo3/j;->b:Lo3/g$i0;

    if-nez v2, :cond_b63

    iget-object v2, v1, Lo3/j;->a:Lo3/g;

    iput-object v0, v2, Lo3/g;->a:Lo3/g$e0;

    goto :goto_b66

    :cond_b63
    invoke-interface {v2, v0}, Lo3/g$i0;->h(Lo3/g$m0;)V

    :goto_b66
    iput-object v0, v1, Lo3/j;->b:Lo3/g$i0;

    return-void

    nop

    :pswitch_data_b6a
    .packed-switch 0x0
        :pswitch_ae9
        :pswitch_abe
        :pswitch_a4c
        :pswitch_9e9
        :pswitch_9c1
        :pswitch_9bc
        :pswitch_932
        :pswitch_abe
        :pswitch_896
        :pswitch_837
        :pswitch_7d9
        :pswitch_710
        :pswitch_658
        :pswitch_654
        :pswitch_572
        :pswitch_544
        :pswitch_516
        :pswitch_495
        :pswitch_3e9
        :pswitch_3c4
        :pswitch_32d
        :pswitch_2cc
        :pswitch_2a1
        :pswitch_276
        :pswitch_248
        :pswitch_1d3
        :pswitch_9bc
        :pswitch_15f
        :pswitch_115
        :pswitch_82
        :pswitch_5a
    .end packed-switch

    :pswitch_data_bac
    .packed-switch 0x51
        :pswitch_c8
        :pswitch_c1
        :pswitch_ba
    .end packed-switch

    :pswitch_data_bb6
    .packed-switch 0x51
        :pswitch_433
        :pswitch_42c
        :pswitch_425
    .end packed-switch

    :pswitch_data_bc0
    .packed-switch 0x2c
        :pswitch_5f9
        :pswitch_5f2
        :pswitch_5d4
    .end packed-switch

    :pswitch_data_bca
    .packed-switch 0x51
        :pswitch_5be
        :pswitch_5b6
        :pswitch_5ae
    .end packed-switch

    :pswitch_data_bd4
    .packed-switch 0x51
        :pswitch_699
        :pswitch_695
        :pswitch_691
    .end packed-switch

    :pswitch_data_bde
    .packed-switch 0x20
        :pswitch_785
        :pswitch_767
        :pswitch_752
    .end packed-switch

    :pswitch_data_be8
    .packed-switch 0x54
        :pswitch_820
        :pswitch_819
        :pswitch_812
        :pswitch_80b
    .end packed-switch

    :pswitch_data_bf4
    .packed-switch 0x54
        :pswitch_881
        :pswitch_87a
        :pswitch_873
        :pswitch_86c
    .end packed-switch

    :pswitch_data_c00
    .packed-switch 0x51
        :pswitch_8e1
        :pswitch_8da
        :pswitch_8d3
    .end packed-switch

    :pswitch_data_c0a
    .packed-switch 0x51
        :pswitch_b2e
        :pswitch_b27
        :pswitch_b20
    .end packed-switch
.end method

.method public final G(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    iget-boolean v0, p0, Lo3/j;->c:Z

    if-eqz v0, :cond_5

    goto :goto_40

    :cond_5
    iget-boolean v0, p0, Lo3/j;->e:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    if-nez v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    :cond_18
    iget-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_1e
    iget-boolean v0, p0, Lo3/j;->h:Z

    if-eqz v0, :cond_37

    iget-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    if-nez v0, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    :cond_31
    iget-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_37
    iget-object v0, p0, Lo3/j;->b:Lo3/g$i0;

    instance-of v0, v0, Lo3/g$x0;

    if-eqz v0, :cond_40

    invoke-virtual {p0, p1}, Lo3/j;->a(Ljava/lang/String;)V

    :cond_40
    :goto_40
    return-void
.end method

.method public final H([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    iget-boolean v0, p0, Lo3/j;->c:Z

    if-eqz v0, :cond_5

    goto :goto_3d

    :cond_5
    iget-boolean v0, p0, Lo3/j;->e:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    :cond_14
    iget-object v0, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-void

    :cond_1a
    iget-boolean v0, p0, Lo3/j;->h:Z

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    if-nez v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    :cond_29
    iget-object v0, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-void

    :cond_2f
    iget-object v0, p0, Lo3/j;->b:Lo3/g$i0;

    instance-of v0, v0, Lo3/g$x0;

    if-eqz v0, :cond_3d

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lo3/j;->a(Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    iget-object v0, p0, Lo3/j;->b:Lo3/g$i0;

    check-cast v0, Lo3/g$g0;

    iget-object v1, v0, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    goto :goto_18

    :cond_e
    iget-object v0, v0, Lo3/g$g0;->i:Ljava/util/List;

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$m0;

    :goto_18
    instance-of v1, v0, Lo3/g$b1;

    if-eqz v1, :cond_2c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v0, Lo3/g$b1;

    iget-object v2, v0, Lo3/g$b1;->c:Ljava/lang/String;

    invoke-static {v1, v2, p1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lo3/g$b1;->c:Ljava/lang/String;

    return-void

    :cond_2c
    iget-object v0, p0, Lo3/j;->b:Lo3/g$i0;

    new-instance v1, Lo3/g$b1;

    invoke-direct {v1}, Lo3/g$m0;-><init>()V

    iput-object p1, v1, Lo3/g$b1;->c:Ljava/lang/String;

    invoke-interface {v0, v1}, Lo3/g$i0;->h(Lo3/g$m0;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    iget-boolean v0, p0, Lo3/j;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    iget v0, p0, Lo3/j;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lo3/j;->d:I

    if-nez v0, :cond_10

    iput-boolean v1, p0, Lo3/j;->c:Z

    return-void

    :cond_10
    const-string v0, "http://www.w3.org/2000/svg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    goto/16 :goto_91

    :cond_22
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_29

    goto :goto_2a

    :cond_29
    move-object p2, p3

    :goto_2a
    sget-object p1, Lo3/j$g;->e:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/j$g;

    if-eqz p1, :cond_35

    goto :goto_37

    :cond_35
    sget-object p1, Lo3/j$g;->d:Lo3/j$g;

    :goto_37
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    packed-switch p1, :pswitch_data_9c

    :pswitch_3e
    goto :goto_91

    :pswitch_3f
    iget-object p1, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    if-eqz p1, :cond_91

    iput-boolean v1, p0, Lo3/j;->h:Z

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lo3/b;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, p2, Lo3/b;->c:Z

    sget-object p3, Lo3/b$e;->b:Lo3/b$e;

    iput-object p3, p2, Lo3/b;->a:Lo3/b$e;

    sget-object p3, Lo3/b$s;->a:Lo3/b$s;

    iput-object p3, p2, Lo3/b;->b:Lo3/b$s;

    iget-object p3, p0, Lo3/j;->a:Lo3/g;

    new-instance v0, Lo3/b$c;

    invoke-direct {v0, p1}, Lo3/b$c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {p2, v0}, Lo3/b;->e(Lo3/b$c;)Lo3/b$p;

    move-result-object p1

    iget-object p2, p3, Lo3/g;->b:Lo3/b$p;

    invoke-virtual {p2, p1}, Lo3/b$p;->b(Lo3/b$p;)V

    iget-object p1, p0, Lo3/j;->i:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    return-void

    :pswitch_71
    iput-boolean v1, p0, Lo3/j;->e:Z

    iget-object p1, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    if-eqz p1, :cond_91

    iget-object p1, p0, Lo3/j;->f:Lo3/j$g;

    sget-object p2, Lo3/j$g;->c:Lo3/j$g;

    if-ne p1, p2, :cond_83

    iget-object p1, p0, Lo3/j;->a:Lo3/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_8c

    :cond_83
    sget-object p2, Lo3/j$g;->a:Lo3/j$g;

    if-ne p1, p2, :cond_8c

    iget-object p1, p0, Lo3/j;->a:Lo3/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_8c
    :goto_8c
    iget-object p1, p0, Lo3/j;->g:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_91
    :goto_91
    return-void

    :pswitch_92
    iget-object p1, p0, Lo3/j;->b:Lo3/g$i0;

    check-cast p1, Lo3/g$m0;

    iget-object p1, p1, Lo3/g$m0;->b:Lo3/g$i0;

    iput-object p1, p0, Lo3/j;->b:Lo3/g$i0;

    return-void

    nop

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_92
        :pswitch_3e
        :pswitch_3e
        :pswitch_92
        :pswitch_92
        :pswitch_71
        :pswitch_3e
        :pswitch_92
        :pswitch_92
        :pswitch_3e
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_3e
        :pswitch_92
        :pswitch_3e
        :pswitch_3e
        :pswitch_92
        :pswitch_3e
        :pswitch_92
        :pswitch_92
        :pswitch_3f
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_71
        :pswitch_3e
        :pswitch_92
        :pswitch_92
        :pswitch_92
    .end packed-switch
.end method

.method public final f(Ljava/io/InputStream;)Lo3/g;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    const-string v0, "Exception thrown closing input stream"

    const-string v1, "SVGParser"

    invoke-virtual {p1}, Ljava/io/InputStream;->markSupported()Z

    move-result v2

    if-nez v2, :cond_10

    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p1, v2

    :cond_10
    const/4 v2, 0x3

    :try_start_11
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->mark(I)V

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v2

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    add-int/2addr v2, v3

    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    const v3, 0x8b1f

    if-ne v2, v3, :cond_32

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v3, p1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_31} :catch_32

    move-object p1, v2

    :catch_32
    :cond_32
    const/16 v2, 0x1000

    :try_start_34
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->mark(I)V

    invoke-virtual {p0, p1}, Lo3/j;->C(Ljava/io/InputStream;)V
    :try_end_3a
    .catchall {:try_start_34 .. :try_end_3a} :catchall_44

    :try_start_3a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_41

    :catch_3e
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_41
    iget-object p1, p0, Lo3/j;->a:Lo3/g;

    return-object p1

    :catchall_44
    move-exception v2

    :try_start_45
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_49

    goto :goto_4c

    :catch_49
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4c
    throw v2
.end method

###### Class o3.j.a (o3.j$a)
.class public final Lo3/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lo3/j$a;->a:Ljava/util/HashMap;

    const-string v1, "none"

    sget-object v2, Lo3/e$a;->a:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMinYMin"

    sget-object v2, Lo3/e$a;->b:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMidYMin"

    sget-object v2, Lo3/e$a;->c:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMaxYMin"

    sget-object v2, Lo3/e$a;->d:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMinYMid"

    sget-object v2, Lo3/e$a;->e:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMidYMid"

    sget-object v2, Lo3/e$a;->f:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMaxYMid"

    sget-object v2, Lo3/e$a;->g:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMinYMax"

    sget-object v2, Lo3/e$a;->h:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMidYMax"

    sget-object v2, Lo3/e$a;->i:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xMaxYMax"

    sget-object v2, Lo3/e$a;->j:Lo3/e$a;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class o3.j.b (o3.j$b)
.class public final Lo3/j$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x2f

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lo3/j$b;->a:Ljava/util/HashMap;

    const-string v1, "antiquewhite"

    const v2, -0x51429

    const v3, -0xf0701

    const-string v4, "aliceblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0xff0001

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "aquamarine"

    const v3, -0x80002c

    const-string v4, "aqua"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "beige"

    const v3, -0xa0a24

    const v4, -0xf0001

    const-string v5, "azure"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "black"

    const/high16 v3, -0x1000000

    const/16 v4, -0x1b3c

    const-string v5, "bisque"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "blue"

    const v3, -0xffff01

    const/16 v4, -0x1433

    const-string v5, "blanchedalmond"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "brown"

    const v3, -0x5ad5d6

    const v4, -0x75d41e

    const-string v5, "blueviolet"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "cadetblue"

    const v3, -0xa06160

    const v4, -0x214779

    const-string v5, "burlywood"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "chocolate"

    const v3, -0x2d96e2

    const v4, -0x800100

    const-string v5, "chartreuse"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "cornflowerblue"

    const v3, -0x9b6a13

    const v4, -0x80b0

    const-string v5, "coral"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "crimson"

    const v3, -0x23ebc4

    const/16 v4, -0x724

    const-string v5, "cornsilk"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "darkblue"

    const v3, -0xffff75

    const-string v4, "cyan"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v1, "darkgoldenrod"

    const v2, -0x4779f5

    const v3, -0xff7475

    const-string v4, "darkcyan"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0x565657

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "darkgreen"

    const v3, -0xff9c00

    const-string v4, "darkgray"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "darkkhaki"

    const v3, -0x424895

    const-string v4, "darkgrey"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v1, "darkolivegreen"

    const v2, -0xaa94d1

    const v3, -0x74ff75

    const-string v4, "darkmagenta"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "darkorchid"

    const v2, -0x66cd34

    const/16 v3, -0x7400

    const-string v4, "darkorange"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "darksalmon"

    const v2, -0x166986

    const/high16 v3, -0x750000

    const-string v4, "darkred"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "darkslateblue"

    const v2, -0xb7c275

    const v3, -0x704371

    const-string v4, "darkseagreen"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0xd0b0b1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "darkslategray"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "darkslategrey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, -0xff312f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "darkviolet"

    const v3, -0x6bff2d

    const-string v4, "darkturquoise"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v1, "deepskyblue"

    const v2, -0xff4001

    const v3, -0xeb6d

    const-string v4, "deeppink"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0x969697

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dimgray"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "dimgrey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, -0xe16f01

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "firebrick"

    const v3, -0x4dddde

    const-string v4, "dodgerblue"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v1, "forestgreen"

    const v2, -0xdd74de

    const/16 v3, -0x510

    const-string v4, "floralwhite"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0xff01

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "gainsboro"

    const v3, -0x232324

    const-string v4, "fuchsia"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "gold"

    const/16 v3, -0x2900

    const v4, -0x70701

    const-string v5, "ghostwhite"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v2, -0x255ae0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "goldenrod"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v2, -0x7f7f80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "gray"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "greenyellow"

    const v4, -0x5200d1

    const v5, -0xff8000

    const-string v6, "green"

    invoke-static {v5, v0, v6, v4, v3}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v3, "honeydew"

    const v4, -0xf0010

    const-string v5, "grey"

    invoke-static {v0, v5, v2, v4, v3}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "indianred"

    const v3, -0x32a3a4

    const v4, -0x964c

    const-string v5, "hotpink"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "ivory"

    const/16 v3, -0x10

    const v4, -0xb4ff7e

    const-string v5, "indigo"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "lavender"

    const v3, -0x191906

    const v4, -0xf1974

    const-string v5, "khaki"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "lawngreen"

    const v3, -0x830400

    const/16 v4, -0xf0b

    const-string v5, "lavenderblush"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "lightblue"

    const v3, -0x52271a

    const/16 v4, -0x533

    const-string v5, "lemonchiffon"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "lightcyan"

    const v3, -0x1f0001

    const v4, -0xf7f80

    const-string v5, "lightcoral"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v2, -0x5052e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "lightgoldenrodyellow"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v2, -0x2c2c2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "lightgray"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v3, -0x6f1170

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "lightgreen"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "lightgrey"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "lightsalmon"

    const/16 v3, -0x5f86

    const/16 v4, -0x493f

    const-string v5, "lightpink"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "lightskyblue"

    const v3, -0x783106

    const v4, -0xdf4d56

    const-string v5, "lightseagreen"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v2, -0x887767

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "lightslategray"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "lightslategrey"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v2, -0x4f3b22

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "lightyellow"

    const/16 v4, -0x20

    const-string v5, "lightsteelblue"

    invoke-static {v0, v5, v2, v4, v3}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "limegreen"

    const v3, -0xcd32ce

    const v4, -0xff0100

    const-string v5, "lime"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v2, -0x50f1a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "linen"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "magenta"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "mediumaquamarine"

    const v2, -0x993256

    const/high16 v3, -0x800000    # Float.NEGATIVE_INFINITY

    const-string v4, "maroon"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "mediumorchid"

    const v2, -0x45aa2d

    const v3, -0xffff33

    const-string v4, "mediumblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "mediumseagreen"

    const v2, -0xc34c8f

    const v3, -0x6c8f25

    const-string v4, "mediumpurple"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "mediumspringgreen"

    const v2, -0xff0566

    const v3, -0x849712

    const-string v4, "mediumslateblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "mediumvioletred"

    const v2, -0x38ea7b

    const v3, -0xb72e34

    const-string v4, "mediumturquoise"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "mintcream"

    const v2, -0xa0006

    const v3, -0xe6e690

    const-string v4, "midnightblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "moccasin"

    const/16 v2, -0x1b4b

    const/16 v3, -0x1b1f

    const-string v4, "mistyrose"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "navy"

    const v2, -0xffff80

    const/16 v3, -0x2153

    const-string v4, "navajowhite"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "olive"

    const v2, -0x7f8000

    const v3, -0x20a1a

    const-string v4, "oldlace"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "orange"

    const/16 v2, -0x5b00

    const v3, -0x9471dd

    const-string v4, "olivedrab"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "orchid"

    const v2, -0x258f2a

    const v3, -0xbb00

    const-string v4, "orangered"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "palegreen"

    const v2, -0x670468

    const v3, -0x111756

    const-string v4, "palegoldenrod"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "palevioletred"

    const v2, -0x248f6d

    const v3, -0x501112

    const-string v4, "paleturquoise"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "peachpuff"

    const/16 v2, -0x2547

    const/16 v3, -0x102b

    const-string v4, "papayawhip"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "pink"

    const/16 v2, -0x3f35

    const v3, -0x327ac1

    const-string v4, "peru"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "powderblue"

    const v2, -0x4f1f1a

    const v3, -0x225f23

    const-string v4, "plum"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rebeccapurple"

    const v2, -0x99cc67

    const v3, -0x7fff80

    const-string v4, "purple"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rosybrown"

    const v2, -0x437071

    const/high16 v3, -0x10000

    const-string v4, "red"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "saddlebrown"

    const v2, -0x74baed

    const v3, -0xbe961f

    const-string v4, "royalblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "sandybrown"

    const v2, -0xb5ba0

    const v3, -0x57f8e

    const-string v4, "salmon"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "seashell"

    const/16 v2, -0xa12

    const v3, -0xd174a9

    const-string v4, "seagreen"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "silver"

    const v2, -0x3f3f40

    const v3, -0x5fadd3

    const-string v4, "sienna"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "slateblue"

    const v2, -0x95a533

    const v3, -0x783115

    const-string v4, "skyblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, -0x8f7f70

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "slategray"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "slategrey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, -0x506

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "springgreen"

    const v3, -0xff0081

    const-string v4, "snow"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v1, "tan"

    const v2, -0x2d4b74

    const v3, -0xb97d4c

    const-string v4, "steelblue"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "thistle"

    const v2, -0x274028

    const v3, -0xff7f80

    const-string v4, "teal"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "turquoise"

    const v2, -0xbf1f30

    const v3, -0x9cb9

    const-string v4, "tomato"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "wheat"

    const v2, -0xa214d

    const v3, -0x117d12

    const-string v4, "violet"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "whitesmoke"

    const v2, -0xa0a0b

    const/4 v3, -0x1

    const-string v4, "white"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "yellowgreen"

    const v2, -0x6532ce

    const/16 v3, -0x100

    const-string v4, "yellow"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "transparent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class o3.j.c (o3.j$c)
.class public final Lo3/j$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lo3/j$c;->a:Ljava/util/HashMap;

    new-instance v1, Lo3/g$o;

    const v2, 0x3f31a9fc    # 0.694f

    sget-object v3, Lo3/g$c1;->d:Lo3/g$c1;

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "xx-small"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const v2, 0x3f553f7d    # 0.833f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "x-small"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "small"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "medium"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const v2, 0x41666666    # 14.4f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "large"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const v2, 0x418a6666    # 17.3f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "x-large"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const v2, 0x41a5999a    # 20.7f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "xx-large"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const v2, 0x42a6a8f6    # 83.33f

    sget-object v3, Lo3/g$c1;->e:Lo3/g$c1;

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "smaller"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lo3/g$o;

    const/high16 v2, 0x42f00000    # 120.0f

    invoke-direct {v1, v2, v3}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    const-string v2, "larger"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class o3.j.d (o3.j$d)
.class public final Lo3/j$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lo3/j$d;->a:Ljava/util/HashMap;

    const/16 v1, 0x190

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "normal"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v2, 0x2bc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "bold"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "lighter"

    const/4 v4, -0x1

    const/4 v5, 0x1

    const-string v6, "bolder"

    invoke-static {v5, v0, v6, v4, v3}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v3, "200"

    const/16 v4, 0xc8

    const/16 v5, 0x64

    const-string v6, "100"

    invoke-static {v5, v0, v6, v4, v3}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const/16 v3, 0x12c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "300"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "400"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "600"

    const/16 v3, 0x258

    const/16 v4, 0x1f4

    const-string v5, "500"

    invoke-static {v4, v0, v5, v3, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "800"

    const/16 v3, 0x320

    const-string v4, "700"

    invoke-static {v0, v4, v2, v3, v1}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const/16 v1, 0x384

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "900"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class o3.j.e (o3.j$e)
.class public final Lo3/j$e;
.super Lorg/xml/sax/ext/DefaultHandler2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Lo3/j;


# direct methods
.method public constructor <init>(Lo3/j;)V
    .registers 2

    iput-object p1, p0, Lo3/j$e;->a:Lo3/j;

    invoke-direct {p0}, Lorg/xml/sax/ext/DefaultHandler2;-><init>()V

    return-void
.end method


# virtual methods
.method public final characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    iget-object p1, p0, Lo3/j$e;->a:Lo3/j;

    invoke-virtual {p1, v0}, Lo3/j;->G(Ljava/lang/String;)V

    return-void
.end method

.method public final endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lo3/j$e;->a:Lo3/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lo3/j$e;->a:Lo3/j;

    invoke-virtual {v0, p1, p2, p3}, Lo3/j;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lo3/j$h;

    invoke-direct {v0, p2}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lo3/j;->z(Lo3/j$h;)Ljava/util/HashMap;

    const-string p2, "xml-stylesheet"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    return-void
.end method

.method public final startDocument()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lo3/g;

    invoke-direct {v0}, Lo3/g;-><init>()V

    iget-object v1, p0, Lo3/j$e;->a:Lo3/j;

    iput-object v0, v1, Lo3/j;->a:Lo3/g;

    return-void
.end method

.method public final startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lo3/j$e;->a:Lo3/j;

    invoke-virtual {v0, p1, p2, p3, p4}, Lo3/j;->F(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method

###### Class o3.j.f (o3.j$f)
.class public final enum Lo3/j$f;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/j$f;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/j$f;

.field public static final enum b:Lo3/j$f;

.field public static final enum c:Lo3/j$f;

.field public static final enum d:Lo3/j$f;

.field public static final e:Ljava/util/HashMap;

.field public static final synthetic f:[Lo3/j$f;


# direct methods
.method static constructor <clinit>()V
    .registers 116

    new-instance v0, Lo3/j$f;

    const-string v1, "CLASS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/j$f;->a:Lo3/j$f;

    new-instance v1, Lo3/j$f;

    const-string v3, "clip"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lo3/j$f;

    const-string v5, "clip_path"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lo3/j$f;

    const-string v7, "clipPathUnits"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lo3/j$f;

    const-string v9, "clip_rule"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lo3/j$f;

    const-string v11, "color"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v11, Lo3/j$f;

    const-string v13, "cx"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v13, Lo3/j$f;

    const-string v15, "cy"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v15, Lo3/j$f;

    const/16 v17, 0x7

    const-string v2, "direction"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$f;

    const/16 v19, 0x8

    const-string v4, "dx"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v4, Lo3/j$f;

    const/16 v21, 0x9

    const-string v6, "dy"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v6, Lo3/j$f;

    const/16 v23, 0xa

    const-string v8, "fx"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v8, Lo3/j$f;

    const/16 v25, 0xb

    const-string v10, "fy"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v10, Lo3/j$f;

    const/16 v27, 0xc

    const-string v12, "d"

    const/16 v28, 0x6

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v12, Lo3/j$f;

    const/16 v29, 0xd

    const-string v14, "display"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v14, Lo3/j$f;

    const/16 v31, 0xe

    const-string v0, "fill"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const/16 v33, 0xf

    const-string v1, "fill_rule"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const/16 v35, 0x10

    const-string v2, "fill_opacity"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$f;

    const/16 v37, 0x11

    const-string v0, "font"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const/16 v39, 0x12

    const-string v1, "font_family"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const/16 v41, 0x13

    const-string v2, "font_size"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$f;

    const/16 v43, 0x14

    const-string v0, "font_weight"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const/16 v45, 0x15

    const-string v1, "font_style"

    move-object/from16 v46, v2

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "gradientTransform"

    move-object/from16 v47, v0

    const/16 v0, 0x17

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "gradientUnits"

    move-object/from16 v48, v1

    const/16 v1, 0x18

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "height"

    move-object/from16 v49, v0

    const/16 v0, 0x19

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "href"

    move-object/from16 v50, v1

    const/16 v1, 0x1a

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "image_rendering"

    move-object/from16 v51, v0

    const/16 v0, 0x1b

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "marker"

    move-object/from16 v52, v1

    const/16 v1, 0x1c

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "marker_start"

    move-object/from16 v53, v0

    const/16 v0, 0x1d

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "marker_mid"

    move-object/from16 v54, v1

    const/16 v1, 0x1e

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "marker_end"

    move-object/from16 v55, v0

    const/16 v0, 0x1f

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "markerHeight"

    move-object/from16 v56, v1

    const/16 v1, 0x20

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "markerUnits"

    move-object/from16 v57, v0

    const/16 v0, 0x21

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "markerWidth"

    move-object/from16 v58, v1

    const/16 v1, 0x22

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "mask"

    move-object/from16 v59, v0

    const/16 v0, 0x23

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "maskContentUnits"

    move-object/from16 v60, v1

    const/16 v1, 0x24

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "maskUnits"

    move-object/from16 v61, v0

    const/16 v0, 0x25

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "media"

    move-object/from16 v62, v1

    const/16 v1, 0x26

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "offset"

    move-object/from16 v63, v0

    const/16 v0, 0x27

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "opacity"

    move-object/from16 v64, v1

    const/16 v1, 0x28

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "orient"

    move-object/from16 v65, v0

    const/16 v0, 0x29

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "overflow"

    move-object/from16 v66, v1

    const/16 v1, 0x2a

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "pathLength"

    move-object/from16 v67, v0

    const/16 v0, 0x2b

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "patternContentUnits"

    move-object/from16 v68, v1

    const/16 v1, 0x2c

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "patternTransform"

    move-object/from16 v69, v0

    const/16 v0, 0x2d

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$f;

    const-string v0, "patternUnits"

    move-object/from16 v70, v1

    const/16 v1, 0x2e

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v1, "points"

    move-object/from16 v71, v2

    const/16 v2, 0x2f

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/j$f;->b:Lo3/j$f;

    new-instance v1, Lo3/j$f;

    const-string v2, "preserveAspectRatio"

    move-object/from16 v72, v0

    const/16 v0, 0x30

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "r"

    move-object/from16 v73, v1

    const/16 v1, 0x31

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "refX"

    move-object/from16 v74, v0

    const/16 v0, 0x32

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "refY"

    move-object/from16 v75, v1

    const/16 v1, 0x33

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "requiredFeatures"

    move-object/from16 v76, v0

    const/16 v0, 0x34

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "requiredExtensions"

    move-object/from16 v77, v1

    const/16 v1, 0x35

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "requiredFormats"

    move-object/from16 v78, v0

    const/16 v0, 0x36

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "requiredFonts"

    move-object/from16 v79, v1

    const/16 v1, 0x37

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "rx"

    move-object/from16 v80, v0

    const/16 v0, 0x38

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "ry"

    move-object/from16 v81, v1

    const/16 v1, 0x39

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "solid_color"

    move-object/from16 v82, v0

    const/16 v0, 0x3a

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "solid_opacity"

    move-object/from16 v83, v1

    const/16 v1, 0x3b

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "spreadMethod"

    move-object/from16 v84, v0

    const/16 v0, 0x3c

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "startOffset"

    move-object/from16 v85, v1

    const/16 v1, 0x3d

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "stop_color"

    move-object/from16 v86, v0

    const/16 v0, 0x3e

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "stop_opacity"

    move-object/from16 v87, v1

    const/16 v1, 0x3f

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "stroke"

    move-object/from16 v88, v0

    const/16 v0, 0x40

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "stroke_dasharray"

    move-object/from16 v89, v1

    const/16 v1, 0x41

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "stroke_dashoffset"

    move-object/from16 v90, v0

    const/16 v0, 0x42

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "stroke_linecap"

    move-object/from16 v91, v1

    const/16 v1, 0x43

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "stroke_linejoin"

    move-object/from16 v92, v0

    const/16 v0, 0x44

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "stroke_miterlimit"

    move-object/from16 v93, v1

    const/16 v1, 0x45

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "stroke_opacity"

    move-object/from16 v94, v0

    const/16 v0, 0x46

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "stroke_width"

    move-object/from16 v95, v1

    const/16 v1, 0x47

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "style"

    move-object/from16 v96, v0

    const/16 v0, 0x48

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "systemLanguage"

    move-object/from16 v97, v1

    const/16 v1, 0x49

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "text_anchor"

    move-object/from16 v98, v0

    const/16 v0, 0x4a

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "text_decoration"

    move-object/from16 v99, v1

    const/16 v1, 0x4b

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "transform"

    move-object/from16 v100, v0

    const/16 v0, 0x4c

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/j$f;->c:Lo3/j$f;

    new-instance v0, Lo3/j$f;

    const-string v2, "type"

    move-object/from16 v101, v1

    const/16 v1, 0x4d

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "vector_effect"

    move-object/from16 v102, v0

    const/16 v0, 0x4e

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "version"

    move-object/from16 v103, v1

    const/16 v1, 0x4f

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "viewBox"

    move-object/from16 v104, v0

    const/16 v0, 0x50

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "width"

    move-object/from16 v105, v1

    const/16 v1, 0x51

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "x"

    move-object/from16 v106, v0

    const/16 v0, 0x52

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "y"

    move-object/from16 v107, v1

    const/16 v1, 0x53

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "x1"

    move-object/from16 v108, v0

    const/16 v0, 0x54

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "y1"

    move-object/from16 v109, v1

    const/16 v1, 0x55

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "x2"

    move-object/from16 v110, v0

    const/16 v0, 0x56

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "y2"

    move-object/from16 v111, v1

    const/16 v1, 0x57

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "viewport_fill"

    move-object/from16 v112, v0

    const/16 v0, 0x58

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "viewport_fill_opacity"

    move-object/from16 v113, v1

    const/16 v1, 0x59

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$f;

    const-string v2, "visibility"

    move-object/from16 v114, v0

    const/16 v0, 0x5a

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$f;

    const-string v2, "UNSUPPORTED"

    move-object/from16 v115, v1

    const/16 v1, 0x5b

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/j$f;->d:Lo3/j$f;

    const/16 v1, 0x5c

    new-array v1, v1, [Lo3/j$f;

    aput-object v30, v1, v16

    aput-object v32, v1, v18

    aput-object v3, v1, v20

    aput-object v5, v1, v22

    aput-object v7, v1, v24

    aput-object v9, v1, v26

    aput-object v11, v1, v28

    aput-object v13, v1, v17

    aput-object v15, v1, v19

    aput-object v34, v1, v21

    aput-object v4, v1, v23

    aput-object v6, v1, v25

    aput-object v8, v1, v27

    aput-object v10, v1, v29

    aput-object v12, v1, v31

    aput-object v14, v1, v33

    aput-object v36, v1, v35

    aput-object v38, v1, v37

    aput-object v40, v1, v39

    aput-object v42, v1, v41

    aput-object v44, v1, v43

    aput-object v46, v1, v45

    const/16 v2, 0x16

    aput-object v47, v1, v2

    const/16 v2, 0x17

    aput-object v48, v1, v2

    const/16 v2, 0x18

    aput-object v49, v1, v2

    const/16 v2, 0x19

    aput-object v50, v1, v2

    const/16 v2, 0x1a

    aput-object v51, v1, v2

    const/16 v2, 0x1b

    aput-object v52, v1, v2

    const/16 v2, 0x1c

    aput-object v53, v1, v2

    const/16 v2, 0x1d

    aput-object v54, v1, v2

    const/16 v2, 0x1e

    aput-object v55, v1, v2

    const/16 v2, 0x1f

    aput-object v56, v1, v2

    const/16 v2, 0x20

    aput-object v57, v1, v2

    const/16 v2, 0x21

    aput-object v58, v1, v2

    const/16 v2, 0x22

    aput-object v59, v1, v2

    const/16 v2, 0x23

    aput-object v60, v1, v2

    const/16 v2, 0x24

    aput-object v61, v1, v2

    const/16 v2, 0x25

    aput-object v62, v1, v2

    const/16 v2, 0x26

    aput-object v63, v1, v2

    const/16 v2, 0x27

    aput-object v64, v1, v2

    const/16 v2, 0x28

    aput-object v65, v1, v2

    const/16 v2, 0x29

    aput-object v66, v1, v2

    const/16 v2, 0x2a

    aput-object v67, v1, v2

    const/16 v2, 0x2b

    aput-object v68, v1, v2

    const/16 v2, 0x2c

    aput-object v69, v1, v2

    const/16 v2, 0x2d

    aput-object v70, v1, v2

    const/16 v2, 0x2e

    aput-object v71, v1, v2

    const/16 v2, 0x2f

    aput-object v72, v1, v2

    const/16 v2, 0x30

    aput-object v73, v1, v2

    const/16 v2, 0x31

    aput-object v74, v1, v2

    const/16 v2, 0x32

    aput-object v75, v1, v2

    const/16 v2, 0x33

    aput-object v76, v1, v2

    const/16 v2, 0x34

    aput-object v77, v1, v2

    const/16 v2, 0x35

    aput-object v78, v1, v2

    const/16 v2, 0x36

    aput-object v79, v1, v2

    const/16 v2, 0x37

    aput-object v80, v1, v2

    const/16 v2, 0x38

    aput-object v81, v1, v2

    const/16 v2, 0x39

    aput-object v82, v1, v2

    const/16 v2, 0x3a

    aput-object v83, v1, v2

    const/16 v2, 0x3b

    aput-object v84, v1, v2

    const/16 v2, 0x3c

    aput-object v85, v1, v2

    const/16 v2, 0x3d

    aput-object v86, v1, v2

    const/16 v2, 0x3e

    aput-object v87, v1, v2

    const/16 v2, 0x3f

    aput-object v88, v1, v2

    const/16 v2, 0x40

    aput-object v89, v1, v2

    const/16 v2, 0x41

    aput-object v90, v1, v2

    const/16 v2, 0x42

    aput-object v91, v1, v2

    const/16 v2, 0x43

    aput-object v92, v1, v2

    const/16 v2, 0x44

    aput-object v93, v1, v2

    const/16 v2, 0x45

    aput-object v94, v1, v2

    const/16 v2, 0x46

    aput-object v95, v1, v2

    const/16 v2, 0x47

    aput-object v96, v1, v2

    const/16 v2, 0x48

    aput-object v97, v1, v2

    const/16 v2, 0x49

    aput-object v98, v1, v2

    const/16 v2, 0x4a

    aput-object v99, v1, v2

    const/16 v2, 0x4b

    aput-object v100, v1, v2

    const/16 v2, 0x4c

    aput-object v101, v1, v2

    const/16 v2, 0x4d

    aput-object v102, v1, v2

    const/16 v2, 0x4e

    aput-object v103, v1, v2

    const/16 v2, 0x4f

    aput-object v104, v1, v2

    const/16 v2, 0x50

    aput-object v105, v1, v2

    const/16 v2, 0x51

    aput-object v106, v1, v2

    const/16 v2, 0x52

    aput-object v107, v1, v2

    const/16 v2, 0x53

    aput-object v108, v1, v2

    const/16 v2, 0x54

    aput-object v109, v1, v2

    const/16 v2, 0x55

    aput-object v110, v1, v2

    const/16 v2, 0x56

    aput-object v111, v1, v2

    const/16 v2, 0x57

    aput-object v112, v1, v2

    const/16 v2, 0x58

    aput-object v113, v1, v2

    const/16 v2, 0x59

    aput-object v114, v1, v2

    const/16 v2, 0x5a

    aput-object v115, v1, v2

    const/16 v2, 0x5b

    aput-object v0, v1, v2

    sput-object v1, Lo3/j$f;->f:[Lo3/j$f;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lo3/j$f;->e:Ljava/util/HashMap;

    invoke-static {}, Lo3/j$f;->values()[Lo3/j$f;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_55b
    if-ge v2, v1, :cond_585

    aget-object v3, v0, v2

    sget-object v4, Lo3/j$f;->a:Lo3/j$f;

    if-ne v3, v4, :cond_56d

    sget-object v4, Lo3/j$f;->e:Ljava/util/HashMap;

    const-string v5, "class"

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56a
    const/16 v6, 0x2d

    goto :goto_582

    :cond_56d
    sget-object v4, Lo3/j$f;->d:Lo3/j$f;

    if-eq v3, v4, :cond_56a

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x5f

    const/16 v6, 0x2d

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lo3/j$f;->e:Ljava/util/HashMap;

    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_582
    add-int/lit8 v2, v2, 0x1

    goto :goto_55b

    :cond_585
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static a(Ljava/lang/String;)Lo3/j$f;
    .registers 2

    sget-object v0, Lo3/j$f;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lo3/j$f;

    if-eqz p0, :cond_b

    return-object p0

    :cond_b
    sget-object p0, Lo3/j$f;->d:Lo3/j$f;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/j$f;
    .registers 2

    const-class v0, Lo3/j$f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/j$f;

    return-object p0
.end method

.method public static values()[Lo3/j$f;
    .registers 1

    sget-object v0, Lo3/j$f;->f:[Lo3/j$f;

    invoke-virtual {v0}, [Lo3/j$f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/j$f;

    return-object v0
.end method

###### Class o3.j.g (o3.j$g)
.class public final enum Lo3/j$g;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/j$g;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/j$g;

.field public static final enum b:Lo3/j$g;

.field public static final enum c:Lo3/j$g;

.field public static final enum d:Lo3/j$g;

.field public static final e:Ljava/util/HashMap;

.field public static final synthetic f:[Lo3/j$g;


# direct methods
.method static constructor <clinit>()V
    .registers 56

    new-instance v0, Lo3/j$g;

    const-string v1, "svg"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const-string v3, "a"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lo3/j$g;

    const-string v5, "circle"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lo3/j$g;

    const-string v7, "clipPath"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lo3/j$g;

    const-string v9, "defs"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lo3/j$g;

    const-string v11, "desc"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lo3/j$g;->a:Lo3/j$g;

    new-instance v11, Lo3/j$g;

    const-string v13, "ellipse"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v13, Lo3/j$g;

    const-string v15, "g"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v15, Lo3/j$g;

    const/16 v17, 0x7

    const-string v2, "image"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$g;

    const/16 v19, 0x8

    const-string v4, "line"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v4, Lo3/j$g;

    const/16 v21, 0x9

    const-string v6, "linearGradient"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v6, Lo3/j$g;

    const/16 v23, 0xa

    const-string v8, "marker"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v8, Lo3/j$g;

    const/16 v25, 0xb

    const-string v10, "mask"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v10, Lo3/j$g;

    const/16 v27, 0xc

    const-string v12, "path"

    const/16 v28, 0x6

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v12, Lo3/j$g;

    const/16 v29, 0xd

    const-string v14, "pattern"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v14, Lo3/j$g;

    const/16 v31, 0xe

    const-string v0, "polygon"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const/16 v33, 0xf

    const-string v1, "polyline"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const/16 v35, 0x10

    const-string v2, "radialGradient"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$g;

    const/16 v37, 0x11

    const-string v0, "rect"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const/16 v39, 0x12

    const-string v1, "solidColor"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const/16 v41, 0x13

    const-string v2, "stop"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/j$g;

    const/16 v43, 0x14

    const-string v0, "style"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const/16 v45, 0x15

    const-string v1, "SWITCH"

    move-object/from16 v46, v2

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/j$g;->b:Lo3/j$g;

    new-instance v1, Lo3/j$g;

    const-string v2, "symbol"

    move-object/from16 v47, v0

    const/16 v0, 0x17

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const-string v2, "text"

    move-object/from16 v48, v1

    const/16 v1, 0x18

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const-string v2, "textPath"

    move-object/from16 v49, v0

    const/16 v0, 0x19

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const-string v2, "title"

    move-object/from16 v50, v1

    const/16 v1, 0x1a

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/j$g;->c:Lo3/j$g;

    new-instance v1, Lo3/j$g;

    const-string v2, "tref"

    move-object/from16 v51, v0

    const/16 v0, 0x1b

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const-string v2, "tspan"

    move-object/from16 v52, v1

    const/16 v1, 0x1c

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const-string v2, "use"

    move-object/from16 v53, v0

    const/16 v0, 0x1d

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/j$g;

    const-string v2, "view"

    move-object/from16 v54, v1

    const/16 v1, 0x1e

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/j$g;

    const-string v2, "UNSUPPORTED"

    move-object/from16 v55, v0

    const/16 v0, 0x1f

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/j$g;->d:Lo3/j$g;

    const/16 v0, 0x20

    new-array v0, v0, [Lo3/j$g;

    aput-object v30, v0, v16

    aput-object v32, v0, v18

    aput-object v3, v0, v20

    aput-object v5, v0, v22

    aput-object v7, v0, v24

    aput-object v9, v0, v26

    aput-object v11, v0, v28

    aput-object v13, v0, v17

    aput-object v15, v0, v19

    aput-object v34, v0, v21

    aput-object v4, v0, v23

    aput-object v6, v0, v25

    aput-object v8, v0, v27

    aput-object v10, v0, v29

    aput-object v12, v0, v31

    aput-object v14, v0, v33

    aput-object v36, v0, v35

    aput-object v38, v0, v37

    aput-object v40, v0, v39

    aput-object v42, v0, v41

    aput-object v44, v0, v43

    aput-object v46, v0, v45

    const/16 v2, 0x16

    aput-object v47, v0, v2

    const/16 v2, 0x17

    aput-object v48, v0, v2

    const/16 v2, 0x18

    aput-object v49, v0, v2

    const/16 v2, 0x19

    aput-object v50, v0, v2

    const/16 v2, 0x1a

    aput-object v51, v0, v2

    const/16 v2, 0x1b

    aput-object v52, v0, v2

    const/16 v2, 0x1c

    aput-object v53, v0, v2

    const/16 v2, 0x1d

    aput-object v54, v0, v2

    const/16 v2, 0x1e

    aput-object v55, v0, v2

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sput-object v0, Lo3/j$g;->f:[Lo3/j$g;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lo3/j$g;->e:Ljava/util/HashMap;

    invoke-static {}, Lo3/j$g;->values()[Lo3/j$g;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1d7
    if-ge v2, v1, :cond_1f7

    aget-object v3, v0, v2

    sget-object v4, Lo3/j$g;->b:Lo3/j$g;

    if-ne v3, v4, :cond_1e7

    sget-object v4, Lo3/j$g;->e:Ljava/util/HashMap;

    const-string v5, "switch"

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f4

    :cond_1e7
    sget-object v4, Lo3/j$g;->d:Lo3/j$g;

    if-eq v3, v4, :cond_1f4

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lo3/j$g;->e:Ljava/util/HashMap;

    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f4
    :goto_1f4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d7

    :cond_1f7
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/j$g;
    .registers 2

    const-class v0, Lo3/j$g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/j$g;

    return-object p0
.end method

.method public static values()[Lo3/j$g;
    .registers 1

    sget-object v0, Lo3/j$g;->f:[Lo3/j$g;

    invoke-virtual {v0}, [Lo3/j$g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/j$g;

    return-object v0
.end method

###### Class o3.j.h (o3.j$h)
.class public Lo3/j$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public b:I

.field public final c:I

.field public final d:Lo3/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lo3/j$h;->b:I

    iput v0, p0, Lo3/j$h;->c:I

    new-instance v0, Lo3/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lo3/j$h;->d:Lo3/d;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lo3/j$h;->c:I

    return-void
.end method

.method public static g(I)Z
    .registers 2

    const/16 v0, 0x20

    if-eq p0, v0, :cond_13

    const/16 v0, 0xa

    if-eq p0, v0, :cond_13

    const/16 v0, 0xd

    if-eq p0, v0, :cond_13

    const/16 v0, 0x9

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a()I
    .registers 4

    iget v0, p0, Lo3/j$h;->b:I

    const/4 v1, -0x1

    iget v2, p0, Lo3/j$h;->c:I

    if-ne v0, v2, :cond_8

    return v1

    :cond_8
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lo3/j$h;->b:I

    if-ge v0, v2, :cond_15

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    :cond_15
    return v1
.end method

.method public final b(Ljava/lang/Object;)Ljava/lang/Boolean;
    .registers 5

    if-nez p1, :cond_3

    goto :goto_1c

    :cond_3
    invoke-virtual {p0}, Lo3/j$h;->p()Z

    iget p1, p0, Lo3/j$h;->b:I

    iget v0, p0, Lo3/j$h;->c:I

    if-ne p1, v0, :cond_d

    goto :goto_1c

    :cond_d
    iget-object v0, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x30

    const/16 v1, 0x31

    if-eq p1, v0, :cond_1e

    if-ne p1, v1, :cond_1c

    goto :goto_1e

    :cond_1c
    :goto_1c
    const/4 p1, 0x0

    return-object p1

    :cond_1e
    :goto_1e
    iget v0, p0, Lo3/j$h;->b:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lo3/j$h;->b:I

    if-ne p1, v1, :cond_27

    goto :goto_28

    :cond_27
    const/4 v2, 0x0

    :goto_28
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final c(F)F
    .registers 2

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-eqz p1, :cond_9

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    :cond_9
    invoke-virtual {p0}, Lo3/j$h;->p()Z

    invoke-virtual {p0}, Lo3/j$h;->i()F

    move-result p1

    return p1
.end method

.method public final d(C)Z
    .registers 5

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_11

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    if-eqz p1, :cond_19

    iget v0, p0, Lo3/j$h;->b:I

    add-int/2addr v0, v2

    iput v0, p0, Lo3/j$h;->b:I

    :cond_19
    return p1
.end method

.method public final e(Ljava/lang/String;)Z
    .registers 6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lo3/j$h;->b:I

    iget v2, p0, Lo3/j$h;->c:I

    sub-int/2addr v2, v0

    if-gt v1, v2, :cond_1b

    iget-object v2, p0, Lo3/j$h;->a:Ljava/lang/String;

    add-int v3, v1, v0

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    if-eqz p1, :cond_23

    iget v1, p0, Lo3/j$h;->b:I

    add-int/2addr v1, v0

    iput v1, p0, Lo3/j$h;->b:I

    :cond_23
    return p1
.end method

.method public final f()Z
    .registers 3

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final h()Ljava/lang/Integer;
    .registers 3

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lo3/j$h;->b:I

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final i()F
    .registers 5

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    iget-object v2, p0, Lo3/j$h;->d:Lo3/d;

    iget-object v3, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lo3/d;->a(IILjava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_16

    iget v1, v2, Lo3/d;->a:I

    iput v1, p0, Lo3/j$h;->b:I

    :cond_16
    return v0
.end method

.method public final j()Lo3/g$o;
    .registers 4

    invoke-virtual {p0}, Lo3/j$h;->i()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    invoke-virtual {p0}, Lo3/j$h;->n()Lo3/g$c1;

    move-result-object v1

    if-nez v1, :cond_1a

    new-instance v1, Lo3/g$o;

    sget-object v2, Lo3/g$c1;->a:Lo3/g$c1;

    invoke-direct {v1, v0, v2}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    return-object v1

    :cond_1a
    new-instance v2, Lo3/g$o;

    invoke-direct {v2, v0, v1}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    return-object v2
.end method

.method public final k()Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    iget v0, p0, Lo3/j$h;->b:I

    iget-object v2, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x27

    if-eq v3, v4, :cond_19

    const/16 v4, 0x22

    if-eq v3, v4, :cond_19

    return-object v1

    :cond_19
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v4

    :goto_1d
    const/4 v5, -0x1

    if-eq v4, v5, :cond_27

    if-eq v4, v3, :cond_27

    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v4

    goto :goto_1d

    :cond_27
    if-ne v4, v5, :cond_2c

    iput v0, p0, Lo3/j$h;->b:I

    return-object v1

    :cond_2c
    iget v1, p0, Lo3/j$h;->b:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lo3/j$h;->b:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .registers 3

    const/16 v0, 0x20

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lo3/j$h;->m(CZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m(CZ)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_19

    :cond_7
    iget v0, p0, Lo3/j$h;->b:I

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-nez p2, :cond_17

    invoke-static {v0}, Lo3/j$h;->g(I)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_17
    if-ne v0, p1, :cond_1b

    :cond_19
    :goto_19
    const/4 p1, 0x0

    return-object p1

    :cond_1b
    iget v0, p0, Lo3/j$h;->b:I

    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v2

    :goto_21
    const/4 v3, -0x1

    if-eq v2, v3, :cond_35

    if-ne v2, p1, :cond_27

    goto :goto_35

    :cond_27
    if-nez p2, :cond_30

    invoke-static {v2}, Lo3/j$h;->g(I)Z

    move-result v2

    if-eqz v2, :cond_30

    goto :goto_35

    :cond_30
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v2

    goto :goto_21

    :cond_35
    :goto_35
    iget p1, p0, Lo3/j$h;->b:I

    invoke-virtual {v1, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final n()Lo3/g$c1;
    .registers 5

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    iget v0, p0, Lo3/j$h;->b:I

    iget-object v2, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x25

    if-ne v0, v3, :cond_1d

    iget v0, p0, Lo3/j$h;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lo3/j$h;->b:I

    sget-object v0, Lo3/g$c1;->e:Lo3/g$c1;

    return-object v0

    :cond_1d
    iget v0, p0, Lo3/j$h;->b:I

    iget v3, p0, Lo3/j$h;->c:I

    add-int/lit8 v3, v3, -0x2

    if-le v0, v3, :cond_26

    return-object v1

    :cond_26
    add-int/lit8 v3, v0, 0x2

    :try_start_28
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo3/g$c1;->valueOf(Ljava/lang/String;)Lo3/g$c1;

    move-result-object v0

    iget v2, p0, Lo3/j$h;->b:I

    add-int/lit8 v2, v2, 0x2

    iput v2, p0, Lo3/j$h;->b:I
    :try_end_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_3c} :catch_3d

    return-object v0

    :catch_3d
    return-object v1
.end method

.method public final o()F
    .registers 5

    invoke-virtual {p0}, Lo3/j$h;->p()Z

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    iget-object v2, p0, Lo3/j$h;->d:Lo3/d;

    iget-object v3, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lo3/d;->a(IILjava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_19

    iget v1, v2, Lo3/d;->a:I

    iput v1, p0, Lo3/j$h;->b:I

    :cond_19
    return v0
.end method

.method public final p()Z
    .registers 4

    invoke-virtual {p0}, Lo3/j$h;->q()V

    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_16

    return v2

    :cond_16
    iget v0, p0, Lo3/j$h;->b:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lo3/j$h;->b:I

    invoke-virtual {p0}, Lo3/j$h;->q()V

    return v1
.end method

.method public final q()V
    .registers 3

    :goto_0
    iget v0, p0, Lo3/j$h;->b:I

    iget v1, p0, Lo3/j$h;->c:I

    if-ge v0, v1, :cond_1a

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lo3/j$h;->g(I)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_1a

    :cond_13
    iget v0, p0, Lo3/j$h;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lo3/j$h;->b:I

    goto :goto_0

    :cond_1a
    :goto_1a
    return-void
.end method

###### Class o3.j.i (o3.j$i)
.class public final Lo3/j$i;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/Attributes;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "i"
.end annotation


# instance fields
.field public a:Lorg/xmlpull/v1/XmlPullParser;


# virtual methods
.method public final getIndex(Ljava/lang/String;)I
    .registers 2

    const/4 p1, -0x1

    return p1
.end method

.method public final getIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    const/4 p1, -0x1

    return p1
.end method

.method public final getLength()I
    .registers 2

    iget-object v0, p0, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    return v0
.end method

.method public final getLocalName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getQName(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_25

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_25
    return-object v1
.end method

.method public final getType(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getURI(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getValue(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lo3/j$i;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method
