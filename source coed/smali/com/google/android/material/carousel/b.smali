###### Class com.google.android.material.carousel.b (com.google.android.material.carousel.b)
.class public final Lcom/google/android/material/carousel/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:F

.field public final b:I

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/material/carousel/b$b;",
            ">;"
        }
    .end annotation
.end field

.field public final d:I

.field public final e:I

.field public final f:I


# direct methods
.method public constructor <init>(FLjava/util/ArrayList;III)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/material/carousel/b;->a:F

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    iput p3, p0, Lcom/google/android/material/carousel/b;->d:I

    iput p4, p0, Lcom/google/android/material/carousel/b;->e:I

    :goto_f
    if-gt p3, p4, :cond_27

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/carousel/b$b;

    iget p1, p1, Lcom/google/android/material/carousel/b$b;->f:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-nez p1, :cond_24

    iget p1, p0, Lcom/google/android/material/carousel/b;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/android/material/carousel/b;->b:I

    :cond_24
    add-int/lit8 p3, p3, 0x1

    goto :goto_f

    :cond_27
    iput p5, p0, Lcom/google/android/material/carousel/b;->f:I

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/material/carousel/b$b;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    iget v1, p0, Lcom/google/android/material/carousel/b;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/carousel/b$b;

    return-object v0
.end method

.method public final b()Lcom/google/android/material/carousel/b$b;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/carousel/b$b;

    return-object v0
.end method

.method public final c()Lcom/google/android/material/carousel/b$b;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    iget v1, p0, Lcom/google/android/material/carousel/b;->e:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/carousel/b$b;

    return-object v0
.end method

.method public final d()Lcom/google/android/material/carousel/b$b;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/carousel/b$b;

    return-object v0
.end method

###### Class com.google.android.material.carousel.b.a (com.google.android.material.carousel.b$a)
.class public final Lcom/google/android/material/carousel/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:F

.field public final b:I

.field public final c:Ljava/util/ArrayList;

.field public d:Lcom/google/android/material/carousel/b$b;

.field public e:Lcom/google/android/material/carousel/b$b;

.field public f:I

.field public g:I

.field public h:F

.field public i:I


# direct methods
.method public constructor <init>(IF)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/material/carousel/b$a;->c:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/material/carousel/b$a;->f:I

    iput v0, p0, Lcom/google/android/material/carousel/b$a;->g:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/material/carousel/b$a;->h:F

    iput v0, p0, Lcom/google/android/material/carousel/b$a;->i:I

    iput p2, p0, Lcom/google/android/material/carousel/b$a;->a:F

    iput p1, p0, Lcom/google/android/material/carousel/b$a;->b:I

    return-void
.end method


# virtual methods
.method public final a(FFFZZ)V
    .registers 16

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p3, v0

    sub-float v1, p1, v0

    add-float/2addr v0, p1

    iget v2, p0, Lcom/google/android/material/carousel/b$a;->b:I

    int-to-float v2, v2

    cmpl-float v3, v0, v2

    if-lez v3, :cond_1b

    sub-float v1, v0, p3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    :goto_19
    move v7, v0

    goto :goto_2d

    :cond_1b
    const/4 v0, 0x0

    cmpg-float v2, v1, v0

    if-gez v2, :cond_2c

    add-float v2, v1, p3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    goto :goto_19

    :cond_2c
    const/4 v7, 0x0

    :goto_2d
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v9}, Lcom/google/android/material/carousel/b$a;->b(FFFZZFFF)V

    return-void
.end method

