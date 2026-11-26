###### Class o3.d (o3.d)
.class public final Lo3/d;
.super Ljava/lang/Object;


# static fields
.field public static final b:[F

.field public static final c:[F


# instance fields
.field public a:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x27

    new-array v1, v0, [F

    fill-array-data v1, :array_12

    sput-object v1, Lo3/d;->b:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_64

    sput-object v0, Lo3/d;->c:[F

    return-void

    nop

    :array_12
    .array-data 4
        0x3f800000    # 1.0f
        0x41200000    # 10.0f
        0x42c80000    # 100.0f
        0x447a0000    # 1000.0f
        0x461c4000    # 10000.0f
        0x47c35000    # 100000.0f
        0x49742400    # 1000000.0f
        0x4b189680    # 1.0E7f
        0x4cbebc20    # 1.0E8f
        0x4e6e6b28    # 1.0E9f
        0x501502f9    # 1.0E10f
        0x51ba43b7    # 1.0E11f
        0x5368d4a5    # 1.0E12f
        0x551184e7    # 1.0E13f
        0x56b5e621    # 1.0E14f
        0x58635fa9    # 1.0E15f
        0x5a0e1bca    # 1.0E16f
        0x5bb1a2bc    # 1.0E17f
        0x5d5e0b6b    # 1.0E18f
        0x5f0ac723    # 1.0E19f
        0x60ad78ec    # 1.0E20f
        0x6258d727    # 1.0E21f
        0x64078678    # 1.0E22f
        0x65a96816    # 1.0E23f
        0x6753c21c    # 1.0E24f
        0x69045951    # 1.0E25f
        0x6aa56fa6    # 1.0E26f
        0x6c4ecb8f    # 1.0E27f
        0x6e013f39    # 1.0E28f
        0x6fa18f08    # 1.0E29f
        0x7149f2ca    # 1.0E30f
        0x72fc6f7c    # 1.0E31f
        0x749dc5ae    # 1.0E32f
        0x76453719    # 1.0E33f
        0x77f684df    # 1.0E34f
        0x799a130c    # 1.0E35f
        0x7b4097ce    # 1.0E36f
        0x7cf0bdc2    # 1.0E37f
        0x7e967699    # 1.0E38f
    .end array-data

    :array_64
    .array-data 4
        0x3f800000    # 1.0f
        0x3dcccccd    # 0.1f
        0x3c23d70a    # 0.01f
        0x3a83126f    # 0.001f
        0x38d1b717    # 1.0E-4f
        0x3727c5ac    # 1.0E-5f
        0x358637bd    # 1.0E-6f
        0x33d6bf95    # 1.0E-7f
        0x322bcc77    # 1.0E-8f
        0x3089705f    # 1.0E-9f
        0x2edbe6ff    # 1.0E-10f
        0x2d2febff    # 1.0E-11f
        0x2b8cbccc    # 1.0E-12f
        0x29e12e13    # 1.0E-13f
        0x283424dc    # 1.0E-14f
        0x26901d7d    # 1.0E-15f
        0x24e69595    # 1.0E-16f
        0x233877aa    # 1.0E-17f
        0x219392ef    # 1.0E-18f
        0x1fec1e4a    # 1.0E-19f
        0x1e3ce508    # 1.0E-20f
        0x1c971da0    # 1.0E-21f
        0x1af1c901    # 1.0E-22f
        0x19416d9a    # 1.0E-23f
        0x179abe15    # 1.0E-24f
        0x15f79688    # 1.0E-25f
        0x14461206    # 1.0E-26f
        0x129e74d2    # 1.0E-27f
        0x10fd87b6    # 1.0E-28f
        0xf4ad2f8    # 1.0E-29f
        0xda24260    # 1.0E-30f
        0xc01ceb3    # 1.0E-31f
        0xa4fb11f    # 1.0E-32f
        0x8a6274c    # 1.0E-33f
        0x704ec3d    # 1.0E-34f
        0x554ad2e    # 1.0E-35f
        0x3aa2425    # 1.0E-36f
        0x2081cea    # 1.0E-37f
        0x6ce3ee    # 1.0E-38f
    .end array-data
.end method


# virtual methods
.method public final a(IILjava/lang/String;)F
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    iput v1, v0, Lo3/d;->a:I

    const/high16 v4, 0x7fc00000    # Float.NaN

    if-lt v1, v2, :cond_f

    return v4

    :cond_f
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x2d

    const/16 v6, 0x2b

    const/4 v7, 0x1

    if-eq v1, v6, :cond_20

    if-eq v1, v5, :cond_1e

    const/4 v1, 0x0

    goto :goto_26

    :cond_1e
    const/4 v1, 0x1

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    :goto_21
    iget v9, v0, Lo3/d;->a:I

    add-int/2addr v9, v7

    iput v9, v0, Lo3/d;->a:I

    :goto_26
    iget v9, v0, Lo3/d;->a:I

    const/16 p1, 0x1

    const-wide/16 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x7fc00000    # Float.NaN

    :goto_34
    iget v4, v0, Lo3/d;->a:I

    const-wide/16 v18, 0x0

    const/16 v10, 0x39

    const/16 v11, 0x30

    const-wide v20, 0xcccccccccccccccL

    if-ge v4, v2, :cond_8b

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v11, :cond_51

    if-nez v12, :cond_4e

    add-int/lit8 v14, v14, 0x1

    goto :goto_84

    :cond_4e
    add-int/lit8 v13, v13, 0x1

    goto :goto_84

    :cond_51
    const/16 v11, 0x31

    if-lt v4, v11, :cond_78

    if-gt v4, v10, :cond_78

    add-int/2addr v12, v13

    :goto_58
    const-wide/16 v10, 0xa

    if-lez v13, :cond_66

    cmp-long v22, v7, v20

    if-lez v22, :cond_61

    return v17

    :cond_61
    mul-long v7, v7, v10

    add-int/lit8 v13, v13, -0x1

    goto :goto_58

    :cond_66
    cmp-long v22, v7, v20

    if-lez v22, :cond_6b

    return v17

    :cond_6b
    mul-long v7, v7, v10

    add-int/lit8 v4, v4, -0x30

    int-to-long v10, v4

    add-long/2addr v7, v10

    add-int/lit8 v12, v12, 0x1

    cmp-long v4, v7, v18

    if-gez v4, :cond_84

    return v17

    :cond_78
    const/16 v11, 0x2e

    if-ne v4, v11, :cond_8b

    if-eqz v15, :cond_7f

    goto :goto_8b

    :cond_7f
    iget v4, v0, Lo3/d;->a:I

    sub-int v16, v4, v9

    const/4 v15, 0x1

    :cond_84
    :goto_84
    iget v4, v0, Lo3/d;->a:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lo3/d;->a:I

    goto :goto_34

    :cond_8b
    :goto_8b
    if-eqz v15, :cond_94

    iget v4, v0, Lo3/d;->a:I

    add-int/lit8 v9, v16, 0x1

    if-ne v4, v9, :cond_94

    return v17

    :cond_94
    if-nez v12, :cond_9a

    if-nez v14, :cond_99

    return v17

    :cond_99
    const/4 v12, 0x1

    :cond_9a
    if-eqz v15, :cond_a0

    sub-int v16, v16, v14

    sub-int v13, v16, v12

    :cond_a0
    iget v4, v0, Lo3/d;->a:I

    if-ge v4, v2, :cond_109

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v9, 0x45

    if-eq v4, v9, :cond_b0

    const/16 v9, 0x65

    if-ne v4, v9, :cond_109

    :cond_b0
    iget v4, v0, Lo3/d;->a:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lo3/d;->a:I

    if-ne v4, v2, :cond_b9

    return v17

    :cond_b9
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v6, :cond_d2

    if-eq v4, v5, :cond_d0

    packed-switch v4, :pswitch_data_13e

    iget v4, v0, Lo3/d;->a:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v0, Lo3/d;->a:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_da

    :pswitch_cd
    const/4 v4, 0x0

    :goto_ce
    const/4 v5, 0x0

    goto :goto_da

    :cond_d0
    const/4 v4, 0x1

    goto :goto_d3

    :cond_d2
    const/4 v4, 0x0

    :goto_d3
    iget v5, v0, Lo3/d;->a:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lo3/d;->a:I

    goto :goto_ce

    :goto_da
    if-nez v5, :cond_109

    iget v5, v0, Lo3/d;->a:I

    const/4 v6, 0x0

    :goto_df
    iget v9, v0, Lo3/d;->a:I

    if-ge v9, v2, :cond_ff

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v11, 0x30

    if-lt v9, v11, :cond_ff

    if-gt v9, v10, :cond_ff

    int-to-long v14, v6

    cmp-long v16, v14, v20

    if-lez v16, :cond_f3

    return v17

    :cond_f3
    mul-int/lit8 v6, v6, 0xa

    add-int/lit8 v9, v9, -0x30

    add-int/2addr v6, v9

    iget v9, v0, Lo3/d;->a:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lo3/d;->a:I

    goto :goto_df

    :cond_ff
    iget v2, v0, Lo3/d;->a:I

    if-ne v2, v5, :cond_104

    return v17

    :cond_104
    if-eqz v4, :cond_108

    sub-int/2addr v13, v6

    goto :goto_109

    :cond_108
    add-int/2addr v13, v6

    :cond_109
    :goto_109
    add-int/2addr v12, v13

    const/16 v2, 0x27

    if-gt v12, v2, :cond_13d

    const/16 v2, -0x2c

    if-ge v12, v2, :cond_113

    goto :goto_13d

    :cond_113
    long-to-float v2, v7

    cmp-long v3, v7, v18

    if-eqz v3, :cond_138

    if-lez v13, :cond_121

    sget-object v3, Lo3/d;->b:[F

    aget v3, v3, v13

    :goto_11e
    mul-float v2, v2, v3

    goto :goto_138

    :cond_121
    if-gez v13, :cond_138

    const/16 v3, -0x26

    if-ge v13, v3, :cond_132

    float-to-double v2, v2

    const-wide v4, 0x3bc79ca10c924223L    # 1.0E-20

    mul-double v2, v2, v4

    double-to-float v2, v2

    add-int/lit8 v13, v13, 0x14

    :cond_132
    sget-object v3, Lo3/d;->c:[F

    neg-int v4, v13

    aget v3, v3, v4

    goto :goto_11e

    :cond_138
    :goto_138
    if-eqz v1, :cond_13c

    neg-float v1, v2

    return v1

    :cond_13c
    return v2

    :cond_13d
    :goto_13d
    return v17

    :pswitch_data_13e
    .packed-switch 0x30
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
        :pswitch_cd
    .end packed-switch
.end method
