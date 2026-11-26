###### Class xc.k (xc.k)
.class public Lxc/k;
.super Lxc/j;


# direct methods
.method public static final k(Ljava/lang/String;)Z
    .registers 20

    move-object/from16 v0, p0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    const/16 v5, 0x20

    if-gt v4, v1, :cond_17

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v5, :cond_17

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_17
    if-le v4, v1, :cond_1a

    return v3

    :cond_1a
    :goto_1a
    if-le v1, v4, :cond_25

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v5, :cond_25

    add-int/lit8 v1, v1, -0x1

    goto :goto_1a

    :cond_25
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2d

    const/16 v8, 0x2b

    if-eq v6, v8, :cond_35

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v7, :cond_37

    :cond_35
    add-int/lit8 v4, v4, 0x1

    :cond_37
    if-le v4, v1, :cond_3a

    return v3

    :cond_3a
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v9, 0x2e

    const/16 v10, 0xa

    const/16 v11, 0x30

    const v12, 0xffff

    const/4 v13, -0x1

    if-ne v6, v11, :cond_c2

    add-int/lit8 v6, v4, 0x1

    if-le v6, v1, :cond_4f

    return v2

    :cond_4f
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    or-int/2addr v6, v5

    const/16 v14, 0x78

    if-ne v6, v14, :cond_c2

    add-int/lit8 v4, v4, 0x2

    move v6, v4

    :goto_5b
    const/4 v14, 0x6

    if-gt v6, v1, :cond_76

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v15

    add-int/lit8 v16, v15, -0x30

    const/16 v17, 0x1

    and-int v2, v16, v12

    if-ge v2, v10, :cond_6b

    goto :goto_72

    :cond_6b
    or-int/lit8 v2, v15, 0x20

    add-int/lit8 v2, v2, -0x61

    and-int/2addr v2, v12

    if-ge v2, v14, :cond_78

    :goto_72
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x1

    goto :goto_5b

    :cond_76
    const/16 v17, 0x1

    :cond_78
    if-eq v4, v6, :cond_7c

    const/4 v2, 0x1

    goto :goto_7d

    :cond_7c
    const/4 v2, 0x0

    :goto_7d
    if-le v6, v1, :cond_83

    const/4 v4, -0x1

    const/16 v18, 0x20

    goto :goto_ba

    :cond_83
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v9, :cond_b0

    add-int/lit8 v6, v6, 0x1

    move v4, v6

    :goto_8c
    if-gt v4, v1, :cond_a7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v15

    add-int/lit8 v16, v15, -0x30

    const/16 v18, 0x20

    and-int v5, v16, v12

    if-ge v5, v10, :cond_9b

    goto :goto_a2

    :cond_9b
    or-int/lit8 v5, v15, 0x20

    add-int/lit8 v5, v5, -0x61

    and-int/2addr v5, v12

    if-ge v5, v14, :cond_a9

    :goto_a2
    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x20

    goto :goto_8c

    :cond_a7
    const/16 v18, 0x20

    :cond_a9
    if-eq v6, v4, :cond_ad

    const/4 v5, 0x1

    goto :goto_ae

    :cond_ad
    const/4 v5, 0x0

    :goto_ae
    move v6, v4

    goto :goto_b3

    :cond_b0
    const/16 v18, 0x20

    const/4 v5, 0x0

    :goto_b3
    if-nez v2, :cond_b9

    if-nez v5, :cond_b9

    const/4 v4, -0x1

    goto :goto_ba

    :cond_b9
    move v4, v6

    :goto_ba
    if-eq v4, v13, :cond_c1

    if-le v4, v1, :cond_bf

    goto :goto_c1

    :cond_bf
    const/4 v2, 0x1

    goto :goto_c7

    :cond_c1
    :goto_c1
    return v3

    :cond_c2
    const/16 v17, 0x1

    const/16 v18, 0x20

    const/4 v2, 0x0

    :goto_c7
    if-nez v2, :cond_123

    move v5, v4

    :goto_ca
    if-gt v5, v1, :cond_d7

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    sub-int/2addr v6, v11

    and-int/2addr v6, v12

    if-ge v6, v10, :cond_d7

    add-int/lit8 v5, v5, 0x1

    goto :goto_ca

    :cond_d7
    if-eq v4, v5, :cond_db

    const/4 v4, 0x1

    goto :goto_dc

    :cond_db
    const/4 v4, 0x0

    :goto_dc
    if-le v5, v1, :cond_e0

    move v4, v5

    goto :goto_11d

    :cond_e0
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v9, :cond_fa

    add-int/lit8 v5, v5, 0x1

    move v6, v5

    :goto_e9
    if-gt v6, v1, :cond_f6

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v9

    sub-int/2addr v9, v11

    and-int/2addr v9, v12

    if-ge v9, v10, :cond_f6

    add-int/lit8 v6, v6, 0x1

    goto :goto_e9

    :cond_f6
    if-eq v5, v6, :cond_fb

    const/4 v5, 0x1

    goto :goto_fc

    :cond_fa
    move v6, v5

    :cond_fb
    const/4 v5, 0x0

    :goto_fc
    if-nez v4, :cond_11c

    if-nez v5, :cond_11c

    add-int/lit8 v4, v6, 0x2

    if-ne v1, v4, :cond_107

    const-string v4, "NaN"

    goto :goto_10f

    :cond_107
    add-int/lit8 v4, v6, 0x7

    if-ne v1, v4, :cond_10e

    const-string v4, "Infinity"

    goto :goto_10f

    :cond_10e
    const/4 v4, 0x0

    :goto_10f
    if-nez v4, :cond_113

    :cond_111
    const/4 v4, -0x1

    goto :goto_11d

    :cond_113
    invoke-static {v0, v4, v6, v3}, Lxc/n;->E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v4

    if-ne v4, v6, :cond_111

    add-int/lit8 v4, v1, 0x1

    goto :goto_11d

    :cond_11c
    move v4, v6

    :goto_11d
    if-ne v4, v13, :cond_120

    return v3

    :cond_120
    if-le v4, v1, :cond_123

    return v17

    :cond_123
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    or-int/lit8 v6, v6, 0x20

    if-eqz v2, :cond_130

    const/16 v9, 0x70

    goto :goto_132

    :cond_130
    const/16 v9, 0x65

    :goto_132
    const/16 v13, 0x64

    const/16 v14, 0x66

    if-eq v6, v9, :cond_142

    if-nez v2, :cond_141

    if-eq v6, v14, :cond_13e

    if-ne v6, v13, :cond_141

    :cond_13e
    if-le v5, v1, :cond_141

    return v17

    :cond_141
    return v3

    :cond_142
    if-le v5, v1, :cond_145

    return v3

    :cond_145
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v8, :cond_151

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v7, :cond_156

    :cond_151
    add-int/lit8 v5, v4, 0x2

    if-le v5, v1, :cond_156

    return v3

    :cond_156
    :goto_156
    if-gt v5, v1, :cond_163

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sub-int/2addr v2, v11

    and-int/2addr v2, v12

    if-ge v2, v10, :cond_163

    add-int/lit8 v5, v5, 0x1

    goto :goto_156

    :cond_163
    if-le v5, v1, :cond_166

    return v17

    :cond_166
    if-ne v5, v1, :cond_175

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    or-int/lit8 v0, v0, 0x20

    if-eq v0, v14, :cond_174

    if-ne v0, v13, :cond_173

    goto :goto_174

    :cond_173
    return v3

    :cond_174
    :goto_174
    return v17

    :cond_175
    return v3
