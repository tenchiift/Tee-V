###### Class u6.a (u6.a)
.class public final Lu6/a;
.super Lr6/b;


# instance fields
.field public final b:Ld7/x;

.field public final c:Ld7/x;

.field public final d:Lu6/a$a;

.field public e:Ljava/util/zip/Inflater;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "PgsDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lu6/a;->b:Ld7/x;

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lu6/a;->c:Ld7/x;

    new-instance v0, Lu6/a$a;

    invoke-direct {v0}, Lu6/a$a;-><init>()V

    iput-object v0, p0, Lu6/a;->d:Lu6/a$a;

    return-void
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lu6/a;->b:Ld7/x;

    move/from16 v2, p1

    move-object/from16 v3, p3

    invoke-virtual {v1, v2, v3}, Ld7/x;->y(I[B)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    const/16 v3, 0xff

    if-lez v2, :cond_3a

    iget-object v2, v1, Ld7/x;->a:[B

    iget v4, v1, Ld7/x;->b:I

    aget-byte v2, v2, v4

    and-int/2addr v2, v3

    const/16 v4, 0x78

    if-ne v2, v4, :cond_3a

    iget-object v2, v0, Lu6/a;->e:Ljava/util/zip/Inflater;

    if-nez v2, :cond_29

    new-instance v2, Ljava/util/zip/Inflater;

    invoke-direct {v2}, Ljava/util/zip/Inflater;-><init>()V

    iput-object v2, v0, Lu6/a;->e:Ljava/util/zip/Inflater;

    :cond_29
    iget-object v2, v0, Lu6/a;->e:Ljava/util/zip/Inflater;

    iget-object v4, v0, Lu6/a;->c:Ld7/x;

    invoke-static {v1, v4, v2}, Ld7/j0;->C(Ld7/x;Ld7/x;Ljava/util/zip/Inflater;)Z

    move-result v2

    if-eqz v2, :cond_3a

    iget-object v2, v4, Ld7/x;->a:[B

    iget v4, v4, Ld7/x;->c:I

    invoke-virtual {v1, v4, v2}, Ld7/x;->y(I[B)V

    :cond_3a
    iget-object v2, v0, Lu6/a;->d:Lu6/a$a;

    const/4 v4, 0x0

    iput v4, v2, Lu6/a$a;->d:I

    iget-object v5, v2, Lu6/a$a;->b:[I

    iget-object v6, v2, Lu6/a$a;->a:Ld7/x;

    iput v4, v2, Lu6/a$a;->e:I

    iput v4, v2, Lu6/a$a;->f:I

    iput v4, v2, Lu6/a$a;->g:I

    iput v4, v2, Lu6/a$a;->h:I

    iput v4, v2, Lu6/a$a;->i:I

    invoke-virtual {v6, v4}, Ld7/x;->x(I)V

    iput-boolean v4, v2, Lu6/a$a;->c:Z

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :goto_57
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    const/4 v9, 0x3

    if-lt v8, v9, :cond_23d

    iget v8, v1, Ld7/x;->c:I

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v10

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v11

    iget v12, v1, Ld7/x;->b:I

    add-int/2addr v12, v11

    if-le v12, v8, :cond_78

    invoke-virtual {v1, v8}, Ld7/x;->A(I)V

    move-object/from16 v17, v5

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/16 v15, 0xff

    goto/16 :goto_231

    :cond_78
    const/16 v8, 0x80

    if-eq v10, v8, :cond_179

    packed-switch v10, :pswitch_data_248

    :cond_7f
    :goto_7f
    move-object/from16 v17, v5

    const/16 v15, 0xff

    goto/16 :goto_175

    :pswitch_85
    const/16 v8, 0x13

    if-ge v11, v8, :cond_8a

    goto :goto_7f

    :cond_8a
    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    iput v8, v2, Lu6/a$a;->d:I

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    iput v8, v2, Lu6/a$a;->e:I

    const/16 v8, 0xb

    invoke-virtual {v1, v8}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    iput v8, v2, Lu6/a$a;->f:I

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    iput v8, v2, Lu6/a$a;->g:I

    goto :goto_7f

    :pswitch_a8
    const/4 v10, 0x4

    if-ge v11, v10, :cond_ac

    goto :goto_7f

    :cond_ac
    invoke-virtual {v1, v9}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v9

    and-int/2addr v8, v9

    if-eqz v8, :cond_b8

    const/4 v14, 0x1

    goto :goto_b9

    :cond_b8
    const/4 v14, 0x0

    :goto_b9
    add-int/lit8 v8, v11, -0x4

    if-eqz v14, :cond_db

    const/4 v9, 0x7

    if-ge v8, v9, :cond_c1

    goto :goto_7f

    :cond_c1
    invoke-virtual {v1}, Ld7/x;->s()I

    move-result v8

    if-ge v8, v10, :cond_c8

    goto :goto_7f

    :cond_c8
    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v9

    iput v9, v2, Lu6/a$a;->h:I

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v9

    iput v9, v2, Lu6/a$a;->i:I

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v6, v8}, Ld7/x;->x(I)V

    add-int/lit8 v8, v11, -0xb

    :cond_db
    iget v9, v6, Ld7/x;->b:I

    iget v10, v6, Ld7/x;->c:I

    if-ge v9, v10, :cond_7f

    if-lez v8, :cond_7f

    sub-int/2addr v10, v9

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    iget-object v10, v6, Ld7/x;->a:[B

    invoke-virtual {v1, v9, v10, v8}, Ld7/x;->c(I[BI)V

    add-int/2addr v9, v8

    invoke-virtual {v6, v9}, Ld7/x;->A(I)V

    goto :goto_7f

    :pswitch_f2
    rem-int/lit8 v9, v11, 0x5

    const/4 v10, 0x2

    if-eq v9, v10, :cond_f8

    goto :goto_7f

    :cond_f8
    invoke-virtual {v1, v10}, Ld7/x;->B(I)V

    invoke-static {v5, v4}, Ljava/util/Arrays;->fill([II)V

    div-int/lit8 v11, v11, 0x5

    const/4 v9, 0x0

    :goto_101
    if-ge v9, v11, :cond_16e

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v10

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v15

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v16

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v17

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v18

    move/from16 p2, v9

    const/16 p1, 0x80

    int-to-double v8, v15

    add-int/lit8 v15, v16, -0x80

    int-to-double v13, v15

    const-wide v19, 0x3ff66e978d4fdf3bL    # 1.402

    mul-double v19, v19, v13

    add-double v3, v19, v8

    double-to-int v3, v3

    add-int/lit8 v4, v17, -0x80

    move-object/from16 v17, v5

    int-to-double v4, v4

    const-wide v19, 0x3fd60663c74fb54aL    # 0.34414

    mul-double v19, v19, v4

    sub-double v19, v8, v19

    const-wide v21, 0x3fe6da3c21187e7cL    # 0.71414

    mul-double v13, v13, v21

    sub-double v13, v19, v13

    double-to-int v13, v13

    const-wide v19, 0x3ffc5a1cac083127L    # 1.772

    mul-double v4, v4, v19

    add-double/2addr v4, v8

    double-to-int v4, v4

    shl-int/lit8 v5, v18, 0x18

    const/4 v8, 0x0

    const/16 v15, 0xff

    invoke-static {v3, v8, v15}, Ld7/j0;->k(III)I

    move-result v3

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v3, v5

    invoke-static {v13, v8, v15}, Ld7/j0;->k(III)I

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    invoke-static {v4, v8, v15}, Ld7/j0;->k(III)I

    move-result v4

    or-int/2addr v3, v4

    aput v3, v17, v10

    add-int/lit8 v9, p2, 0x1

    move-object/from16 v5, v17

    const/16 v3, 0xff

    const/4 v4, 0x0

    const/16 v8, 0x80

    goto :goto_101

    :cond_16e
    move-object/from16 v17, v5

    const/4 v3, 0x1

    const/16 v15, 0xff

    iput-boolean v3, v2, Lu6/a$a;->c:Z

    :goto_175
    const/4 v8, 0x0

    const/4 v13, 0x0

    goto/16 :goto_22e

    :cond_179
    move-object/from16 v17, v5

    const/16 v15, 0xff

    iget v3, v2, Lu6/a$a;->d:I

    if-eqz v3, :cond_21b

    iget v3, v2, Lu6/a$a;->e:I

    if-eqz v3, :cond_21b

    iget v3, v2, Lu6/a$a;->h:I

    if-eqz v3, :cond_21b

    iget v3, v2, Lu6/a$a;->i:I

    if-eqz v3, :cond_21b

    iget v3, v6, Ld7/x;->c:I

    if-eqz v3, :cond_21b

    iget v4, v6, Ld7/x;->b:I

    if-ne v4, v3, :cond_21b

    iget-boolean v3, v2, Lu6/a$a;->c:Z

    if-nez v3, :cond_19b

    goto/16 :goto_21b

    :cond_19b
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Ld7/x;->A(I)V

    iget v3, v2, Lu6/a$a;->h:I

    iget v4, v2, Lu6/a$a;->i:I

    mul-int v3, v3, v4

    new-array v4, v3, [I

    const/4 v5, 0x0

    :cond_1a8
    :goto_1a8
    if-ge v5, v3, :cond_1df

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v8

    if-eqz v8, :cond_1b8

    add-int/lit8 v9, v5, 0x1

    aget v8, v17, v8

    aput v8, v4, v5

    :goto_1b6
    move v5, v9

    goto :goto_1a8

    :cond_1b8
    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v8

    if-eqz v8, :cond_1a8

    and-int/lit8 v9, v8, 0x40

    if-nez v9, :cond_1c5

    and-int/lit8 v9, v8, 0x3f

    goto :goto_1ce

    :cond_1c5
    and-int/lit8 v9, v8, 0x3f

    shl-int/lit8 v9, v9, 0x8

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v10

    or-int/2addr v9, v10

    :goto_1ce
    and-int/lit16 v8, v8, 0x80

    if-nez v8, :cond_1d4

    const/4 v8, 0x0

    goto :goto_1da

    :cond_1d4
    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v8

    aget v8, v17, v8

    :goto_1da
    add-int/2addr v9, v5

    invoke-static {v4, v5, v9, v8}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_1b6

    :cond_1df
    iget v3, v2, Lu6/a$a;->h:I

    iget v5, v2, Lu6/a$a;->i:I

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v5, v8}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Lr6/a$a;

    invoke-direct {v4}, Lr6/a$a;-><init>()V

    iput-object v3, v4, Lr6/a$a;->b:Landroid/graphics/Bitmap;

    iget v3, v2, Lu6/a$a;->f:I

    int-to-float v3, v3

    iget v5, v2, Lu6/a$a;->d:I

    int-to-float v5, v5

    div-float/2addr v3, v5

    iput v3, v4, Lr6/a$a;->h:F

    const/4 v8, 0x0

    iput v8, v4, Lr6/a$a;->i:I

    iget v3, v2, Lu6/a$a;->g:I

    int-to-float v3, v3

    iget v9, v2, Lu6/a$a;->e:I

    int-to-float v9, v9

    div-float/2addr v3, v9

    iput v3, v4, Lr6/a$a;->e:F

    iput v8, v4, Lr6/a$a;->f:I

    iput v8, v4, Lr6/a$a;->g:I

    iget v3, v2, Lu6/a$a;->h:I

    int-to-float v3, v3

    div-float/2addr v3, v5

    iput v3, v4, Lr6/a$a;->l:F

    iget v3, v2, Lu6/a$a;->i:I

    int-to-float v3, v3

    div-float/2addr v3, v9

    iput v3, v4, Lr6/a$a;->m:F

    invoke-virtual {v4}, Lr6/a$a;->a()Lr6/a;

    move-result-object v13

    :goto_219
    const/4 v8, 0x0

    goto :goto_21d

    :cond_21b
    :goto_21b
    const/4 v13, 0x0

    goto :goto_219

    :goto_21d
    iput v8, v2, Lu6/a$a;->d:I

    iput v8, v2, Lu6/a$a;->e:I

    iput v8, v2, Lu6/a$a;->f:I

    iput v8, v2, Lu6/a$a;->g:I

    iput v8, v2, Lu6/a$a;->h:I

    iput v8, v2, Lu6/a$a;->i:I

    invoke-virtual {v6, v8}, Ld7/x;->x(I)V

    iput-boolean v8, v2, Lu6/a$a;->c:Z

    :goto_22e
    invoke-virtual {v1, v12}, Ld7/x;->A(I)V

    :goto_231
    if-eqz v13, :cond_236

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_236
    move-object/from16 v5, v17

    const/16 v3, 0xff

    const/4 v4, 0x0

    goto/16 :goto_57

    :cond_23d
    new-instance v1, Lcom/google/android/exoplayer2/ui/b;

    invoke-static {v7}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    return-object v1

    nop

    :pswitch_data_248
    .packed-switch 0x14
        :pswitch_f2
        :pswitch_a8
        :pswitch_85
    .end packed-switch
.end method

###### Class u6.a.C0370a (u6.a$a)
.class public final Lu6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ld7/x;

.field public final b:[I

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lu6/a$a;->a:Ld7/x;

    const/16 v0, 0x100

    new-array v0, v0, [I

    iput-object v0, p0, Lu6/a$a;->b:[I

    return-void
.end method
