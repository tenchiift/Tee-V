###### Class r1.b (r1.b)
.class public final Lr1/b;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lr1/b$a;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr1/b$d;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr1/c;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lv/a;

.field public final d:Landroid/util/SparseBooleanArray;

.field public final e:Lr1/b$d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr1/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr1/b;->f:Lr1/b$a;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/List;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lr1/b;->a:Ljava/util/List;

    iput-object p1, p0, Lr1/b;->b:Ljava/util/List;

    new-instance p1, Landroid/util/SparseBooleanArray;

    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p1, p0, Lr1/b;->d:Landroid/util/SparseBooleanArray;

    new-instance p1, Lv/a;

    invoke-direct {p1}, Lv/a;-><init>()V

    iput-object p1, p0, Lr1/b;->c:Lv/a;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/high16 v0, -0x80000000

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1d
    if-ge v2, p1, :cond_2e

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/b$d;

    iget v4, v3, Lr1/b$d;->e:I

    if-le v4, v0, :cond_2b

    move-object v1, v3

    move v0, v4

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_2e
    iput-object v1, p0, Lr1/b;->e:Lr1/b$d;

    return-void
.end method

###### Class r1.b.a (r1.b$a)
.class public final Lr1/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr1/b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# virtual methods
.method public final a([F)Z
    .registers 6

    const/4 v0, 0x2

    aget v0, p1, v0

    const v1, 0x3f733333    # 0.95f

    const/4 v2, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_c

    goto :goto_2c

    :cond_c
    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_14

    goto :goto_2c

    :cond_14
    aget v0, p1, v2

    const/high16 v1, 0x41200000    # 10.0f

    const/4 v3, 0x1

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_2d

    const/high16 v1, 0x42140000    # 37.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2d

    aget p1, p1, v3

    const v0, 0x3f51eb85    # 0.82f

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_2d

    :goto_2c
    return v2

    :cond_2d
    return v3
.end method

###### Class r1.b.C0325b (r1.b$b)
.class public final Lr1/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Ljava/util/ArrayList;

.field public c:I

.field public final d:I

.field public final e:I

.field public final f:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lr1/b$b;->b:Ljava/util/ArrayList;

    const/16 v1, 0x10

    iput v1, p0, Lr1/b$b;->c:I

    const/16 v1, 0x3100

    iput v1, p0, Lr1/b$b;->d:I

    const/4 v1, -0x1

    iput v1, p0, Lr1/b$b;->e:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lr1/b$b;->f:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_48

    sget-object v2, Lr1/b;->f:Lr1/b$a;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p1, p0, Lr1/b$b;->a:Landroid/graphics/Bitmap;

    sget-object p1, Lr1/c;->d:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lr1/c;->e:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lr1/c;->f:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lr1/c;->g:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lr1/c;->h:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lr1/c;->i:Lr1/c;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_48
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Bitmap is not valid"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Lr1/b;
    .registers 26

    move-object/from16 v0, p0

    iget-object v1, v0, Lr1/b$b;->a:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_19c

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    iget v4, v0, Lr1/b$b;->d:I

    if-lez v4, :cond_20

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int v6, v6, v5

    if-le v6, v4, :cond_35

    int-to-double v2, v4

    int-to-double v4, v6

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    goto :goto_35

    :cond_20
    iget v4, v0, Lr1/b$b;->e:I

    if-lez v4, :cond_35

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-le v5, v4, :cond_35

    int-to-double v2, v4

    int-to-double v4, v5

    div-double/2addr v2, v4

    :cond_35
    :goto_35
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    cmpg-double v7, v2, v4

    if-gtz v7, :cond_3e

    move-object v7, v1

    goto :goto_5b

    :cond_3e
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-double v4, v4

    mul-double v4, v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-double v7, v5

    mul-double v7, v7, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v1, v4, v2, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v7, v2

    :goto_5b
    new-instance v2, Lr1/a;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int v3, v10, v14

    new-array v8, v3, [I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    move v13, v10

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    iget v3, v0, Lr1/b$b;->c:I

    iget-object v4, v0, Lr1/b$b;->f:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7c

    const/4 v4, 0x0

    goto :goto_88

    :cond_7c
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Lr1/b$c;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lr1/b$c;

    :goto_88
    invoke-direct {v2, v8, v3, v4}, Lr1/a;-><init>([II[Lr1/b$c;)V

    if-eq v7, v1, :cond_90

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    :cond_90
    new-instance v1, Lr1/b;

    iget-object v3, v0, Lr1/b$b;->b:Ljava/util/ArrayList;

    iget-object v2, v2, Lr1/a;->c:Ljava/util/ArrayList;

    invoke-direct {v1, v3, v2}, Lr1/b;-><init>(Ljava/util/ArrayList;Ljava/util/List;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_9e
    iget-object v5, v1, Lr1/b;->d:Landroid/util/SparseBooleanArray;

    if-ge v4, v2, :cond_198

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr1/c;

    iget-object v8, v7, Lr1/c;->c:[F

    iget-object v10, v7, Lr1/c;->a:[F

    array-length v11, v8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_b0
    if-ge v13, v11, :cond_bc

    aget v15, v8, v13

    cmpl-float v16, v15, v12

    if-lez v16, :cond_b9

    add-float/2addr v14, v15

    :cond_b9
    add-int/lit8 v13, v13, 0x1

    goto :goto_b0

    :cond_bc
    cmpl-float v11, v14, v12

    if-eqz v11, :cond_d0

    array-length v11, v8

    const/4 v13, 0x0

    :goto_c2
    if-ge v13, v11, :cond_d0

    aget v15, v8, v13

    cmpl-float v16, v15, v12

    if-lez v16, :cond_cd

    div-float/2addr v15, v14

    aput v15, v8, v13

    :cond_cd
    add-int/lit8 v13, v13, 0x1

    goto :goto_c2

    :cond_d0
    iget-object v8, v1, Lr1/b;->a:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_db
    const/4 v6, 0x1

    if-ge v13, v11, :cond_17e

    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v9, v17

    check-cast v9, Lr1/b$d;

    invoke-virtual {v9}, Lr1/b$d;->b()[F

    move-result-object v17

    aget v18, v17, v6

    const/16 v19, 0x0

    iget-object v12, v7, Lr1/c;->b:[F

    aget v20, v10, v16

    cmpl-float v20, v18, v20

    if-ltz v20, :cond_173

    const/16 v20, 0x2

    aget v21, v10, v20

    cmpg-float v18, v18, v21

    if-gtz v18, :cond_173

    aget v17, v17, v20

    aget v18, v12, v16

    cmpl-float v18, v17, v18

    if-ltz v18, :cond_173

    aget v18, v12, v20

    cmpg-float v17, v17, v18

    if-gtz v17, :cond_173

    const/16 v17, 0x1

    iget v6, v9, Lr1/b$d;->d:I

    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v6

    if-nez v6, :cond_173

    invoke-virtual {v9}, Lr1/b$d;->b()[F

    move-result-object v6

    iget-object v0, v1, Lr1/b;->e:Lr1/b$d;

    if-eqz v0, :cond_123

    iget v0, v0, Lr1/b$d;->e:I

    :goto_120
    move/from16 v18, v2

    goto :goto_125

    :cond_123
    const/4 v0, 0x1

    goto :goto_120

    :goto_125
    iget-object v2, v7, Lr1/c;->c:[F

    aget v21, v2, v16

    const/high16 v22, 0x3f800000    # 1.0f

    cmpl-float v23, v21, v19

    if-lez v23, :cond_13e

    aget v23, v6, v17

    aget v24, v10, v17

    sub-float v23, v23, v24

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(F)F

    move-result v23

    sub-float v23, v22, v23

    mul-float v23, v23, v21

    goto :goto_140

    :cond_13e
    const/16 v23, 0x0

    :goto_140
    aget v21, v2, v17

    cmpl-float v24, v21, v19

    if-lez v24, :cond_154

    aget v6, v6, v20

    aget v12, v12, v17

    sub-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    sub-float v22, v22, v6

    mul-float v22, v22, v21

    goto :goto_156

    :cond_154
    const/16 v22, 0x0

    :goto_156
    aget v2, v2, v20

    cmpl-float v6, v2, v19

    if-lez v6, :cond_164

    iget v6, v9, Lr1/b$d;->e:I

    int-to-float v6, v6

    int-to-float v0, v0

    div-float/2addr v6, v0

    mul-float v6, v6, v2

    goto :goto_165

    :cond_164
    const/4 v6, 0x0

    :goto_165
    add-float v23, v23, v22

    add-float v23, v23, v6

    if-eqz v14, :cond_16f

    cmpl-float v0, v23, v15

    if-lez v0, :cond_175

    :cond_16f
    move-object v14, v9

    move/from16 v15, v23

    goto :goto_175

    :cond_173
    move/from16 v18, v2

    :cond_175
    :goto_175
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v18

    const/4 v12, 0x0

    goto/16 :goto_db

    :cond_17e
    move/from16 v18, v2

    const/16 v17, 0x1

    if-eqz v14, :cond_18a

    iget v0, v14, Lr1/b$d;->d:I

    const/4 v2, 0x1

    invoke-virtual {v5, v0, v2}, Landroid/util/SparseBooleanArray;->append(IZ)V

    :cond_18a
    iget-object v0, v1, Lr1/b;->c:Lv/a;

    invoke-virtual {v0, v7, v14}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v18

    const/4 v6, 0x0

    goto/16 :goto_9e

    :cond_198
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->clear()V

    return-object v1

    :cond_19c
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

###### Class r1.b.c (r1.b$c)
.class public interface abstract Lr1/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a([F)Z
.end method

###### Class r1.b.d (r1.b$d)
.class public final Lr1/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public f:Z

.field public g:I

.field public h:I

.field public i:[F


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iput v0, p0, Lr1/b$d;->a:I

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    iput v0, p0, Lr1/b$d;->b:I

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    iput v0, p0, Lr1/b$d;->c:I

    iput p1, p0, Lr1/b$d;->d:I

    iput p2, p0, Lr1/b$d;->e:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9

    iget-boolean v0, p0, Lr1/b$d;->f:Z

    if-nez v0, :cond_60

    const/4 v0, -0x1

    const/high16 v1, 0x40900000    # 4.5f

    iget v2, p0, Lr1/b$d;->d:I

    invoke-static {v0, v1, v2}, Ll0/a;->f(IFI)I

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v0, v4, v2}, Ll0/a;->f(IFI)I

    move-result v5

    const/4 v6, 0x1

    if-eq v3, v0, :cond_27

    if-eq v5, v0, :cond_27

    invoke-static {v0, v3}, Ll0/a;->i(II)I

    move-result v1

    iput v1, p0, Lr1/b$d;->h:I

    invoke-static {v0, v5}, Ll0/a;->i(II)I

    move-result v0

    iput v0, p0, Lr1/b$d;->g:I

    iput-boolean v6, p0, Lr1/b$d;->f:Z

    return-void

    :cond_27
    const/high16 v7, -0x1000000

    invoke-static {v7, v1, v2}, Ll0/a;->f(IFI)I

    move-result v1

    invoke-static {v7, v4, v2}, Ll0/a;->f(IFI)I

    move-result v2

    if-eq v1, v0, :cond_44

    if-eq v2, v0, :cond_44

    invoke-static {v7, v1}, Ll0/a;->i(II)I

    move-result v0

    iput v0, p0, Lr1/b$d;->h:I

    invoke-static {v7, v2}, Ll0/a;->i(II)I

    move-result v0

    iput v0, p0, Lr1/b$d;->g:I

    iput-boolean v6, p0, Lr1/b$d;->f:Z

    return-void

    :cond_44
    if-eq v3, v0, :cond_4b

    invoke-static {v0, v3}, Ll0/a;->i(II)I

    move-result v1

    goto :goto_4f

    :cond_4b
    invoke-static {v7, v1}, Ll0/a;->i(II)I

    move-result v1

    :goto_4f
    iput v1, p0, Lr1/b$d;->h:I

    if-eq v5, v0, :cond_58

    invoke-static {v0, v5}, Ll0/a;->i(II)I

    move-result v0

    goto :goto_5c

    :cond_58
    invoke-static {v7, v2}, Ll0/a;->i(II)I

    move-result v0

    :goto_5c
    iput v0, p0, Lr1/b$d;->g:I

    iput-boolean v6, p0, Lr1/b$d;->f:Z

    :cond_60
    return-void
.end method

.method public final b()[F
    .registers 5

    iget-object v0, p0, Lr1/b$d;->i:[F

    if-nez v0, :cond_9

    const/4 v0, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Lr1/b$d;->i:[F

    :cond_9
    iget v0, p0, Lr1/b$d;->c:I

    iget-object v1, p0, Lr1/b$d;->i:[F

    iget v2, p0, Lr1/b$d;->a:I

    iget v3, p0, Lr1/b$d;->b:I

    invoke-static {v2, v3, v0, v1}, Ll0/a;->a(III[F)V

    iget-object v0, p0, Lr1/b$d;->i:[F

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_1f

    const-class v2, Lr1/b$d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_1f

    :cond_10
    check-cast p1, Lr1/b$d;

    iget v2, p0, Lr1/b$d;->e:I

    iget v3, p1, Lr1/b$d;->e:I

    if-ne v2, v3, :cond_1f

    iget v2, p0, Lr1/b$d;->d:I

    iget p1, p1, Lr1/b$d;->d:I

    if-ne v2, p1, :cond_1f

    return v0

    :cond_1f
    :goto_1f
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lr1/b$d;->d:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lr1/b$d;->e:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-class v1, Lr1/b$d;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " [RGB: #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lr1/b$d;->d:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] [HSL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lr1/b$d;->b()[F

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] [Population: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lr1/b$d;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] [Title Text: #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lr1/b$d;->a()V

    iget v1, p0, Lr1/b$d;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] [Body Text: #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lr1/b$d;->a()V

    iget v1, p0, Lr1/b$d;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