.end method

.method public static l(Ljava/lang/String;)Ljava/lang/Double;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lxc/k;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    :cond_10
    return-object v0
.end method

.method public static m(Ljava/lang/String;)Ljava/lang/Float;
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lxc/k;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    :cond_10
    return-object v0
.end method

.method public static n(ILjava/lang/String;)Ljava/lang/Integer;
    .registers 11

    invoke-static {p0}, La4/c;->e(I)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto :goto_51

    :cond_a
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v3

    const v4, -0x7fffffff

    if-gez v3, :cond_2d

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1e

    goto :goto_51

    :cond_1e
    const/16 v5, 0x2b

    if-eq v2, v5, :cond_2b

    const/16 v4, 0x2d

    if-eq v2, v4, :cond_27

    goto :goto_51

    :cond_27
    const/high16 v4, -0x80000000

    const/4 v2, 0x1

    goto :goto_2f

    :cond_2b
    const/4 v2, 0x0

    goto :goto_2f

    :cond_2d
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2f
    const v5, -0x38e38e3

    const v6, -0x38e38e3

    :goto_35
    if-ge v3, v0, :cond_57

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7, p0}, Ljava/lang/Character;->digit(II)I

    move-result v7

    if-gez v7, :cond_42

    goto :goto_51

    :cond_42
    if-ge v1, v6, :cond_4b

    if-ne v6, v5, :cond_51

    div-int v6, v4, p0

    if-ge v1, v6, :cond_4b

    goto :goto_51

    :cond_4b
    mul-int v1, v1, p0

    add-int v8, v4, v7

    if-ge v1, v8, :cond_53

    :cond_51
    :goto_51
    const/4 p0, 0x0

    return-object p0

    :cond_53
    sub-int/2addr v1, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_57
    if-eqz v2, :cond_5e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_5e
    neg-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static o(Ljava/lang/String;)Ljava/lang/Long;
    .registers 19

    move-object/from16 v0, p0

    const/16 v1, 0xa

    invoke-static {v1}, La4/c;->e(I)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_e

    goto :goto_62

    :cond_e
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    if-gez v5, :cond_32

    const/4 v5, 0x1

    if-ne v2, v5, :cond_24

    goto :goto_62

    :cond_24
    const/16 v8, 0x2b

    if-eq v4, v8, :cond_31

    const/16 v3, 0x2d

    if-eq v4, v3, :cond_2d

    goto :goto_62

    :cond_2d
    const-wide/high16 v6, -0x8000000000000000L

    const/4 v3, 0x1

    goto :goto_33

    :cond_31
    const/4 v3, 0x1

    :cond_32
    const/4 v5, 0x0

    :goto_33
    const-wide v8, -0x38e38e38e38e38eL    # -2.772000429909333E291

    const-wide/16 v10, 0x0

    move-wide v12, v8

    :goto_3b
    if-ge v3, v2, :cond_68

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v1}, Ljava/lang/Character;->digit(II)I

    move-result v4

    if-gez v4, :cond_48

    goto :goto_62

    :cond_48
    cmp-long v14, v10, v12

    if-gez v14, :cond_58

    cmp-long v14, v12, v8

    if-nez v14, :cond_62

    int-to-long v12, v1

    div-long v12, v6, v12

    cmp-long v14, v10, v12

    if-gez v14, :cond_58

    goto :goto_62

    :cond_58
    int-to-long v14, v1

    mul-long v10, v10, v14

    int-to-long v14, v4

    add-long v16, v6, v14

    cmp-long v4, v10, v16

    if-gez v4, :cond_64

    :cond_62
    :goto_62
    const/4 v0, 0x0

    return-object v0

    :cond_64
    sub-long/2addr v10, v14

    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_68
    if-eqz v5, :cond_6f

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_6f
    neg-long v0, v10

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
