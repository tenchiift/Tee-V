###### Class u8.a (u8.a)
.class public final Lu8/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:F

.field public c:I

.field public d:I

.field public final e:F

.field public final f:F

.field public final g:I

.field public final h:F


# direct methods
.method public constructor <init>(IFFFIFIFIF)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lu8/a;->a:I

    invoke-static {p2, p3, p4}, Landroidx/appcompat/widget/i;->g(FFF)F

    move-result p2

    iput p2, p0, Lu8/a;->b:F

    iput p5, p0, Lu8/a;->c:I

    iput p6, p0, Lu8/a;->e:F

    iput p7, p0, Lu8/a;->d:I

    iput p8, p0, Lu8/a;->f:F

    iput p9, p0, Lu8/a;->g:I

    int-to-float v0, p9

    mul-float v1, p8, v0

    int-to-float p7, p7

    mul-float p6, p6, p7

    add-float/2addr p6, v1

    int-to-float p7, p5

    mul-float v1, p2, p7

    add-float/2addr v1, p6

    sub-float p6, p10, v1

    const/4 v1, 0x0

    if-lez p5, :cond_33

    cmpl-float v2, p6, v1

    if-lez v2, :cond_33

    div-float/2addr p6, p7

    sub-float/2addr p4, p2

    invoke-static {p6, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    add-float/2addr p3, p2

    iput p3, p0, Lu8/a;->b:F

    goto :goto_42

    :cond_33
    if-lez p5, :cond_42

    cmpg-float p4, p6, v1

    if-gez p4, :cond_42

    div-float/2addr p6, p7

    sub-float/2addr p3, p2

    invoke-static {p6, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    add-float/2addr p3, p2

    iput p3, p0, Lu8/a;->b:F

    :cond_42
    :goto_42
    iget p2, p0, Lu8/a;->c:I

    if-lez p2, :cond_49

    iget p3, p0, Lu8/a;->b:F

    goto :goto_4a

    :cond_49
    const/4 p3, 0x0

    :goto_4a
    iput p3, p0, Lu8/a;->b:F

    iget p4, p0, Lu8/a;->d:I

    if-lez p2, :cond_52

    move p5, p3

    goto :goto_53

    :cond_52
    const/4 p5, 0x0

    :goto_53
    int-to-float p2, p2

    int-to-float p6, p4

    const/high16 p7, 0x40000000    # 2.0f

    div-float v2, p6, p7

    add-float/2addr p2, v2

    mul-float p2, p2, p5

    sub-float/2addr p10, p2

    add-float/2addr v2, v0

    div-float/2addr p10, v2

    iput p10, p0, Lu8/a;->f:F

    add-float/2addr p3, p10

    div-float/2addr p3, p7

    iput p3, p0, Lu8/a;->e:F

    if-lez p4, :cond_a3

    cmpl-float p2, p10, p8

    if-eqz p2, :cond_a3

    sub-float p2, p8, p10

    mul-float p2, p2, v0

    const p4, 0x3dcccccd    # 0.1f

    mul-float p3, p3, p4

    mul-float p3, p3, p6

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p4

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    cmpl-float p2, p2, v1

    if-lez p2, :cond_93

    iget p2, p0, Lu8/a;->e:F

    iget p4, p0, Lu8/a;->d:I

    int-to-float p4, p4

    div-float p4, p3, p4

    sub-float/2addr p2, p4

    iput p2, p0, Lu8/a;->e:F

    iget p2, p0, Lu8/a;->f:F

    div-float/2addr p3, v0

    add-float/2addr p3, p2

    iput p3, p0, Lu8/a;->f:F

    goto :goto_a3

    :cond_93
    iget p2, p0, Lu8/a;->e:F

    iget p4, p0, Lu8/a;->d:I

    int-to-float p4, p4

    div-float p4, p3, p4

    add-float/2addr p4, p2

    iput p4, p0, Lu8/a;->e:F

    iget p2, p0, Lu8/a;->f:F

    div-float/2addr p3, v0

    sub-float/2addr p2, p3

    iput p2, p0, Lu8/a;->f:F

    :cond_a3
    :goto_a3
    if-lez p9, :cond_bc

    iget p2, p0, Lu8/a;->c:I

    if-lez p2, :cond_bc

    iget p2, p0, Lu8/a;->d:I

    if-lez p2, :cond_bc

    iget p2, p0, Lu8/a;->f:F

    iget p3, p0, Lu8/a;->e:F

    cmpl-float p2, p2, p3

    if-lez p2, :cond_cb

    iget p2, p0, Lu8/a;->b:F

    cmpl-float p2, p3, p2

    if-lez p2, :cond_cb

    goto :goto_cf

    :cond_bc
    if-lez p9, :cond_cf

    iget p2, p0, Lu8/a;->c:I

    if-lez p2, :cond_cf

    iget p2, p0, Lu8/a;->f:F

    iget p3, p0, Lu8/a;->b:F

    cmpl-float p2, p2, p3

    if-lez p2, :cond_cb

    goto :goto_cf

    :cond_cb
    const p1, 0x7f7fffff    # Float.MAX_VALUE

    goto :goto_d9

    :cond_cf
    :goto_cf
    iget p2, p0, Lu8/a;->f:F

    sub-float/2addr p8, p2

    invoke-static {p8}, Ljava/lang/Math;->abs(F)F

    move-result p2

    int-to-float p1, p1

    mul-float p1, p1, p2

    :goto_d9
    iput p1, p0, Lu8/a;->h:F

    return-void
.end method

.method public static a(FFFF[IF[IF[I)Lu8/a;
    .registers 31

    move-object/from16 v0, p4

    move-object/from16 v1, p6

    move-object/from16 v2, p8

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_b
    if-ge v7, v3, :cond_64

    aget v17, v2, v7

    array-length v8, v1

    const/4 v9, 0x0

    :goto_11
    if-ge v9, v8, :cond_61

    aget v15, v1, v9

    array-length v10, v0

    const/4 v11, 0x0

    :goto_17
    if-ge v11, v10, :cond_52

    aget v13, v0, v11

    move v12, v8

    new-instance v8, Lu8/a;

    move v14, v9

    move v9, v5

    move v5, v14

    move/from16 v18, p0

    move/from16 v14, p5

    move/from16 v16, p7

    move/from16 v20, v10

    move/from16 v21, v11

    move/from16 v19, v12

    move/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p3

    invoke-direct/range {v8 .. v18}, Lu8/a;-><init>(IFFFIFIFIF)V

    iget v10, v8, Lu8/a;->h:F

    if-eqz v4, :cond_40

    iget v11, v4, Lu8/a;->h:F

    cmpg-float v11, v10, v11

    if-gez v11, :cond_47

    :cond_40
    const/4 v4, 0x0

    cmpl-float v4, v10, v4

    if-nez v4, :cond_46

    return-object v8

    :cond_46
    move-object v4, v8

    :cond_47
    add-int/lit8 v8, v9, 0x1

    add-int/lit8 v11, v21, 0x1

    move v9, v5

    move v5, v8

    move/from16 v8, v19

    move/from16 v10, v20

    goto :goto_17

    :cond_52
    move/from16 v19, v9

    move v9, v5

    move/from16 v5, v19

    move/from16 v19, v8

    add-int/lit8 v5, v5, 0x1

    move v8, v9

    move v9, v5

    move v5, v8

    move/from16 v8, v19

    goto :goto_11

    :cond_61
    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_64
    return-object v4
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Arrangement [priority="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lu8/a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", smallCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", smallSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", mediumCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mediumSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->e:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", largeCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", largeSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->f:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", cost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lu8/a;->h:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
