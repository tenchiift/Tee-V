###### Class s5.i (s5.i)
.class public final Ls5/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x1d

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Ls5/i;->a:[I

    return-void

    :array_a
    .array-data 4
        0x69736f6d
        0x69736f32
        0x69736f33
        0x69736f34
        0x69736f35
        0x69736f36
        0x69736f39
        0x61766331
        0x68766331
        0x68657631
        0x61763031
        0x6d703431
        0x6d703432
        0x33673261
        0x33673262
        0x33677236
        0x33677336
        0x33676536
        0x33676736
        0x4d345620    # 1.8909645E8f
        0x4d344120    # 1.8901043E8f
        0x66347620
        0x6b646469
        0x4d345650
        0x71742020
        0x4d534e56    # 2.215704E8f
        0x64627931
        0x69736d6c
        0x70696666
    .end array-data
.end method

.method public static a(Ll5/i;ZZ)Z
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v1

    const-wide/16 v3, 0x1000

    const-wide/16 v5, -0x1

    cmp-long v7, v1, v5

    if-eqz v7, :cond_14

    cmp-long v8, v1, v3

    if-lez v8, :cond_13

    goto :goto_14

    :cond_13
    move-wide v3, v1

    :cond_14
    :goto_14
    long-to-int v4, v3

    new-instance v3, Ld7/x;

    const/16 v8, 0x40

    invoke-direct {v3, v8}, Ld7/x;-><init>(I)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1f
    const/4 v11, 0x1

    if-ge v9, v4, :cond_fc

    const/16 v12, 0x8

    invoke-virtual {v3, v12}, Ld7/x;->x(I)V

    iget-object v13, v3, Ld7/x;->a:[B

    invoke-interface {v0, v13, v8, v12, v11}, Ll5/i;->b([BIIZ)Z

    move-result v13

    if-nez v13, :cond_31

    goto/16 :goto_fc

    :cond_31
    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v13

    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v15

    const-wide/16 v16, 0x1

    cmp-long v18, v13, v16

    if-nez v18, :cond_54

    iget-object v13, v3, Ld7/x;->a:[B

    invoke-interface {v0, v12, v13, v12}, Ll5/i;->f(I[BI)V

    const/16 v13, 0x10

    invoke-virtual {v3, v13}, Ld7/x;->z(I)V

    invoke-virtual {v3}, Ld7/x;->k()J

    move-result-wide v16

    move/from16 v18, v9

    move-wide/from16 v13, v16

    const/16 v5, 0x10

    goto :goto_6f

    :cond_54
    const-wide/16 v16, 0x0

    cmp-long v18, v13, v16

    if-nez v18, :cond_6b

    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v16

    cmp-long v18, v16, v5

    if-eqz v18, :cond_6b

    invoke-interface {v0}, Ll5/i;->i()J

    move-result-wide v13

    sub-long v16, v16, v13

    int-to-long v13, v12

    add-long v13, v16, v13

    :cond_6b
    move/from16 v18, v9

    const/16 v5, 0x8

    :goto_6f
    int-to-long v8, v5

    cmp-long v19, v13, v8

    if-gez v19, :cond_77

    :cond_74
    :goto_74
    const/4 v6, 0x0

    goto/16 :goto_106

    :cond_77
    add-int v5, v18, v5

    const v6, 0x6d6f6f76

    if-ne v15, v6, :cond_8d

    long-to-int v6, v13

    add-int/2addr v4, v6

    if-eqz v7, :cond_88

    int-to-long v8, v4

    cmp-long v6, v8, v1

    if-lez v6, :cond_88

    long-to-int v4, v1

    :cond_88
    move v9, v5

    :goto_89
    const-wide/16 v5, -0x1

    const/4 v8, 0x0

    goto :goto_1f

    :cond_8d
    const v6, 0x6d6f6f66

    if-eq v15, v6, :cond_fa

    const v6, 0x6d766578

    if-ne v15, v6, :cond_99

    goto/16 :goto_fa

    :cond_99
    int-to-long v11, v5

    add-long/2addr v11, v13

    sub-long/2addr v11, v8

    move/from16 v20, v7

    int-to-long v6, v4

    cmp-long v21, v11, v6

    if-ltz v21, :cond_a4

    goto :goto_fc

    :cond_a4
    sub-long/2addr v13, v8

    long-to-int v7, v13

    add-int v9, v5, v7

    const v5, 0x66747970

    if-ne v15, v5, :cond_f2

    const/16 v6, 0x8

    if-ge v7, v6, :cond_b2

    goto :goto_74

    :cond_b2
    invoke-virtual {v3, v7}, Ld7/x;->x(I)V

    iget-object v5, v3, Ld7/x;->a:[B

    const/4 v6, 0x0

    invoke-interface {v0, v6, v5, v7}, Ll5/i;->f(I[BI)V

    div-int/lit8 v7, v7, 0x4

    const/4 v5, 0x0

    :goto_be
    if-ge v5, v7, :cond_ef

    const/4 v8, 0x1

    if-ne v5, v8, :cond_c8

    const/4 v8, 0x4

    invoke-virtual {v3, v8}, Ld7/x;->B(I)V

    goto :goto_ec

    :cond_c8
    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v8

    ushr-int/lit8 v11, v8, 0x8

    const v12, 0x336770

    if-ne v11, v12, :cond_d4

    goto :goto_e7

    :cond_d4
    const v11, 0x68656963

    if-ne v8, v11, :cond_dc

    if-eqz p2, :cond_dc

    goto :goto_e7

    :cond_dc
    const/4 v11, 0x0

    :goto_dd
    const/16 v12, 0x1d

    if-ge v11, v12, :cond_ec

    sget-object v12, Ls5/i;->a:[I

    aget v12, v12, v11

    if-ne v12, v8, :cond_e9

    :goto_e7
    const/4 v10, 0x1

    goto :goto_ef

    :cond_e9
    add-int/lit8 v11, v11, 0x1

    goto :goto_dd

    :cond_ec
    :goto_ec
    add-int/lit8 v5, v5, 0x1

    goto :goto_be

    :cond_ef
    :goto_ef
    if-nez v10, :cond_f7

    goto :goto_74

    :cond_f2
    if-eqz v7, :cond_f7

    invoke-interface {v0, v7}, Ll5/i;->k(I)V

    :cond_f7
    move/from16 v7, v20

    goto :goto_89

    :cond_fa
    :goto_fa
    const/4 v0, 0x1

    goto :goto_fd

    :cond_fc
    :goto_fc
    const/4 v0, 0x0

    :goto_fd
    if-eqz v10, :cond_74

    move/from16 v1, p1

    if-ne v1, v0, :cond_74

    const/16 v19, 0x1

    return v19

    :goto_106
    return v6
.end method
