###### Class ec.c (ec.c)
.class public final Lec/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Map;
.implements Ljava/io/Serializable;
.implements Lqc/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Map<",
        "TK;TV;>;",
        "Ljava/io/Serializable;",
        "Lqc/d;"
    }
.end annotation


# static fields
.field public static final n:Lec/c;


# instance fields
.field public a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TK;"
        }
    .end annotation
.end field

.field public b:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TV;"
        }
    .end annotation
.end field

.field public c:[I

.field public d:[I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:Lec/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/e<",
            "TK;>;"
        }
    .end annotation
.end field

.field public k:Lec/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/f<",
            "TV;>;"
        }
    .end annotation
.end field

.field public l:Lec/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/d<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public m:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lec/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lec/c;-><init>(I)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lec/c;->m:Z

    sput-object v0, Lec/c;->n:Lec/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lec/c;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 6

    if-ltz p1, :cond_2c

    new-array v0, p1, [Ljava/lang/Object;

    new-array v1, p1, [I

    const/4 v2, 0x1

    if-ge p1, v2, :cond_a

    const/4 p1, 0x1

    :cond_a
    mul-int/lit8 p1, p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p1

    new-array v3, p1, [I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    iput-object v1, p0, Lec/c;->c:[I

    iput-object v3, p0, Lec/c;->d:[I

    const/4 v0, 0x2

    iput v0, p0, Lec/c;->e:I

    const/4 v0, 0x0

    iput v0, p0, Lec/c;->f:I

    invoke-static {p1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p1

    add-int/2addr p1, v2

    iput p1, p0, Lec/c;->g:I

    return-void

    :cond_2c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "capacity must be non-negative."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)I"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c;->p()V

    :goto_3
    invoke-virtual {p0, p1}, Lec/c;->t(Ljava/lang/Object;)I

    move-result v0

    iget v1, p0, Lec/c;->e:I

    mul-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lec/c;->d:[I

    array-length v2, v2

    div-int/lit8 v2, v2, 0x2

    if-le v1, v2, :cond_13

    move v1, v2

    :cond_13
    const/4 v2, 0x0

    :goto_14
    iget-object v3, p0, Lec/c;->d:[I

    aget v4, v3, v0

    const/4 v5, 0x1

    if-gtz v4, :cond_43

    iget v1, p0, Lec/c;->f:I

    iget-object v4, p0, Lec/c;->a:[Ljava/lang/Object;

    array-length v6, v4

    if-lt v1, v6, :cond_26

    invoke-virtual {p0, v5}, Lec/c;->r(I)V

    goto :goto_3

    :cond_26
    add-int/lit8 v6, v1, 0x1

    iput v6, p0, Lec/c;->f:I

    aput-object p1, v4, v1

    iget-object p1, p0, Lec/c;->c:[I

    aput v0, p1, v1

    aput v6, v3, v0

    iget p1, p0, Lec/c;->i:I

    add-int/2addr p1, v5

    iput p1, p0, Lec/c;->i:I

    iget p1, p0, Lec/c;->h:I

    add-int/2addr p1, v5

    iput p1, p0, Lec/c;->h:I

    iget p1, p0, Lec/c;->e:I

    if-le v2, p1, :cond_42

    iput v2, p0, Lec/c;->e:I

    :cond_42
    return v1

    :cond_43
    iget-object v3, p0, Lec/c;->a:[Ljava/lang/Object;

    add-int/lit8 v6, v4, -0x1

    aget-object v3, v3, v6

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_51

    neg-int p1, v4

    return p1

    :cond_51
    add-int/lit8 v2, v2, 0x1

    if-le v2, v1, :cond_5e

    iget-object v0, p0, Lec/c;->d:[I

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Lec/c;->v(I)V

    goto :goto_3

    :cond_5e
    add-int/lit8 v3, v0, -0x1

    if-nez v0, :cond_67

    iget-object v0, p0, Lec/c;->d:[I

    array-length v0, v0

    sub-int/2addr v0, v5

    goto :goto_14

    :cond_67
    move v0, v3

    goto :goto_14
.end method

.method public final clear()V
    .registers 7

    invoke-virtual {p0}, Lec/c;->p()V

    iget v0, p0, Lec/c;->f:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    if-ltz v0, :cond_1d

    const/4 v2, 0x0

    :goto_b
    iget-object v3, p0, Lec/c;->c:[I

    aget v4, v3, v2

    if-ltz v4, :cond_18

    iget-object v5, p0, Lec/c;->d:[I

    aput v1, v5, v4

    const/4 v4, -0x1

    aput v4, v3, v2

    :cond_18
    if-eq v2, v0, :cond_1d

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1d
    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    iget v2, p0, Lec/c;->f:I

    invoke-static {v0, v1, v2}, Lag/h0;->y([Ljava/lang/Object;II)V

    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v0, :cond_2d

    iget v2, p0, Lec/c;->f:I

    invoke-static {v0, v1, v2}, Lag/h0;->y([Ljava/lang/Object;II)V

    :cond_2d
    iput v1, p0, Lec/c;->i:I

    iput v1, p0, Lec/c;->f:I

    iget v0, p0, Lec/c;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lec/c;->h:I

    return-void
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lec/c;->s(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .registers 4

    iget v0, p0, Lec/c;->f:I

    :cond_2
    const/4 v1, -0x1

    add-int/2addr v0, v1

    if-ltz v0, :cond_17

    iget-object v1, p0, Lec/c;->c:[I

    aget v1, v1, v0

    if-ltz v1, :cond_2

    iget-object v1, p0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v0

    :cond_17
    if-ltz v1, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    const/4 p1, 0x0

    return p1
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

    iget-object v0, p0, Lec/c;->l:Lec/d;

    if-nez v0, :cond_b

    new-instance v0, Lec/d;

    invoke-direct {v0, p0}, Lec/d;-><init>(Lec/c;)V

    iput-object v0, p0, Lec/c;->l:Lec/d;

    :cond_b
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-eq p1, p0, :cond_4b

    instance-of v1, p1, Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v1, :cond_4a

    check-cast p1, Ljava/util/Map;

    iget v1, p0, Lec/c;->i:I

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v3

    if-ne v1, v3, :cond_4a

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_44

    :try_start_26
    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Lec/c;->s(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_34

    const/4 v1, 0x0

    goto :goto_40

    :cond_34
    iget-object v4, p0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v3, v4, v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_40
    .catch Ljava/lang/ClassCastException; {:try_start_26 .. :try_end_40} :catch_43

    :goto_40
    if-nez v1, :cond_1a

    goto :goto_44

    :catch_43
    nop

    :cond_44
    :goto_44
    const/4 p1, 0x0

    goto :goto_47

    :cond_46
    const/4 p1, 0x1

    :goto_47
    if-eqz p1, :cond_4a

    goto :goto_4b

    :cond_4a
    return v2

    :cond_4b
    :goto_4b
    return v0
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lec/c;->s(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final hashCode()I
    .registers 7

    new-instance v0, Lec/c$b;

    invoke-direct {v0, p0}, Lec/c$d;-><init>(Lec/c;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-virtual {v0}, Lec/c$d;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_41

    iget v3, v0, Lec/c$d;->b:I

    iget-object v4, v0, Lec/c$d;->a:Lec/c;

    iget v5, v4, Lec/c;->f:I

    if-ge v3, v5, :cond_3b

    add-int/lit8 v5, v3, 0x1

    iput v5, v0, Lec/c$d;->b:I

    iput v3, v0, Lec/c$d;->c:I

    iget-object v5, v4, Lec/c;->a:[Ljava/lang/Object;

    aget-object v3, v5, v3

    if-eqz v3, :cond_26

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_27

    :cond_26
    const/4 v3, 0x0

    :goto_27
    iget-object v4, v4, Lec/c;->b:[Ljava/lang/Object;

    iget v5, v0, Lec/c$d;->c:I

    aget-object v4, v4, v5

    if-eqz v4, :cond_34

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_35

    :cond_34
    const/4 v4, 0x0

    :goto_35
    xor-int/2addr v3, v4

    invoke-virtual {v0}, Lec/c$d;->b()V

    add-int/2addr v2, v3

    goto :goto_7

    :cond_3b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_41
    return v2
.end method

.method public final isEmpty()Z
    .registers 2

    iget v0, p0, Lec/c;->i:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final k()Lec/c;
    .registers 2

    invoke-virtual {p0}, Lec/c;->p()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lec/c;->m:Z

    iget v0, p0, Lec/c;->i:I

    if-lez v0, :cond_b

    return-object p0

    :cond_b
    sget-object v0, Lec/c;->n:Lec/c;

    return-object v0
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

    iget-object v0, p0, Lec/c;->j:Lec/e;

    if-nez v0, :cond_b

    new-instance v0, Lec/e;

    invoke-direct {v0, p0}, Lec/e;-><init>(Lec/c;)V

    iput-object v0, p0, Lec/c;->j:Lec/e;

    :cond_b
    return-object v0
.end method

.method public final p()V
    .registers 2

    iget-boolean v0, p0, Lec/c;->m:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c;->p()V

    invoke-virtual {p0, p1}, Lec/c;->a(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v0, :cond_c

    goto :goto_15

    :cond_c
    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    array-length v0, v0

    if-ltz v0, :cond_23

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    :goto_15
    if-gez p1, :cond_1f

    neg-int p1, p1

    add-int/lit8 p1, p1, -0x1

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    return-object v1

    :cond_1f
    aput-object p2, v0, p1

    const/4 p1, 0x0

    return-object p1

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "capacity must be non-negative."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c;->p()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_62

    :cond_e
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lec/c;->r(I)V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_19
    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lec/c;->a(Ljava/lang/Object;)I

    move-result v1

    iget-object v2, p0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v2, :cond_32

    goto :goto_3b

    :cond_32
    iget-object v2, p0, Lec/c;->a:[Ljava/lang/Object;

    array-length v2, v2

    if-ltz v2, :cond_5a

    new-array v2, v2, [Ljava/lang/Object;

    iput-object v2, p0, Lec/c;->b:[Ljava/lang/Object;

    :goto_3b
    if-ltz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v2, v1

    goto :goto_19

    :cond_44
    neg-int v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v3, v2, v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v2, v1

    goto :goto_19

    :cond_5a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "capacity must be non-negative."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_62
    :goto_62
    return-void
.end method

.method public final q(Z)V
    .registers 9

    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    iget v3, p0, Lec/c;->f:I

    if-ge v1, v3, :cond_29

    iget-object v3, p0, Lec/c;->c:[I

    aget v4, v3, v1

    if-ltz v4, :cond_26

    iget-object v5, p0, Lec/c;->a:[Ljava/lang/Object;

    aget-object v6, v5, v1

    aput-object v6, v5, v2

    if-eqz v0, :cond_1a

    aget-object v5, v0, v1

    aput-object v5, v0, v2

    :cond_1a
    if-eqz p1, :cond_24

    aput v4, v3, v2

    iget-object v3, p0, Lec/c;->d:[I

    add-int/lit8 v5, v2, 0x1

    aput v5, v3, v4

    :cond_24
    add-int/lit8 v2, v2, 0x1

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_29
    iget-object p1, p0, Lec/c;->a:[Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Lag/h0;->y([Ljava/lang/Object;II)V

    if-eqz v0, :cond_35

    iget p1, p0, Lec/c;->f:I

    invoke-static {v0, v2, p1}, Lag/h0;->y([Ljava/lang/Object;II)V

    :cond_35
    iput v2, p0, Lec/c;->f:I

    return-void
.end method

.method public final r(I)V
    .registers 7

    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    array-length v1, v0

    iget v2, p0, Lec/c;->f:I

    sub-int/2addr v1, v2

    iget v3, p0, Lec/c;->i:I

    sub-int v3, v2, v3

    const/4 v4, 0x1

    if-ge v1, p1, :cond_19

    add-int/2addr v1, v3

    if-lt v1, p1, :cond_19

    array-length v1, v0

    div-int/lit8 v1, v1, 0x4

    if-lt v3, v1, :cond_19

    invoke-virtual {p0, v4}, Lec/c;->q(Z)V

    return-void

    :cond_19
    add-int/2addr v2, p1

    if-ltz v2, :cond_58

    array-length p1, v0

    if-le v2, p1, :cond_57

    sget-object p1, Ldc/d;->Companion:Ldc/d$a;

    array-length v0, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v2}, Ldc/d$a;->d(II)I

    move-result p1

    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v0, :cond_3a

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    goto :goto_3b

    :cond_3a
    const/4 v0, 0x0

    :goto_3b
    iput-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    iget-object v0, p0, Lec/c;->c:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lec/c;->c:[I

    if-ge p1, v4, :cond_48

    goto :goto_49

    :cond_48
    move v4, p1

    :goto_49
    mul-int/lit8 v4, v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p1

    iget-object v0, p0, Lec/c;->d:[I

    array-length v0, v0

    if-le p1, v0, :cond_57

    invoke-virtual {p0, p1}, Lec/c;->v(I)V

    :cond_57
    return-void

    :cond_58
    new-instance p1, Ljava/lang/OutOfMemoryError;

    invoke-direct {p1}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p1
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c;->p()V

    invoke-virtual {p0, p1}, Lec/c;->s(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_b

    const/4 p1, 0x0

    return-object p1

    :cond_b
    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v0, v0, p1

    invoke-virtual {p0, p1}, Lec/c;->w(I)V

    return-object v0
.end method

.method public final s(Ljava/lang/Object;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)I"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lec/c;->t(Ljava/lang/Object;)I

    move-result v0

    iget v1, p0, Lec/c;->e:I

    :goto_6
    iget-object v2, p0, Lec/c;->d:[I

    aget v2, v2, v0

    const/4 v3, -0x1

    if-nez v2, :cond_e

    return v3

    :cond_e
    if-lez v2, :cond_1d

    iget-object v4, p0, Lec/c;->a:[Ljava/lang/Object;

    add-int/lit8 v2, v2, -0x1

    aget-object v4, v4, v2

    invoke-static {v4, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    return v2

    :cond_1d
    add-int/2addr v1, v3

    if-gez v1, :cond_21

    return v3

    :cond_21
    add-int/lit8 v2, v0, -0x1

    if-nez v0, :cond_2b

    iget-object v0, p0, Lec/c;->d:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2b
    move v0, v2

    goto :goto_6
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lec/c;->i:I

    return v0
.end method

.method public final t(Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)I"
        }
    .end annotation

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    const v0, -0x61c88647

    mul-int p1, p1, v0

    iget v0, p0, Lec/c;->g:I

    ushr-int/2addr p1, v0

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lec/c;->i:I

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Lec/c$b;

    invoke-direct {v1, p0}, Lec/c$d;-><init>(Lec/c;)V

    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v1}, Lec/c$d;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_60

    if-lez v2, :cond_23

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    iget v3, v1, Lec/c$d;->b:I

    iget-object v4, v1, Lec/c$d;->a:Lec/c;

    iget v5, v4, Lec/c;->f:I

    if-ge v3, v5, :cond_5a

    add-int/lit8 v5, v3, 0x1

    iput v5, v1, Lec/c$d;->b:I

    iput v3, v1, Lec/c$d;->c:I

    iget-object v5, v4, Lec/c;->a:[Ljava/lang/Object;

    aget-object v3, v5, v3

    const-string v5, "(this Map)"

    if-ne v3, v4, :cond_3d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_40

    :cond_3d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_40
    const/16 v3, 0x3d

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v4, Lec/c;->b:[Ljava/lang/Object;

    iget v6, v1, Lec/c$d;->c:I

    aget-object v3, v3, v6

    if-ne v3, v4, :cond_51

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_54

    :cond_51
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_54
    invoke-virtual {v1}, Lec/c$d;->b()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_5a
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_60
    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v(I)V
    .registers 7

    iget v0, p0, Lec/c;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lec/c;->h:I

    iget v0, p0, Lec/c;->f:I

    iget v1, p0, Lec/c;->i:I

    const/4 v2, 0x0

    if-le v0, v1, :cond_10

    invoke-virtual {p0, v2}, Lec/c;->q(Z)V

    :cond_10
    new-array v0, p1, [I

    iput-object v0, p0, Lec/c;->d:[I

    invoke-static {p1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lec/c;->g:I

    :goto_1c
    iget p1, p0, Lec/c;->f:I

    if-ge v2, p1, :cond_50

    add-int/lit8 p1, v2, 0x1

    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lec/c;->t(Ljava/lang/Object;)I

    move-result v0

    iget v1, p0, Lec/c;->e:I

    :goto_2c
    iget-object v3, p0, Lec/c;->d:[I

    aget v4, v3, v0

    if-nez v4, :cond_3a

    aput p1, v3, v0

    iget-object v1, p0, Lec/c;->c:[I

    aput v0, v1, v2

    move v2, p1

    goto :goto_1c

    :cond_3a
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_48

    add-int/lit8 v4, v0, -0x1

    if-nez v0, :cond_46

    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    goto :goto_2c

    :cond_46
    move v0, v4

    goto :goto_2c

    :cond_48
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This cannot happen with fixed magic multiplier and grow-only hash array. Have object hashCodes changed?"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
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

    iget-object v0, p0, Lec/c;->k:Lec/f;

    if-nez v0, :cond_b

    new-instance v0, Lec/f;

    invoke-direct {v0, p0}, Lec/f;-><init>(Lec/c;)V

    iput-object v0, p0, Lec/c;->k:Lec/f;

    :cond_b
    return-object v0
.end method

.method public final w(I)V
    .registers 13

    iget-object v0, p0, Lec/c;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    iget-object v0, p0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v0, :cond_b

    aput-object v1, v0, p1

    :cond_b
    iget-object v0, p0, Lec/c;->c:[I

    aget v0, v0, p1

    iget v1, p0, Lec/c;->e:I

    mul-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lec/c;->d:[I

    array-length v2, v2

    div-int/lit8 v2, v2, 0x2

    if-le v1, v2, :cond_1b

    move v1, v2

    :cond_1b
    const/4 v2, 0x0

    move v3, v1

    const/4 v4, 0x0

    move v1, v0

    :cond_1f
    add-int/lit8 v5, v0, -0x1

    if-nez v0, :cond_29

    iget-object v0, p0, Lec/c;->d:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_2a

    :cond_29
    move v0, v5

    :goto_2a
    add-int/lit8 v4, v4, 0x1

    iget v5, p0, Lec/c;->e:I

    const/4 v6, -0x1

    if-le v4, v5, :cond_36

    iget-object v0, p0, Lec/c;->d:[I

    aput v2, v0, v1

    goto :goto_67

    :cond_36
    iget-object v5, p0, Lec/c;->d:[I

    aget v7, v5, v0

    if-nez v7, :cond_3f

    aput v2, v5, v1

    goto :goto_67

    :cond_3f
    if-gez v7, :cond_46

    aput v6, v5, v1

    :goto_43
    move v1, v0

    const/4 v4, 0x0

    goto :goto_60

    :cond_46
    iget-object v5, p0, Lec/c;->a:[Ljava/lang/Object;

    add-int/lit8 v8, v7, -0x1

    aget-object v5, v5, v8

    invoke-virtual {p0, v5}, Lec/c;->t(Ljava/lang/Object;)I

    move-result v5

    sub-int/2addr v5, v0

    iget-object v9, p0, Lec/c;->d:[I

    array-length v10, v9

    add-int/lit8 v10, v10, -0x1

    and-int/2addr v5, v10

    if-lt v5, v4, :cond_60

    aput v7, v9, v1

    iget-object v4, p0, Lec/c;->c:[I

    aput v1, v4, v8

    goto :goto_43

    :cond_60
    :goto_60
    add-int/2addr v3, v6

    if-gez v3, :cond_1f

    iget-object v0, p0, Lec/c;->d:[I

    aput v6, v0, v1

    :goto_67
    iget-object v0, p0, Lec/c;->c:[I

    aput v6, v0, p1

    iget p1, p0, Lec/c;->i:I

    add-int/2addr p1, v6

    iput p1, p0, Lec/c;->i:I

    iget p1, p0, Lec/c;->h:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lec/c;->h:I

    return-void
.end method

###### Class ec.c.a (ec.c$a)
.class public final Lec/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

###### Class ec.c.b (ec.c$b)
.class public final Lec/c$b;
.super Lec/c$d;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lec/c$d<",
        "TK;TV;>;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;",
        "Lqc/a;"
    }
.end annotation


# virtual methods
.method public final next()Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lec/c$d;->a()V

    iget v0, p0, Lec/c$d;->b:I

    iget-object v1, p0, Lec/c$d;->a:Lec/c;

    iget v2, v1, Lec/c;->f:I

    if-ge v0, v2, :cond_1a

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lec/c$d;->b:I

    iput v0, p0, Lec/c$d;->c:I

    new-instance v2, Lec/c$c;

    invoke-direct {v2, v1, v0}, Lec/c$c;-><init>(Lec/c;I)V

    invoke-virtual {p0}, Lec/c$d;->b()V

    return-object v2

    :cond_1a
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class ec.c.C0220c (ec.c$c)
.class public final Lec/c$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Map$Entry;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public final a:Lec/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/c<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(Lec/c;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/c<",
            "TK;TV;>;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lec/c$c;->a:Lec/c;

    iput p2, p0, Lec/c$c;->b:I

    iget p1, p1, Lec/c;->h:I

    iput p1, p0, Lec/c$c;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lec/c$c;->a:Lec/c;

    iget v0, v0, Lec/c;->h:I

    iget v1, p0, Lec/c$c;->c:I

    if-ne v0, v1, :cond_9

    return-void

    :cond_9
    new-instance v0, Ljava/util/ConcurrentModificationException;

    const-string v1, "The backing map has been modified after this entry was obtained."

    invoke-direct {v0, v1}, Ljava/util/ConcurrentModificationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_24

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lec/c$c;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Lec/c$c;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_24
    const/4 p1, 0x0

    return p1
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c$c;->a()V

    iget-object v0, p0, Lec/c$c;->a:Lec/c;

    iget-object v0, v0, Lec/c;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/c$c;->b:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c$c;->a()V

    iget-object v0, p0, Lec/c$c;->a:Lec/c;

    iget-object v0, v0, Lec/c;->b:[Ljava/lang/Object;

    iget v1, p0, Lec/c$c;->b:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public final hashCode()I
    .registers 4

    invoke-virtual {p0}, Lec/c$c;->getKey()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-virtual {p0}, Lec/c$c;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_17
    xor-int/2addr v0, v1

    return v0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c$c;->a()V

    iget-object v0, p0, Lec/c$c;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    iget-object v1, v0, Lec/c;->b:[Ljava/lang/Object;

    if-eqz v1, :cond_d

    goto :goto_16

    :cond_d
    iget-object v1, v0, Lec/c;->a:[Ljava/lang/Object;

    array-length v1, v1

    if-ltz v1, :cond_1d

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, v0, Lec/c;->b:[Ljava/lang/Object;

    :goto_16
    iget v0, p0, Lec/c$c;->b:I

    aget-object v2, v1, v0

    aput-object p1, v1, v0

    return-object v2

    :cond_1d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "capacity must be non-negative."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lec/c$c;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lec/c$c;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ec.c.d (ec.c$d)
.class public Lec/c$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Lec/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/c<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(Lec/c;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/c<",
            "TK;TV;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lec/c$d;->a:Lec/c;

    const/4 v0, -0x1

    iput v0, p0, Lec/c$d;->c:I

    iget p1, p1, Lec/c;->h:I

    iput p1, p0, Lec/c$d;->d:I

    invoke-virtual {p0}, Lec/c$d;->b()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lec/c$d;->a:Lec/c;

    iget v0, v0, Lec/c;->h:I

    iget v1, p0, Lec/c$d;->d:I

    if-ne v0, v1, :cond_9

    return-void

    :cond_9
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final b()V
    .registers 4

    :goto_0
    iget v0, p0, Lec/c$d;->b:I

    iget-object v1, p0, Lec/c$d;->a:Lec/c;

    iget v2, v1, Lec/c;->f:I

    if-ge v0, v2, :cond_13

    iget-object v1, v1, Lec/c;->c:[I

    aget v1, v1, v0

    if-gez v1, :cond_13

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lec/c$d;->b:I

    goto :goto_0

    :cond_13
    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lec/c$d;->b:I

    iget-object v1, p0, Lec/c$d;->a:Lec/c;

    iget v1, v1, Lec/c;->f:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final remove()V
    .registers 4

    invoke-virtual {p0}, Lec/c$d;->a()V

    iget v0, p0, Lec/c$d;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    iget-object v0, p0, Lec/c$d;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    iget v2, p0, Lec/c$d;->c:I

    invoke-virtual {v0, v2}, Lec/c;->w(I)V

    iput v1, p0, Lec/c$d;->c:I

    iget v0, v0, Lec/c;->h:I

    iput v0, p0, Lec/c$d;->d:I

    return-void

    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Call next() before removing element from the iterator."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class ec.c.e (ec.c$e)
.class public final Lec/c$e;
.super Lec/c$d;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lec/c$d<",
        "TK;TV;>;",
        "Ljava/util/Iterator<",
        "TK;>;",
        "Lqc/a;"
    }
.end annotation


# virtual methods
.method public final next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c$d;->a()V

    iget v0, p0, Lec/c$d;->b:I

    iget-object v1, p0, Lec/c$d;->a:Lec/c;

    iget v2, v1, Lec/c;->f:I

    if-ge v0, v2, :cond_19

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lec/c$d;->b:I

    iput v0, p0, Lec/c$d;->c:I

    iget-object v1, v1, Lec/c;->a:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-virtual {p0}, Lec/c$d;->b()V

    return-object v0

    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class ec.c.f (ec.c$f)
.class public final Lec/c$f;
.super Lec/c$d;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lec/c$d<",
        "TK;TV;>;",
        "Ljava/util/Iterator<",
        "TV;>;",
        "Lqc/a;"
    }
.end annotation


# virtual methods
.method public final next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/c$d;->a()V

    iget v0, p0, Lec/c$d;->b:I

    iget-object v1, p0, Lec/c$d;->a:Lec/c;

    iget v2, v1, Lec/c;->f:I

    if-ge v0, v2, :cond_19

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lec/c$d;->b:I

    iput v0, p0, Lec/c$d;->c:I

    iget-object v1, v1, Lec/c;->b:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-virtual {p0}, Lec/c$d;->b()V

    return-object v0

    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
