###### Class r1.a (r1.a)
.class public final Lr1/a;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lr1/a$a;


# instance fields
.field public final a:[I

.field public final b:[I

.field public final c:Ljava/util/ArrayList;

.field public final d:[Lr1/b$c;

.field public final e:[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr1/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr1/a;->f:Lr1/a$a;

    return-void
.end method

.method public constructor <init>([II[Lr1/b$c;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x3

    new-array v3, v3, [F

    iput-object v3, v0, Lr1/a;->e:[F

    move-object/from16 v3, p3

    iput-object v3, v0, Lr1/a;->d:[Lr1/b$c;

    const v3, 0x8000

    new-array v4, v3, [I

    iput-object v4, v0, Lr1/a;->b:[I

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1b
    array-length v7, v1

    const/16 v8, 0x8

    const/4 v9, 0x5

    const/4 v10, 0x1

    if-ge v6, v7, :cond_4c

    aget v7, v1, v6

    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    move-result v11

    invoke-static {v11, v8, v9}, Lr1/a;->b(III)I

    move-result v11

    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    move-result v12

    invoke-static {v12, v8, v9}, Lr1/a;->b(III)I

    move-result v12

    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    invoke-static {v7, v8, v9}, Lr1/a;->b(III)I

    move-result v7

    shl-int/lit8 v8, v11, 0xa

    shl-int/lit8 v9, v12, 0x5

    or-int/2addr v8, v9

    or-int/2addr v7, v8

    aput v7, v1, v6

    aget v8, v4, v7

    add-int/2addr v8, v10

    aput v8, v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1b

    :cond_4c
    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_4e
    if-ge v1, v3, :cond_a3

    aget v7, v4, v1

    if-lez v7, :cond_9a

    shr-int/lit8 v7, v1, 0xa

    and-int/lit8 v7, v7, 0x1f

    shr-int/lit8 v11, v1, 0x5

    and-int/lit8 v11, v11, 0x1f

    and-int/lit8 v12, v1, 0x1f

    invoke-static {v7, v9, v8}, Lr1/a;->b(III)I

    move-result v7

    invoke-static {v11, v9, v8}, Lr1/a;->b(III)I

    move-result v11

    invoke-static {v12, v9, v8}, Lr1/a;->b(III)I

    move-result v12

    invoke-static {v7, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    iget-object v11, v0, Lr1/a;->e:[F

    sget-object v12, Ll0/a;->a:Ljava/lang/ThreadLocal;

    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    move-result v12

    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    move-result v13

    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    invoke-static {v12, v13, v7, v11}, Ll0/a;->a(III[F)V

    iget-object v7, v0, Lr1/a;->d:[Lr1/b$c;

    if-eqz v7, :cond_9a

    array-length v12, v7

    if-lez v12, :cond_9a

    array-length v12, v7

    const/4 v13, 0x0

    :goto_8a
    if-ge v13, v12, :cond_9a

    aget-object v14, v7, v13

    invoke-interface {v14, v11}, Lr1/b$c;->a([F)Z

    move-result v14

    if-nez v14, :cond_97

    aput v5, v4, v1

    goto :goto_9a

    :cond_97
    add-int/lit8 v13, v13, 0x1

    goto :goto_8a

    :cond_9a
    :goto_9a
    aget v7, v4, v1

    if-lez v7, :cond_a0

    add-int/lit8 v6, v6, 0x1

    :cond_a0
    add-int/lit8 v1, v1, 0x1

    goto :goto_4e

    :cond_a3
    new-array v1, v6, [I

    iput-object v1, v0, Lr1/a;->a:[I

    const/4 v7, 0x0

    const/4 v11, 0x0

    :goto_a9
    if-ge v7, v3, :cond_b7

    aget v12, v4, v7

    if-lez v12, :cond_b4

    add-int/lit8 v12, v11, 0x1

    aput v7, v1, v11

    move v11, v12

    :cond_b4
    add-int/lit8 v7, v7, 0x1

    goto :goto_a9

    :cond_b7
    if-gt v6, v2, :cond_ee

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lr1/a;->c:Ljava/util/ArrayList;

    :goto_c0
    if-ge v5, v6, :cond_ed

    aget v2, v1, v5

    iget-object v3, v0, Lr1/a;->c:Ljava/util/ArrayList;

    new-instance v7, Lr1/b$d;

    shr-int/lit8 v10, v2, 0xa

    and-int/lit8 v10, v10, 0x1f

    shr-int/lit8 v11, v2, 0x5

    and-int/lit8 v11, v11, 0x1f

    and-int/lit8 v12, v2, 0x1f

    invoke-static {v10, v9, v8}, Lr1/a;->b(III)I

    move-result v10

    invoke-static {v11, v9, v8}, Lr1/a;->b(III)I

    move-result v11

    invoke-static {v12, v9, v8}, Lr1/a;->b(III)I

    move-result v12

    invoke-static {v10, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    aget v2, v4, v2

    invoke-direct {v7, v10, v2}, Lr1/b$d;-><init>(II)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_c0

    :cond_ed
    return-void

    :cond_ee
    new-instance v1, Ljava/util/PriorityQueue;

    sget-object v3, Lr1/a;->f:Lr1/a$a;

    invoke-direct {v1, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    new-instance v3, Lr1/a$b;

    iget-object v4, v0, Lr1/a;->a:[I

    array-length v4, v4

    sub-int/2addr v4, v10

    invoke-direct {v3, v0, v5, v4}, Lr1/a$b;-><init>(Lr1/a;II)V

    invoke-virtual {v1, v3}, Ljava/util/PriorityQueue;->offer(Ljava/lang/Object;)Z

    :goto_101
    invoke-virtual {v1}, Ljava/util/PriorityQueue;->size()I

    move-result v3

    if-ge v3, v2, :cond_186

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/a$b;

    if-eqz v3, :cond_186

    iget v4, v3, Lr1/a$b;->b:I

    add-int/lit8 v6, v4, 0x1

    iget v7, v3, Lr1/a$b;->a:I

    sub-int/2addr v6, v7

    if-le v6, v10, :cond_186

    iget-object v6, v3, Lr1/a$b;->j:Lr1/a;

    add-int/lit8 v11, v4, 0x1

    sub-int/2addr v11, v7

    if-le v11, v10, :cond_17e

    iget v11, v3, Lr1/a$b;->e:I

    iget v12, v3, Lr1/a$b;->d:I

    sub-int/2addr v11, v12

    iget v12, v3, Lr1/a$b;->g:I

    iget v13, v3, Lr1/a$b;->f:I

    sub-int/2addr v12, v13

    iget v13, v3, Lr1/a$b;->i:I

    iget v14, v3, Lr1/a$b;->h:I

    sub-int/2addr v13, v14

    if-lt v11, v12, :cond_134

    if-lt v11, v13, :cond_134

    const/4 v11, -0x3

    goto :goto_13b

    :cond_134
    if-lt v12, v11, :cond_13a

    if-lt v12, v13, :cond_13a

    const/4 v11, -0x2

    goto :goto_13b

    :cond_13a
    const/4 v11, -0x1

    :goto_13b
    iget-object v12, v6, Lr1/a;->a:[I

    iget-object v13, v6, Lr1/a;->b:[I

    invoke-static {v12, v11, v7, v4}, Lr1/a;->a([IIII)V

    iget v4, v3, Lr1/a$b;->b:I

    add-int/2addr v4, v10

    invoke-static {v12, v7, v4}, Ljava/util/Arrays;->sort([III)V

    iget v4, v3, Lr1/a$b;->b:I

    invoke-static {v12, v11, v7, v4}, Lr1/a;->a([IIII)V

    iget v4, v3, Lr1/a$b;->c:I

    div-int/lit8 v4, v4, 0x2

    move v11, v7

    const/4 v14, 0x0

    :goto_153
    iget v15, v3, Lr1/a$b;->b:I

    if-gt v11, v15, :cond_169

    aget v16, v12, v11

    aget v16, v13, v16

    add-int v14, v14, v16

    if-lt v14, v4, :cond_166

    add-int/lit8 v15, v15, -0x1

    invoke-static {v15, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_169

    :cond_166
    add-int/lit8 v11, v11, 0x1

    goto :goto_153

    :cond_169
    :goto_169
    new-instance v4, Lr1/a$b;

    add-int/lit8 v11, v7, 0x1

    iget v12, v3, Lr1/a$b;->b:I

    invoke-direct {v4, v6, v11, v12}, Lr1/a$b;-><init>(Lr1/a;II)V

    iput v7, v3, Lr1/a$b;->b:I

    invoke-virtual {v3}, Lr1/a$b;->a()V

    invoke-virtual {v1, v4}, Ljava/util/PriorityQueue;->offer(Ljava/lang/Object;)Z

    invoke-virtual {v1, v3}, Ljava/util/PriorityQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_101

    :cond_17e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Can not split a box with only 1 color"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_186
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_193
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_213

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/a$b;

    iget-object v4, v3, Lr1/a$b;->j:Lr1/a;

    iget-object v6, v4, Lr1/a;->a:[I

    iget-object v4, v4, Lr1/a;->b:[I

    iget v7, v3, Lr1/a$b;->a:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_1ab
    iget v14, v3, Lr1/a$b;->b:I

    if-gt v7, v14, :cond_1cc

    aget v14, v6, v7

    aget v15, v4, v14

    add-int/2addr v11, v15

    shr-int/lit8 v16, v14, 0xa

    and-int/lit8 v16, v16, 0x1f

    mul-int v16, v16, v15

    add-int v10, v16, v10

    shr-int/lit8 v16, v14, 0x5

    and-int/lit8 v16, v16, 0x1f

    mul-int v16, v16, v15

    add-int v12, v16, v12

    and-int/lit8 v14, v14, 0x1f

    mul-int v15, v15, v14

    add-int/2addr v13, v15

    add-int/lit8 v7, v7, 0x1

    goto :goto_1ab

    :cond_1cc
    int-to-float v3, v10

    int-to-float v4, v11

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v6, v12

    div-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v7, v13

    div-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    new-instance v7, Lr1/b$d;

    invoke-static {v3, v9, v8}, Lr1/a;->b(III)I

    move-result v3

    invoke-static {v6, v9, v8}, Lr1/a;->b(III)I

    move-result v6

    invoke-static {v4, v9, v8}, Lr1/a;->b(III)I

    move-result v4

    invoke-static {v3, v6, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-direct {v7, v3, v11}, Lr1/b$d;-><init>(II)V

    invoke-virtual {v7}, Lr1/b$d;->b()[F

    move-result-object v3

    iget-object v4, v0, Lr1/a;->d:[Lr1/b$c;

    if-eqz v4, :cond_20f

    array-length v6, v4

    if-lez v6, :cond_20f

    array-length v6, v4

    const/4 v10, 0x0

    :goto_201
    if-ge v10, v6, :cond_20f

    aget-object v11, v4, v10

    invoke-interface {v11, v3}, Lr1/b$c;->a([F)Z

    move-result v11

    if-nez v11, :cond_20c

    goto :goto_193

    :cond_20c
    add-int/lit8 v10, v10, 0x1

    goto :goto_201

    :cond_20f
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_193

    :cond_213
    iput-object v2, v0, Lr1/a;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public static a([IIII)V
    .registers 6

    const/4 v0, -0x2

    if-eq p1, v0, :cond_20

    const/4 v0, -0x1

    if-eq p1, v0, :cond_7

    goto :goto_39

    :cond_7
    :goto_7
    if-gt p2, p3, :cond_39

    aget p1, p0, p2

    and-int/lit8 v0, p1, 0x1f

    shl-int/lit8 v0, v0, 0xa

    shr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x5

    or-int/2addr v0, v1

    shr-int/lit8 p1, p1, 0xa

    and-int/lit8 p1, p1, 0x1f

    or-int/2addr p1, v0

    aput p1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    :cond_20
    :goto_20
    if-gt p2, p3, :cond_39

    aget p1, p0, p2

    shr-int/lit8 v0, p1, 0x5

    and-int/lit8 v0, v0, 0x1f

    shl-int/lit8 v0, v0, 0xa

    shr-int/lit8 v1, p1, 0xa

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x5

    or-int/2addr v0, v1

    and-int/lit8 p1, p1, 0x1f

    or-int/2addr p1, v0

    aput p1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_20

    :cond_39
    :goto_39
    return-void
.end method

.method public static b(III)I
    .registers 3

    if-le p2, p1, :cond_6

    sub-int p1, p2, p1

    shl-int/2addr p0, p1

    goto :goto_8

    :cond_6
    sub-int/2addr p1, p2

    shr-int/2addr p0, p1

    :goto_8
    const/4 p1, 0x1

    shl-int p2, p1, p2

    sub-int/2addr p2, p1

    and-int/2addr p0, p2

    return p0
.end method

###### Class r1.a.C0324a (r1.a$a)
.class public final Lr1/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lr1/a$b;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lr1/a$b;

    check-cast p2, Lr1/a$b;

    invoke-virtual {p2}, Lr1/a$b;->b()I

    move-result p2

    invoke-virtual {p1}, Lr1/a$b;->b()I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

###### Class r1.a.b (r1.a$b)
.class public final Lr1/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public final synthetic j:Lr1/a;


# direct methods
.method public constructor <init>(Lr1/a;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr1/a$b;->j:Lr1/a;

    iput p2, p0, Lr1/a$b;->a:I

    iput p3, p0, Lr1/a$b;->b:I

    invoke-virtual {p0}, Lr1/a$b;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 14

    iget-object v0, p0, Lr1/a$b;->j:Lr1/a;

    iget-object v1, v0, Lr1/a;->a:[I

    iget-object v0, v0, Lr1/a;->b:[I

    const v2, 0x7fffffff

    const/high16 v3, -0x80000000

    const/4 v4, 0x0

    iget v5, p0, Lr1/a$b;->a:I

    move v9, v5

    const v3, 0x7fffffff

    const v4, 0x7fffffff

    const/high16 v5, -0x80000000

    const/high16 v6, -0x80000000

    const/high16 v7, -0x80000000

    const/4 v8, 0x0

    :goto_1c
    iget v10, p0, Lr1/a$b;->b:I

    if-gt v9, v10, :cond_44

    aget v10, v1, v9

    aget v11, v0, v10

    add-int/2addr v8, v11

    shr-int/lit8 v11, v10, 0xa

    and-int/lit8 v11, v11, 0x1f

    shr-int/lit8 v12, v10, 0x5

    and-int/lit8 v12, v12, 0x1f

    and-int/lit8 v10, v10, 0x1f

    if-le v11, v5, :cond_32

    move v5, v11

    :cond_32
    if-ge v11, v2, :cond_35

    move v2, v11

    :cond_35
    if-le v12, v6, :cond_38

    move v6, v12

    :cond_38
    if-ge v12, v3, :cond_3b

    move v3, v12

    :cond_3b
    if-le v10, v7, :cond_3e

    move v7, v10

    :cond_3e
    if-ge v10, v4, :cond_41

    move v4, v10

    :cond_41
    add-int/lit8 v9, v9, 0x1

    goto :goto_1c

    :cond_44
    iput v2, p0, Lr1/a$b;->d:I

    iput v5, p0, Lr1/a$b;->e:I

    iput v3, p0, Lr1/a$b;->f:I

    iput v6, p0, Lr1/a$b;->g:I

    iput v4, p0, Lr1/a$b;->h:I

    iput v7, p0, Lr1/a$b;->i:I

    iput v8, p0, Lr1/a$b;->c:I

    return-void
.end method

.method public final b()I
    .registers 4

    iget v0, p0, Lr1/a$b;->e:I

    iget v1, p0, Lr1/a$b;->d:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lr1/a$b;->g:I

    iget v2, p0, Lr1/a$b;->f:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    mul-int v1, v1, v0

    iget v0, p0, Lr1/a$b;->i:I

    iget v2, p0, Lr1/a$b;->h:I

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    mul-int v0, v0, v1

    return v0
.end method
