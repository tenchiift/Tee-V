###### Class z4.f (z4.f)
.class public final Lz4/f;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/e;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:I

.field public final c:[J

.field public final d:[J


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz4/f;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lz4/f;->b:I

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [J

    iput-object v0, p0, Lz4/f;->c:[J

    const/4 v0, 0x0

    :goto_12
    iget v1, p0, Lz4/f;->b:I

    if-ge v0, v1, :cond_2d

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz4/b;

    mul-int/lit8 v2, v0, 0x2

    iget-object v3, p0, Lz4/f;->c:[J

    iget-wide v4, v1, Lz4/b;->i:J

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    iget-wide v4, v1, Lz4/b;->j:J

    aput-wide v4, v3, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_2d
    iget-object p1, p0, Lz4/f;->c:[J

    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    iput-object p1, p0, Lz4/f;->d:[J

    invoke-static {p1}, Ljava/util/Arrays;->sort([J)V

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Lz4/f;->d:[J

    invoke-static {v1, p1, p2, v0, v0}, Lb5/r;->b([JJZZ)I

    move-result p1

    array-length p2, v1

    if-ge p1, p2, :cond_b

    return p1

    :cond_b
    const/4 p1, -0x1

    return p1
.end method

.method public final b(J)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lu4/b;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v2, v1

    move-object v8, v2

    const/4 v3, 0x0

    :goto_7
    iget v4, v0, Lz4/f;->b:I

    if-ge v3, v4, :cond_65

    mul-int/lit8 v4, v3, 0x2

    iget-object v5, v0, Lz4/f;->c:[J

    aget-wide v6, v5, v4

    cmp-long v9, v6, p1

    if-gtz v9, :cond_62

    add-int/lit8 v4, v4, 0x1

    aget-wide v4, v5, v4

    cmp-long v6, p1, v4

    if-gez v6, :cond_62

    if-nez v2, :cond_24

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_24
    iget-object v4, v0, Lz4/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz4/b;

    iget v5, v4, Lu4/b;->c:F

    iget-object v6, v4, Lu4/b;->a:Ljava/lang/CharSequence;

    const/4 v7, 0x1

    cmpl-float v5, v5, v7

    if-nez v5, :cond_5f

    iget v5, v4, Lu4/b;->f:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_5f

    if-nez v1, :cond_3f

    move-object v1, v4

    goto :goto_62

    :cond_3f
    const-string v4, "\n"

    if-nez v8, :cond_57

    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5}, Landroid/text/SpannableStringBuilder;-><init>()V

    iget-object v7, v1, Lu4/b;->a:Ljava/lang/CharSequence;

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-object v8, v5

    goto :goto_62

    :cond_57
    invoke-virtual {v8, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_62

    :cond_5f
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_62
    :goto_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_65
    if-eqz v8, :cond_7e

    new-instance v3, Lz4/b;

    const/high16 v14, -0x80000000

    const/4 v15, 0x1

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/high16 v11, -0x80000000

    const/high16 v12, -0x80000000

    const/4 v13, 0x1

    invoke-direct/range {v3 .. v15}, Lz4/b;-><init>(JJLandroid/text/SpannableStringBuilder;Landroid/text/Layout$Alignment;FIIFIF)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_83

    :cond_7e
    if-eqz v1, :cond_83

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_83
    :goto_83
    if-eqz v2, :cond_86

    return-object v2

    :cond_86
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v1
.end method

.method public final d(I)J
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, 0x0

    :goto_7
    invoke-static {v2}, La1/h;->d(Z)V

    iget-object v2, p0, Lz4/f;->d:[J

    array-length v3, v2

    if-ge p1, v3, :cond_10

    const/4 v0, 0x1

    :cond_10
    invoke-static {v0}, La1/h;->d(Z)V

    aget-wide v0, v2, p1

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Lz4/f;->d:[J

    array-length v0, v0

    return v0
.end method
