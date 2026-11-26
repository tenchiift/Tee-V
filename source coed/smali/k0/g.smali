###### Class k0.g (k0.g)
.class public final Lk0/g;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/d;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    filled-new-array {p1, p2}, [I

    move-result-object p1

    iput-object p1, p0, Lk0/g;->a:Ljava/lang/Object;

    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_12

    iput-object p1, p0, Lk0/g;->b:Ljava/lang/Object;

    return-void

    :array_12
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    filled-new-array {p1, p2, p3}, [I

    move-result-object p1

    iput-object p1, p0, Lk0/g;->a:Ljava/lang/Object;

    const/4 p1, 0x3

    new-array p1, p1, [F

    fill-array-data p1, :array_12

    iput-object p1, p0, Lk0/g;->b:Ljava/lang/Object;

    return-void

    :array_12
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [I

    iput-object v1, p0, Lk0/g;->a:Ljava/lang/Object;

    new-array v1, v0, [F

    iput-object v1, p0, Lk0/g;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_35

    iget-object v2, p0, Lk0/g;->a:Ljava/lang/Object;

    check-cast v2, [I

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v1

    iget-object v2, p0, Lk0/g;->b:Ljava/lang/Object;

    check-cast v2, [F

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_35
    return-void
.end method

.method public constructor <init>([Lr6/a;[J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk0/g;->a:Ljava/lang/Object;

    iput-object p2, p0, Lk0/g;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 5

    iget-object v0, p0, Lk0/g;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->b([JJZ)I

    move-result p1

    array-length p2, v0

    if-ge p1, p2, :cond_d

    return p1

    :cond_d
    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 5

    iget-object v0, p0, Lk0/g;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1c

    iget-object p2, p0, Lk0/g;->a:Ljava/lang/Object;

    check-cast p2, [Lr6/a;

    aget-object p1, p2, p1

    sget-object p2, Lr6/a;->r:Lr6/a;

    if-ne p1, p2, :cond_17

    goto :goto_1c

    :cond_17
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1c
    :goto_1c
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public d(I)J
    .registers 6

    iget-object v0, p0, Lk0/g;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz p1, :cond_a

    const/4 v3, 0x1

    goto :goto_b

    :cond_a
    const/4 v3, 0x0

    :goto_b
    invoke-static {v3}, Ld7/a;->b(Z)V

    array-length v3, v0

    if-ge p1, v3, :cond_12

    const/4 v1, 0x1

    :cond_12
    invoke-static {v1}, Ld7/a;->b(Z)V

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public e()I
    .registers 2

    iget-object v0, p0, Lk0/g;->b:Ljava/lang/Object;

    check-cast v0, [J

    array-length v0, v0

    return v0
.end method
