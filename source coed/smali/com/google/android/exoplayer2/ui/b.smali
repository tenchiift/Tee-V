###### Class com.google.android.exoplayer2.ui.b (com.google.android.exoplayer2.ui.b)
.class public final Lcom/google/android/exoplayer2/ui/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/ui/k;
.implements Lg6/b0;
.implements Lr6/d;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 3

    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 3

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public d(I)J
    .registers 4

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public g()J
    .registers 13

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, [Lg6/b0;

    array-length v1, v0

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    move-wide v5, v2

    :goto_c
    const-wide/high16 v7, -0x8000000000000000L

    if-ge v4, v1, :cond_21

    aget-object v9, v0, v4

    invoke-interface {v9}, Lg6/b0;->g()J

    move-result-wide v9

    cmp-long v11, v9, v7

    if-eqz v11, :cond_1e

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_21
    cmp-long v0, v5, v2

    if-nez v0, :cond_26

    return-wide v7

    :cond_26
    return-wide v5
.end method

.method public i()J
    .registers 13

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, [Lg6/b0;

    array-length v1, v0

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    move-wide v5, v2

    :goto_c
    const-wide/high16 v7, -0x8000000000000000L

    if-ge v4, v1, :cond_21

    aget-object v9, v0, v4

    invoke-interface {v9}, Lg6/b0;->i()J

    move-result-wide v9

    cmp-long v11, v9, v7

    if-eqz v11, :cond_1e

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_21
    cmp-long v0, v5, v2

    if-nez v0, :cond_26

    return-wide v7

    :cond_26
    return-wide v5
.end method

.method public isLoading()Z
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, [Lg6/b0;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    invoke-interface {v4}, Lg6/b0;->isLoading()Z

    move-result v4

    if-eqz v4, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_16
    return v2
.end method

.method public j(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;
    .registers 15

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/Resources;

    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v2, p1, Lcom/google/android/exoplayer2/Format;->h:I

    iget v3, p1, Lcom/google/android/exoplayer2/Format;->y:I

    iget v4, p1, Lcom/google/android/exoplayer2/Format;->r:I

    iget v5, p1, Lcom/google/android/exoplayer2/Format;->q:I

    iget-object v6, p1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v1

    const/4 v7, 0x1

    const/4 v8, 0x2

    const/4 v9, -0x1

    if-eq v1, v9, :cond_1a

    goto :goto_37

    :cond_1a
    invoke-static {v6}, Ld7/s;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    :cond_20
    :goto_20
    const/4 v1, 0x2

    goto :goto_37

    :cond_22
    invoke-static {v6}, Ld7/s;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2a

    :cond_28
    :goto_28
    const/4 v1, 0x1

    goto :goto_37

    :cond_2a
    if-ne v5, v9, :cond_20

    if-eq v4, v9, :cond_2f

    goto :goto_20

    :cond_2f
    if-ne v3, v9, :cond_28

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->z:I

    if-eq v1, v9, :cond_36

    goto :goto_28

    :cond_36
    const/4 v1, -0x1

    :goto_37
    const/4 v6, 0x0

    const v10, 0x49742400    # 1000000.0f

    const v11, 0x7f1301c3

    const-string v12, ""

    if-ne v1, v8, :cond_7c

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->p(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object p1

    if-eq v5, v9, :cond_61

    if-ne v4, v9, :cond_4b

    goto :goto_61

    :cond_4b
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v8, [Ljava/lang/Object;

    aput-object v1, v4, v6

    aput-object v3, v4, v7

    const v1, 0x7f1301c5

    invoke-virtual {v0, v1, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_62

    :cond_61
    :goto_61
    move-object v1, v12

    :goto_62
    if-ne v2, v9, :cond_65

    goto :goto_73

    :cond_65
    int-to-float v2, v2

    div-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v2, v3, v6

    invoke-virtual {v0, v11, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    :goto_73
    filled-new-array {p1, v1, v12}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_dc

    :cond_7c
    if-ne v1, v7, :cond_d8

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->m(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object p1

    if-eq v3, v9, :cond_bd

    if-ge v3, v7, :cond_87

    goto :goto_bd

    :cond_87
    if-eq v3, v7, :cond_b5

    if-eq v3, v8, :cond_ad

    const/4 v1, 0x6

    if-eq v3, v1, :cond_a5

    const/4 v1, 0x7

    if-eq v3, v1, :cond_a5

    const/16 v1, 0x8

    if-eq v3, v1, :cond_9d

    const v1, 0x7f1301d0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    :cond_9d
    const v1, 0x7f1301d2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    :cond_a5
    const v1, 0x7f1301d1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    :cond_ad
    const v1, 0x7f1301cf

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    :cond_b5
    const v1, 0x7f1301c4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    :cond_bd
    :goto_bd
    move-object v1, v12

    :goto_be
    if-ne v2, v9, :cond_c1

    goto :goto_cf

    :cond_c1
    int-to-float v2, v2

    div-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v2, v3, v6

    invoke-virtual {v0, v11, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    :goto_cf
    filled-new-array {p1, v1, v12}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_dc

    :cond_d8
    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->m(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object p1

    :goto_dc
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e9

    const p1, 0x7f1301d3

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_e9
    return-object p1
.end method

.method public m(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;
    .registers 7

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, ""

    if-nez v2, :cond_2b

    const-string v2, "und"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_2b

    :cond_15
    sget v2, Ld7/j0;->a:I

    const/16 v4, 0x15

    if-lt v2, v4, :cond_20

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    goto :goto_26

    :cond_20
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    :goto_26
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    :cond_2b
    :goto_2b
    move-object v0, v3

    :goto_2c
    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->p(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_45

    return-object v3

    :cond_45
    return-object v1

    :cond_46
    return-object p1
.end method

.method public o(J)Z
    .registers 21

    move-wide/from16 v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/exoplayer2/ui/b;->i()J

    move-result-wide v4

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v4, v6

    if-nez v8, :cond_f

    return v3

    :cond_f
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v9, [Lg6/b0;

    array-length v10, v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_18
    if-ge v11, v10, :cond_3b

    aget-object v13, v9, v11

    invoke-interface {v13}, Lg6/b0;->i()J

    move-result-wide v14

    cmp-long v16, v14, v6

    if-eqz v16, :cond_2b

    cmp-long v16, v14, v0

    if-gtz v16, :cond_2b

    const/16 v16, 0x1

    goto :goto_2d

    :cond_2b
    const/16 v16, 0x0

    :goto_2d
    cmp-long v17, v14, v4

    if-eqz v17, :cond_33

    if-eqz v16, :cond_38

    :cond_33
    invoke-interface {v13, v0, v1}, Lg6/b0;->o(J)Z

    move-result v13

    or-int/2addr v12, v13

    :cond_38
    add-int/lit8 v11, v11, 0x1

    goto :goto_18

    :cond_3b
    or-int/2addr v3, v12

    if-nez v12, :cond_4

    return v3
.end method

.method public p(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/Resources;

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->e:I

    iget p1, p1, Lcom/google/android/exoplayer2/Format;->e:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_14

    const v1, 0x7f1301c6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_14
    const-string v1, ""

    :goto_16
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_29

    const v2, 0x7f1301c9

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_29
    and-int/lit8 v2, p1, 0x8

    if-eqz v2, :cond_3c

    const v2, 0x7f1301c8

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3c
    and-int/lit16 p1, p1, 0x440

    if-eqz p1, :cond_50

    const p1, 0x7f1301c7

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ui/b;->r([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_50
    return-object v1
.end method

.method public varargs r([Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    array-length v0, p1

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v0, :cond_2d

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2a

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_17

    move-object v1, v4

    goto :goto_2a

    :cond_17
    iget-object v5, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v5, Landroid/content/res/Resources;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v1, v6, v2

    const/4 v1, 0x1

    aput-object v4, v6, v1

    const v1, 0x7f1301bf

    invoke-virtual {v5, v1, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :cond_2a
    :goto_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_2d
    return-object v1
.end method

.method public t(J)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/b;->a:Ljava/lang/Object;

    check-cast v0, [Lg6/b0;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_10

    aget-object v3, v0, v2

    invoke-interface {v3, p1, p2}, Lg6/b0;->t(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_10
    return-void
.end method
