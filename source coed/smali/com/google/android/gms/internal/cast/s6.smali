###### Class com.google.android.gms.internal.cast.s6 (com.google.android.gms.internal.cast.s6)
.class public final Lcom/google/android/gms/internal/cast/s6;
.super Lcom/google/android/gms/internal/cast/o5;

# interfaces
.implements Ljava/util/RandomAccess;
.implements Lcom/google/android/gms/internal/cast/t6;


# instance fields
.field public final b:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/s6;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/s6;-><init>(I)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/google/android/gms/internal/cast/o5;->a:Z

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/o5;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/o5;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final bridge synthetic add(ILjava/lang/Object;)V
    .registers 4

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/o5;->a()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return-void
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/o5;->a()V

    instance-of v0, p2, Lcom/google/android/gms/internal/cast/t6;

    if-eqz v0, :cond_d

    check-cast p2, Lcom/google/android/gms/internal/cast/t6;

    invoke-interface {p2}, Lcom/google/android/gms/internal/cast/t6;->q()Ljava/util/List;

    move-result-object p2

    :cond_d
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    move-result p1

    iget p2, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Ljava/util/AbstractList;->modCount:I

    return p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/cast/s6;->addAll(ILjava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final b(I)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_d

    check-cast v1, Ljava/lang/String;

    return-object v1

    :cond_d
    instance-of v2, v1, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v2, :cond_2c

    check-cast v1, Lcom/google/android/gms/internal/cast/u5;

    sget-object v2, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v3

    if-nez v3, :cond_1e

    const-string v2, ""

    goto :goto_22

    :cond_1e
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/cast/u5;->y(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    :goto_22
    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/u5;->A()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {v0, p1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    return-object v2

    :cond_2c
    check-cast v1, [B

    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object v3, Lcom/google/android/gms/internal/cast/r8;->a:Lcom/google/android/gms/internal/cast/c1;

    array-length v4, v1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v1}, Lcom/google/android/gms/internal/cast/c1;->a(I[B)Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-virtual {v0, p1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_44
    return-object v2
.end method

.method public final c(I)Lcom/google/android/gms/internal/cast/o6;
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_16

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Lcom/google/android/gms/internal/cast/s6;

    invoke-direct {p1, v1}, Lcom/google/android/gms/internal/cast/s6;-><init>(Ljava/util/ArrayList;)V

    return-object p1

    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final clear()V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/o5;->a()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    return-void
.end method

.method public final bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/s6;->b(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final p()Lcom/google/android/gms/internal/cast/t6;
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/o5;->a:Z

    if-eqz v0, :cond_a

    new-instance v0, Lcom/google/android/gms/internal/cast/k8;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/k8;-><init>(Lcom/google/android/gms/internal/cast/s6;)V

    return-object v0

    :cond_a
    return-object p0
.end method

.method public final q()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final r(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final remove(I)Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/o5;->a()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_16

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_16
    instance-of v0, p1, Lcom/google/android/gms/internal/cast/u5;

    if-eqz v0, :cond_2c

    check-cast p1, Lcom/google/android/gms/internal/cast/u5;

    sget-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v1

    if-nez v1, :cond_27

    const-string p1, ""

    return-object p1

    :cond_27
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/cast/u5;->y(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2c
    check-cast p1, [B

    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/o5;->a()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_12

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_12
    instance-of p2, p1, Lcom/google/android/gms/internal/cast/u5;

    if-eqz p2, :cond_28

    check-cast p1, Lcom/google/android/gms/internal/cast/u5;

    sget-object p2, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v0

    if-nez v0, :cond_23

    const-string p1, ""

    return-object p1

    :cond_23
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/u5;->y(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_28
    check-cast p1, [B

    new-instance p2, Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p2
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
