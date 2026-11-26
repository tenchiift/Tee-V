###### Class ec.g (ec.g)
.class public final Lec/g;
.super Ldc/g;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final b:Lec/g;


# instance fields
.field public final a:Lec/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/c<",
            "TE;*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lec/g;

    sget-object v1, Lec/c;->n:Lec/c;

    sget-object v1, Lec/c;->n:Lec/c;

    invoke-direct {v0, v1}, Lec/g;-><init>(Lec/c;)V

    sput-object v0, Lec/g;->b:Lec/g;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    new-instance v0, Lec/c;

    invoke-direct {v0}, Lec/c;-><init>()V

    invoke-direct {p0, v0}, Lec/g;-><init>(Lec/c;)V

    return-void
.end method

.method public constructor <init>(Lec/c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/c<",
            "TE;*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    iput-object p1, p0, Lec/g;->a:Lec/c;

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0, p1}, Lec/c;->a(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-super {p0, p1}, Ljava/util/AbstractSet;->addAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0, p1}, Lec/c;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lec/c$e;

    invoke-direct {v1, v0}, Lec/c$d;-><init>(Lec/c;)V

    return-object v1
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-virtual {v0, p1}, Lec/c;->s(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_d

    const/4 p1, 0x0

    return p1

    :cond_d
    invoke-virtual {v0, p1}, Lec/c;->w(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-super {p0, p1}, Ljava/util/AbstractSet;->removeAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-super {p0, p1}, Ljava/util/AbstractSet;->retainAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final v()I
    .registers 2

    iget-object v0, p0, Lec/g;->a:Lec/c;

    iget v0, v0, Lec/c;->i:I

    return v0
.end method
