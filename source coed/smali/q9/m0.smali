###### Class q9.m0 (q9.m0)
.class public final Lq9/m0;
.super Lq9/t;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/t<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field public static final g:Lq9/m0;


# instance fields
.field public final transient d:[I

.field public final transient e:[Ljava/lang/Object;

.field public final transient f:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lq9/m0;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2, v1}, Lq9/m0;-><init>([I[Ljava/lang/Object;I)V

    sput-object v0, Lq9/m0;->g:Lq9/m0;

    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq9/m0;->d:[I

    iput-object p2, p0, Lq9/m0;->e:[Ljava/lang/Object;

    iput p3, p0, Lq9/m0;->f:I

    return-void
.end method

.method public static r(I[Ljava/lang/Object;)Lq9/m0;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I[",
            "Ljava/lang/Object;",
            ")",
            "Lq9/m0<",
            "TK;TV;>;"
        }
    .end annotation

    if-nez p0, :cond_5

    sget-object p0, Lq9/m0;->g:Lq9/m0;

    return-object p0

    :cond_5
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_17

    aget-object p0, p1, v1

    aget-object v1, p1, v2

    invoke-static {p0, v1}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p0, Lq9/m0;

    invoke-direct {p0, v0, p1, v2}, Lq9/m0;-><init>([I[Ljava/lang/Object;I)V

    return-object p0

    :cond_17
    array-length v3, p1

    shr-int/2addr v3, v2

    invoke-static {p0, v3}, Lp9/g;->c(II)V

    invoke-static {p0}, Lq9/v;->G(I)I

    move-result v3

    if-ne p0, v2, :cond_2a

    aget-object v1, p1, v1

    aget-object v2, p1, v2

    invoke-static {v1, v2}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_8d

    :cond_2a
    add-int/lit8 v0, v3, -0x1

    new-array v3, v3, [I

    const/4 v4, -0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    :goto_32
    if-ge v1, p0, :cond_8c

    mul-int/lit8 v5, v1, 0x2

    aget-object v6, p1, v5

    add-int/lit8 v7, v5, 0x1

    aget-object v7, p1, v7

    invoke-static {v6, v7}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-static {v8}, La4/c;->p(I)I

    move-result v8

    :goto_47
    and-int/2addr v8, v0

    aget v9, v3, v8

    if-ne v9, v4, :cond_51

    aput v5, v3, v8

    add-int/lit8 v1, v1, 0x1

    goto :goto_32

    :cond_51
    aget-object v10, p1, v9

    invoke-virtual {v10, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5c

    add-int/lit8 v8, v8, 0x1

    goto :goto_47

    :cond_5c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Multiple entries with same key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " and "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v9

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    xor-int/lit8 v1, v9, 0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8c
    move-object v0, v3

    :goto_8d
    new-instance v1, Lq9/m0;

    invoke-direct {v1, v0, p1, p0}, Lq9/m0;-><init>([I[Ljava/lang/Object;I)V

    return-object v1
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation

    if-nez p1, :cond_3

    goto :goto_2b

    :cond_3
    iget-object v0, p0, Lq9/m0;->e:[Ljava/lang/Object;

    iget v1, p0, Lq9/m0;->f:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_16

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    aget-object p1, v0, v2

    return-object p1

    :cond_16
    iget-object v1, p0, Lq9/m0;->d:[I

    if-nez v1, :cond_1b

    goto :goto_2b

    :cond_1b
    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-static {v4}, La4/c;->p(I)I

    move-result v4

    :goto_25
    and-int/2addr v4, v3

    aget v5, v1, v4

    const/4 v6, -0x1

    if-ne v5, v6, :cond_2d

    :cond_2b
    :goto_2b
    const/4 p1, 0x0

    return-object p1

    :cond_2d
    aget-object v6, v0, v5

    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a

    xor-int/lit8 p1, v5, 0x1

    aget-object p1, v0, p1

    return-object p1

    :cond_3a
    add-int/lit8 v4, v4, 0x1

    goto :goto_25
.end method

.method public final k()Lq9/m0$a;
    .registers 4

    new-instance v0, Lq9/m0$a;

    iget-object v1, p0, Lq9/m0;->e:[Ljava/lang/Object;

    iget v2, p0, Lq9/m0;->f:I

    invoke-direct {v0, p0, v1, v2}, Lq9/m0$a;-><init>(Lq9/m0;[Ljava/lang/Object;I)V

    return-object v0
.end method

.method public final p()Lq9/m0$b;
    .registers 5

    new-instance v0, Lq9/m0$c;

    const/4 v1, 0x0

    iget v2, p0, Lq9/m0;->f:I

    iget-object v3, p0, Lq9/m0;->e:[Ljava/lang/Object;

    invoke-direct {v0, v3, v1, v2}, Lq9/m0$c;-><init>([Ljava/lang/Object;II)V

    new-instance v1, Lq9/m0$b;

    invoke-direct {v1, p0, v0}, Lq9/m0$b;-><init>(Lq9/m0;Lq9/m0$c;)V

    return-object v1
.end method

.method public final q()Lq9/m0$c;
    .registers 5

    new-instance v0, Lq9/m0$c;

    const/4 v1, 0x1

    iget v2, p0, Lq9/m0;->f:I

    iget-object v3, p0, Lq9/m0;->e:[Ljava/lang/Object;

    invoke-direct {v0, v3, v1, v2}, Lq9/m0$c;-><init>([Ljava/lang/Object;II)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/m0;->f:I

    return v0
.end method

###### Class q9.m0.a (q9.m0$a)
.class public final Lq9/m0$a;
.super Lq9/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/v<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final transient d:Lq9/m0;

.field public final transient e:[Ljava/lang/Object;

.field public final transient f:I


# direct methods
.method public constructor <init>(Lq9/m0;[Ljava/lang/Object;I)V
    .registers 4

    invoke-direct {p0}, Lq9/v;-><init>()V

    iput-object p1, p0, Lq9/m0$a;->d:Lq9/m0;

    iput-object p2, p0, Lq9/m0$a;->e:[Ljava/lang/Object;

    iput p3, p0, Lq9/m0$a;->f:I

    return-void
.end method


# virtual methods
.method public final E()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final F()Lq9/v0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/v0<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lq9/v;->u()Lq9/r;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final K()Lq9/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    new-instance v0, Lq9/m0$a$a;

    invoke-direct {v0, p0}, Lq9/m0$a$a;-><init>(Lq9/m0$a;)V

    return-object v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_1e

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1e

    iget-object v1, p0, Lq9/m0$a;->d:Lq9/m0;

    invoke-virtual {v1, v0}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/m0$a;->f:I

    return v0
.end method

.method public final v(I[Ljava/lang/Object;)I
    .registers 4

    invoke-virtual {p0}, Lq9/v;->u()Lq9/r;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lq9/r;->v(I[Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

###### Class q9.m0.a.C0314a (q9.m0$a$a)
.class public final Lq9/m0$a$a;
.super Lq9/r;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lq9/r<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lq9/m0$a;


# direct methods
.method public constructor <init>(Lq9/m0$a;)V
    .registers 2

    iput-object p1, p0, Lq9/m0$a$a;->c:Lq9/m0$a;

    invoke-direct {p0}, Lq9/r;-><init>()V

    return-void
.end method


# virtual methods
.method public final E()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lq9/m0$a$a;->c:Lq9/m0$a;

    iget v1, v0, Lq9/m0$a;->f:I

    invoke-static {p1, v1}, Lp9/g;->b(II)V

    iget-object v0, v0, Lq9/m0$a;->e:[Ljava/lang/Object;

    mul-int/lit8 p1, p1, 0x2

    aget-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {v0, v1, p1}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lq9/m0$a$a;->c:Lq9/m0$a;

    iget v0, v0, Lq9/m0$a;->f:I

    return v0
.end method

###### Class q9.m0.b (q9.m0$b)
.class public final Lq9/m0$b;
.super Lq9/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/v<",
        "TK;>;"
    }
.end annotation


# instance fields
.field public final transient d:Lq9/m0;

.field public final transient e:Lq9/m0$c;


# direct methods
.method public constructor <init>(Lq9/m0;Lq9/m0$c;)V
    .registers 3

    invoke-direct {p0}, Lq9/v;-><init>()V

    iput-object p1, p0, Lq9/m0$b;->d:Lq9/m0;

    iput-object p2, p0, Lq9/m0$b;->e:Lq9/m0$c;

    return-void
.end method


# virtual methods
.method public final E()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final F()Lq9/v0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/v0<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/m0$b;->e:Lq9/m0$c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    iget-object v0, p0, Lq9/m0$b;->d:Lq9/m0;

    invoke-virtual {v0, p1}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lq9/m0$b;->d:Lq9/m0;

    iget v0, v0, Lq9/m0;->f:I

    return v0
.end method

.method public final u()Lq9/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/m0$b;->e:Lq9/m0$c;

    return-object v0
.end method

.method public final v(I[Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lq9/m0$b;->e:Lq9/m0$c;

    invoke-virtual {v0, p1, p2}, Lq9/r;->v(I[Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

###### Class q9.m0.c (q9.m0$c)
.class public final Lq9/m0$c;
.super Lq9/r;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lq9/r<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final transient c:[Ljava/lang/Object;

.field public final transient d:I

.field public final transient e:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;II)V
    .registers 4

    invoke-direct {p0}, Lq9/r;-><init>()V

    iput-object p1, p0, Lq9/m0$c;->c:[Ljava/lang/Object;

    iput p2, p0, Lq9/m0$c;->d:I

    iput p3, p0, Lq9/m0$c;->e:I

    return-void
.end method


# virtual methods
.method public final E()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lq9/m0$c;->e:I

    invoke-static {p1, v0}, Lp9/g;->b(II)V

    mul-int/lit8 p1, p1, 0x2

    iget v0, p0, Lq9/m0$c;->d:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lq9/m0$c;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/m0$c;->e:I

    return v0
.end method
