###### Class d7.t (d7.t)
.class public final Ld7/t;
.super Ljava/lang/Object;


# static fields
.field public static final a:[B

.field public static final b:[F

.field public static final c:Ljava/lang/Object;

.field public static d:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_20

    sput-object v0, Ld7/t;->a:[B

    const/16 v0, 0x11

    new-array v0, v0, [F

    fill-array-data v0, :array_26

    sput-object v0, Ld7/t;->b:[F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/t;->c:Ljava/lang/Object;

    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Ld7/t;->d:[I

    return-void

    nop

    :array_20
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    :array_26
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x400ba2e9
        0x3fe8ba2f
        0x403a2e8c
        0x401b26ca
        0x3fd1745d
        0x3fae8ba3
        0x3ff83e10
        0x3fcede62
        0x3faaaaab
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public static a([Z)V
    .registers 3

    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    const/4 v1, 0x1

    aput-boolean v0, p0, v1

    const/4 v1, 0x2

    aput-boolean v0, p0, v1

    return-void
.end method

.method public static b([BII[Z)I
    .registers 12

    sub-int v0, p2, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_8

    const/4 v3, 0x1

    goto :goto_9

    :cond_8
    const/4 v3, 0x0

    :goto_9
    invoke-static {v3}, Ld7/a;->d(Z)V

    if-nez v0, :cond_f

    return p2

    :cond_f
    aget-boolean v3, p3, v1

    if-eqz v3, :cond_19

    invoke-static {p3}, Ld7/t;->a([Z)V

    add-int/lit8 p1, p1, -0x3

    return p1

    :cond_19
    const/4 v3, 0x2

    if-le v0, v2, :cond_29

    aget-boolean v4, p3, v2

    if-eqz v4, :cond_29

    aget-byte v4, p0, p1

    if-ne v4, v2, :cond_29

    invoke-static {p3}, Ld7/t;->a([Z)V

    sub-int/2addr p1, v3

    return p1

    :cond_29
    if-le v0, v3, :cond_3e

    aget-boolean v4, p3, v3

    if-eqz v4, :cond_3e

    aget-byte v4, p0, p1

    if-nez v4, :cond_3e

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    if-ne v4, v2, :cond_3e

    invoke-static {p3}, Ld7/t;->a([Z)V

    sub-int/2addr p1, v2

    return p1

    :cond_3e
    add-int/lit8 v4, p2, -0x1

    add-int/2addr p1, v3

    :goto_41
    if-ge p1, v4, :cond_61

    aget-byte v5, p0, p1

    and-int/lit16 v6, v5, 0xfe

    if-eqz v6, :cond_4a

    goto :goto_5e

    :cond_4a
    add-int/lit8 v6, p1, -0x2

    aget-byte v7, p0, v6

    if-nez v7, :cond_5c

    add-int/lit8 v7, p1, -0x1

    aget-byte v7, p0, v7

    if-nez v7, :cond_5c

    if-ne v5, v2, :cond_5c

    invoke-static {p3}, Ld7/t;->a([Z)V

    return v6

    :cond_5c
    add-int/lit8 p1, p1, -0x2

    :goto_5e
    add-int/lit8 p1, p1, 0x3

    goto :goto_41

    :cond_61
    if-le v0, v3, :cond_77

    add-int/lit8 p1, p2, -0x3

    aget-byte p1, p0, p1

    if-nez p1, :cond_75

    add-int/lit8 p1, p2, -0x2

    aget-byte p1, p0, p1

    if-nez p1, :cond_75

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_75

    :goto_73
    const/4 p1, 0x1

    goto :goto_91

    :cond_75
    const/4 p1, 0x0

    goto :goto_91

    :cond_77
    if-ne v0, v3, :cond_88

    aget-boolean p1, p3, v3

    if-eqz p1, :cond_75

    add-int/lit8 p1, p2, -0x2

    aget-byte p1, p0, p1

    if-nez p1, :cond_75

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_75

    goto :goto_73

    :cond_88
    aget-boolean p1, p3, v2

    if-eqz p1, :cond_75

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_75

    goto :goto_73

    :goto_91
    aput-boolean p1, p3, v1

    if-le v0, v2, :cond_a3

    add-int/lit8 p1, p2, -0x2

    aget-byte p1, p0, p1

    if-nez p1, :cond_a1

    aget-byte p1, p0, v4

    if-nez p1, :cond_a1

    :goto_9f
    const/4 p1, 0x1

    goto :goto_ac

    :cond_a1
    const/4 p1, 0x0

    goto :goto_ac

    :cond_a3
    aget-boolean p1, p3, v3

    if-eqz p1, :cond_a1

    aget-byte p1, p0, v4

    if-nez p1, :cond_a1

    goto :goto_9f

    :goto_ac
    aput-boolean p1, p3, v2

    aget-byte p0, p0, v4

    if-nez p0, :cond_b3

    const/4 v1, 0x1

    :cond_b3
    aput-boolean v1, p3, v3

    return p2
.end method

.method public static c(I[BI)Ld7/t$b;
    .registers 25

    new-instance v0, Lb5/l;

    move/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v2, v1, v3}, Lb5/l;-><init>([BII)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lb5/l;->l(I)V

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v3

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v4

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v5

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v6

    const/16 v2, 0x64

    const/4 v7, 0x3

    const/4 v9, 0x1

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x6e

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x7a

    if-eq v3, v2, :cond_4e

    const/16 v2, 0xf4

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x2c

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x53

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x56

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x76

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x80

    if-eq v3, v2, :cond_4e

    const/16 v2, 0x8a

    if-ne v3, v2, :cond_4b

    goto :goto_4e

    :cond_4b
    const/4 v2, 0x1

    const/4 v10, 0x0

    goto :goto_a2

    :cond_4e
    :goto_4e
    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v2

    if-ne v2, v7, :cond_59

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v11

    goto :goto_5a

    :cond_59
    const/4 v11, 0x0

    :goto_5a
    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0}, Lb5/l;->k()V

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v12

    if-eqz v12, :cond_a1

    if-eq v2, v7, :cond_6e

    const/16 v12, 0x8

    goto :goto_70

    :cond_6e
    const/16 v12, 0xc

    :goto_70
    const/4 v13, 0x0

    :goto_71
    if-ge v13, v12, :cond_a1

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v14

    if-eqz v14, :cond_9e

    const/4 v14, 0x6

    if-ge v13, v14, :cond_7f

    const/16 v14, 0x10

    goto :goto_81

    :cond_7f
    const/16 v14, 0x40

    :goto_81
    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x8

    :goto_86
    if-ge v15, v14, :cond_9e

    if-eqz v16, :cond_96

    invoke-virtual {v0}, Lb5/l;->h()I

    move-result v16

    add-int v10, v16, v17

    add-int/lit16 v10, v10, 0x100

    rem-int/lit16 v10, v10, 0x100

    move/from16 v16, v10

    :cond_96
    if-nez v16, :cond_99

    goto :goto_9b

    :cond_99
    move/from16 v17, v16

    :goto_9b
    add-int/lit8 v15, v15, 0x1

    goto :goto_86

    :cond_9e
    add-int/lit8 v13, v13, 0x1

    goto :goto_71

    :cond_a1
    move v10, v11

    :goto_a2
    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v11

    add-int/lit8 v12, v11, 0x4

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v13

    if-nez v13, :cond_bd

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v11

    add-int/lit8 v11, v11, 0x4

    move/from16 v16, v10

    move v14, v11

    const/16 p1, 0x10

    const/16 p2, 0x1

    :goto_bb
    const/4 v15, 0x0

    goto :goto_eb

    :cond_bd
    if-ne v13, v9, :cond_e3

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v11

    invoke-virtual {v0}, Lb5/l;->h()I

    invoke-virtual {v0}, Lb5/l;->h()I

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v14

    int-to-long v14, v14

    move/from16 v16, v10

    const/16 p1, 0x10

    const/16 p2, 0x1

    const/4 v8, 0x0

    :goto_d5
    int-to-long v9, v8

    cmp-long v17, v9, v14

    if-gez v17, :cond_e0

    invoke-virtual {v0}, Lb5/l;->g()I

    add-int/lit8 v8, v8, 0x1

    goto :goto_d5

    :cond_e0
    move v15, v11

    const/4 v14, 0x0

    goto :goto_eb

    :cond_e3
    move/from16 v16, v10

    const/16 p1, 0x10

    const/16 p2, 0x1

    const/4 v14, 0x0

    goto :goto_bb

    :goto_eb
    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0}, Lb5/l;->k()V

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v11

    rsub-int/lit8 v10, v11, 0x2

    mul-int v9, v9, v10

    if-nez v11, :cond_10a

    invoke-virtual {v0}, Lb5/l;->k()V

    :cond_10a
    invoke-virtual {v0}, Lb5/l;->k()V

    mul-int/lit8 v8, v8, 0x10

    mul-int/lit8 v9, v9, 0x10

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v17

    if-eqz v17, :cond_145

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v17

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v18

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v19

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v20

    if-nez v2, :cond_12b

    const/4 v7, 0x1

    goto :goto_139

    :cond_12b
    const/16 v21, 0x2

    if-ne v2, v7, :cond_132

    const/4 v7, 0x1

    :goto_130
    const/4 v1, 0x1

    goto :goto_134

    :cond_132
    const/4 v7, 0x2

    goto :goto_130

    :goto_134
    if-ne v2, v1, :cond_137

    const/4 v1, 0x2

    :cond_137
    mul-int v10, v10, v1

    :goto_139
    add-int v17, v17, v18

    mul-int v17, v17, v7

    sub-int v8, v8, v17

    add-int v19, v19, v20

    mul-int v19, v19, v10

    sub-int v9, v9, v19

    :cond_145
    move v7, v8

    move v8, v9

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_183

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v1

    if-eqz v1, :cond_183

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v1

    const/16 v9, 0xff

    if-ne v1, v9, :cond_173

    const/16 v9, 0x10

    invoke-virtual {v0, v9}, Lb5/l;->f(I)I

    move-result v1

    invoke-virtual {v0, v9}, Lb5/l;->f(I)I

    move-result v0

    if-eqz v1, :cond_171

    if-eqz v0, :cond_171

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v2, v1, v0

    :cond_171
    :goto_171
    move v9, v2

    goto :goto_185

    :cond_173
    const/16 v0, 0x11

    if-ge v1, v0, :cond_17c

    sget-object v0, Ld7/t;->b:[F

    aget v2, v0, v1

    goto :goto_171

    :cond_17c
    const-string v0, "NalUnitUtil"

    const-string v9, "Unexpected aspect_ratio_idc value: "

    invoke-static {v1, v9, v0}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_183
    const/high16 v9, 0x3f800000    # 1.0f

    :goto_185
    new-instance v2, Ld7/t$b;

    move/from16 v10, v16

    invoke-direct/range {v2 .. v15}, Ld7/t$b;-><init>(IIIIIIFZZIIIZ)V

    return-object v2
.end method

.method public static d(I[B)I
    .registers 10

    sget-object v0, Ld7/t;->c:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_6
    :goto_6
    if-ge v2, p0, :cond_3f

    :goto_8
    add-int/lit8 v4, p0, -0x2

    if-ge v2, v4, :cond_21

    :try_start_c
    aget-byte v4, p1, v2

    if-nez v4, :cond_1e

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p1, v4

    if-nez v4, :cond_1e

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, p1, v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1e

    goto :goto_22

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_21
    move v2, p0

    :goto_22
    if-ge v2, p0, :cond_6

    sget-object v4, Ld7/t;->d:[I

    array-length v5, v4

    if-gt v5, v3, :cond_35

    array-length v5, v4

    mul-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    sput-object v4, Ld7/t;->d:[I

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_63

    :cond_35
    :goto_35
    sget-object v4, Ld7/t;->d:[I

    add-int/lit8 v5, v3, 0x1

    aput v2, v4, v3

    add-int/lit8 v2, v2, 0x3

    move v3, v5

    goto :goto_6

    :cond_3f
    sub-int/2addr p0, v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_43
    if-ge v2, v3, :cond_5c

    sget-object v6, Ld7/t;->d:[I

    aget v6, v6, v2

    sub-int/2addr v6, v5

    invoke-static {p1, v5, p1, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v4, v6

    add-int/lit8 v7, v4, 0x1

    aput-byte v1, p1, v4

    add-int/lit8 v4, v4, 0x2

    aput-byte v1, p1, v7

    add-int/lit8 v6, v6, 0x3

    add-int/2addr v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    :cond_5c
    sub-int v1, p0, v4

    invoke-static {p1, v5, p1, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    monitor-exit v0

    return p0

    :goto_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_c .. :try_end_64} :catchall_33

    throw p0
.end method

###### Class d7.t.a (d7.t$a)
.class public final Ld7/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Z


# direct methods
.method public constructor <init>(IIZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ld7/t$a;->a:I

    iput-boolean p3, p0, Ld7/t$a;->b:Z

    return-void
.end method

###### Class d7.t.b (d7.t$b)
.class public final Ld7/t$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:F

.field public final h:Z

.field public final i:Z

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:Z


# direct methods
.method public constructor <init>(IIIIIIFZZIIIZ)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld7/t$b;->a:I

    iput p2, p0, Ld7/t$b;->b:I

    iput p3, p0, Ld7/t$b;->c:I

    iput p4, p0, Ld7/t$b;->d:I

    iput p5, p0, Ld7/t$b;->e:I

    iput p6, p0, Ld7/t$b;->f:I

    iput p7, p0, Ld7/t$b;->g:F

    iput-boolean p8, p0, Ld7/t$b;->h:Z

    iput-boolean p9, p0, Ld7/t$b;->i:Z

    iput p10, p0, Ld7/t$b;->j:I

    iput p11, p0, Ld7/t$b;->k:I

    iput p12, p0, Ld7/t$b;->l:I

    iput-boolean p13, p0, Ld7/t$b;->m:Z

    return-void
.end method
