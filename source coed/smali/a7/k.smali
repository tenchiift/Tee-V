###### Class a7.k (a7.k)
.class public final La7/k;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/d;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "La7/e;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[J

.field public final c:[J


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, La7/k;->a:Ljava/util/List;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [J

    iput-object v0, p0, La7/k;->b:[J

    const/4 v0, 0x0

    :goto_19
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_36

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La7/e;

    mul-int/lit8 v2, v0, 0x2

    iget-object v3, p0, La7/k;->b:[J

    iget-wide v4, v1, La7/e;->b:J

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    iget-wide v4, v1, La7/e;->c:J

    aput-wide v4, v3, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_36
    iget-object p1, p0, La7/k;->b:[J

    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    iput-object p1, p0, La7/k;->c:[J

    invoke-static {p1}, Ljava/util/Arrays;->sort([J)V

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, La7/k;->c:[J

    invoke-static {v1, p1, p2, v0}, Ld7/j0;->b([JJZ)I

    move-result p1

    array-length p2, v1

    if-ge p1, p2, :cond_b

    return p1

    :cond_b
    const/4 p1, -0x1

    return p1
.end method

.method public final b(J)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    iget-object v4, p0, La7/k;->a:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_41

    mul-int/lit8 v5, v3, 0x2

    iget-object v6, p0, La7/k;->b:[J

    aget-wide v7, v6, v5

    cmp-long v9, v7, p1

    if-gtz v9, :cond_3e

    add-int/lit8 v5, v5, 0x1

    aget-wide v5, v6, v5

    cmp-long v7, p1, v5

    if-gez v7, :cond_3e

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La7/e;

    iget-object v5, v4, La7/e;->a:Lr6/a;

    iget v6, v5, Lr6/a;->e:F

    const v7, -0x800001

    cmpl-float v6, v6, v7

    if-nez v6, :cond_3b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_3b
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3e
    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_41
    new-instance p1, La7/j;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, La7/j;-><init>(I)V

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :goto_4a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_6e

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La7/e;

    iget-object p1, p1, La7/e;->a:Lr6/a;

    invoke-virtual {p1}, Lr6/a;->a()Lr6/a$a;

    move-result-object p1

    rsub-int/lit8 p2, v2, -0x1

    int-to-float p2, p2

    iput p2, p1, Lr6/a$a;->e:F

    const/4 p2, 0x1

    iput p2, p1, Lr6/a$a;->f:I

    invoke-virtual {p1}, Lr6/a$a;->a()Lr6/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    :cond_6e
    return-object v0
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
    invoke-static {v2}, Ld7/a;->b(Z)V

    iget-object v2, p0, La7/k;->c:[J

    array-length v3, v2

    if-ge p1, v3, :cond_10

    const/4 v0, 0x1

    :cond_10
    invoke-static {v0}, Ld7/a;->b(Z)V

    aget-wide v0, v2, p1

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, La7/k;->c:[J

    array-length v0, v0

    return v0
.end method
