###### Class d7.a0 (d7.a0)
.class public final Ld7/a0;
.super Ljava/lang/Object;


# static fields
.field public static final h:Ld7/y;

.field public static final i:Ld7/z;


# instance fields
.field public final a:I

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ld7/a0$a;",
            ">;"
        }
    .end annotation
.end field

.field public final c:[Ld7/a0$a;

.field public d:I

.field public e:I

.field public f:I

.field public g:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ld7/y;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ld7/y;-><init>(I)V

    sput-object v0, Ld7/a0;->h:Ld7/y;

    new-instance v0, Ld7/z;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/a0;->i:Ld7/z;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld7/a0;->a:I

    const/4 p1, 0x5

    new-array p1, p1, [Ld7/a0$a;

    iput-object p1, p0, Ld7/a0;->c:[Ld7/a0$a;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ld7/a0;->b:Ljava/util/ArrayList;

    const/4 p1, -0x1

    iput p1, p0, Ld7/a0;->d:I

    return-void
.end method


# virtual methods
.method public final a(IF)V
    .registers 8

    iget v0, p0, Ld7/a0;->d:I

    iget-object v1, p0, Ld7/a0;->b:Ljava/util/ArrayList;

    const/4 v2, 0x1

    if-eq v0, v2, :cond_e

    sget-object v0, Ld7/a0;->h:Ld7/y;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iput v2, p0, Ld7/a0;->d:I

    :cond_e
    iget v0, p0, Ld7/a0;->g:I

    iget-object v3, p0, Ld7/a0;->c:[Ld7/a0$a;

    if-lez v0, :cond_1a

    sub-int/2addr v0, v2

    iput v0, p0, Ld7/a0;->g:I

    aget-object v0, v3, v0

    goto :goto_1f

    :cond_1a
    new-instance v0, Ld7/a0$a;

    invoke-direct {v0}, Ld7/a0$a;-><init>()V

    :goto_1f
    iget v2, p0, Ld7/a0;->e:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Ld7/a0;->e:I

    iput v2, v0, Ld7/a0$a;->a:I

    iput p1, v0, Ld7/a0$a;->b:I

    iput p2, v0, Ld7/a0$a;->c:F

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p2, p0, Ld7/a0;->f:I

    add-int/2addr p2, p1

    iput p2, p0, Ld7/a0;->f:I

    :cond_33
    :goto_33
    iget p1, p0, Ld7/a0;->f:I

    iget p2, p0, Ld7/a0;->a:I

    if-le p1, p2, :cond_62

    sub-int/2addr p1, p2

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld7/a0$a;

    iget v2, v0, Ld7/a0$a;->b:I

    if-gt v2, p1, :cond_59

    iget p1, p0, Ld7/a0;->f:I

    sub-int/2addr p1, v2

    iput p1, p0, Ld7/a0;->f:I

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget p1, p0, Ld7/a0;->g:I

    const/4 p2, 0x5

    if-ge p1, p2, :cond_33

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Ld7/a0;->g:I

    aput-object v0, v3, p1

    goto :goto_33

    :cond_59
    sub-int/2addr v2, p1

    iput v2, v0, Ld7/a0$a;->b:I

    iget p2, p0, Ld7/a0;->f:I

    sub-int/2addr p2, p1

    iput p2, p0, Ld7/a0;->f:I

    goto :goto_33

    :cond_62
    return-void
.end method

.method public final b()F
    .registers 7

    iget v0, p0, Ld7/a0;->d:I

    const/4 v1, 0x0

    iget-object v2, p0, Ld7/a0;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    sget-object v0, Ld7/a0;->i:Ld7/z;

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iput v1, p0, Ld7/a0;->d:I

    :cond_e
    iget v0, p0, Ld7/a0;->f:I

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

    check-cast v4, Ld7/a0$a;

    iget v5, v4, Ld7/a0$a;->b:I

    add-int/2addr v0, v5

    int-to-float v5, v0

    cmpl-float v5, v5, v3

    if-ltz v5, :cond_2d

    iget v0, v4, Ld7/a0$a;->c:F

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

    check-cast v0, Ld7/a0$a;

    iget v0, v0, Ld7/a0$a;->c:F

    return v0
.end method

###### Class d7.a0.a (d7.a0$a)
.class public final Ld7/a0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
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
