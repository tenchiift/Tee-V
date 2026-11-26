###### Class b5.p (b5.p)
.class public final Lb5/p;
.super Ljava/lang/Object;


# static fields
.field public static final g:Lb5/p$a;

.field public static final h:Lb5/p$b;


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb5/p$c;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[Lb5/p$c;

.field public c:I

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lb5/p$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lb5/p;->g:Lb5/p$a;

    new-instance v0, Lb5/p$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lb5/p;->h:Lb5/p$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [Lb5/p$c;

    iput-object v0, p0, Lb5/p;->b:[Lb5/p$c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb5/p;->a:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Lb5/p;->c:I

    return-void
.end method


# virtual methods
.method public final a(IF)V
    .registers 8

    iget v0, p0, Lb5/p;->c:I

    iget-object v1, p0, Lb5/p;->a:Ljava/util/ArrayList;

    const/4 v2, 0x1

    if-eq v0, v2, :cond_e

    sget-object v0, Lb5/p;->g:Lb5/p$a;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iput v2, p0, Lb5/p;->c:I

    :cond_e
    iget v0, p0, Lb5/p;->f:I

    iget-object v3, p0, Lb5/p;->b:[Lb5/p$c;

    if-lez v0, :cond_1a

    sub-int/2addr v0, v2

    iput v0, p0, Lb5/p;->f:I

    aget-object v0, v3, v0

    goto :goto_1f

    :cond_1a
    new-instance v0, Lb5/p$c;

    invoke-direct {v0}, Lb5/p$c;-><init>()V

    :goto_1f
    iget v2, p0, Lb5/p;->d:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lb5/p;->d:I

    iput v2, v0, Lb5/p$c;->a:I

    iput p1, v0, Lb5/p$c;->b:I

    iput p2, v0, Lb5/p$c;->c:F

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p2, p0, Lb5/p;->e:I

    add-int/2addr p2, p1

    iput p2, p0, Lb5/p;->e:I

    :cond_33
    :goto_33
    iget p1, p0, Lb5/p;->e:I

    const/16 p2, 0x7d0

    if-le p1, p2, :cond_63

    add-int/lit16 p1, p1, -0x7d0

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb5/p$c;

    iget v2, v0, Lb5/p$c;->b:I

    if-gt v2, p1, :cond_5a

    iget p1, p0, Lb5/p;->e:I

    sub-int/2addr p1, v2

    iput p1, p0, Lb5/p;->e:I

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget p1, p0, Lb5/p;->f:I

    const/4 p2, 0x5

    if-ge p1, p2, :cond_33

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lb5/p;->f:I

    aput-object v0, v3, p1

    goto :goto_33

    :cond_5a
    sub-int/2addr v2, p1

    iput v2, v0, Lb5/p$c;->b:I

    iget p2, p0, Lb5/p;->e:I

    sub-int/2addr p2, p1

    iput p2, p0, Lb5/p;->e:I

    goto :goto_33

    :cond_63
    return-void
.end method

.method public final b()F
    .registers 7

    iget v0, p0, Lb5/p;->c:I

    const/4 v1, 0x0

    iget-object v2, p0, Lb5/p;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    sget-object v0, Lb5/p;->h:Lb5/p$b;

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iput v1, p0, Lb5/p;->c:I

    :cond_e
    iget v0, p0, Lb5/p;->e:I

    int-to-float v0, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, v0

    const/4 v0, 0x0

    :goto_16
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_30

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb5/p$c;

    iget v5, v4, Lb5/p$c;->b:I

    add-int/2addr v0, v5

    int-to-float v5, v0

    cmpl-float v5, v5, v3

    if-ltz v5, :cond_2d

    iget v0, v4, Lb5/p$c;->c:F

    return v0

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_30
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_39

    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0

    :cond_39
    const/4 v0, 0x1

    invoke-static {v0, v2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb5/p$c;

    iget v0, v0, Lb5/p$c;->c:F

    return v0
.end method

###### Class b5.p.a (b5.p$a)
.class public final Lb5/p$a;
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
        "Lb5/p$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lb5/p$c;

    check-cast p2, Lb5/p$c;

    iget p1, p1, Lb5/p$c;->a:I

    iget p2, p2, Lb5/p$c;->a:I

    sub-int/2addr p1, p2

    return p1
.end method

###### Class b5.p.b (b5.p$b)
.class public final Lb5/p$b;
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
        "Lb5/p$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lb5/p$c;

    check-cast p2, Lb5/p$c;

    iget p1, p1, Lb5/p$c;->c:F

    iget p2, p2, Lb5/p$c;->c:F

    cmpg-float v0, p1, p2

    if-gez v0, :cond_e

    const/4 p1, -0x1

    return p1

    :cond_e
    cmpg-float p1, p2, p1

    if-gez p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

###### Class b5.p.c (b5.p$c)
.class public final Lb5/p$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
