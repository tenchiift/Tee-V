###### Class v.a (v.a)
.class public final Lv/a;
.super Lv/g;

# interfaces
.implements Ljava/util/Map;
.implements Lj$/util/Map;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lv/g<",
        "TK;TV;>;",
        "Ljava/util/Map<",
        "TK;TV;>;",
        "Lj$/util/Map;"
    }
.end annotation


# instance fields
.field public d:Lv/a$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/a<",
            "TK;TV;>.a;"
        }
    .end annotation
.end field

.field public e:Lv/a$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/a<",
            "TK;TV;>.c;"
        }
    .end annotation
.end field

.field public f:Lv/a$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/a<",
            "TK;TV;>.e;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lv/g;-><init>()V

    return-void
.end method

.method public constructor <init>(Lv/g;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lv/g;-><init>(I)V

    if-eqz p1, :cond_37

    iget v1, p1, Lv/g;->c:I

    iget v2, p0, Lv/g;->c:I

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lv/g;->b(I)V

    iget v2, p0, Lv/g;->c:I

    if-nez v2, :cond_27

    if-lez v1, :cond_37

    iget-object v2, p1, Lv/g;->a:[I

    iget-object v3, p0, Lv/g;->a:[I

    invoke-static {v0, v0, v1, v2, v3}, La8/d;->a(III[I[I)V

    iget-object p1, p1, Lv/g;->b:[Ljava/lang/Object;

    iget-object v2, p0, Lv/g;->b:[Ljava/lang/Object;

    shl-int/lit8 v3, v1, 0x1

    invoke-static {v0, v0, v3, p1, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iput v1, p0, Lv/g;->c:I

    return-void

    :cond_27
    :goto_27
    if-ge v0, v1, :cond_37

    invoke-virtual {p1, v0}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v0}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_37
    return-void
.end method


# virtual methods
.method public synthetic compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 3

    invoke-static {p0, p1, p2}, Lj$/util/Map$-CC;->$default$compute(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public synthetic computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 3

    invoke-static {p0, p1, p2}, Lj$/util/Map$-CC;->$default$computeIfAbsent(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public synthetic computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 3

    invoke-static {p0, p1, p2}, Lj$/util/Map$-CC;->$default$computeIfPresent(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lv/a;->d:Lv/a$a;

    if-nez v0, :cond_b

    new-instance v0, Lv/a$a;

    invoke-direct {v0, p0}, Lv/a$a;-><init>(Lv/a;)V

    iput-object v0, p0, Lv/a;->d:Lv/a$a;

    :cond_b
    return-object v0
.end method

.method public synthetic forEach(Ljava/util/function/BiConsumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/Map$-CC;->$default$forEach(Ljava/util/Map;Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method public final j(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-super {p0, v0}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_16
    const/4 p1, 0x1

    return p1
.end method

.method public final k(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget v0, p0, Lv/g;->c:I

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-super {p0, v1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_14
    iget p1, p0, Lv/g;->c:I

    if-eq v0, p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lv/a;->e:Lv/a$c;

    if-nez v0, :cond_b

    new-instance v0, Lv/a$c;

    invoke-direct {v0, p0}, Lv/a$c;-><init>(Lv/a;)V

    iput-object v0, p0, Lv/a;->e:Lv/a$c;

    :cond_b
    return-object v0
.end method

.method public synthetic merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lj$/util/Map$-CC;->$default$merge(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    iget v0, p0, Lv/g;->c:I

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lv/g;->b(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :cond_2a
    return-void
.end method

.method public synthetic replaceAll(Ljava/util/function/BiFunction;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/Map$-CC;->$default$replaceAll(Ljava/util/Map;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public final values()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lv/a;->f:Lv/a$e;

    if-nez v0, :cond_b

    new-instance v0, Lv/a$e;

    invoke-direct {v0, p0}, Lv/a$e;-><init>(Lv/a;)V

    iput-object v0, p0, Lv/a;->f:Lv/a$e;

    :cond_b
    return-object v0
.end method

###### Class v.a.C0373a (v.a$a)
.class public final Lv/a$a;
.super Ljava/util/AbstractSet;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    iput-object p1, p0, Lv/a$a;->a:Lv/a;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    new-instance v0, Lv/a$d;

    iget-object v1, p0, Lv/a$a;->a:Lv/a;

    invoke-direct {v0, v1}, Lv/a$d;-><init>(Lv/a;)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lv/a$a;->a:Lv/a;

    iget v0, v0, Lv/g;->c:I

    return v0
.end method

###### Class v.a.b (v.a$b)
.class public final Lv/a$b;
.super Lv/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lv/c<",
        "TK;>;"
    }
.end annotation


# instance fields
.field public final synthetic d:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    iput-object p1, p0, Lv/a$b;->d:Lv/a;

    iget p1, p1, Lv/g;->c:I

    invoke-direct {p0, p1}, Lv/c;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TK;"
        }
    .end annotation

    iget-object v0, p0, Lv/a$b;->d:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lv/a$b;->d:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->g(I)Ljava/lang/Object;

    return-void
.end method

###### Class v.a.c (v.a$c)
.class public final Lv/a$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Set;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Set<",
        "TK;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv/a$c;->a:Lv/a;

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TK;>;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0}, Lv/g;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/a;->j(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    if-ne p0, p1, :cond_5

    goto :goto_19

    :cond_5
    instance-of v1, p1, Ljava/util/Set;

    if-eqz v1, :cond_1b

    check-cast p1, Ljava/util/Set;

    :try_start_b
    iget v1, v0, Lv/g;->c:I

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-ne v1, v2, :cond_1b

    invoke-virtual {v0, p1}, Lv/a;->j(Ljava/util/Collection;)Z

    move-result p1
    :try_end_17
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_17} :catch_1b
    .catch Ljava/lang/ClassCastException; {:try_start_b .. :try_end_17} :catch_1b

    if-eqz p1, :cond_1b

    :goto_19
    const/4 p1, 0x1

    return p1

    :catch_1b
    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ltz v1, :cond_1a

    invoke-virtual {v0, v1}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_12

    const/4 v4, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :goto_16
    add-int/2addr v3, v4

    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    :cond_1a
    return v3
.end method

.method public final isEmpty()Z
    .registers 2

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0}, Lv/g;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TK;>;"
        }
    .end annotation

    new-instance v0, Lv/a$b;

    iget-object v1, p0, Lv/a$c;->a:Lv/a;

    invoke-direct {v0, v1}, Lv/a$b;-><init>(Lv/a;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->d(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_d

    invoke-virtual {v0, p1}, Lv/g;->g(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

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

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/a;->k(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    add-int/lit8 v2, v1, -0x1

    :goto_6
    if-ltz v2, :cond_18

    invoke-virtual {v0, v2}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v0, v2}, Lv/g;->g(I)Ljava/lang/Object;

    :cond_15
    add-int/lit8 v2, v2, -0x1

    goto :goto_6

    :cond_18
    iget p1, v0, Lv/g;->c:I

    if-eq v1, p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    iget v0, v0, Lv/g;->c:I

    return v0
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_12

    invoke-virtual {v0, v3}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_12
    return-object v2
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    iget-object v0, p0, Lv/a$c;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    array-length v2, p1

    if-ge v2, v1, :cond_15

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    :cond_15
    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_21

    invoke-virtual {v0, v2}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_21
    array-length v0, p1

    if-le v0, v1, :cond_27

    const/4 v0, 0x0

    aput-object v0, p1, v1

    :cond_27
    return-object p1
.end method

###### Class v.a.d (v.a$d)
.class public final Lv/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:Z

.field public final synthetic d:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv/a$d;->d:Lv/a;

    iget p1, p1, Lv/g;->c:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lv/a$d;->a:I

    const/4 p1, -0x1

    iput p1, p0, Lv/a$d;->b:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_31

    instance-of v0, p1, Ljava/util/Map$Entry;

    if-nez v0, :cond_9

    goto :goto_2f

    :cond_9
    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lv/a$d;->b:I

    iget-object v2, p0, Lv/a$d;->d:Lv/a;

    invoke-virtual {v2, v1}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    iget v0, p0, Lv/a$d;->b:I

    invoke-virtual {v2, v0}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    const/4 p1, 0x1

    return p1

    :cond_2f
    :goto_2f
    const/4 p1, 0x0

    return p1

    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This container does not support retaining Map.Entry objects"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lv/a$d;->d:Lv/a;

    iget v1, p0, Lv/a$d;->b:I

    invoke-virtual {v0, v1}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This container does not support retaining Map.Entry objects"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lv/a$d;->d:Lv/a;

    iget v1, p0, Lv/a$d;->b:I

    invoke-virtual {v0, v1}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This container does not support retaining Map.Entry objects"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lv/a$d;->b:I

    iget v1, p0, Lv/a$d;->a:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final hashCode()I
    .registers 4

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_24

    iget v0, p0, Lv/a$d;->b:I

    iget-object v1, p0, Lv/a$d;->d:Lv/a;

    invoke-virtual {v1, v0}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v0

    iget v2, p0, Lv/a$d;->b:I

    invoke-virtual {v1, v2}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_17

    const/4 v0, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_1b
    if-nez v1, :cond_1e

    goto :goto_22

    :cond_1e
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_22
    xor-int/2addr v0, v2

    return v0

    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This container does not support retaining Map.Entry objects"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lv/a$d;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    iget v0, p0, Lv/a$d;->b:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lv/a$d;->b:I

    iput-boolean v1, p0, Lv/a$d;->c:Z

    return-object p0

    :cond_f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lv/a$d;->d:Lv/a;

    iget v1, p0, Lv/a$d;->b:I

    invoke-virtual {v0, v1}, Lv/g;->g(I)Ljava/lang/Object;

    iget v0, p0, Lv/a$d;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lv/a$d;->b:I

    iget v0, p0, Lv/a$d;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lv/a$d;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv/a$d;->c:Z

    return-void

    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    iget-boolean v0, p0, Lv/a$d;->c:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lv/a$d;->d:Lv/a;

    iget v1, p0, Lv/a$d;->b:I

    invoke-virtual {v0, v1, p1}, Lv/g;->h(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This container does not support retaining Map.Entry objects"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lv/a$d;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lv/a$d;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class v.a.e (v.a$e)
.class public final Lv/a$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Collection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Collection<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv/a$e;->a:Lv/a;

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TV;>;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    invoke-virtual {v0}, Lv/g;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->a(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lv/a$e;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_16
    const/4 p1, 0x1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    invoke-virtual {v0}, Lv/g;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    new-instance v0, Lv/a$f;

    iget-object v1, p0, Lv/a$e;->a:Lv/a;

    invoke-direct {v0, v1}, Lv/a$f;-><init>(Lv/a;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->a(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_d

    invoke-virtual {v0, p1}, Lv/g;->g(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v2, v1, :cond_1d

    invoke-virtual {v0, v2}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1b

    invoke-virtual {v0, v2}, Lv/g;->g(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x1

    :cond_1b
    add-int/2addr v2, v5

    goto :goto_6

    :cond_1d
    return v3
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v2, v1, :cond_1d

    invoke-virtual {v0, v2}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1b

    invoke-virtual {v0, v2}, Lv/g;->g(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x1

    :cond_1b
    add-int/2addr v2, v5

    goto :goto_6

    :cond_1d
    return v3
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    iget v0, v0, Lv/g;->c:I

    return v0
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_12

    invoke-virtual {v0, v3}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_12
    return-object v2
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    iget-object v0, p0, Lv/a$e;->a:Lv/a;

    iget v1, v0, Lv/g;->c:I

    array-length v2, p1

    if-ge v2, v1, :cond_15

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    :cond_15
    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_21

    invoke-virtual {v0, v2}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_21
    array-length v0, p1

    if-le v0, v1, :cond_27

    const/4 v0, 0x0

    aput-object v0, p1, v1

    :cond_27
    return-object p1
.end method

###### Class v.a.f (v.a$f)
.class public final Lv/a$f;
.super Lv/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lv/c<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public final synthetic d:Lv/a;


# direct methods
.method public constructor <init>(Lv/a;)V
    .registers 2

    iput-object p1, p0, Lv/a$f;->d:Lv/a;

    iget p1, p1, Lv/g;->c:I

    invoke-direct {p0, p1}, Lv/c;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    iget-object v0, p0, Lv/a$f;->d:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lv/a$f;->d:Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->g(I)Ljava/lang/Object;

    return-void
.end method
