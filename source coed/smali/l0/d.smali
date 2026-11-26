###### Class l0.d (l0.d)
.class public final Ll0/d;
.super Ljava/lang/Object;


# direct methods
.method public static a([Ll0/d$a;[Ll0/d$a;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_28

    if-nez p1, :cond_6

    goto :goto_28

    :cond_6
    array-length v1, p0

    array-length v2, p1

    if-eq v1, v2, :cond_b

    return v0

    :cond_b
    const/4 v1, 0x0

    :goto_c
    array-length v2, p0

    if-ge v1, v2, :cond_26

    aget-object v2, p0, v1

    iget-char v3, v2, Ll0/d$a;->a:C

    aget-object v4, p1, v1

    iget-char v5, v4, Ll0/d$a;->a:C

    if-ne v3, v5, :cond_25

    iget-object v2, v2, Ll0/d$a;->b:[F

    array-length v2, v2

    iget-object v3, v4, Ll0/d$a;->b:[F

    array-length v3, v3

    if-eq v2, v3, :cond_22

    goto :goto_25

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_25
    :goto_25
    return v0

    :cond_26
    const/4 p0, 0x1

    return p0

    :cond_28
    :goto_28
    return v0
.end method

.method public static b([FI)[F
    .registers 4

    if-ltz p1, :cond_16

    array-length v0, p0

    if-ltz v0, :cond_10

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array p1, p1, [F

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_10
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static c(Ljava/lang/String;)[Ll0/d$a;
    .registers 18

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_e0

    :goto_10
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x45

    const/16 v8, 0x65

    if-ge v4, v6, :cond_36

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int/lit8 v9, v6, -0x41

    add-int/lit8 v10, v6, -0x5a

    mul-int v10, v10, v9

    if-lez v10, :cond_2e

    add-int/lit8 v9, v6, -0x61

    add-int/lit8 v10, v6, -0x7a

    mul-int v10, v10, v9

    if-gtz v10, :cond_33

    :cond_2e
    if-eq v6, v8, :cond_33

    if-eq v6, v7, :cond_33

    goto :goto_36

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_36
    :goto_36
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_d9

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v9, 0x7a

    if-eq v6, v9, :cond_cb

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v9, 0x5a

    if-ne v6, v9, :cond_56

    goto/16 :goto_cb

    :cond_56
    :try_start_56
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    new-array v6, v6, [F

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    :goto_62
    if-ge v10, v9, :cond_b6

    move v12, v10

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_6a
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v12, v3, :cond_9c

    invoke-virtual {v5, v12}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v2, 0x20

    if-eq v3, v2, :cond_93

    if-eq v3, v7, :cond_91

    if-eq v3, v8, :cond_91

    packed-switch v3, :pswitch_data_104

    goto :goto_8f

    :pswitch_80
    if-nez v14, :cond_85

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_95

    :cond_85
    :goto_85
    const/4 v13, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x1

    goto :goto_95

    :pswitch_8a
    if-eq v12, v10, :cond_8f

    if-nez v13, :cond_8f

    goto :goto_85

    :cond_8f
    :goto_8f
    const/4 v13, 0x0

    goto :goto_95

    :cond_91
    const/4 v13, 0x1

    goto :goto_95

    :cond_93
    :pswitch_93
    const/4 v13, 0x0

    const/4 v15, 0x1

    :goto_95
    if-eqz v15, :cond_98

    goto :goto_9c

    :cond_98
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x0

    goto :goto_6a

    :cond_9c
    :goto_9c
    if-ge v10, v12, :cond_ae

    add-int/lit8 v2, v11, 0x1

    invoke-virtual {v5, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    aput v3, v6, v11

    move v11, v2

    goto :goto_ae

    :catch_ac
    move-exception v0

    goto :goto_bd

    :cond_ae
    :goto_ae
    if-eqz v16, :cond_b3

    move v10, v12

    :goto_b1
    const/4 v2, 0x0

    goto :goto_62

    :cond_b3
    add-int/lit8 v10, v12, 0x1

    goto :goto_b1

    :cond_b6
    invoke-static {v6, v11}, Ll0/d;->b([FI)[F

    move-result-object v2
    :try_end_ba
    .catch Ljava/lang/NumberFormatException; {:try_start_56 .. :try_end_ba} :catch_ac

    move-object v3, v2

    const/4 v2, 0x0

    goto :goto_cd

    :goto_bd
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "error in parsing \""

    const-string v3, "\""

    invoke-static {v2, v5, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_cb
    :goto_cb
    new-array v3, v2, [F

    :goto_cd
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    new-instance v2, Ll0/d$a;

    invoke-direct {v2, v5, v3}, Ll0/d$a;-><init>(C[F)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d9
    add-int/lit8 v2, v4, 0x1

    move v5, v4

    move v4, v2

    const/4 v2, 0x0

    goto/16 :goto_a

    :cond_e0
    sub-int/2addr v4, v5

    const/4 v2, 0x1

    if-ne v4, v2, :cond_fa

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v5, v2, :cond_fa

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v2, 0x0

    new-array v3, v2, [F

    new-instance v4, Ll0/d$a;

    invoke-direct {v4, v0, v3}, Ll0/d$a;-><init>(C[F)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fb

    :cond_fa
    const/4 v2, 0x0

    :goto_fb
    new-array v0, v2, [Ll0/d$a;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ll0/d$a;

    return-object v0

    :pswitch_data_104
    .packed-switch 0x2c
        :pswitch_93
        :pswitch_8a
        :pswitch_80
    .end packed-switch
.end method

.method public static d(Ljava/lang/String;)Landroid/graphics/Path;
    .registers 4

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    invoke-static {p0}, Ll0/d;->c(Ljava/lang/String;)[Ll0/d$a;

    move-result-object v1

    :try_start_9
    invoke-static {v1, v0}, Ll0/d$a;->b([Ll0/d$a;Landroid/graphics/Path;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_c} :catch_d

    return-object v0

    :catch_d
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Error in parsing "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static e([Ll0/d$a;)[Ll0/d$a;
    .registers 5

    array-length v0, p0

    new-array v0, v0, [Ll0/d$a;

    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_13

    new-instance v2, Ll0/d$a;

    aget-object v3, p0, v1

    invoke-direct {v2, v3}, Ll0/d$a;-><init>(Ll0/d$a;)V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_13
    return-object v0
.end method

###### Class l0.d.a (l0.d$a)
.class public final Ll0/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:C

.field public final b:[F


# direct methods
.method public constructor <init>(C[F)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Ll0/d$a;->a:C

    iput-object p2, p0, Ll0/d$a;->b:[F

    return-void
.end method

.method public constructor <init>(Ll0/d$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-char v0, p1, Ll0/d$a;->a:C

    iput-char v0, p0, Ll0/d$a;->a:C

    iget-object p1, p1, Ll0/d$a;->b:[F

    array-length v0, p1

    invoke-static {p1, v0}, Ll0/d;->b([FI)[F

    move-result-object p1

    iput-object p1, p0, Ll0/d$a;->b:[F

    return-void
.end method

.method public static a(Landroid/graphics/Path;FFFFFFFZZ)V
    .registers 63

    move/from16 v1, p1

    move/from16 v3, p3

    move/from16 v0, p5

    move/from16 v2, p6

    move/from16 v7, p7

    float-to-double v4, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    float-to-double v12, v1

    mul-double v14, v12, v8

    move/from16 v6, p2

    move-wide/from16 v16, v4

    float-to-double v4, v6

    mul-double v18, v4, v10

    add-double v18, v18, v14

    float-to-double v14, v0

    div-double v18, v18, v14

    neg-float v0, v1

    float-to-double v0, v0

    mul-double v0, v0, v10

    mul-double v20, v4, v8

    add-double v20, v20, v0

    float-to-double v0, v2

    div-double v20, v20, v0

    move-wide/from16 v22, v0

    float-to-double v0, v3

    mul-double v0, v0, v8

    move-wide/from16 v24, v0

    move/from16 v0, p4

    float-to-double v1, v0

    mul-double v26, v1, v10

    add-double v26, v26, v24

    div-double v26, v26, v14

    neg-float v0, v3

    move-wide/from16 v24, v1

    float-to-double v0, v0

    mul-double v0, v0, v10

    mul-double v24, v24, v8

    add-double v24, v24, v0

    div-double v24, v24, v22

    sub-double v0, v18, v26

    sub-double v28, v20, v24

    add-double v30, v18, v26

    const-wide/high16 v32, 0x4000000000000000L    # 2.0

    div-double v30, v30, v32

    add-double v34, v20, v24

    div-double v34, v34, v32

    mul-double v36, v0, v0

    mul-double v38, v28, v28

    move-wide/from16 v40, v0

    add-double v0, v38, v36

    const-string v2, "PathParser"

    const-wide/16 v36, 0x0

    cmpl-double v38, v0, v36

    if-nez v38, :cond_71

    const-string v0, " Points are coincident"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_71
    const-wide/high16 v38, 0x3ff0000000000000L    # 1.0

    div-double v42, v38, v0

    const-wide/high16 v44, 0x3fd0000000000000L    # 0.25

    sub-double v42, v42, v44

    cmpg-double v44, v42, v36

    if-gez v44, :cond_ad

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Points are too far apart "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v4, 0x3ffffff583a53b8eL    # 1.99999

    div-double/2addr v0, v4

    double-to-float v0, v0

    mul-float v5, p5, v0

    mul-float v0, v0, p6

    move/from16 v1, p1

    move/from16 v4, p4

    move/from16 v8, p8

    move/from16 v9, p9

    move v2, v6

    move v6, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v9}, Ll0/d$a;->a(Landroid/graphics/Path;FFFFFFFZZ)V

    return-void

    :cond_ad
    move/from16 v0, p9

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    mul-double v6, v1, v40

    mul-double v1, v1, v28

    move/from16 v3, p8

    if-ne v3, v0, :cond_c0

    sub-double v30, v30, v1

    add-double v34, v34, v6

    goto :goto_c4

    :cond_c0
    add-double v30, v30, v1

    sub-double v34, v34, v6

    :goto_c4
    sub-double v1, v20, v34

    sub-double v6, v18, v30

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    sub-double v6, v24, v34

    move-wide/from16 p1, v1

    sub-double v1, v26, v30

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    sub-double v1, v1, p1

    cmpl-double v6, v1, v36

    if-ltz v6, :cond_de

    const/4 v7, 0x1

    goto :goto_df

    :cond_de
    const/4 v7, 0x0

    :goto_df
    if-eq v0, v7, :cond_ed

    const-wide v18, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v6, :cond_eb

    sub-double v1, v1, v18

    goto :goto_ed

    :cond_eb
    add-double v1, v1, v18

    :cond_ed
    :goto_ed
    mul-double v30, v30, v14

    mul-double v34, v34, v22

    mul-double v6, v30, v8

    mul-double v18, v34, v10

    sub-double v6, v6, v18

    mul-double v30, v30, v10

    mul-double v34, v34, v8

    add-double v34, v34, v30

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    mul-double v10, v1, v8

    const-wide v18, 0x400921fb54442d18L    # Math.PI

    div-double v10, v10, v18

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v0, v10

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v20

    move-wide/from16 v24, v4

    neg-double v3, v14

    mul-double v26, v3, v10

    mul-double v28, v26, v20

    mul-double v30, v22, v16

    mul-double v36, v30, v18

    sub-double v28, v28, v36

    mul-double v3, v3, v16

    mul-double v20, v20, v3

    mul-double v22, v22, v10

    mul-double v18, v18, v22

    add-double v18, v18, v20

    move-wide/from16 p8, v8

    int-to-double v8, v0

    div-double/2addr v1, v8

    move-wide/from16 v8, p1

    const/4 v5, 0x0

    :goto_13f
    if-ge v5, v0, :cond_1d9

    add-double v20, v8, v1

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v36

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v40

    mul-double v42, v14, v10

    mul-double v42, v42, v40

    add-double v42, v42, v6

    mul-double v44, v30, v36

    move/from16 v46, v0

    move-wide/from16 v47, v1

    sub-double v0, v42, v44

    mul-double v42, v14, v16

    mul-double v42, v42, v40

    add-double v42, v42, v34

    mul-double v44, v22, v36

    move-wide/from16 v49, v3

    add-double v2, v44, v42

    mul-double v42, v26, v36

    mul-double v44, v30, v40

    sub-double v42, v42, v44

    mul-double v36, v36, v49

    mul-double v40, v40, v22

    add-double v36, v40, v36

    sub-double v8, v20, v8

    div-double v40, v8, v32

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->tan(D)D

    move-result-wide v40

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v44, 0x4008000000000000L    # 3.0

    mul-double v51, v40, v44

    mul-double v51, v51, v40

    add-double v51, v51, p8

    invoke-static/range {v51 .. v52}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v40

    sub-double v40, v40, v38

    mul-double v40, v40, v8

    div-double v40, v40, v44

    mul-double v28, v28, v40

    add-double v8, v28, v12

    mul-double v18, v18, v40

    add-double v12, v18, v24

    mul-double v18, v40, v42

    move/from16 v24, v5

    sub-double v4, v0, v18

    mul-double v40, v40, v36

    move-wide/from16 v18, v6

    sub-double v6, v2, v40

    move-wide/from16 v28, v10

    const/4 v10, 0x0

    move-object/from16 v11, p0

    invoke-virtual {v11, v10, v10}, Landroid/graphics/Path;->rLineTo(FF)V

    double-to-float v8, v8

    double-to-float v9, v12

    double-to-float v4, v4

    double-to-float v5, v6

    double-to-float v6, v0

    double-to-float v7, v2

    move/from16 p4, v4

    move/from16 p5, v5

    move/from16 p6, v6

    move/from16 p7, v7

    move/from16 p2, v8

    move/from16 p3, v9

    move-object/from16 p1, v11

    invoke-virtual/range {p1 .. p7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-int/lit8 v5, v24, 0x1

    move-wide v12, v0

    move-wide/from16 v24, v2

    move-wide/from16 v6, v18

    move-wide/from16 v8, v20

    move-wide/from16 v10, v28

    move-wide/from16 v18, v36

    move-wide/from16 v28, v42

    move/from16 v0, v46

    move-wide/from16 v1, v47

    move-wide/from16 v3, v49

    goto/16 :goto_13f

    :cond_1d9
    return-void
.end method

.method public static b([Ll0/d$a;Landroid/graphics/Path;)V
    .registers 35
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v11, 0x6

    new-array v12, v11, [F

    array-length v13, v0

    const/4 v15, 0x0

    const/16 v2, 0x6d

    const/4 v8, 0x0

    :goto_c
    if-ge v8, v13, :cond_3a2

    aget-object v9, v0, v8

    iget-char v10, v9, Ll0/d$a;->a:C

    iget-object v3, v9, Ll0/d$a;->b:[F

    aget v4, v12, v15

    const/16 v16, 0x1

    aget v5, v12, v16

    const/16 v17, 0x2

    aget v6, v12, v17

    const/16 v18, 0x3

    aget v7, v12, v18

    const/16 v19, 0x4

    aget v11, v12, v19

    const/16 v20, 0x5

    const/16 v21, 0x0

    aget v15, v12, v20

    sparse-switch v10, :sswitch_data_3a4

    :goto_2f
    const/16 v22, 0x2

    goto :goto_48

    :sswitch_32
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, v11, v15}, Landroid/graphics/Path;->moveTo(FF)V

    move v4, v11

    move v6, v4

    move v5, v15

    move v7, v5

    goto :goto_2f

    :sswitch_3d
    const/16 v22, 0x4

    goto :goto_48

    :sswitch_40
    const/16 v22, 0x1

    goto :goto_48

    :sswitch_43
    const/16 v22, 0x6

    goto :goto_48

    :sswitch_46
    const/16 v22, 0x7

    :goto_48
    move/from16 v23, v11

    move/from16 v24, v15

    move v11, v4

    move v15, v5

    const/4 v4, 0x0

    :goto_4f
    array-length v5, v3

    if-ge v4, v5, :cond_384

    const/16 v5, 0x41

    if-eq v10, v5, :cond_331

    const/16 v5, 0x43

    if-eq v10, v5, :cond_302

    const/16 v14, 0x48

    if-eq v10, v14, :cond_2ef

    const/16 v14, 0x51

    if-eq v10, v14, :cond_2c7

    const/16 v5, 0x56

    if-eq v10, v5, :cond_2b4

    const/16 v5, 0x61

    if-eq v10, v5, :cond_268

    const/16 v5, 0x63

    if-eq v10, v5, :cond_239

    const/16 v5, 0x68

    if-eq v10, v5, :cond_228

    const/16 v5, 0x71

    if-eq v10, v5, :cond_204

    const/16 v14, 0x76

    if-eq v10, v14, :cond_1f4

    const/16 v14, 0x4c

    if-eq v10, v14, :cond_1e0

    const/16 v14, 0x4d

    if-eq v10, v14, :cond_1c6

    const/16 v14, 0x73

    const/16 v5, 0x53

    const/high16 v31, 0x40000000    # 2.0f

    if-eq v10, v5, :cond_186

    const/16 v5, 0x54

    if-eq v10, v5, :cond_158

    const/16 v5, 0x6c

    if-eq v10, v5, :cond_142

    const/16 v5, 0x6d

    if-eq v10, v5, :cond_122

    if-eq v10, v14, :cond_d9

    const/16 v5, 0x74

    if-eq v10, v5, :cond_a9

    move-object/from16 v25, v3

    move/from16 v30, v4

    move-object v0, v9

    move v2, v11

    :goto_a2
    move v3, v15

    const/16 v32, 0x6d

    :goto_a5
    move v15, v8

    :goto_a6
    move v11, v10

    goto/16 :goto_374

    :cond_a9
    const/16 v14, 0x71

    if-eq v2, v14, :cond_bb

    if-eq v2, v5, :cond_bb

    const/16 v5, 0x51

    if-eq v2, v5, :cond_bb

    const/16 v5, 0x54

    if-ne v2, v5, :cond_b8

    goto :goto_bb

    :cond_b8
    const/4 v2, 0x0

    const/4 v14, 0x0

    goto :goto_bf

    :cond_bb
    :goto_bb
    sub-float v14, v11, v6

    sub-float v2, v15, v7

    :goto_bf
    aget v5, v3, v4

    add-int/lit8 v6, v4, 0x1

    aget v7, v3, v6

    invoke-virtual {v1, v14, v2, v5, v7}, Landroid/graphics/Path;->rQuadTo(FFFF)V

    add-float/2addr v14, v11

    add-float/2addr v2, v15

    aget v5, v3, v4

    add-float/2addr v11, v5

    aget v5, v3, v6

    add-float/2addr v15, v5

    move v7, v2

    move-object/from16 v25, v3

    move/from16 v30, v4

    move-object v0, v9

    move v2, v11

    move v6, v14

    goto :goto_a2

    :cond_d9
    const/16 v5, 0x63

    if-eq v2, v5, :cond_ec

    if-eq v2, v14, :cond_ec

    const/16 v5, 0x43

    if-eq v2, v5, :cond_ec

    const/16 v5, 0x53

    if-ne v2, v5, :cond_e8

    goto :goto_ec

    :cond_e8
    const/4 v2, 0x0

    const/4 v14, 0x0

    :goto_ea
    move v5, v4

    goto :goto_f4

    :cond_ec
    :goto_ec
    sub-float v14, v11, v6

    sub-float v2, v15, v7

    move v5, v14

    move v14, v2

    move v2, v5

    goto :goto_ea

    :goto_f4
    aget v4, v3, v5

    add-int/lit8 v26, v5, 0x1

    move v6, v5

    aget v5, v3, v26

    add-int/lit8 v27, v6, 0x2

    move v7, v6

    aget v6, v3, v27

    add-int/lit8 v28, v7, 0x3

    move/from16 v29, v7

    aget v7, v3, v28

    move-object/from16 v25, v3

    move v3, v14

    move/from16 v30, v29

    const/16 v32, 0x6d

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->rCubicTo(FFFFFF)V

    aget v2, v25, v30

    add-float/2addr v2, v11

    aget v3, v25, v26

    add-float/2addr v3, v15

    aget v4, v25, v27

    add-float/2addr v11, v4

    aget v4, v25, v28

    :goto_11b
    add-float/2addr v15, v4

    move v6, v2

    move v7, v3

    :goto_11e
    move-object v0, v9

    move v2, v11

    move v3, v15

    goto :goto_a5

    :cond_122
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-float/2addr v11, v2

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    add-float/2addr v15, v3

    if-lez v30, :cond_136

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->rLineTo(FF)V

    goto :goto_11e

    :cond_136
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->rMoveTo(FF)V

    move-object v0, v9

    move v2, v11

    move/from16 v23, v2

    move v3, v15

    move/from16 v24, v3

    goto/16 :goto_a5

    :cond_142
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->rLineTo(FF)V

    aget v2, v25, v30

    add-float/2addr v11, v2

    aget v2, v25, v4

    :goto_156
    add-float/2addr v15, v2

    goto :goto_11e

    :cond_158
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v14, 0x71

    const/16 v32, 0x6d

    if-eq v2, v14, :cond_16e

    const/16 v5, 0x74

    if-eq v2, v5, :cond_16e

    const/16 v5, 0x51

    if-eq v2, v5, :cond_16e

    const/16 v5, 0x54

    if-ne v2, v5, :cond_174

    :cond_16e
    mul-float v11, v11, v31

    sub-float/2addr v11, v6

    mul-float v15, v15, v31

    sub-float/2addr v15, v7

    :cond_174
    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    invoke-virtual {v1, v11, v15, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    aget v2, v25, v30

    aget v3, v25, v4

    move-object v0, v9

    move v6, v11

    move v7, v15

    goto/16 :goto_a5

    :cond_186
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v5, 0x63

    const/16 v32, 0x6d

    if-eq v2, v5, :cond_19e

    if-eq v2, v14, :cond_19e

    const/16 v5, 0x43

    if-eq v2, v5, :cond_19e

    const/16 v5, 0x53

    if-ne v2, v5, :cond_19b

    goto :goto_19e

    :cond_19b
    :goto_19b
    move v2, v11

    move v3, v15

    goto :goto_1a5

    :cond_19e
    :goto_19e
    mul-float v11, v11, v31

    sub-float/2addr v11, v6

    mul-float v15, v15, v31

    sub-float/2addr v15, v7

    goto :goto_19b

    :goto_1a5
    aget v4, v25, v30

    add-int/lit8 v11, v30, 0x1

    aget v5, v25, v11

    add-int/lit8 v14, v30, 0x2

    aget v6, v25, v14

    add-int/lit8 v15, v30, 0x3

    aget v7, v25, v15

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    aget v2, v25, v30

    aget v3, v25, v11

    aget v4, v25, v14

    aget v5, v25, v15

    move v6, v2

    move v7, v3

    move v2, v4

    move v3, v5

    :goto_1c2
    move v15, v8

    move-object v0, v9

    goto/16 :goto_a6

    :cond_1c6
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    if-lez v30, :cond_1d8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1c2

    :cond_1d8
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    move/from16 v23, v2

    move/from16 v24, v3

    goto :goto_1c2

    :cond_1e0
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    aget v2, v25, v30

    aget v3, v25, v4

    goto :goto_1c2

    :cond_1f4
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    aget v2, v25, v30

    goto/16 :goto_156

    :cond_204
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    add-int/lit8 v5, v30, 0x2

    aget v6, v25, v5

    add-int/lit8 v7, v30, 0x3

    aget v14, v25, v7

    invoke-virtual {v1, v2, v3, v6, v14}, Landroid/graphics/Path;->rQuadTo(FFFF)V

    aget v2, v25, v30

    add-float/2addr v2, v11

    aget v3, v25, v4

    add-float/2addr v3, v15

    aget v4, v25, v5

    add-float/2addr v11, v4

    aget v4, v25, v7

    goto/16 :goto_11b

    :cond_228
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->rLineTo(FF)V

    aget v2, v25, v30

    add-float/2addr v11, v2

    goto/16 :goto_11e

    :cond_239
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    add-int/lit8 v14, v30, 0x2

    aget v4, v25, v14

    add-int/lit8 v26, v30, 0x3

    aget v5, v25, v26

    add-int/lit8 v27, v30, 0x4

    aget v6, v25, v27

    add-int/lit8 v28, v30, 0x5

    aget v7, v25, v28

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->rCubicTo(FFFFFF)V

    aget v1, v25, v14

    add-float/2addr v1, v11

    aget v2, v25, v26

    add-float/2addr v2, v15

    aget v3, v25, v27

    add-float/2addr v11, v3

    aget v3, v25, v28

    add-float/2addr v15, v3

    move v6, v1

    move v7, v2

    goto/16 :goto_11e

    :cond_268
    move-object/from16 v25, v3

    move/from16 v30, v4

    const/16 v32, 0x6d

    add-int/lit8 v14, v30, 0x5

    aget v1, v25, v14

    add-float v4, v1, v11

    add-int/lit8 v27, v30, 0x6

    aget v1, v25, v27

    add-float v5, v1, v15

    aget v6, v25, v30

    add-int/lit8 v1, v30, 0x1

    aget v7, v25, v1

    add-int/lit8 v1, v30, 0x2

    aget v1, v25, v1

    add-int/lit8 v2, v30, 0x3

    aget v2, v25, v2

    const/16 v26, 0x0

    cmpl-float v2, v2, v26

    if-eqz v2, :cond_291

    move-object v2, v9

    const/4 v9, 0x1

    goto :goto_293

    :cond_291
    move-object v2, v9

    const/4 v9, 0x0

    :goto_293
    add-int/lit8 v3, v30, 0x4

    aget v3, v25, v3

    cmpl-float v3, v3, v26

    move-object v0, v2

    move v2, v11

    move v11, v10

    if-eqz v3, :cond_2a5

    const/4 v10, 0x1

    :goto_29f
    move v3, v15

    move v15, v8

    move v8, v1

    move-object/from16 v1, p1

    goto :goto_2a7

    :cond_2a5
    const/4 v10, 0x0

    goto :goto_29f

    :goto_2a7
    invoke-static/range {v1 .. v10}, Ll0/d$a;->a(Landroid/graphics/Path;FFFFFFFZZ)V

    aget v4, v25, v14

    add-float/2addr v2, v4

    aget v4, v25, v27

    add-float/2addr v3, v4

    move v6, v2

    move v7, v3

    goto/16 :goto_374

    :cond_2b4
    move-object/from16 v25, v3

    move/from16 v30, v4

    move v15, v8

    move-object v0, v9

    move v2, v11

    const/16 v32, 0x6d

    move v11, v10

    aget v3, v25, v30

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    aget v3, v25, v30

    goto/16 :goto_374

    :cond_2c7
    move-object/from16 v25, v3

    move/from16 v30, v4

    move v15, v8

    move-object v0, v9

    move v11, v10

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    add-int/lit8 v5, v30, 0x2

    aget v6, v25, v5

    add-int/lit8 v7, v30, 0x3

    aget v8, v25, v7

    invoke-virtual {v1, v2, v3, v6, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    aget v2, v25, v30

    aget v3, v25, v4

    aget v4, v25, v5

    aget v5, v25, v7

    move v6, v2

    move v7, v3

    move v2, v4

    move v3, v5

    goto/16 :goto_374

    :cond_2ef
    move-object/from16 v25, v3

    move/from16 v30, v4

    move-object v0, v9

    move v11, v10

    move v3, v15

    const/16 v32, 0x6d

    move v15, v8

    aget v2, v25, v30

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    aget v2, v25, v30

    goto/16 :goto_374

    :cond_302
    move-object/from16 v25, v3

    move/from16 v30, v4

    move v15, v8

    move-object v0, v9

    move v11, v10

    const/16 v32, 0x6d

    aget v2, v25, v30

    add-int/lit8 v4, v30, 0x1

    aget v3, v25, v4

    add-int/lit8 v8, v30, 0x2

    aget v4, v25, v8

    add-int/lit8 v9, v30, 0x3

    aget v5, v25, v9

    add-int/lit8 v10, v30, 0x4

    aget v6, v25, v10

    add-int/lit8 v14, v30, 0x5

    aget v7, v25, v14

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    aget v1, v25, v10

    aget v2, v25, v14

    aget v3, v25, v8

    aget v4, v25, v9

    move v6, v3

    move v7, v4

    move v3, v2

    move v2, v1

    goto :goto_374

    :cond_331
    move-object/from16 v25, v3

    move/from16 v30, v4

    move-object v0, v9

    move v2, v11

    move v3, v15

    const/16 v32, 0x6d

    move v15, v8

    move v11, v10

    add-int/lit8 v14, v30, 0x5

    aget v4, v25, v14

    add-int/lit8 v27, v30, 0x6

    aget v5, v25, v27

    aget v6, v25, v30

    add-int/lit8 v1, v30, 0x1

    aget v7, v25, v1

    add-int/lit8 v1, v30, 0x2

    aget v8, v25, v1

    add-int/lit8 v1, v30, 0x3

    aget v1, v25, v1

    const/16 v26, 0x0

    cmpl-float v1, v1, v26

    if-eqz v1, :cond_35a

    const/4 v9, 0x1

    goto :goto_35b

    :cond_35a
    const/4 v9, 0x0

    :goto_35b
    add-int/lit8 v1, v30, 0x4

    aget v1, v25, v1

    cmpl-float v1, v1, v26

    if-eqz v1, :cond_367

    const/4 v10, 0x1

    :goto_364
    move-object/from16 v1, p1

    goto :goto_369

    :cond_367
    const/4 v10, 0x0

    goto :goto_364

    :goto_369
    invoke-static/range {v1 .. v10}, Ll0/d$a;->a(Landroid/graphics/Path;FFFFFFFZZ)V

    aget v1, v25, v14

    aget v2, v25, v27

    move v6, v1

    move v3, v2

    move v7, v3

    move v2, v6

    :goto_374
    add-int v4, v30, v22

    move-object/from16 v1, p1

    move-object v9, v0

    move v10, v11

    move v8, v15

    move-object/from16 v0, p0

    move v11, v2

    move v15, v3

    move v2, v10

    move-object/from16 v3, v25

    goto/16 :goto_4f

    :cond_384
    move-object v0, v9

    move v2, v11

    move v3, v15

    const/16 v32, 0x6d

    move v15, v8

    aput v2, v12, v21

    aput v3, v12, v16

    aput v6, v12, v17

    aput v7, v12, v18

    aput v23, v12, v19

    aput v24, v12, v20

    iget-char v2, v0, Ll0/d$a;->a:C

    add-int/lit8 v8, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v11, 0x6

    const/4 v15, 0x0

    goto/16 :goto_c

    :cond_3a2
    return-void

    nop

    :sswitch_data_3a4
    .sparse-switch
        0x41 -> :sswitch_46
        0x43 -> :sswitch_43
        0x48 -> :sswitch_40
        0x51 -> :sswitch_3d
        0x53 -> :sswitch_3d
        0x56 -> :sswitch_40
        0x5a -> :sswitch_32
        0x61 -> :sswitch_46
        0x63 -> :sswitch_43
        0x68 -> :sswitch_40
        0x71 -> :sswitch_3d
        0x73 -> :sswitch_3d
        0x76 -> :sswitch_40
        0x7a -> :sswitch_32
    .end sparse-switch
.end method
