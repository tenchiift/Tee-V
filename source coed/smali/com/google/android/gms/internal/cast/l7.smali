###### Class com.google.android.gms.internal.cast.l7 (com.google.android.gms.internal.cast.l7)
.class public final Lcom/google/android/gms/internal/cast/l7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/cast/t7;


# static fields
.field public static final l:[I

.field public static final m:Lsun/misc/Unsafe;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public final c:Lcom/google/android/gms/internal/cast/i7;

.field public final d:Z

.field public final e:Z

.field public final f:[I

.field public final g:I

.field public final h:I

.field public final i:Lcom/google/android/gms/internal/cast/w6;

.field public final j:Lcom/google/android/gms/internal/cast/f8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/f8<",
            "**>;"
        }
    .end annotation
.end field

.field public final k:Lcom/google/android/gms/internal/cast/z5;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/z5<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/cast/l7;->l:[I

    invoke-static {}, Lcom/google/android/gms/internal/cast/p8;->f()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;Lcom/google/android/gms/internal/cast/i7;Z[IIILcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    iput-boolean p4, p0, Lcom/google/android/gms/internal/cast/l7;->e:Z

    const/4 p1, 0x0

    if-eqz p10, :cond_13

    invoke-virtual {p10, p3}, Lcom/google/android/gms/internal/cast/z5;->c(Lcom/google/android/gms/internal/cast/i7;)Z

    move-result p2

    if-eqz p2, :cond_13

    const/4 p1, 0x1

    :cond_13
    iput-boolean p1, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    iput-object p5, p0, Lcom/google/android/gms/internal/cast/l7;->f:[I

    iput p6, p0, Lcom/google/android/gms/internal/cast/l7;->g:I

    iput p7, p0, Lcom/google/android/gms/internal/cast/l7;->h:I

    iput-object p8, p0, Lcom/google/android/gms/internal/cast/l7;->i:Lcom/google/android/gms/internal/cast/w6;

    iput-object p9, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    iput-object p10, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/l7;->c:Lcom/google/android/gms/internal/cast/i7;

    return-void
.end method

.method public static final k(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_c

    check-cast p1, Ljava/lang/String;

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/cast/v5;->q(ILjava/lang/String;)V

    return-void

    :cond_c
    check-cast p1, Lcom/google/android/gms/internal/cast/u5;

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/cast/v5;->j(ILcom/google/android/gms/internal/cast/u5;)V

    return-void
.end method

.method public static l(Lcom/google/android/gms/internal/cast/g7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;
    .registers 6

    instance-of v0, p0, Lcom/google/android/gms/internal/cast/s7;

    if-eqz v0, :cond_b

    check-cast p0, Lcom/google/android/gms/internal/cast/s7;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/cast/l7;->m(Lcom/google/android/gms/internal/cast/s7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;

    move-result-object p0

    return-object p0

    :cond_b
    check-cast p0, Lcom/google/android/gms/internal/cast/d8;

    const/4 p0, 0x0

    throw p0
.end method

.method public static m(Lcom/google/android/gms/internal/cast/s7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;
    .registers 37

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/s7;->zzc()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_c

    const/4 v9, 0x1

    goto :goto_d

    :cond_c
    const/4 v9, 0x0

    :goto_d
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/s7;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xd800

    if-lt v5, v6, :cond_27

    const/4 v5, 0x1

    :goto_1d
    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_28

    move v5, v7

    goto :goto_1d

    :cond_27
    const/4 v7, 0x1

    :cond_28
    add-int/lit8 v5, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_47

    and-int/lit16 v7, v7, 0x1fff

    const/16 v10, 0xd

    :goto_34
    add-int/lit8 v11, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_44

    and-int/lit16 v5, v5, 0x1fff

    shl-int/2addr v5, v10

    or-int/2addr v7, v5

    add-int/lit8 v10, v10, 0xd

    move v5, v11

    goto :goto_34

    :cond_44
    shl-int/2addr v5, v10

    or-int/2addr v7, v5

    move v5, v11

    :cond_47
    if-nez v7, :cond_53

    sget-object v7, Lcom/google/android/gms/internal/cast/l7;->l:[I

    move-object v10, v7

    const/4 v7, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    goto/16 :goto_143

    :cond_53
    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_72

    and-int/lit16 v5, v5, 0x1fff

    const/16 v10, 0xd

    :goto_5f
    add-int/lit8 v11, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_6f

    and-int/lit16 v7, v7, 0x1fff

    shl-int/2addr v7, v10

    or-int/2addr v5, v7

    add-int/lit8 v10, v10, 0xd

    move v7, v11

    goto :goto_5f

    :cond_6f
    shl-int/2addr v7, v10

    or-int/2addr v5, v7

    move v7, v11

    :cond_72
    add-int/lit8 v10, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_91

    and-int/lit16 v7, v7, 0x1fff

    const/16 v11, 0xd

    :goto_7e
    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_8e

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v7, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_7e

    :cond_8e
    shl-int/2addr v10, v11

    or-int/2addr v7, v10

    move v10, v12

    :cond_91
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_a4

    :goto_99
    add-int/lit8 v10, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_a3

    move v11, v10

    goto :goto_99

    :cond_a3
    move v11, v10

    :cond_a4
    add-int/lit8 v10, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_b7

    :goto_ac
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_b6

    move v10, v11

    goto :goto_ac

    :cond_b6
    move v10, v11

    :cond_b7
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_d6

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_c3
    add-int/lit8 v13, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_d3

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_c3

    :cond_d3
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_d6
    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_f5

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_e2
    add-int/lit8 v14, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_f2

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_e2

    :cond_f2
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_f5
    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_114

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_101
    add-int/lit8 v15, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_111

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_101

    :cond_111
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_114
    add-int/lit8 v14, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_135

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_120
    add-int/lit8 v16, v14, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_131

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_120

    :cond_131
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_135
    add-int v15, v13, v11

    add-int/2addr v15, v12

    new-array v12, v15, [I

    add-int v15, v5, v5

    add-int/2addr v15, v7

    move v7, v11

    move v11, v10

    move-object v10, v12

    move v12, v7

    move v7, v5

    move v5, v14

    :goto_143
    sget-object v14, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    iget-object v3, v0, Lcom/google/android/gms/internal/cast/s7;->c:[Ljava/lang/Object;

    const/16 v17, 0x1

    iget-object v4, v0, Lcom/google/android/gms/internal/cast/s7;->a:Lcom/google/android/gms/internal/cast/i7;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    mul-int/lit8 v8, v11, 0x3

    new-array v8, v8, [I

    add-int/2addr v11, v11

    new-array v11, v11, [Ljava/lang/Object;

    add-int/2addr v12, v13

    move/from16 v21, v12

    move/from16 v20, v13

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_15f
    if-ge v5, v2, :cond_3ab

    add-int/lit8 v22, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_18e

    and-int/lit16 v5, v5, 0x1fff

    move/from16 v6, v22

    const/16 v22, 0xd

    :goto_16f
    add-int/lit8 v24, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move/from16 v25, v2

    const v2, 0xd800

    if-lt v6, v2, :cond_188

    and-int/lit16 v2, v6, 0x1fff

    shl-int v2, v2, v22

    or-int/2addr v5, v2

    add-int/lit8 v22, v22, 0xd

    move/from16 v6, v24

    move/from16 v2, v25

    goto :goto_16f

    :cond_188
    shl-int v2, v6, v22

    or-int/2addr v5, v2

    move/from16 v2, v24

    goto :goto_192

    :cond_18e
    move/from16 v25, v2

    move/from16 v2, v22

    :goto_192
    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move-object/from16 v22, v3

    const v3, 0xd800

    if-lt v2, v3, :cond_1bd

    and-int/lit16 v2, v2, 0x1fff

    const/16 v24, 0xd

    :goto_1a3
    add-int/lit8 v26, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v3, :cond_1b8

    and-int/lit16 v3, v6, 0x1fff

    shl-int v3, v3, v24

    or-int/2addr v2, v3

    add-int/lit8 v24, v24, 0xd

    move/from16 v6, v26

    const v3, 0xd800

    goto :goto_1a3

    :cond_1b8
    shl-int v3, v6, v24

    or-int/2addr v2, v3

    move/from16 v6, v26

    :cond_1bd
    and-int/lit16 v3, v2, 0xff

    move/from16 v24, v5

    and-int/lit16 v5, v2, 0x400

    if-eqz v5, :cond_1cb

    add-int/lit8 v5, v19, 0x1

    aput v18, v10, v19

    move/from16 v19, v5

    :cond_1cb
    const/16 v5, 0x33

    if-lt v3, v5, :cond_277

    add-int/lit8 v5, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move/from16 v26, v5

    const v5, 0xd800

    if-lt v6, v5, :cond_203

    and-int/lit16 v6, v6, 0x1fff

    move/from16 v29, v26

    move/from16 v26, v6

    move/from16 v6, v29

    const/16 v29, 0xd

    :goto_1e6
    add-int/lit8 v30, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_1fc

    and-int/lit16 v5, v6, 0x1fff

    shl-int v5, v5, v29

    or-int v26, v26, v5

    add-int/lit8 v29, v29, 0xd

    move/from16 v6, v30

    const v5, 0xd800

    goto :goto_1e6

    :cond_1fc
    shl-int v5, v6, v29

    or-int v6, v26, v5

    move/from16 v5, v30

    goto :goto_205

    :cond_203
    move/from16 v5, v26

    :goto_205
    move/from16 v26, v5

    add-int/lit8 v5, v3, -0x33

    move/from16 v29, v6

    const/16 v6, 0x9

    if-eq v5, v6, :cond_227

    const/16 v6, 0x11

    if-ne v5, v6, :cond_214

    goto :goto_227

    :cond_214
    const/16 v6, 0xc

    if-ne v5, v6, :cond_233

    if-nez v9, :cond_233

    div-int/lit8 v5, v18, 0x3

    add-int/lit8 v6, v15, 0x1

    add-int/2addr v5, v5

    add-int/lit8 v5, v5, 0x1

    aget-object v15, v22, v15

    aput-object v15, v11, v5

    :goto_225
    move v15, v6

    goto :goto_233

    :cond_227
    :goto_227
    div-int/lit8 v5, v18, 0x3

    add-int/lit8 v6, v15, 0x1

    add-int/2addr v5, v5

    add-int/lit8 v5, v5, 0x1

    aget-object v15, v22, v15

    aput-object v15, v11, v5

    goto :goto_225

    :cond_233
    :goto_233
    add-int v6, v29, v29

    aget-object v5, v22, v6

    move/from16 v27, v6

    instance-of v6, v5, Ljava/lang/reflect/Field;

    if-eqz v6, :cond_240

    check-cast v5, Ljava/lang/reflect/Field;

    goto :goto_248

    :cond_240
    check-cast v5, Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/l7;->u(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    aput-object v5, v22, v27

    :goto_248
    invoke-virtual {v14, v5}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v6, v5

    add-int/lit8 v5, v27, 0x1

    move/from16 v27, v5

    aget-object v5, v22, v27

    move/from16 v28, v6

    instance-of v6, v5, Ljava/lang/reflect/Field;

    if-eqz v6, :cond_25c

    check-cast v5, Ljava/lang/reflect/Field;

    goto :goto_264

    :cond_25c
    check-cast v5, Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/l7;->u(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    aput-object v5, v22, v27

    :goto_264
    invoke-virtual {v14, v5}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v6, v5

    move/from16 v5, v28

    move/from16 v28, v6

    move v6, v5

    move-object/from16 v27, v8

    move/from16 v5, v26

    move/from16 v26, v7

    const/4 v7, 0x0

    goto/16 :goto_375

    :cond_277
    add-int/lit8 v5, v15, 0x1

    aget-object v26, v22, v15

    move/from16 v29, v5

    move-object/from16 v5, v26

    check-cast v5, Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/l7;->u(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    move/from16 v26, v7

    const/16 v7, 0x9

    if-eq v3, v7, :cond_2ed

    const/16 v7, 0x11

    if-ne v3, v7, :cond_290

    goto :goto_2ed

    :cond_290
    const/16 v7, 0x1b

    if-eq v3, v7, :cond_2e1

    const/16 v7, 0x31

    if-ne v3, v7, :cond_299

    goto :goto_2e1

    :cond_299
    const/16 v7, 0xc

    if-eq v3, v7, :cond_2d3

    const/16 v7, 0x1e

    if-eq v3, v7, :cond_2d3

    const/16 v7, 0x2c

    if-ne v3, v7, :cond_2a6

    goto :goto_2d3

    :cond_2a6
    const/16 v7, 0x32

    if-ne v3, v7, :cond_2f8

    add-int/lit8 v7, v20, 0x1

    aput v18, v10, v20

    div-int/lit8 v20, v18, 0x3

    add-int v20, v20, v20

    add-int/lit8 v27, v15, 0x2

    aget-object v28, v22, v29

    aput-object v28, v11, v20

    move/from16 v28, v7

    and-int/lit16 v7, v2, 0x800

    if-eqz v7, :cond_2cc

    add-int/lit8 v7, v15, 0x3

    add-int/lit8 v20, v20, 0x1

    aget-object v15, v22, v27

    aput-object v15, v11, v20

    move v15, v7

    move-object/from16 v27, v8

    move/from16 v20, v28

    goto :goto_2fc

    :cond_2cc
    move/from16 v15, v27

    move/from16 v20, v28

    :goto_2d0
    move-object/from16 v27, v8

    goto :goto_2fc

    :cond_2d3
    :goto_2d3
    if-nez v9, :cond_2f8

    div-int/lit8 v7, v18, 0x3

    add-int/lit8 v15, v15, 0x2

    add-int/2addr v7, v7

    add-int/lit8 v7, v7, 0x1

    aget-object v27, v22, v29

    aput-object v27, v11, v7

    goto :goto_2d0

    :cond_2e1
    :goto_2e1
    div-int/lit8 v7, v18, 0x3

    add-int/lit8 v15, v15, 0x2

    add-int/2addr v7, v7

    add-int/lit8 v7, v7, 0x1

    aget-object v27, v22, v29

    aput-object v27, v11, v7

    goto :goto_2d0

    :cond_2ed
    :goto_2ed
    div-int/lit8 v7, v18, 0x3

    add-int/2addr v7, v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v11, v7

    :cond_2f8
    move-object/from16 v27, v8

    move/from16 v15, v29

    :goto_2fc
    invoke-virtual {v14, v5}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v7

    long-to-int v5, v7

    and-int/lit16 v7, v2, 0x1000

    const/16 v8, 0x1000

    if-ne v7, v8, :cond_355

    const/16 v7, 0x11

    if-gt v3, v7, :cond_355

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const v8, 0xd800

    if-lt v6, v8, :cond_330

    and-int/lit16 v6, v6, 0x1fff

    const/16 v23, 0xd

    :goto_31a
    add-int/lit8 v28, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v8, :cond_32c

    and-int/lit16 v7, v7, 0x1fff

    shl-int v7, v7, v23

    or-int/2addr v6, v7

    add-int/lit8 v23, v23, 0xd

    move/from16 v7, v28

    goto :goto_31a

    :cond_32c
    shl-int v7, v7, v23

    or-int/2addr v6, v7

    goto :goto_332

    :cond_330
    move/from16 v28, v7

    :goto_332
    add-int v7, v26, v26

    div-int/lit8 v23, v6, 0x20

    add-int v23, v23, v7

    aget-object v7, v22, v23

    instance-of v8, v7, Ljava/lang/reflect/Field;

    if-eqz v8, :cond_341

    check-cast v7, Ljava/lang/reflect/Field;

    goto :goto_349

    :cond_341
    check-cast v7, Ljava/lang/String;

    invoke-static {v4, v7}, Lcom/google/android/gms/internal/cast/l7;->u(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    aput-object v7, v22, v23

    :goto_349
    invoke-virtual {v14, v7}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v7

    long-to-int v8, v7

    rem-int/lit8 v6, v6, 0x20

    move/from16 v7, v28

    move/from16 v28, v8

    goto :goto_35a

    :cond_355
    move v7, v6

    const/4 v6, 0x0

    const v28, 0xfffff

    :goto_35a
    const/16 v8, 0x12

    if-lt v3, v8, :cond_36f

    const/16 v8, 0x31

    if-gt v3, v8, :cond_36f

    add-int/lit8 v8, v21, 0x1

    aput v5, v10, v21

    move/from16 v21, v6

    move v6, v5

    move v5, v7

    move/from16 v7, v21

    move/from16 v21, v8

    goto :goto_375

    :cond_36f
    move/from16 v31, v6

    move v6, v5

    move v5, v7

    move/from16 v7, v31

    :goto_375
    add-int/lit8 v8, v18, 0x1

    aput v24, v27, v18

    add-int/lit8 v23, v18, 0x2

    move-object/from16 v24, v1

    and-int/lit16 v1, v2, 0x200

    if-eqz v1, :cond_384

    const/high16 v1, 0x20000000

    goto :goto_385

    :cond_384
    const/4 v1, 0x0

    :goto_385
    and-int/lit16 v2, v2, 0x100

    if-eqz v2, :cond_38c

    const/high16 v2, 0x10000000

    goto :goto_38d

    :cond_38c
    const/4 v2, 0x0

    :goto_38d
    or-int/2addr v1, v2

    shl-int/lit8 v2, v3, 0x14

    or-int/2addr v1, v2

    or-int/2addr v1, v6

    aput v1, v27, v8

    add-int/lit8 v18, v18, 0x3

    shl-int/lit8 v1, v7, 0x14

    or-int v1, v1, v28

    aput v1, v27, v23

    move-object/from16 v3, v22

    move-object/from16 v1, v24

    move/from16 v2, v25

    move/from16 v7, v26

    move-object/from16 v8, v27

    const v6, 0xd800

    goto/16 :goto_15f

    :cond_3ab
    move-object/from16 v27, v8

    new-instance v5, Lcom/google/android/gms/internal/cast/l7;

    iget-object v8, v0, Lcom/google/android/gms/internal/cast/s7;->a:Lcom/google/android/gms/internal/cast/i7;

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    move-object v7, v11

    move v11, v13

    move-object/from16 v6, v27

    move-object/from16 v13, p1

    invoke-direct/range {v5 .. v16}, Lcom/google/android/gms/internal/cast/l7;-><init>([I[Ljava/lang/Object;Lcom/google/android/gms/internal/cast/i7;Z[IIILcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)V

    return-object v5
.end method

.method public static p(Ljava/lang/Object;J)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static q(I)I
    .registers 1

    ushr-int/lit8 p0, p0, 0x14

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static s(Ljava/lang/Object;J)J
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public static u(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    return-object v3

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1d
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x28

    add-int/2addr v2, v3

    add-int/2addr v2, v4

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Field "

    const-string v3, " for "

    invoke-static {v5, v2, p1, v3, p0}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, " not found. Known fields are "

    invoke-static {v5, p0, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const v0, 0xfffff

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v3, 0xfffff

    const/4 v4, 0x0

    :goto_9
    iget v5, p0, Lcom/google/android/gms/internal/cast/l7;->g:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ge v2, v5, :cond_f0

    iget-object v5, p0, Lcom/google/android/gms/internal/cast/l7;->f:[I

    aget v5, v5, v2

    iget-object v8, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget v9, v8, v5

    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v10

    add-int/lit8 v11, v5, 0x2

    aget v8, v8, v11

    and-int v11, v8, v0

    ushr-int/lit8 v8, v8, 0x14

    shl-int v8, v7, v8

    if-eq v11, v3, :cond_31

    if-eq v11, v0, :cond_30

    sget-object v3, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    int-to-long v12, v11

    invoke-virtual {v3, p1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :cond_30
    move v3, v11

    :cond_31
    const/high16 v11, 0x10000000

    and-int/2addr v11, v10

    if-eqz v11, :cond_46

    if-ne v3, v0, :cond_3d

    invoke-virtual {p0, v5, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v11

    goto :goto_44

    :cond_3d
    and-int v11, v4, v8

    if-eqz v11, :cond_43

    const/4 v11, 0x1

    goto :goto_44

    :cond_43
    const/4 v11, 0x0

    :goto_44
    if-eqz v11, :cond_eb

    :cond_46
    invoke-static {v10}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v11

    const/16 v12, 0x9

    if-eq v11, v12, :cond_c9

    const/16 v12, 0x11

    if-eq v11, v12, :cond_c9

    const/16 v7, 0x1b

    if-eq v11, v7, :cond_9f

    const/16 v7, 0x3c

    if-eq v11, v7, :cond_85

    const/16 v7, 0x44

    if-eq v11, v7, :cond_85

    const/16 v7, 0x31

    if-eq v11, v7, :cond_9f

    const/16 v7, 0x32

    if-eq v11, v7, :cond_68

    goto/16 :goto_ec

    :cond_68
    and-int v7, v10, v0

    int-to-long v7, v7

    sget-object v9, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v9, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/gms/internal/cast/c7;

    invoke-virtual {v7}, Ljava/util/HashMap;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_7b

    goto/16 :goto_ec

    :cond_7b
    div-int/lit8 v5, v5, 0x3

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    add-int/2addr v5, v5

    aget-object p1, p1, v5

    check-cast p1, Lcom/google/android/gms/internal/cast/b7;

    throw v6

    :cond_85
    invoke-virtual {p0, v9, v5, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ec

    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    and-int v6, v10, v0

    int-to-long v6, v6

    sget-object v8, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v8, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/google/android/gms/internal/cast/t7;->a(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ec

    goto :goto_eb

    :cond_9f
    and-int v6, v10, v0

    int-to-long v6, v6

    sget-object v8, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v8, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ec

    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    const/4 v7, 0x0

    :goto_b5
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_ec

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v5, v8}, Lcom/google/android/gms/internal/cast/t7;->a(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_c6

    goto :goto_eb

    :cond_c6
    add-int/lit8 v7, v7, 0x1

    goto :goto_b5

    :cond_c9
    if-ne v3, v0, :cond_d0

    invoke-virtual {p0, v5, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    goto :goto_d6

    :cond_d0
    and-int v6, v4, v8

    if-eqz v6, :cond_d5

    goto :goto_d6

    :cond_d5
    const/4 v7, 0x0

    :goto_d6
    if-eqz v7, :cond_ec

    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    and-int v6, v10, v0

    int-to-long v6, v6

    sget-object v8, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v8, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/google/android/gms/internal/cast/t7;->a(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ec

    :cond_eb
    :goto_eb
    return v1

    :cond_ec
    :goto_ec
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_9

    :cond_f0
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez v0, :cond_f5

    return v7

    :cond_f5
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    throw v6
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/cast/l7;->g:I

    :goto_2
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/l7;->f:[I

    iget v2, p0, Lcom/google/android/gms/internal/cast/l7;->h:I

    if-ge v0, v2, :cond_27

    aget v1, v1, v0

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    sget-object v3, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v3, p1, v1, v2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_24

    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/cast/c7;

    const/4 v5, 0x0

    iput-boolean v5, v4, Lcom/google/android/gms/internal/cast/c7;->a:Z

    invoke-static {v1, v2, p1, v3}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_27
    array-length v0, v1

    :goto_28
    if-ge v2, v0, :cond_35

    aget v3, v1, v2

    int-to-long v3, v3

    iget-object v5, p0, Lcom/google/android/gms/internal/cast/l7;->i:Lcom/google/android/gms/internal/cast/w6;

    invoke-virtual {v5, p1, v3, v4}, Lcom/google/android/gms/internal/cast/w6;->a(Ljava/lang/Object;J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_35
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->e(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez v0, :cond_3f

    return-void

    :cond_3f
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->b(Ljava/lang/Object;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final c(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/android/gms/internal/cast/y5;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/l7;->e:Z

    if-eqz v0, :cond_596

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    const/4 v1, 0x0

    if-nez v0, :cond_590

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    if-ge v4, v2, :cond_58a

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v5

    aget v6, v0, v4

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v7

    const/4 v8, 0x1

    const v9, 0xfffff

    packed-switch v7, :pswitch_data_59a

    goto/16 :goto_586

    :pswitch_23
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    invoke-virtual {p2, v6, v5, v7}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_586

    :pswitch_3a
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v7

    invoke-virtual {p2, v6, v7, v8}, Lcom/google/android/gms/internal/cast/y5;->a(IJ)V

    goto/16 :goto_586

    :pswitch_4b
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {p2, v6, v5}, Lcom/google/android/gms/internal/cast/y5;->d(II)V

    goto/16 :goto_586

    :pswitch_5c
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_586

    :pswitch_6f
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_586

    :pswitch_82
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_586

    :pswitch_95
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->s(II)V

    goto/16 :goto_586

    :pswitch_a8
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/cast/u5;

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->j(ILcom/google/android/gms/internal/cast/u5;)V

    goto/16 :goto_586

    :pswitch_bf
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    invoke-virtual {p2, v6, v5, v7}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_586

    :pswitch_d6
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5, p2}, Lcom/google/android/gms/internal/cast/l7;->k(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_586

    :pswitch_e9
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->i(IZ)V

    goto/16 :goto_586

    :pswitch_104
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_586

    :pswitch_117
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_586

    :pswitch_12a
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_586

    :pswitch_13d
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto/16 :goto_586

    :pswitch_150
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    invoke-static {p1, v7, v8}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto/16 :goto_586

    :pswitch_163
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_586

    :pswitch_182
    invoke-virtual {p0, v6, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v7, v8}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_586

    :pswitch_1a1
    and-int/2addr v5, v9

    int-to-long v5, v5

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, p1, v5, v6}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1ad

    goto/16 :goto_586

    :cond_1ad
    div-int/lit8 v4, v4, 0x3

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    add-int/2addr v4, v4

    aget-object p1, p1, v4

    check-cast p1, Lcom/google/android/gms/internal/cast/b7;

    throw v1

    :pswitch_1b7
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    sget-object v8, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    if-eqz v5, :cond_586

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_586

    const/4 v8, 0x0

    :goto_1d2
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_586

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p2, v6, v9, v7}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1d2

    :pswitch_1e2
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->n(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_1f3
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->m(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_204
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->l(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_215
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->k(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_226
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->e(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_237
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->p(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_248
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->b(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_259
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->f(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_26a
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->g(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_27b
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->i(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_28c
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->q(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_29d
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->j(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_2ae
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->h(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_2bf
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v9, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v9, v10}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v8}, Lcom/google/android/gms/internal/cast/u7;->d(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_2d0
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->n(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_2e1
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->m(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_2f2
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->l(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_303
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->k(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_314
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->e(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_325
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->p(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_336
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2}, Lcom/google/android/gms/internal/cast/u7;->c(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_586

    :pswitch_347
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    sget-object v8, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    if-eqz v5, :cond_586

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_586

    const/4 v8, 0x0

    :goto_362
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_586

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p2, v6, v9, v7}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_362

    :pswitch_372
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2}, Lcom/google/android/gms/internal/cast/u7;->o(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_586

    :pswitch_383
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->b(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_394
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->f(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3a5
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->g(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3b6
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->i(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3c7
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->q(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3d8
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->j(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3e9
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->h(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_3fa
    aget v6, v0, v4

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v6, v5, p2, v3}, Lcom/google/android/gms/internal/cast/u7;->d(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_586

    :pswitch_40b
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    invoke-virtual {p2, v6, v5, v7}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_586

    :pswitch_422
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v7

    invoke-virtual {p2, v6, v7, v8}, Lcom/google/android/gms/internal/cast/y5;->a(IJ)V

    goto/16 :goto_586

    :pswitch_435
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {p2, v6, v5}, Lcom/google/android/gms/internal/cast/y5;->d(II)V

    goto/16 :goto_586

    :pswitch_448
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_586

    :pswitch_45d
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_586

    :pswitch_472
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_586

    :pswitch_487
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->s(II)V

    goto/16 :goto_586

    :pswitch_49c
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/cast/u5;

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->j(ILcom/google/android/gms/internal/cast/u5;)V

    goto/16 :goto_586

    :pswitch_4b3
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v7

    invoke-virtual {p2, v6, v5, v7}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_586

    :pswitch_4ca
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5, p2}, Lcom/google/android/gms/internal/cast/l7;->k(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_586

    :pswitch_4dd
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->i(IZ)V

    goto/16 :goto_586

    :pswitch_4f2
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_586

    :pswitch_507
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto :goto_586

    :pswitch_51b
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto :goto_586

    :pswitch_52f
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto :goto_586

    :pswitch_543
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto :goto_586

    :pswitch_557
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v5

    iget-object v7, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    invoke-virtual {v7, v6, v5}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto :goto_586

    :pswitch_56f
    invoke-virtual {p0, v4, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_586

    and-int/2addr v5, v9

    int-to-long v7, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v7

    iget-object v5, p2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v7, v8}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    :cond_586
    :goto_586
    add-int/lit8 v4, v4, 0x3

    goto/16 :goto_e

    :cond_58a
    iget-object p2, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    return-void

    :cond_590
    iget-object p2, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    throw v1

    :cond_596
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->j(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    return-void

    :pswitch_data_59a
    .packed-switch 0x0
        :pswitch_56f
        :pswitch_557
        :pswitch_543
        :pswitch_52f
        :pswitch_51b
        :pswitch_507
        :pswitch_4f2
        :pswitch_4dd
        :pswitch_4ca
        :pswitch_4b3
        :pswitch_49c
        :pswitch_487
        :pswitch_472
        :pswitch_45d
        :pswitch_448
        :pswitch_435
        :pswitch_422
        :pswitch_40b
        :pswitch_3fa
        :pswitch_3e9
        :pswitch_3d8
        :pswitch_3c7
        :pswitch_3b6
        :pswitch_3a5
        :pswitch_394
        :pswitch_383
        :pswitch_372
        :pswitch_347
        :pswitch_336
        :pswitch_325
        :pswitch_314
        :pswitch_303
        :pswitch_2f2
        :pswitch_2e1
        :pswitch_2d0
        :pswitch_2bf
        :pswitch_2ae
        :pswitch_29d
        :pswitch_28c
        :pswitch_27b
        :pswitch_26a
        :pswitch_259
        :pswitch_248
        :pswitch_237
        :pswitch_226
        :pswitch_215
        :pswitch_204
        :pswitch_1f3
        :pswitch_1e2
        :pswitch_1b7
        :pswitch_1a1
        :pswitch_182
        :pswitch_163
        :pswitch_150
        :pswitch_13d
        :pswitch_12a
        :pswitch_117
        :pswitch_104
        :pswitch_e9
        :pswitch_d6
        :pswitch_bf
        :pswitch_a8
        :pswitch_95
        :pswitch_82
        :pswitch_6f
        :pswitch_5c
        :pswitch_4b
        :pswitch_3a
        :pswitch_23
    .end packed-switch
.end method

.method public final d(Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/l7;->e:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/l7;->o(Ljava/lang/Object;)I

    move-result p1

    return p1

    :cond_9
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/l7;->n(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final e(Lcom/google/android/gms/internal/cast/i6;)I
    .registers 13

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v2, v1, :cond_27d

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v4

    aget v5, v0, v2

    const v6, 0xfffff

    and-int/2addr v6, v4

    int-to-long v6, v6

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v4

    const/16 v8, 0x4d5

    const/16 v9, 0x4cf

    const/16 v10, 0x25

    packed-switch v4, :pswitch_data_298

    goto/16 :goto_279

    :pswitch_21
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :goto_33
    add-int/2addr v4, v3

    move v3, v4

    goto/16 :goto_279

    :pswitch_37
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto :goto_33

    :pswitch_48
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_33

    :pswitch_55
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto :goto_33

    :pswitch_66
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_33

    :pswitch_73
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_33

    :pswitch_80
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_33

    :pswitch_8d
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_33

    :pswitch_a0
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_33

    :pswitch_b3
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    goto/16 :goto_33

    :pswitch_c9
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    sget-object v5, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    if-eqz v4, :cond_e3

    :goto_e1
    const/16 v8, 0x4cf

    :cond_e3
    add-int/2addr v8, v3

    move v3, v8

    goto/16 :goto_279

    :pswitch_e7
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_f5
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_107
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_115
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_127
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_139
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    goto/16 :goto_33

    :pswitch_153
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_279

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_171
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_33

    :pswitch_17f
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_33

    :pswitch_18d
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_199

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v10

    :cond_199
    :goto_199
    mul-int/lit8 v3, v3, 0x35

    add-int/2addr v3, v10

    goto/16 :goto_279

    :pswitch_19e
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1ac
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1b6
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1c4
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1ce
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1d8
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_1e2
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_33

    :pswitch_1f0
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_199

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v10

    goto :goto_199

    :pswitch_1fd
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    goto/16 :goto_33

    :pswitch_20d
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v4

    sget-object v5, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    if-eqz v4, :cond_e3

    goto/16 :goto_e1

    :pswitch_21b
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_225
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_233
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_23d
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_24b
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :pswitch_259
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    goto/16 :goto_33

    :pswitch_267
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/p6;->a(J)I

    move-result v4

    goto/16 :goto_33

    :cond_279
    :goto_279
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_5

    :cond_27d
    mul-int/lit8 v3, v3, 0x35

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v0, 0x7bc6f

    add-int/2addr v0, v3

    iget-boolean v1, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez v1, :cond_291

    return v0

    :cond_291
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1

    :pswitch_data_298
    .packed-switch 0x0
        :pswitch_267
        :pswitch_259
        :pswitch_24b
        :pswitch_23d
        :pswitch_233
        :pswitch_225
        :pswitch_21b
        :pswitch_20d
        :pswitch_1fd
        :pswitch_1f0
        :pswitch_1e2
        :pswitch_1d8
        :pswitch_1ce
        :pswitch_1c4
        :pswitch_1b6
        :pswitch_1ac
        :pswitch_19e
        :pswitch_18d
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_17f
        :pswitch_171
        :pswitch_153
        :pswitch_139
        :pswitch_127
        :pswitch_115
        :pswitch_107
        :pswitch_f5
        :pswitch_e7
        :pswitch_c9
        :pswitch_b3
        :pswitch_a0
        :pswitch_8d
        :pswitch_80
        :pswitch_73
        :pswitch_66
        :pswitch_55
        :pswitch_48
        :pswitch_37
        :pswitch_21
    .end packed-switch
.end method

.method public final f(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)Z
    .registers 13

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_1ef

    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v4

    const v5, 0xfffff

    and-int v6, v4, v5

    int-to-long v6, v6

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v4

    packed-switch v4, :pswitch_data_20e

    goto/16 :goto_1eb

    :pswitch_1a
    add-int/lit8 v4, v3, 0x2

    aget v4, v0, v4

    and-int/2addr v4, v5

    int-to-long v4, v4

    sget-object v8, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v8, p1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v9

    invoke-virtual {v8, p2, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v9, v4, :cond_1ff

    invoke-virtual {v8, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v8, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1eb

    goto/16 :goto_1ff

    :pswitch_3c
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_59

    :pswitch_4b
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    :goto_59
    if-nez v4, :cond_1eb

    goto/16 :goto_1ff

    :pswitch_5d
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_75
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_8b
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_9f
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_b5
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_c9
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_dd
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_f1
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_109
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_121
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/u7;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_139
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_14d
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_161
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    goto/16 :goto_1eb

    :pswitch_177
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto :goto_1eb

    :pswitch_18a
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    goto :goto_1eb

    :pswitch_19f
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    goto :goto_1eb

    :pswitch_1b4
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v5

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    if-ne v5, v4, :cond_1ff

    goto :goto_1eb

    :pswitch_1cf
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/android/gms/internal/cast/l7;->y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z

    move-result v4

    if-eqz v4, :cond_1ff

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v8

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    cmp-long v6, v8, v4

    if-nez v6, :cond_1ff

    :cond_1eb
    :goto_1eb
    add-int/lit8 v3, v3, 0x3

    goto/16 :goto_5

    :cond_1ef
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/google/android/gms/internal/cast/g8;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_200

    :cond_1ff
    :goto_1ff
    return v2

    :cond_200
    iget-boolean p2, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez p2, :cond_206

    const/4 p1, 0x1

    return p1

    :cond_206
    iget-object p2, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_20e
    .packed-switch 0x0
        :pswitch_1cf
        :pswitch_1b4
        :pswitch_19f
        :pswitch_18a
        :pswitch_177
        :pswitch_161
        :pswitch_14d
        :pswitch_139
        :pswitch_121
        :pswitch_109
        :pswitch_f1
        :pswitch_dd
        :pswitch_c9
        :pswitch_b5
        :pswitch_9f
        :pswitch_8b
        :pswitch_75
        :pswitch_5d
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_4b
        :pswitch_3c
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
    .end packed-switch
.end method

.method public final g(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V
    .registers 14

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    :goto_4
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1f8

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v2

    const v3, 0xfffff

    and-int v4, v2, v3

    int-to-long v7, v4

    aget v4, v1, v0

    invoke-static {v2}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v2

    packed-switch v2, :pswitch_data_218

    :cond_1c
    :goto_1c
    move-object v6, p1

    goto/16 :goto_1f3

    :pswitch_1f
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->w(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1c

    :pswitch_23
    invoke-virtual {p0, v4, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7, v8, p1, v2}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v2, v0, 0x2

    aget v1, v1, v2

    and-int/2addr v1, v3

    int-to-long v1, v1

    invoke-static {p1, v1, v2, v4}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    goto :goto_1c

    :pswitch_3c
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->w(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1c

    :pswitch_40
    invoke-virtual {p0, v4, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7, v8, p1, v2}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v2, v0, 0x2

    aget v1, v1, v2

    and-int/2addr v1, v3

    int-to-long v1, v1

    invoke-static {p1, v1, v2, v4}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    goto :goto_1c

    :pswitch_59
    sget-object v1, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    sget-object v1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v1, p1, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v2, Lcom/google/android/gms/internal/cast/c7;

    check-cast v1, Lcom/google/android/gms/internal/cast/c7;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_94

    iget-boolean v3, v2, Lcom/google/android/gms/internal/cast/c7;->a:Z

    if-nez v3, :cond_88

    invoke-virtual {v2}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7f

    new-instance v2, Lcom/google/android/gms/internal/cast/c7;

    invoke-direct {v2}, Lcom/google/android/gms/internal/cast/c7;-><init>()V

    goto :goto_88

    :cond_7f
    new-instance v3, Lcom/google/android/gms/internal/cast/c7;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lcom/google/android/gms/internal/cast/c7;->a:Z

    move-object v2, v3

    :cond_88
    :goto_88
    invoke-virtual {v2}, Lcom/google/android/gms/internal/cast/c7;->k()V

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_94

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/c7;->putAll(Ljava/util/Map;)V

    :cond_94
    invoke-static {v7, v8, p1, v2}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1c

    :pswitch_98
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/l7;->i:Lcom/google/android/gms/internal/cast/w6;

    invoke-virtual {v1, v7, v8, p1, p2}, Lcom/google/android/gms/internal/cast/w6;->b(JLjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_1c

    :pswitch_9f
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->v(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_1c

    :pswitch_a4
    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v6, p1

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_b9
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_ce
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_e3
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_f8
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_10d
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_122
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v7, v8, v6, p1}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_137
    move-object v6, p1

    invoke-virtual {p0, v0, v6, p2}, Lcom/google/android/gms/internal/cast/l7;->v(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_13d
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v7, v8, v6, p1}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_152
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v1

    invoke-virtual {p1, v6, v7, v8, v1}, Lcom/google/android/gms/internal/cast/o8;->c(Ljava/lang/Object;JZ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_167
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto/16 :goto_1f3

    :pswitch_17c
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto :goto_1f3

    :pswitch_190
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    invoke-static {v6, v7, v8, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto :goto_1f3

    :pswitch_1a4
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto :goto_1f3

    :pswitch_1b8
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->o(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto :goto_1f3

    :pswitch_1cc
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v1

    invoke-virtual {p1, v6, v7, v8, v1}, Lcom/google/android/gms/internal/cast/o8;->f(Ljava/lang/Object;JF)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    goto :goto_1f3

    :pswitch_1e0
    move-object v6, p1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cast/o8;->e(Ljava/lang/Object;JD)V

    invoke-virtual {p0, v0, v6}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    :cond_1f3
    :goto_1f3
    add-int/lit8 v0, v0, 0x3

    move-object p1, v6

    goto/16 :goto_4

    :cond_1f8
    move-object v6, p1

    sget-object p1, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {p1, v6}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v0

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/cast/f8;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcom/google/android/gms/internal/cast/f8;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez p1, :cond_211

    return-void

    :cond_211
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1

    :pswitch_data_218
    .packed-switch 0x0
        :pswitch_1e0
        :pswitch_1cc
        :pswitch_1b8
        :pswitch_1a4
        :pswitch_190
        :pswitch_17c
        :pswitch_167
        :pswitch_152
        :pswitch_13d
        :pswitch_137
        :pswitch_122
        :pswitch_10d
        :pswitch_f8
        :pswitch_e3
        :pswitch_ce
        :pswitch_b9
        :pswitch_a4
        :pswitch_9f
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_98
        :pswitch_59
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_3c
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_1f
    .end packed-switch
.end method

.method public final h(ILjava/lang/Object;)Z
    .registers 11

    add-int/lit8 v0, p1, 0x2

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget v0, v1, v0

    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    const-wide/32 v4, 0xfffff

    const/4 v6, 0x1

    cmp-long v7, v2, v4

    if-nez v7, :cond_10c

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result p1

    and-int v0, p1, v1

    int-to-long v0, v0

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result p1

    const-wide/16 v2, 0x0

    packed-switch p1, :pswitch_data_11c

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_2a
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_34
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto/16 :goto_119

    :pswitch_40
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_4a
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto/16 :goto_119

    :pswitch_56
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_60
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_6a
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_74
    sget-object p1, Lcom/google/android/gms/internal/cast/u5;->b:Lcom/google/android/gms/internal/cast/t5;

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/t5;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11a

    goto/16 :goto_119

    :pswitch_84
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_11a

    goto/16 :goto_119

    :pswitch_8e
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_a2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_11a

    goto/16 :goto_119

    :cond_a2
    instance-of p2, p1, Lcom/google/android/gms/internal/cast/u5;

    if-eqz p2, :cond_b0

    sget-object p2, Lcom/google/android/gms/internal/cast/u5;->b:Lcom/google/android/gms/internal/cast/t5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/t5;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11a

    goto/16 :goto_119

    :cond_b0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_b6
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result p1

    return p1

    :pswitch_bd
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto :goto_119

    :pswitch_c6
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto :goto_119

    :pswitch_d1
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_11a

    goto :goto_119

    :pswitch_da
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto :goto_119

    :pswitch_e5
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto :goto_119

    :pswitch_f0
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    if-eqz p1, :cond_11a

    goto :goto_119

    :pswitch_fd
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_11a

    goto :goto_119

    :cond_10c
    sget-object p1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p1, p2, v2, v3}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p1

    ushr-int/lit8 p2, v0, 0x14

    shl-int p2, v6, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_11a

    :goto_119
    return v6

    :cond_11a
    const/4 p1, 0x0

    return p1

    :pswitch_data_11c
    .packed-switch 0x0
        :pswitch_fd
        :pswitch_f0
        :pswitch_e5
        :pswitch_da
        :pswitch_d1
        :pswitch_c6
        :pswitch_bd
        :pswitch_b6
        :pswitch_8e
        :pswitch_84
        :pswitch_74
        :pswitch_6a
        :pswitch_60
        :pswitch_56
        :pswitch_4a
        :pswitch_40
        :pswitch_34
        :pswitch_2a
    .end packed-switch
.end method

.method public final i(IILjava/lang/Object;)Z
    .registers 6

    add-int/lit8 p2, p2, 0x2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget p2, v0, p2

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    sget-object p2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {p2, p3, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p2

    if-ne p2, p1, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/android/gms/internal/cast/y5;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez v3, :cond_49d

    iget-object v3, v0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v5, v3

    sget-object v6, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const v11, 0xfffff

    :goto_15
    if-ge v9, v5, :cond_497

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v12

    aget v13, v3, v9

    invoke-static {v12}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v14

    const/16 v15, 0x11

    const/16 v16, 0x0

    const/4 v4, 0x1

    if-gt v14, v15, :cond_3e

    add-int/lit8 v15, v9, 0x2

    aget v15, v3, v15

    const v17, 0xfffff

    and-int v7, v15, v17

    if-eq v7, v11, :cond_39

    int-to-long v10, v7

    invoke-virtual {v6, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v10

    move v11, v7

    :cond_39
    ushr-int/lit8 v7, v15, 0x14

    shl-int v7, v4, v7

    goto :goto_42

    :cond_3e
    const v17, 0xfffff

    const/4 v7, 0x0

    :goto_42
    and-int v12, v12, v17

    move v15, v5

    int-to-long v4, v12

    packed-switch v14, :pswitch_data_4a6

    goto/16 :goto_492

    :pswitch_4b
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_492

    :pswitch_5e
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->a(IJ)V

    goto/16 :goto_492

    :pswitch_6d
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    invoke-virtual {v2, v13, v4}, Lcom/google/android/gms/internal/cast/y5;->d(II)V

    goto/16 :goto_492

    :pswitch_7c
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_492

    :pswitch_8d
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_492

    :pswitch_9e
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_492

    :pswitch_af
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->s(II)V

    goto/16 :goto_492

    :pswitch_c0
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->j(ILcom/google/android/gms/internal/cast/u5;)V

    goto/16 :goto_492

    :pswitch_d3
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_492

    :pswitch_e6
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v13, v4, v2}, Lcom/google/android/gms/internal/cast/l7;->k(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_492

    :pswitch_f5
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->i(IZ)V

    goto/16 :goto_492

    :pswitch_10e
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_492

    :pswitch_11f
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_492

    :pswitch_130
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_492

    :pswitch_141
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto/16 :goto_492

    :pswitch_152
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    invoke-static {v1, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto/16 :goto_492

    :pswitch_163
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_492

    :pswitch_180
    invoke-virtual {v0, v13, v9, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v4

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_492

    :pswitch_19d
    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1a5

    goto/16 :goto_492

    :cond_1a5
    div-int/lit8 v9, v9, 0x3

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    add-int/2addr v9, v9

    aget-object v1, v1, v9

    check-cast v1, Lcom/google/android/gms/internal/cast/b7;

    throw v16

    :pswitch_1af
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    sget-object v12, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    if-eqz v4, :cond_492

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_492

    const/4 v12, 0x0

    :goto_1c6
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    if-ge v12, v13, :cond_492

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v2, v7, v13, v5}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_1c6

    :pswitch_1d6
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    const/4 v12, 0x1

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->n(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_1e4
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->m(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_1f2
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->l(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_200
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->k(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_20e
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->e(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_21c
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->p(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_22a
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->b(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_238
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->f(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_246
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->g(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_254
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->i(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_262
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->q(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_270
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->j(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_27e
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->h(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_28c
    const/4 v12, 0x1

    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v12}, Lcom/google/android/gms/internal/cast/u7;->d(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_29a
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->n(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2a7
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->m(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2b4
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->l(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2c1
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->k(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2ce
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->e(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2db
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->p(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_2e8
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2}, Lcom/google/android/gms/internal/cast/u7;->c(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_492

    :pswitch_2f5
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    sget-object v12, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    if-eqz v4, :cond_492

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_492

    const/4 v12, 0x0

    :goto_30c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    if-ge v12, v13, :cond_492

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v2, v7, v13, v5}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_30c

    :pswitch_31c
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2}, Lcom/google/android/gms/internal/cast/u7;->o(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_492

    :pswitch_329
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->b(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_336
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->f(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_343
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->g(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_350
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->i(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_35d
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->q(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_36a
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->j(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_377
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->h(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_384
    aget v7, v3, v9

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4, v2, v8}, Lcom/google/android/gms/internal/cast/u7;->d(ILjava/util/List;Lcom/google/android/gms/internal/cast/y5;Z)V

    goto/16 :goto_492

    :pswitch_391
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_492

    :pswitch_3a1
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->a(IJ)V

    goto/16 :goto_492

    :pswitch_3ad
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-virtual {v2, v13, v4}, Lcom/google/android/gms/internal/cast/y5;->d(II)V

    goto/16 :goto_492

    :pswitch_3b9
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto/16 :goto_492

    :pswitch_3c7
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto/16 :goto_492

    :pswitch_3d5
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto/16 :goto_492

    :pswitch_3e3
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->s(II)V

    goto/16 :goto_492

    :pswitch_3f1
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->j(ILcom/google/android/gms/internal/cast/u5;)V

    goto/16 :goto_492

    :pswitch_401
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-virtual {v2, v13, v4, v5}, Lcom/google/android/gms/internal/cast/y5;->c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V

    goto/16 :goto_492

    :pswitch_411
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v13, v4, v2}, Lcom/google/android/gms/internal/cast/l7;->k(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    goto/16 :goto_492

    :pswitch_41d
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->g(Ljava/lang/Object;J)Z

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->i(IZ)V

    goto :goto_492

    :pswitch_42c
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto :goto_492

    :pswitch_439
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    goto :goto_492

    :pswitch_446
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->o(II)V

    goto :goto_492

    :pswitch_453
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto :goto_492

    :pswitch_460
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    goto :goto_492

    :pswitch_46d
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->b(Ljava/lang/Object;J)F

    move-result v4

    iget-object v5, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    invoke-virtual {v5, v13, v4}, Lcom/google/android/gms/internal/cast/v5;->k(II)V

    goto :goto_492

    :pswitch_480
    and-int/2addr v7, v10

    if-eqz v7, :cond_492

    sget-object v7, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v7, v1, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->a(Ljava/lang/Object;J)D

    move-result-wide v4

    iget-object v7, v2, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v4

    invoke-virtual {v7, v13, v4, v5}, Lcom/google/android/gms/internal/cast/v5;->m(IJ)V

    :cond_492
    :goto_492
    add-int/lit8 v9, v9, 0x3

    move v5, v15

    goto/16 :goto_15

    :cond_497
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    return-void

    :cond_49d
    const/16 v16, 0x0

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    throw v16

    nop

    :pswitch_data_4a6
    .packed-switch 0x0
        :pswitch_480
        :pswitch_46d
        :pswitch_460
        :pswitch_453
        :pswitch_446
        :pswitch_439
        :pswitch_42c
        :pswitch_41d
        :pswitch_411
        :pswitch_401
        :pswitch_3f1
        :pswitch_3e3
        :pswitch_3d5
        :pswitch_3c7
        :pswitch_3b9
        :pswitch_3ad
        :pswitch_3a1
        :pswitch_391
        :pswitch_384
        :pswitch_377
        :pswitch_36a
        :pswitch_35d
        :pswitch_350
        :pswitch_343
        :pswitch_336
        :pswitch_329
        :pswitch_31c
        :pswitch_2f5
        :pswitch_2e8
        :pswitch_2db
        :pswitch_2ce
        :pswitch_2c1
        :pswitch_2b4
        :pswitch_2a7
        :pswitch_29a
        :pswitch_28c
        :pswitch_27e
        :pswitch_270
        :pswitch_262
        :pswitch_254
        :pswitch_246
        :pswitch_238
        :pswitch_22a
        :pswitch_21c
        :pswitch_20e
        :pswitch_200
        :pswitch_1f2
        :pswitch_1e4
        :pswitch_1d6
        :pswitch_1af
        :pswitch_19d
        :pswitch_180
        :pswitch_163
        :pswitch_152
        :pswitch_141
        :pswitch_130
        :pswitch_11f
        :pswitch_10e
        :pswitch_f5
        :pswitch_e6
        :pswitch_d3
        :pswitch_c0
        :pswitch_af
        :pswitch_9e
        :pswitch_8d
        :pswitch_7c
        :pswitch_6d
        :pswitch_5e
        :pswitch_4b
    .end packed-switch
.end method

.method public final n(Ljava/lang/Object;)I
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    const v4, 0xfffff

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const v8, 0xfffff

    :goto_f
    iget-object v9, v0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v10, v9

    if-ge v5, v10, :cond_5b9

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v10

    aget v11, v9, v5

    invoke-static {v10}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v12

    const/16 v13, 0x11

    const/4 v14, 0x1

    if-gt v12, v13, :cond_36

    add-int/lit8 v13, v5, 0x2

    aget v9, v9, v13

    and-int v13, v9, v4

    ushr-int/lit8 v9, v9, 0x14

    shl-int v9, v14, v9

    if-eq v13, v8, :cond_37

    int-to-long v7, v13

    invoke-virtual {v2, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v7

    move v8, v13

    goto :goto_37

    :cond_36
    const/4 v9, 0x0

    :cond_37
    :goto_37
    and-int/2addr v10, v4

    int-to-long v3, v10

    const/16 v15, 0x3f

    const/4 v10, 0x4

    const/16 v13, 0x8

    packed-switch v12, :pswitch_data_5d0

    goto/16 :goto_5b2

    :pswitch_43
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/i7;

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v3

    :goto_57
    add-int/2addr v6, v3

    goto/16 :goto_5b2

    :pswitch_5a
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    add-long v10, v3, v3

    shr-long/2addr v3, v15

    xor-long/2addr v3, v10

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    :goto_72
    add-int/2addr v3, v9

    goto :goto_57

    :pswitch_74
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    add-int v9, v3, v3

    shr-int/lit8 v3, v3, 0x1f

    xor-int/2addr v3, v9

    invoke-static {v3, v4, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_8f
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_9d
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_ab
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v3

    :goto_bf
    add-int/2addr v3, v4

    goto :goto_57

    :pswitch_c1
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3, v4, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_d7
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v3

    invoke-static {v3, v3, v4, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_f3
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/google/android/gms/internal/cast/u7;->A(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_107
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v4, :cond_127

    check-cast v3, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v3

    invoke-static {v3, v3, v4, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :cond_127
    check-cast v3, Ljava/lang/String;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->e(Ljava/lang/String;)I

    move-result v3

    goto :goto_bf

    :pswitch_134
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v14, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_142
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_150
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_15e
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v3

    goto/16 :goto_bf

    :pswitch_174
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    goto/16 :goto_72

    :pswitch_18a
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b2

    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    goto/16 :goto_72

    :pswitch_1a0
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_1ae
    invoke-virtual {v0, v11, v5, v1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_1bc
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    div-int/lit8 v4, v5, 0x3

    iget-object v9, v0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    add-int/2addr v4, v4

    aget-object v4, v9, v4

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/d7;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_5b2

    :pswitch_1cc
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    sget-object v9, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    if-eqz v9, :cond_1f0

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_1e0
    if-ge v10, v9, :cond_1f1

    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/android/gms/internal/cast/i7;

    invoke-static {v11, v13, v4}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v13

    add-int/2addr v12, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_1e0

    :cond_1f0
    const/4 v12, 0x0

    :cond_1f1
    add-int/2addr v6, v12

    goto/16 :goto_5b2

    :pswitch_1f4
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->D(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_20a
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->C(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_220
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_236
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_24c
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->t(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_262
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->F(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_278
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_290
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_2a6
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_2bc
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->y(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_2d2
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->G(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_2e8
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->z(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_2fe
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_314
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v3

    if-lez v3, :cond_5b2

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v4

    invoke-static {v3, v4, v3, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_32a
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_33b

    :goto_338
    const/4 v3, 0x0

    goto/16 :goto_57

    :cond_33b
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->D(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_345
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_354

    goto :goto_338

    :cond_354
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->C(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_35e
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_36a
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_376
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_385

    goto :goto_338

    :cond_385
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->t(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_38f
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_39e

    goto :goto_338

    :cond_39e
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->F(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_3a8
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->s(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_3b4
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/google/android/gms/internal/cast/u7;->B(ILjava/util/List;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_3c4
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->E(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_3d0
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_3e0

    const/4 v4, 0x0

    goto :goto_3e9

    :cond_3e0
    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    add-int/2addr v4, v14

    mul-int v4, v4, v3

    :goto_3e9
    add-int/2addr v6, v4

    goto/16 :goto_5b2

    :pswitch_3ec
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_3f8
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_404
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_414

    goto/16 :goto_338

    :cond_414
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->y(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_41e
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_42e

    goto/16 :goto_338

    :cond_42e
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->G(Ljava/util/List;)I

    move-result v3

    invoke-static {v11, v4, v3}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_438
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_448

    goto/16 :goto_338

    :cond_448
    invoke-static {v3}, Lcom/google/android/gms/internal/cast/u7;->z(Ljava/util/List;)I

    move-result v4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v11, v3, v4}, La3/c;->a(III)I

    move-result v3

    goto/16 :goto_57

    :pswitch_456
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_462
    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_46e
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/i7;

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_481
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    add-long v10, v3, v3

    shr-long/2addr v3, v15

    xor-long/2addr v3, v10

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    goto/16 :goto_72

    :pswitch_498
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    add-int v9, v3, v3

    shr-int/lit8 v3, v3, 0x1f

    xor-int/2addr v3, v9

    invoke-static {v3, v4, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_4b0
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_4bc
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_4c8
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v3

    goto/16 :goto_bf

    :pswitch_4db
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3, v4, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_4ee
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v3

    invoke-static {v3, v3, v4, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :pswitch_507
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/google/android/gms/internal/cast/u7;->A(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v3

    goto/16 :goto_57

    :pswitch_518
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v4, :cond_535

    check-cast v3, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v3

    invoke-static {v3, v3, v4, v6}, Landroidx/transition/j;->d(IIII)I

    move-result v6

    goto/16 :goto_5b2

    :cond_535
    check-cast v3, Ljava/lang/String;

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->e(Ljava/lang/String;)I

    move-result v3

    goto/16 :goto_bf

    :pswitch_543
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v14, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto :goto_5b2

    :pswitch_54e
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto :goto_5b2

    :pswitch_559
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto :goto_5b2

    :pswitch_564
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    shl-int/lit8 v4, v11, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v3

    goto/16 :goto_bf

    :pswitch_577
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    goto/16 :goto_72

    :pswitch_58a
    and-int/2addr v9, v7

    if-eqz v9, :cond_5b2

    invoke-virtual {v2, v1, v3, v4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    shl-int/lit8 v9, v11, 0x3

    invoke-static {v9}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v9

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v3

    goto/16 :goto_72

    :pswitch_59d
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v10, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    goto :goto_5b2

    :pswitch_5a8
    and-int v3, v7, v9

    if-eqz v3, :cond_5b2

    shl-int/lit8 v3, v11, 0x3

    invoke-static {v3, v13, v6}, Landroidx/appcompat/app/t;->a(III)I

    move-result v6

    :cond_5b2
    :goto_5b2
    add-int/lit8 v5, v5, 0x3

    const v4, 0xfffff

    goto/16 :goto_f

    :cond_5b9
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/cast/f8;->a(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v2, v6

    iget-boolean v3, v0, Lcom/google/android/gms/internal/cast/l7;->d:Z

    if-nez v3, :cond_5c9

    return v2

    :cond_5c9
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/l7;->k:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 v1, 0x0

    throw v1

    :pswitch_data_5d0
    .packed-switch 0x0
        :pswitch_5a8
        :pswitch_59d
        :pswitch_58a
        :pswitch_577
        :pswitch_564
        :pswitch_559
        :pswitch_54e
        :pswitch_543
        :pswitch_518
        :pswitch_507
        :pswitch_4ee
        :pswitch_4db
        :pswitch_4c8
        :pswitch_4bc
        :pswitch_4b0
        :pswitch_498
        :pswitch_481
        :pswitch_46e
        :pswitch_462
        :pswitch_456
        :pswitch_438
        :pswitch_41e
        :pswitch_404
        :pswitch_3f8
        :pswitch_3ec
        :pswitch_3d0
        :pswitch_3c4
        :pswitch_3b4
        :pswitch_3a8
        :pswitch_38f
        :pswitch_376
        :pswitch_36a
        :pswitch_35e
        :pswitch_345
        :pswitch_32a
        :pswitch_314
        :pswitch_2fe
        :pswitch_2e8
        :pswitch_2d2
        :pswitch_2bc
        :pswitch_2a6
        :pswitch_290
        :pswitch_278
        :pswitch_262
        :pswitch_24c
        :pswitch_236
        :pswitch_220
        :pswitch_20a
        :pswitch_1f4
        :pswitch_1cc
        :pswitch_1bc
        :pswitch_1ae
        :pswitch_1a0
        :pswitch_18a
        :pswitch_174
        :pswitch_15e
        :pswitch_150
        :pswitch_142
        :pswitch_134
        :pswitch_107
        :pswitch_f3
        :pswitch_d7
        :pswitch_c1
        :pswitch_ab
        :pswitch_9d
        :pswitch_8f
        :pswitch_74
        :pswitch_5a
        :pswitch_43
    .end packed-switch
.end method

.method public final o(Ljava/lang/Object;)I
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/l7;->m:Lsun/misc/Unsafe;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    iget-object v4, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    array-length v5, v4

    if-ge v2, v5, :cond_61d

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v5

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/l7;->q(I)I

    move-result v6

    aget v7, v4, v2

    const v8, 0xfffff

    and-int/2addr v5, v8

    int-to-long v8, v5

    sget-object v5, Lcom/google/android/gms/internal/cast/e6;->b:Lcom/google/android/gms/internal/cast/e6;

    iget v5, v5, Lcom/google/android/gms/internal/cast/e6;->a:I

    if-lt v6, v5, :cond_29

    sget-object v5, Lcom/google/android/gms/internal/cast/e6;->c:Lcom/google/android/gms/internal/cast/e6;

    iget v5, v5, Lcom/google/android/gms/internal/cast/e6;->a:I

    if-gt v6, v5, :cond_29

    add-int/lit8 v5, v2, 0x2

    aget v4, v4, v5

    :cond_29
    const/4 v4, 0x1

    const/16 v5, 0x3f

    const/4 v10, 0x4

    const/16 v11, 0x8

    packed-switch v6, :pswitch_data_62a

    goto/16 :goto_619

    :pswitch_34
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/i7;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v4

    :goto_4a
    add-int/2addr v3, v4

    goto/16 :goto_619

    :pswitch_4d
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v8

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    add-long v6, v8, v8

    shr-long/2addr v8, v5

    xor-long/2addr v6, v8

    invoke-static {v6, v7}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v5

    :goto_65
    add-int/2addr v5, v4

    add-int/2addr v3, v5

    goto/16 :goto_619

    :pswitch_69
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    add-int v6, v4, v4

    shr-int/lit8 v4, v4, 0x1f

    xor-int/2addr v4, v6

    invoke-static {v4, v5, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_84
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_92
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_a0
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v4

    :goto_b4
    add-int/2addr v4, v5

    goto :goto_4a

    :pswitch_b6
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4, v5, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_cc
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v4

    invoke-static {v4, v4, v5, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_ea
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/google/android/gms/internal/cast/u7;->A(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_100
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v5, :cond_122

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v4

    invoke-static {v4, v4, v5, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :cond_122
    check-cast v4, Ljava/lang/String;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->e(Ljava/lang/String;)I

    move-result v4

    goto :goto_b4

    :pswitch_12f
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_619

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5, v4, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_13d
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_14b
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_159
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->p(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v4

    goto/16 :goto_b4

    :pswitch_16f
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    shl-int/lit8 v6, v7, 0x3

    invoke-static {v6}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v6

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v4

    :goto_183
    add-int/2addr v4, v6

    goto/16 :goto_4a

    :pswitch_186
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    invoke-static {p1, v8, v9}, Lcom/google/android/gms/internal/cast/l7;->s(Ljava/lang/Object;J)J

    move-result-wide v4

    shl-int/lit8 v6, v7, 0x3

    invoke-static {v6}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v6

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v4

    goto :goto_183

    :pswitch_19b
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_1a9
    invoke-virtual {p0, v7, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_1b7
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    div-int/lit8 v5, v2, 0x3

    iget-object v6, p0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    add-int/2addr v5, v5

    aget-object v5, v6, v5

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/d7;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_619

    :pswitch_1c9
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    sget-object v6, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-eqz v6, :cond_1ef

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1df
    if-ge v8, v6, :cond_1f0

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/cast/i7;

    invoke-static {v7, v10, v5}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v10

    add-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_1df

    :cond_1ef
    const/4 v9, 0x0

    :cond_1f0
    add-int/2addr v3, v9

    goto/16 :goto_619

    :pswitch_1f3
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->D(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_209
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->C(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_21f
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_235
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_24b
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->t(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_261
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->F(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_277
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_28f
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_2a5
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_2bb
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->y(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_2d1
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->G(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_2e7
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->z(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_2fd
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->v(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_313
    invoke-virtual {v0, p1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->x(Ljava/util/List;)I

    move-result v4

    if-lez v4, :cond_619

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result v5

    invoke-static {v4, v5, v4, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_329
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_33c

    :goto_339
    const/4 v4, 0x0

    goto/16 :goto_4a

    :cond_33c
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->D(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_346
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_357

    goto :goto_339

    :cond_357
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->C(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_361
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_36f
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_37d
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_38e

    goto :goto_339

    :cond_38e
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->t(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_398
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_3a9

    goto :goto_339

    :cond_3a9
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->F(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_3b3
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->s(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_3c1
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/google/android/gms/internal/cast/u7;->B(ILjava/util/List;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_3d3
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->E(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_3e1
    sget-object v5, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v5, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v6, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_3f3

    const/4 v6, 0x0

    goto :goto_3fc

    :cond_3f3
    shl-int/lit8 v6, v7, 0x3

    invoke-static {v6}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v6

    add-int/2addr v6, v4

    mul-int v6, v6, v5

    :goto_3fc
    add-int/2addr v3, v6

    goto/16 :goto_619

    :pswitch_3ff
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_40d
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_41b
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_42d

    goto/16 :goto_339

    :cond_42d
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->y(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_437
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_449

    goto/16 :goto_339

    :cond_449
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->G(Ljava/util/List;)I

    move-result v4

    invoke-static {v7, v5, v4}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_453
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_465

    goto/16 :goto_339

    :cond_465
    invoke-static {v4}, Lcom/google/android/gms/internal/cast/u7;->z(Ljava/util/List;)I

    move-result v5

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v7, v4, v5}, La3/c;->a(III)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_473
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->u(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_481
    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v7, v4}, Lcom/google/android/gms/internal/cast/u7;->w(ILjava/util/List;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_48f
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/i7;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/google/android/gms/internal/cast/x5;->c(ILcom/google/android/gms/internal/cast/i7;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_4a7
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v8

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v4

    add-long v6, v8, v8

    shr-long/2addr v8, v5

    xor-long/2addr v6, v8

    invoke-static {v6, v7}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v5

    goto/16 :goto_65

    :pswitch_4c3
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    add-int v6, v4, v4

    shr-int/lit8 v4, v4, 0x1f

    xor-int/2addr v4, v6

    invoke-static {v4, v5, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_4e0
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_4ee
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_4fc
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v4

    goto/16 :goto_b4

    :pswitch_514
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4, v5, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_52c
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v4

    invoke-static {v4, v4, v5, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :pswitch_54a
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/l7;->t(I)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/google/android/gms/internal/cast/u7;->A(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)I

    move-result v4

    goto/16 :goto_4a

    :pswitch_560
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v5, :cond_582

    check-cast v4, Lcom/google/android/gms/internal/cast/u5;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v4

    invoke-static {v4, v4, v5, v3}, Landroidx/transition/j;->d(IIII)I

    move-result v3

    goto/16 :goto_619

    :cond_582
    check-cast v4, Ljava/lang/String;

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->e(Ljava/lang/String;)I

    move-result v4

    goto/16 :goto_b4

    :pswitch_590
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_619

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5, v4, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto/16 :goto_619

    :pswitch_59e
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto :goto_619

    :pswitch_5ab
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto :goto_619

    :pswitch_5b8
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v4

    shl-int/lit8 v5, v7, 0x3

    invoke-static {v5}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v5

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/x5;->d(I)I

    move-result v4

    goto/16 :goto_b4

    :pswitch_5d0
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    shl-int/lit8 v6, v7, 0x3

    invoke-static {v6}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v6

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v4

    goto/16 :goto_183

    :pswitch_5e8
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    sget-object v4, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v4, p1, v8, v9}, Lcom/google/android/gms/internal/cast/o8;->k(Ljava/lang/Object;J)J

    move-result-wide v4

    shl-int/lit8 v6, v7, 0x3

    invoke-static {v6}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v6

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/cast/x5;->b(J)I

    move-result v4

    goto/16 :goto_183

    :pswitch_600
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v10, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    goto :goto_619

    :pswitch_60d
    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_619

    shl-int/lit8 v4, v7, 0x3

    invoke-static {v4, v11, v3}, Landroidx/appcompat/app/t;->a(III)I

    move-result v3

    :cond_619
    :goto_619
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_5

    :cond_61d
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->j:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->a(Ljava/lang/Object;)I

    move-result p1

    add-int/2addr p1, v3

    return p1

    nop

    :pswitch_data_62a
    .packed-switch 0x0
        :pswitch_60d
        :pswitch_600
        :pswitch_5e8
        :pswitch_5d0
        :pswitch_5b8
        :pswitch_5ab
        :pswitch_59e
        :pswitch_590
        :pswitch_560
        :pswitch_54a
        :pswitch_52c
        :pswitch_514
        :pswitch_4fc
        :pswitch_4ee
        :pswitch_4e0
        :pswitch_4c3
        :pswitch_4a7
        :pswitch_48f
        :pswitch_481
        :pswitch_473
        :pswitch_453
        :pswitch_437
        :pswitch_41b
        :pswitch_40d
        :pswitch_3ff
        :pswitch_3e1
        :pswitch_3d3
        :pswitch_3c1
        :pswitch_3b3
        :pswitch_398
        :pswitch_37d
        :pswitch_36f
        :pswitch_361
        :pswitch_346
        :pswitch_329
        :pswitch_313
        :pswitch_2fd
        :pswitch_2e7
        :pswitch_2d1
        :pswitch_2bb
        :pswitch_2a5
        :pswitch_28f
        :pswitch_277
        :pswitch_261
        :pswitch_24b
        :pswitch_235
        :pswitch_21f
        :pswitch_209
        :pswitch_1f3
        :pswitch_1c9
        :pswitch_1b7
        :pswitch_1a9
        :pswitch_19b
        :pswitch_186
        :pswitch_16f
        :pswitch_159
        :pswitch_14b
        :pswitch_13d
        :pswitch_12f
        :pswitch_100
        :pswitch_ea
        :pswitch_cc
        :pswitch_b6
        :pswitch_a0
        :pswitch_92
        :pswitch_84
        :pswitch_69
        :pswitch_4d
        :pswitch_34
    .end packed-switch
.end method

.method public final r(I)I
    .registers 3

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget p1, v0, p1

    return p1
.end method

.method public final t(I)Lcom/google/android/gms/internal/cast/t7;
    .registers 5

    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->b:[Ljava/lang/Object;

    aget-object v1, v0, p1

    check-cast v1, Lcom/google/android/gms/internal/cast/t7;

    if-eqz v1, :cond_c

    return-object v1

    :cond_c
    sget-object v1, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    add-int/lit8 v2, p1, 0x1

    aget-object v2, v0, v2

    check-cast v2, Ljava/lang/Class;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/cast/q7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v1

    aput-object v1, v0, p1

    return-object v1
.end method

.method public final v(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    invoke-virtual {p0, p1, p3}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_32

    :cond_10
    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p3, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    if-eqz v3, :cond_2a

    if-nez p3, :cond_1f

    goto :goto_2a

    :cond_1f
    invoke-static {v3, p3}, Lcom/google/android/gms/internal/cast/p6;->b(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/i6;

    move-result-object p3

    invoke-static {v0, v1, p2, p3}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    return-void

    :cond_2a
    :goto_2a
    if-eqz p3, :cond_32

    invoke-static {v0, v1, p2, p3}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->x(ILjava/lang/Object;)V

    :cond_32
    :goto_32
    return-void
.end method

.method public final w(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 11

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/l7;->r(I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget v2, v1, p1

    const v3, 0xfffff

    and-int/2addr v0, v3

    int-to-long v4, v0

    invoke-virtual {p0, v2, p1, p3}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_4c

    :cond_14
    invoke-virtual {p0, v2, p1, p2}, Lcom/google/android/gms/internal/cast/l7;->i(IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p2, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    sget-object v6, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v6, p3, v4, v5}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    if-eqz v0, :cond_3e

    if-nez p3, :cond_2d

    goto :goto_3e

    :cond_2d
    invoke-static {v0, p3}, Lcom/google/android/gms/internal/cast/p6;->b(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/i6;

    move-result-object p3

    invoke-static {v4, v5, p2, p3}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x2

    aget p1, v1, p1

    and-int/2addr p1, v3

    int-to-long v0, p1

    invoke-static {p2, v0, v1, v2}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    return-void

    :cond_3e
    :goto_3e
    if-eqz p3, :cond_4c

    invoke-static {v4, v5, p2, p3}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x2

    aget p1, v1, p1

    and-int/2addr p1, v3

    int-to-long v0, p1

    invoke-static {p2, v0, v1, v2}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public final x(ILjava/lang/Object;)V
    .registers 8

    add-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l7;->a:[I

    aget p1, v0, p1

    const v0, 0xfffff

    and-int/2addr v0, p1

    int-to-long v0, v0

    const-wide/32 v2, 0xfffff

    cmp-long v4, v0, v2

    if-nez v4, :cond_13

    return-void

    :cond_13
    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p2, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v2

    ushr-int/lit8 p1, p1, 0x14

    const/4 v3, 0x1

    shl-int p1, v3, p1

    or-int/2addr p1, v2

    invoke-static {p2, v0, v1, p1}, Lcom/google/android/gms/internal/cast/p8;->g(Ljava/lang/Object;JI)V

    return-void
.end method

.method public final y(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;I)Z
    .registers 4

    invoke-virtual {p0, p3, p1}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p3, p2}, Lcom/google/android/gms/internal/cast/l7;->h(ILjava/lang/Object;)Z

    move-result p2

    if-ne p1, p2, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method
