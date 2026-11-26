###### Class e5.b (e5.b)
.class public final Le5/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I

.field public static final c:[I

.field public static final d:[I

.field public static final e:[I

.field public static final f:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x3

    const/4 v1, 0x6

    const/4 v2, 0x1

    const/4 v3, 0x2

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Le5/b;->a:[I

    const v0, 0xac44

    const/16 v1, 0x7d00

    const v2, 0xbb80

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Le5/b;->b:[I

    const/16 v0, 0x5622

    const/16 v1, 0x3e80

    const/16 v2, 0x5dc0

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Le5/b;->c:[I

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_3e

    sput-object v0, Le5/b;->d:[I

    const/16 v0, 0x13

    new-array v1, v0, [I

    fill-array-data v1, :array_52

    sput-object v1, Le5/b;->e:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_7c

    sput-object v0, Le5/b;->f:[I

    return-void

    :array_3e
    .array-data 4
        0x2
        0x1
        0x2
        0x3
        0x3
        0x4
        0x4
        0x5
    .end array-data

    :array_52
    .array-data 4
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x140
        0x180
        0x1c0
        0x200
        0x240
        0x280
    .end array-data

    :array_7c
    .array-data 4
        0x45
        0x57
        0x68
        0x79
        0x8b
        0xae
        0xd0
        0xf3
        0x116
        0x15c
        0x1a1
        0x1e7
        0x22d
        0x2b8
        0x343
        0x3cf
        0x45a
        0x4e5
        0x571
    .end array-data
.end method

.method public static a(II)I
    .registers 4

    div-int/lit8 v0, p1, 0x2

    if-ltz p0, :cond_2f

    const/4 v1, 0x3

    if-ge p0, v1, :cond_2f

    if-ltz p1, :cond_2f

    const/16 v1, 0x13

    if-lt v0, v1, :cond_e

    goto :goto_2f

    :cond_e
    sget-object v1, Le5/b;->b:[I

    aget p0, v1, p0

    const v1, 0xac44

    if-ne p0, v1, :cond_21

    sget-object p0, Le5/b;->f:[I

    aget p0, p0, v0

    rem-int/lit8 p1, p1, 0x2

    add-int/2addr p1, p0

    mul-int/lit8 p1, p1, 0x2

    return p1

    :cond_21
    sget-object p1, Le5/b;->e:[I

    aget p1, p1, v0

    const/16 v0, 0x7d00

    if-ne p0, v0, :cond_2c

    mul-int/lit8 p1, p1, 0x6

    return p1

    :cond_2c
    mul-int/lit8 p1, p1, 0x4

    return p1

    :cond_2f
    :goto_2f
    const/4 p0, -0x1

    return p0
.end method

.method public static b(Ld7/w;)Le5/b$a;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Ld7/w;->b:I

    const/16 v2, 0x8

    mul-int/lit8 v1, v1, 0x8

    iget v3, v0, Ld7/w;->c:I

    add-int/2addr v1, v3

    const/16 v3, 0x28

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Ld7/w;->f(I)I

    move-result v4

    const/4 v6, 0x1

    const/16 v7, 0xa

    if-le v4, v7, :cond_1c

    const/4 v4, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v4, 0x0

    :goto_1d
    invoke-virtual {v0, v1}, Ld7/w;->j(I)V

    sget-object v1, Le5/b;->d:[I

    sget-object v8, Le5/b;->b:[I

    const/4 v9, -0x1

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v4, :cond_22c

    const/16 v4, 0x10

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    invoke-virtual {v0, v12}, Ld7/w;->f(I)I

    move-result v13

    if-eqz v13, :cond_3d

    if-eq v13, v6, :cond_3b

    if-eq v13, v12, :cond_39

    goto :goto_3e

    :cond_39
    const/4 v9, 0x2

    goto :goto_3e

    :cond_3b
    const/4 v9, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v9, 0x0

    :goto_3e
    invoke-virtual {v0, v11}, Ld7/w;->l(I)V

    const/16 v13, 0xb

    invoke-virtual {v0, v13}, Ld7/w;->f(I)I

    move-result v13

    add-int/2addr v13, v6

    mul-int/lit8 v13, v13, 0x2

    invoke-virtual {v0, v12}, Ld7/w;->f(I)I

    move-result v14

    if-ne v14, v11, :cond_5b

    sget-object v8, Le5/b;->c:[I

    invoke-virtual {v0, v12}, Ld7/w;->f(I)I

    move-result v15

    aget v8, v8, v15

    const/4 v5, 0x6

    const/4 v15, 0x3

    goto :goto_67

    :cond_5b
    invoke-virtual {v0, v12}, Ld7/w;->f(I)I

    move-result v15

    sget-object v16, Le5/b;->a:[I

    aget v16, v16, v15

    aget v8, v8, v14

    move/from16 v5, v16

    :goto_67
    mul-int/lit16 v10, v5, 0x100

    invoke-virtual {v0, v11}, Ld7/w;->f(I)I

    move-result v12

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v19

    aget v1, v1, v12

    add-int v1, v1, v19

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v7

    if-eqz v7, :cond_81

    invoke-virtual {v0, v2}, Ld7/w;->l(I)V

    :cond_81
    if-nez v12, :cond_8f

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v7

    if-eqz v7, :cond_8f

    invoke-virtual {v0, v2}, Ld7/w;->l(I)V

    :cond_8f
    if-ne v9, v6, :cond_9a

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v7

    if-eqz v7, :cond_9a

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_9a
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    const/4 v7, 0x4

    if-eqz v4, :cond_1c0

    const/4 v4, 0x2

    if-le v12, v4, :cond_a7

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_a7
    and-int/lit8 v18, v12, 0x1

    if-eqz v18, :cond_b2

    if-le v12, v4, :cond_b2

    const/4 v4, 0x6

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    goto :goto_b3

    :cond_b2
    const/4 v4, 0x6

    :goto_b3
    and-int/lit8 v17, v12, 0x4

    if-eqz v17, :cond_ba

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_ba
    if-eqz v19, :cond_c5

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_c5

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    :cond_c5
    if-nez v9, :cond_1c0

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_d2

    const/4 v4, 0x6

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    goto :goto_d3

    :cond_d2
    const/4 v4, 0x6

    :goto_d3
    if-nez v12, :cond_de

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v17

    if-eqz v17, :cond_de

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_de
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v17

    if-eqz v17, :cond_e7

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_e7
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ld7/w;->f(I)I

    move-result v2

    if-ne v2, v6, :cond_f3

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    goto/16 :goto_18d

    :cond_f3
    if-ne v2, v4, :cond_fd

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ld7/w;->l(I)V

    :cond_fa
    const/4 v4, 0x2

    goto/16 :goto_18d

    :cond_fd
    if-ne v2, v11, :cond_fa

    invoke-virtual {v0, v3}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_163

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_115

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_115
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_11e

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_11e
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_127

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_127
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_130

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_130
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_139

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_139
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_142

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_142
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_14b

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_14b
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_163

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_15a

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_15a
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_163

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_163
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_181

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_181

    const/4 v4, 0x7

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_181

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_181
    const/4 v4, 0x2

    const/16 v19, 0x8

    add-int/2addr v2, v4

    mul-int/lit8 v2, v2, 0x8

    invoke-virtual {v0, v2}, Ld7/w;->l(I)V

    invoke-virtual {v0}, Ld7/w;->c()V

    :goto_18d
    if-ge v12, v4, :cond_1a5

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    const/16 v4, 0xe

    if-eqz v2, :cond_19a

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_19a
    if-nez v12, :cond_1a5

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_1a5

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_1a5
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_1c0

    if-nez v15, :cond_1b1

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    goto :goto_1c0

    :cond_1b1
    const/4 v2, 0x0

    :goto_1b2
    if-ge v2, v5, :cond_1c0

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_1bd

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    :cond_1bd
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b2

    :cond_1c0
    :goto_1c0
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_1f0

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    const/4 v4, 0x2

    if-ne v12, v4, :cond_1cf

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_1cf
    const/4 v2, 0x6

    if-lt v12, v2, :cond_1d5

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_1d5
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    const/16 v4, 0x8

    if-eqz v2, :cond_1e0

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_1e0
    if-nez v12, :cond_1eb

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_1eb

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_1eb
    if-ge v14, v11, :cond_1f0

    invoke-virtual {v0}, Ld7/w;->k()V

    :cond_1f0
    if-nez v9, :cond_1f7

    if-eq v15, v11, :cond_1f7

    invoke-virtual {v0}, Ld7/w;->k()V

    :cond_1f7
    const/4 v4, 0x2

    if-ne v9, v4, :cond_204

    if-eq v15, v11, :cond_202

    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_204

    :cond_202
    const/4 v4, 0x6

    goto :goto_206

    :cond_204
    const/4 v4, 0x6

    goto :goto_209

    :goto_206
    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :goto_209
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_220

    invoke-virtual {v0, v4}, Ld7/w;->f(I)I

    move-result v2

    if-ne v2, v6, :cond_220

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ld7/w;->f(I)I

    move-result v0

    if-ne v0, v6, :cond_220

    const-string v0, "audio/eac3-joc"

    goto :goto_222

    :cond_220
    const-string v0, "audio/eac3"

    :goto_222
    move-object v15, v0

    move/from16 v17, v8

    move/from16 v19, v10

    :goto_227
    move/from16 v16, v1

    move/from16 v18, v13

    goto :goto_27a

    :cond_22c
    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ld7/w;->l(I)V

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ld7/w;->f(I)I

    move-result v2

    if-ne v2, v11, :cond_23b

    const/4 v3, 0x0

    :goto_239
    const/4 v4, 0x6

    goto :goto_23e

    :cond_23b
    const-string v3, "audio/ac3"

    goto :goto_239

    :goto_23e
    invoke-virtual {v0, v4}, Ld7/w;->f(I)I

    move-result v4

    invoke-static {v2, v4}, Le5/b;->a(II)I

    move-result v13

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    invoke-virtual {v0, v11}, Ld7/w;->f(I)I

    move-result v4

    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_25a

    if-eq v4, v6, :cond_25a

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    goto :goto_25b

    :cond_25a
    const/4 v5, 0x2

    :goto_25b
    and-int/lit8 v6, v4, 0x4

    if-eqz v6, :cond_262

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    :cond_262
    if-ne v4, v5, :cond_267

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    :cond_267
    if-ge v2, v11, :cond_26b

    aget v9, v8, v2

    :cond_26b
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v0

    aget v1, v1, v4

    add-int/2addr v1, v0

    const/16 v10, 0x600

    move-object v15, v3

    move/from16 v17, v9

    const/16 v19, 0x600

    goto :goto_227

    :goto_27a
    new-instance v14, Le5/b$a;

    invoke-direct/range {v14 .. v19}, Le5/b$a;-><init>(Ljava/lang/String;IIII)V

    return-object v14
.end method

###### Class e5.b.a (e5.b$a)
.class public final Le5/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IIII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/b$a;->a:Ljava/lang/String;

    iput p2, p0, Le5/b$a;->c:I

    iput p3, p0, Le5/b$a;->b:I

    iput p4, p0, Le5/b$a;->d:I

    iput p5, p0, Le5/b$a;->e:I

    return-void
.end method