.method public final b(FFFZZFFF)V
    .registers 20

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_6

    return-void

    :cond_6
    const/4 v0, -0x1

    iget-object v1, p0, Lcom/google/android/material/carousel/b$a;->c:Ljava/util/ArrayList;

    if-eqz p5, :cond_2b

    if-nez p4, :cond_23

    iget v2, p0, Lcom/google/android/material/carousel/b$a;->i:I

    if-eq v2, v0, :cond_1c

    if-nez v2, :cond_14

    goto :goto_1c

    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Anchor keylines must be either the first or last keyline."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    :goto_1c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iput v2, p0, Lcom/google/android/material/carousel/b$a;->i:I

    goto :goto_2b

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Anchor keylines cannot be focal."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    :goto_2b
    new-instance v2, Lcom/google/android/material/carousel/b$b;

    const/4 v3, 0x1

    move v4, p1

    move v5, p2

    move v6, p3

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v2 .. v10}, Lcom/google/android/material/carousel/b$b;-><init>(FFFFZFFF)V

    if-eqz p4, :cond_7a

    iget-object p1, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    if-nez p1, :cond_4a

    iput-object v2, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lcom/google/android/material/carousel/b$a;->f:I

    :cond_4a
    iget p1, p0, Lcom/google/android/material/carousel/b$a;->g:I

    if-eq p1, v0, :cond_61

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget p2, p0, Lcom/google/android/material/carousel/b$a;->g:I

    sub-int/2addr p1, p2

    const/4 p2, 0x1

    if-gt p1, p2, :cond_59

    goto :goto_61

    :cond_59
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Keylines marked as focal must be placed next to each other. There cannot be non-focal keylines between focal keylines."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_61
    :goto_61
    iget-object p1, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    iget p1, p1, Lcom/google/android/material/carousel/b$b;->d:F

    cmpl-float p1, p3, p1

    if-nez p1, :cond_72

    iput-object v2, p0, Lcom/google/android/material/carousel/b$a;->e:Lcom/google/android/material/carousel/b$b;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lcom/google/android/material/carousel/b$a;->g:I

    goto :goto_a0

    :cond_72
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Keylines that are marked as focal must all have the same masked item size."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7a
    iget-object p1, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    if-nez p1, :cond_8d

    iget p1, p0, Lcom/google/android/material/carousel/b$a;->h:F

    cmpg-float p1, p3, p1

    if-ltz p1, :cond_85

    goto :goto_8d

    :cond_85
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Keylines before the first focal keyline must be ordered by incrementing masked item size."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    :goto_8d
    iget-object p1, p0, Lcom/google/android/material/carousel/b$a;->e:Lcom/google/android/material/carousel/b$b;

    if-eqz p1, :cond_a0

    iget p1, p0, Lcom/google/android/material/carousel/b$a;->h:F

    cmpl-float p1, p3, p1

    if-gtz p1, :cond_98

    goto :goto_a0

    :cond_98
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Keylines after the last focal keyline must be ordered by decreasing masked item size."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a0
    :goto_a0
    iput p3, p0, Lcom/google/android/material/carousel/b$a;->h:F

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final c(FFFIZ)V
    .registers 14

    if-lez p4, :cond_1b

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_8

    goto :goto_1b

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-ge v0, p4, :cond_1b

    int-to-float v1, v0

    mul-float v1, v1, p3

    add-float v3, v1, p1

    const/4 v7, 0x0

    move-object v2, p0

    move v4, p2

    move v5, p3

    move v6, p5

    invoke-virtual/range {v2 .. v7}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1b
    :goto_1b
    return-void
.end method

.method public final d()Lcom/google/android/material/carousel/b;
    .registers 14

    iget-object v0, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    if-eqz v0, :cond_4f

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_a
    iget-object v1, p0, Lcom/google/android/material/carousel/b$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_41

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/carousel/b$b;

    new-instance v4, Lcom/google/android/material/carousel/b$b;

    iget-object v2, p0, Lcom/google/android/material/carousel/b$a;->d:Lcom/google/android/material/carousel/b$b;

    iget v2, v2, Lcom/google/android/material/carousel/b$b;->b:F

    iget v5, p0, Lcom/google/android/material/carousel/b$a;->f:I

    int-to-float v5, v5

    iget v6, p0, Lcom/google/android/material/carousel/b$a;->a:F

    mul-float v5, v5, v6

    sub-float/2addr v2, v5

    int-to-float v5, v0

    mul-float v5, v5, v6

    add-float/2addr v5, v2

    iget v6, v1, Lcom/google/android/material/carousel/b$b;->b:F

    iget v7, v1, Lcom/google/android/material/carousel/b$b;->c:F

    iget v8, v1, Lcom/google/android/material/carousel/b$b;->d:F

    iget-boolean v9, v1, Lcom/google/android/material/carousel/b$b;->e:Z

    iget v10, v1, Lcom/google/android/material/carousel/b$b;->f:F

    iget v11, v1, Lcom/google/android/material/carousel/b$b;->g:F

    iget v12, v1, Lcom/google/android/material/carousel/b$b;->h:F

    invoke-direct/range {v4 .. v12}, Lcom/google/android/material/carousel/b$b;-><init>(FFFFZFFF)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_41
    new-instance v1, Lcom/google/android/material/carousel/b;

    iget v4, p0, Lcom/google/android/material/carousel/b$a;->f:I

    iget v5, p0, Lcom/google/android/material/carousel/b$a;->g:I

    iget v6, p0, Lcom/google/android/material/carousel/b$a;->b:I

    iget v2, p0, Lcom/google/android/material/carousel/b$a;->a:F

    invoke-direct/range {v1 .. v6}, Lcom/google/android/material/carousel/b;-><init>(FLjava/util/ArrayList;III)V

    return-object v1

    :cond_4f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "There must be a keyline marked as focal."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.google.android.material.carousel.b.C0092b (com.google.android.material.carousel.b$b)
.class public final Lcom/google/android/material/carousel/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:F

.field public final b:F

.field public final c:F

.field public final d:F

.field public final e:Z

.field public final f:F

.field public final g:F

.field public final h:F


# direct methods
.method public constructor <init>(FFFFZFFF)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/material/carousel/b$b;->a:F

    iput p2, p0, Lcom/google/android/material/carousel/b$b;->b:F

    iput p3, p0, Lcom/google/android/material/carousel/b$b;->c:F

    iput p4, p0, Lcom/google/android/material/carousel/b$b;->d:F

    iput-boolean p5, p0, Lcom/google/android/material/carousel/b$b;->e:Z

    iput p6, p0, Lcom/google/android/material/carousel/b$b;->f:F

    iput p7, p0, Lcom/google/android/material/carousel/b$b;->g:F

    iput p8, p0, Lcom/google/android/material/carousel/b$b;->h:F

    return-void
.end method
