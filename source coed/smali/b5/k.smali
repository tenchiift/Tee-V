###### Class b5.k (b5.k)
.class public final Lb5/k;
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

    sput-object v0, Lb5/k;->a:[B

    const/16 v0, 0x11

    new-array v0, v0, [F

    fill-array-data v0, :array_26

    sput-object v0, Lb5/k;->b:[F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lb5/k;->c:Ljava/lang/Object;

    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Lb5/k;->d:[I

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
    invoke-static {v3}, La1/h;->f(Z)V

    if-nez v0, :cond_f

    return p2

    :cond_f
    aget-boolean v3, p3, v1

    if-eqz v3, :cond_19

    invoke-static {p3}, Lb5/k;->a([Z)V

    add-int/lit8 p1, p1, -0x3

    return p1

    :cond_19
    const/4 v3, 0x2

    if-le v0, v2, :cond_29

    aget-boolean v4, p3, v2

    if-eqz v4, :cond_29

    aget-byte v4, p0, p1

    if-ne v4, v2, :cond_29

    invoke-static {p3}, Lb5/k;->a([Z)V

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

    invoke-static {p3}, Lb5/k;->a([Z)V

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

    invoke-static {p3}, Lb5/k;->a([Z)V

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

.method public static c(Lb5/m;)[B
    .registers 7

    invoke-virtual {p0}, Lb5/m;->s()I

    move-result v0

    iget v1, p0, Lb5/m;->b:I

    invoke-virtual {p0, v0}, Lb5/m;->x(I)V

    iget-object p0, p0, Lb5/m;->a:[B

    add-int/lit8 v2, v0, 0x4

    new-array v2, v2, [B

    const/4 v3, 0x0

    sget-object v4, Lb5/b;->a:[B

    const/4 v5, 0x4

    invoke-static {v4, v3, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p0, v1, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method public static d(Lb5/l;)Lb5/k$b;
    .registers 22

    move-object/from16 v0, p0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Lb5/l;->l(I)V

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v5

    const/16 v4, 0x64

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x6e

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x7a

    if-eq v2, v4, :cond_3f

    const/16 v4, 0xf4

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x2c

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x53

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x56

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x76

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x80

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x8a

    if-ne v2, v4, :cond_3c

    goto :goto_3f

    :cond_3c
    const/4 v2, 0x1

    const/4 v9, 0x0

    goto :goto_8f

    :cond_3f
    :goto_3f
    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v2

    if-ne v2, v6, :cond_4a

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v4

    goto :goto_4b

    :cond_4a
    const/4 v4, 0x0

    :goto_4b
    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0, v7}, Lb5/l;->l(I)V

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v9

    if-eqz v9, :cond_8e

    if-eq v2, v6, :cond_5f

    const/16 v9, 0x8

    goto :goto_61

    :cond_5f
    const/16 v9, 0xc

    :goto_61
    const/4 v10, 0x0

    :goto_62
    if-ge v10, v9, :cond_8e

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v11

    if-eqz v11, :cond_8b

    const/4 v11, 0x6

    if-ge v10, v11, :cond_70

    const/16 v11, 0x10

    goto :goto_72

    :cond_70
    const/16 v11, 0x40

    :goto_72
    const/4 v12, 0x0

    const/16 v13, 0x8

    const/16 v14, 0x8

    :goto_77
    if-ge v12, v11, :cond_8b

    if-eqz v13, :cond_84

    invoke-virtual {v0}, Lb5/l;->h()I

    move-result v13

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x100

    rem-int/lit16 v13, v13, 0x100

    :cond_84
    if-nez v13, :cond_87

    goto :goto_88

    :cond_87
    move v14, v13

    :goto_88
    add-int/lit8 v12, v12, 0x1

    goto :goto_77

    :cond_8b
    add-int/lit8 v10, v10, 0x1

    goto :goto_62

    :cond_8e
    move v9, v4

    :goto_8f
    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v4

    add-int/lit8 v11, v4, 0x4

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v12

    if-nez v12, :cond_a6

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v4

    add-int/lit8 v4, v4, 0x4

    move v13, v4

    move/from16 v16, v9

    :goto_a4
    const/4 v14, 0x0

    goto :goto_cc

    :cond_a6
    if-ne v12, v7, :cond_c8

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v4

    invoke-virtual {v0}, Lb5/l;->h()I

    invoke-virtual {v0}, Lb5/l;->h()I

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v10

    int-to-long v13, v10

    move/from16 v16, v9

    const/4 v10, 0x0

    :goto_ba
    int-to-long v8, v10

    cmp-long v17, v8, v13

    if-gez v17, :cond_c5

    invoke-virtual {v0}, Lb5/l;->g()I

    add-int/lit8 v10, v10, 0x1

    goto :goto_ba

    :cond_c5
    move v14, v4

    const/4 v13, 0x0

    goto :goto_cc

    :cond_c8
    move/from16 v16, v9

    const/4 v13, 0x0

    goto :goto_a4

    :goto_cc
    invoke-virtual {v0}, Lb5/l;->g()I

    invoke-virtual {v0, v7}, Lb5/l;->l(I)V

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v4

    add-int/2addr v4, v7

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v8

    add-int/2addr v8, v7

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v10

    rsub-int/lit8 v9, v10, 0x2

    mul-int v8, v8, v9

    if-nez v10, :cond_e9

    invoke-virtual {v0, v7}, Lb5/l;->l(I)V

    :cond_e9
    invoke-virtual {v0, v7}, Lb5/l;->l(I)V

    mul-int/lit8 v4, v4, 0x10

    mul-int/lit8 v8, v8, 0x10

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v15

    if-eqz v15, :cond_121

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v15

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v17

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v18

    invoke-virtual {v0}, Lb5/l;->g()I

    move-result v19

    if-nez v2, :cond_109

    goto :goto_116

    :cond_109
    const/16 v20, 0x2

    if-ne v2, v6, :cond_10f

    const/4 v6, 0x1

    goto :goto_110

    :cond_10f
    const/4 v6, 0x2

    :goto_110
    if-ne v2, v7, :cond_113

    const/4 v7, 0x2

    :cond_113
    mul-int v9, v9, v7

    move v7, v6

    :goto_116
    add-int v15, v15, v17

    mul-int v15, v15, v7

    sub-int/2addr v4, v15

    add-int v18, v18, v19

    mul-int v18, v18, v9

    sub-int v8, v8, v18

    :cond_121
    move v6, v4

    move v7, v8

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v2, :cond_167

    invoke-virtual {v0}, Lb5/l;->e()Z

    move-result v2

    if-eqz v2, :cond_167

    invoke-virtual {v0, v1}, Lb5/l;->f(I)I

    move-result v1

    const/16 v2, 0xff

    if-ne v1, v2, :cond_14b

    invoke-virtual {v0, v3}, Lb5/l;->f(I)I

    move-result v1

    invoke-virtual {v0, v3}, Lb5/l;->f(I)I

    move-result v0

    if-eqz v1, :cond_149

    if-eqz v0, :cond_149

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v4, v1, v0

    :cond_149
    :goto_149
    move v8, v4

    goto :goto_169

    :cond_14b
    const/16 v0, 0x11

    if-ge v1, v0, :cond_154

    sget-object v0, Lb5/k;->b:[F

    aget v4, v0, v1

    goto :goto_149

    :cond_154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected aspect_ratio_idc value: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NalUnitUtil"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_167
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_169
    new-instance v4, Lb5/k$b;

    move/from16 v9, v16

    invoke-direct/range {v4 .. v14}, Lb5/k$b;-><init>(IIIFZZIIIZ)V

    return-object v4
.end method

.method public static e(I[B)I
    .registers 10

    sget-object v0, Lb5/k;->c:Ljava/lang/Object;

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

    sget-object v4, Lb5/k;->d:[I

    array-length v5, v4

    if-gt v5, v3, :cond_35

    array-length v5, v4

    mul-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    sput-object v4, Lb5/k;->d:[I

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_63

    :cond_35
    :goto_35
    sget-object v4, Lb5/k;->d:[I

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

    sget-object v6, Lb5/k;->d:[I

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

###### Class b5.k.a (b5.k$a)
.class public final Lb5/k$a;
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

    iput p2, p0, Lb5/k$a;->a:I

    iput-boolean p3, p0, Lb5/k$a;->b:Z

    return-void
.end method

###### Class b5.k.b (b5.k$b)
.class public final Lb5/k$b;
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

.field public final d:F

.field public final e:Z

.field public final f:Z

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:Z


# direct methods
.method public constructor <init>(IIIFZZIIIZ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lb5/k$b;->a:I

    iput p2, p0, Lb5/k$b;->b:I

    iput p3, p0, Lb5/k$b;->c:I

    iput p4, p0, Lb5/k$b;->d:F

    iput-boolean p5, p0, Lb5/k$b;->e:Z

    iput-boolean p6, p0, Lb5/k$b;->f:Z

    iput p7, p0, Lb5/k$b;->g:I

    iput p8, p0, Lb5/k$b;->h:I

    iput p9, p0, Lb5/k$b;->i:I

    iput-boolean p10, p0, Lb5/k$b;->j:Z

    return-void
.end method
