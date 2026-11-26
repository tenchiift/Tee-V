###### Class e4.u (e4.u)
.class public final Le4/u;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Ljava/util/List;Z)[I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    move-object/from16 v0, p1

    invoke-static/range {p0 .. p0}, Lb5/r;->i(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v1

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v7, 0x0

    const v8, 0x7fffffff

    :goto_17
    if-ge v7, v4, :cond_181

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le4/q;

    invoke-interface {v10}, Le4/q;->getFormat()Le4/o;

    move-result-object v10

    if-eqz p2, :cond_35

    iget v11, v10, Le4/o;->d:I

    const/16 v12, 0x500

    if-ge v11, v12, :cond_31

    iget v11, v10, Le4/o;->e:I

    const/16 v12, 0x2d0

    if-lt v11, v12, :cond_35

    :cond_31
    const/4 v5, 0x0

    :goto_32
    const/4 v9, 0x0

    goto/16 :goto_121

    :cond_35
    iget v11, v10, Le4/o;->d:I

    iget v12, v10, Le4/o;->e:I

    if-lez v11, :cond_11f

    if-lez v12, :cond_11f

    sget v13, Lb5/r;->a:I

    const-string v14, "video/avc"

    const/16 v15, 0x15

    if-lt v13, v15, :cond_a8

    iget-object v6, v10, Le4/o;->i:Ljava/lang/String;

    invoke-static {v6}, Lb5/i;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "video/x-unknown"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_54

    goto :goto_55

    :cond_54
    move-object v14, v6

    :goto_55
    iget v6, v10, Le4/o;->f:F

    const/4 v9, 0x0

    const/16 v17, 0x0

    cmpl-float v9, v6, v9

    if-lez v9, :cond_84

    float-to-double v5, v6

    sget-object v18, Lc4/x;->a:Lc4/e;

    if-lt v13, v15, :cond_65

    const/4 v13, 0x1

    goto :goto_66

    :cond_65
    const/4 v13, 0x0

    :goto_66
    invoke-static {v13}, La1/h;->f(Z)V

    const/4 v9, 0x0

    invoke-static {v14, v9}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object v13

    if-nez v13, :cond_73

    :goto_70
    move-object/from16 v13, v17

    goto :goto_7a

    :cond_73
    iget-object v13, v13, Lc4/e;->b:Landroid/media/MediaCodecInfo$CodecCapabilities;

    invoke-virtual {v13}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v17

    goto :goto_70

    :goto_7a
    if-eqz v13, :cond_31

    invoke-virtual {v13, v11, v12, v5, v6}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v5

    if-eqz v5, :cond_31

    :goto_82
    const/4 v5, 0x1

    goto :goto_32

    :cond_84
    sget-object v5, Lc4/x;->a:Lc4/e;

    if-lt v13, v15, :cond_8a

    const/4 v5, 0x1

    goto :goto_8b

    :cond_8a
    const/4 v5, 0x0

    :goto_8b
    invoke-static {v5}, La1/h;->f(Z)V

    const/4 v9, 0x0

    invoke-static {v14, v9}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object v5

    if-nez v5, :cond_98

    :goto_95
    move-object/from16 v5, v17

    goto :goto_9f

    :cond_98
    iget-object v5, v5, Lc4/e;->b:Landroid/media/MediaCodecInfo$CodecCapabilities;

    invoke-virtual {v5}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v17

    goto :goto_95

    :goto_9f
    if-eqz v5, :cond_31

    invoke-virtual {v5, v11, v12}, Landroid/media/MediaCodecInfo$VideoCapabilities;->isSizeSupported(II)Z

    move-result v5

    if-eqz v5, :cond_31

    goto :goto_82

    :cond_a8
    mul-int v11, v11, v12

    sget v5, Lc4/x;->c:I

    const/4 v6, -0x1

    const/4 v9, 0x0

    if-ne v5, v6, :cond_119

    invoke-static {v14, v9}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object v5

    if-eqz v5, :cond_116

    iget-object v5, v5, Lc4/e;->b:Landroid/media/MediaCodecInfo$CodecCapabilities;

    iget-object v5, v5, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length v12, v5

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_bd
    if-ge v13, v12, :cond_10e

    aget-object v15, v5, v13

    iget v15, v15, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    const/16 v17, 0x6300

    const/4 v6, 0x1

    if-eq v15, v6, :cond_104

    const/4 v6, 0x2

    if-eq v15, v6, :cond_104

    const v17, 0x65400

    const/high16 v6, 0x200000

    const v19, 0x18c00

    sparse-switch v15, :sswitch_data_1d2

    const/4 v6, -0x1

    goto :goto_106

    :sswitch_d8
    const/high16 v17, 0x900000

    const/high16 v6, 0x900000

    goto :goto_106

    :sswitch_dd
    const v17, 0x564000

    const v6, 0x564000

    goto :goto_106

    :sswitch_e4
    const/high16 v17, 0x220000

    const/high16 v6, 0x220000

    goto :goto_106

    :sswitch_e9
    const/high16 v17, 0x140000

    const/high16 v6, 0x140000

    goto :goto_106

    :sswitch_ee
    const v17, 0xe1000

    const v6, 0xe1000

    goto :goto_106

    :sswitch_f5
    const v6, 0x65400

    goto :goto_106

    :sswitch_f9
    const v17, 0x31800

    const v6, 0x31800

    goto :goto_106

    :sswitch_100
    const v6, 0x18c00

    goto :goto_106

    :cond_104
    const/16 v6, 0x6300

    :goto_106
    :sswitch_106
    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    add-int/lit8 v13, v13, 0x1

    const/4 v6, -0x1

    goto :goto_bd

    :cond_10e
    const v5, 0x2a300

    invoke-static {v14, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_117

    :cond_116
    const/4 v5, 0x0

    :goto_117
    sput v5, Lc4/x;->c:I

    :cond_119
    sget v5, Lc4/x;->c:I

    if-le v11, v5, :cond_120

    const/4 v5, 0x0

    goto :goto_121

    :cond_11f
    const/4 v9, 0x0

    :cond_120
    const/4 v5, 0x1

    :goto_121
    iget v6, v10, Le4/o;->e:I

    iget v10, v10, Le4/o;->d:I

    if-eqz v5, :cond_17d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-lez v10, :cond_17d

    if-lez v6, :cond_17d

    if-lez v2, :cond_17d

    if-lez v1, :cond_17d

    if-le v10, v6, :cond_13a

    const/4 v5, 0x1

    goto :goto_13b

    :cond_13a
    const/4 v5, 0x0

    :goto_13b
    if-le v2, v1, :cond_13f

    const/4 v11, 0x1

    goto :goto_140

    :cond_13f
    const/4 v11, 0x0

    :goto_140
    if-eq v5, v11, :cond_145

    move v11, v1

    move v5, v2

    goto :goto_147

    :cond_145
    move v5, v1

    move v11, v2

    :goto_147
    mul-int v12, v10, v5

    mul-int v13, v6, v11

    if-lt v12, v13, :cond_159

    new-instance v5, Landroid/graphics/Point;

    add-int/2addr v13, v10

    const/16 v16, 0x1

    add-int/lit8 v13, v13, -0x1

    div-int/2addr v13, v10

    invoke-direct {v5, v11, v13}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_165

    :cond_159
    const/16 v16, 0x1

    new-instance v11, Landroid/graphics/Point;

    add-int/2addr v12, v6

    add-int/lit8 v12, v12, -0x1

    div-int/2addr v12, v6

    invoke-direct {v11, v12, v5}, Landroid/graphics/Point;-><init>(II)V

    move-object v5, v11

    :goto_165
    mul-int v11, v10, v6

    iget v12, v5, Landroid/graphics/Point;->x:I

    int-to-float v12, v12

    const v13, 0x3f7ae148    # 0.98f

    mul-float v12, v12, v13

    float-to-int v12, v12

    if-lt v10, v12, :cond_17d

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    mul-float v5, v5, v13

    float-to-int v5, v5

    if-lt v6, v5, :cond_17d

    if-ge v11, v8, :cond_17d

    move v8, v11

    :cond_17d
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_17

    :cond_181
    const v5, 0x7fffffff

    const/4 v9, 0x0

    if-eq v8, v5, :cond_1b7

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v16, 0x1

    add-int/lit8 v1, v1, -0x1

    :goto_18f
    if-ltz v1, :cond_1b7

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le4/q;

    invoke-interface {v2}, Le4/q;->getFormat()Le4/o;

    move-result-object v2

    iget v4, v2, Le4/o;->d:I

    if-lez v4, :cond_1b4

    iget v2, v2, Le4/o;->e:I

    if-lez v2, :cond_1b4

    mul-int v4, v4, v2

    if-le v4, v8, :cond_1b4

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_1b4
    add-int/lit8 v1, v1, -0x1

    goto :goto_18f

    :cond_1b7
    sget v0, Lb5/r;->a:I

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [I

    const/4 v5, 0x0

    :goto_1c0
    if-ge v5, v0, :cond_1d1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1c0

    :cond_1d1
    return-object v1

    :sswitch_data_1d2
    .sparse-switch
        0x8 -> :sswitch_100
        0x10 -> :sswitch_100
        0x20 -> :sswitch_100
        0x40 -> :sswitch_f9
        0x80 -> :sswitch_f5
        0x100 -> :sswitch_f5
        0x200 -> :sswitch_ee
        0x400 -> :sswitch_e9
        0x800 -> :sswitch_106
        0x1000 -> :sswitch_106
        0x2000 -> :sswitch_e4
        0x4000 -> :sswitch_dd
        0x8000 -> :sswitch_d8
    .end sparse-switch
.end method
