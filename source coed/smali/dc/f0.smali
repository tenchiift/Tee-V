###### Class dc.f0 (dc.f0)
.class public final Ldc/f0;
.super Ldc/d;

# interfaces
.implements Ljava/util/RandomAccess;


# instance fields
.field public final a:[Ljava/lang/Object;

.field public final b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(I[Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Ldc/d;-><init>()V

    iput-object p2, p0, Ldc/f0;->a:[Ljava/lang/Object;

    if-ltz p1, :cond_2a

    array-length v0, p2

    if-gt p1, v0, :cond_10

    array-length p2, p2

    iput p2, p0, Ldc/f0;->b:I

    iput p1, p0, Ldc/f0;->d:I

    return-void

    :cond_10
    const-string v0, "ring buffer filled size: "

    const-string v1, " cannot be larger than the buffer size: "

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_2a
    const-string p2, "ring buffer filled size should not be negative but it is "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final b(I)V
    .registers 7

    if-ltz p1, :cond_48

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    if-gt p1, v0, :cond_2b

    if-lez p1, :cond_2a

    iget v0, p0, Ldc/f0;->c:I

    add-int v1, v0, p1

    iget v2, p0, Ldc/f0;->b:I

    rem-int/2addr v1, v2

    const/4 v3, 0x0

    iget-object v4, p0, Ldc/f0;->a:[Ljava/lang/Object;

    if-le v0, v1, :cond_1e

    invoke-static {v4, v0, v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v4, v0, v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_21

    :cond_1e
    invoke-static {v4, v0, v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    :goto_21
    iput v1, p0, Ldc/f0;->c:I

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    sub-int/2addr v0, p1

    iput v0, p0, Ldc/f0;->d:I

    :cond_2a
    return-void

    :cond_2b
    const-string v0, "n shouldn\'t be greater than the buffer size: n = "

    const-string v1, ", size = "

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_48
    const-string v0, "n shouldn\'t be negative but it is "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget v0, p0, Ldc/f0;->c:I

    add-int/2addr v0, p1

    iget p1, p0, Ldc/f0;->b:I

    rem-int/2addr v0, p1

    iget-object p1, p0, Ldc/f0;->a:[Ljava/lang/Object;

    aget-object p1, p1, v0

    return-object p1
.end method

.method public final getSize()I
    .registers 2

    iget v0, p0, Ldc/f0;->d:I

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Ldc/f0$a;

    invoke-direct {v0, p0}, Ldc/f0$a;-><init>(Ldc/f0;)V

    return-object v0
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v0}, Ldc/f0;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    array-length v0, p1

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v1

    if-ge v0, v1, :cond_f

    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    :cond_f
    invoke-virtual {p0}, Ldc/b;->size()I

    move-result v0

    iget v1, p0, Ldc/f0;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    iget-object v4, p0, Ldc/f0;->a:[Ljava/lang/Object;

    if-ge v3, v0, :cond_28

    iget v5, p0, Ldc/f0;->b:I

    if-ge v1, v5, :cond_28

    aget-object v4, v4, v1

    aput-object v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_28
    :goto_28
    if-ge v3, v0, :cond_33

    aget-object v1, v4, v2

    aput-object v1, p1, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_33
    array-length v1, p1

    if-ge v0, v1, :cond_39

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_39
    return-object p1
.end method

###### Class dc.f0.a (dc.f0$a)
.class public final Ldc/f0$a;
.super Ldc/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldc/c<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public c:I

.field public d:I

.field public final synthetic e:Ldc/f0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldc/f0<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldc/f0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldc/f0<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldc/f0$a;->e:Ldc/f0;

    invoke-virtual {p1}, Ldc/b;->size()I

    move-result v0

    iput v0, p0, Ldc/f0$a;->c:I

    iget p1, p1, Ldc/f0;->c:I

    iput p1, p0, Ldc/f0$a;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget v0, p0, Ldc/f0$a;->c:I

    if-nez v0, :cond_8

    const/4 v0, 0x2

    iput v0, p0, Ldc/c;->a:I

    return-void

    :cond_8
    iget-object v1, p0, Ldc/f0$a;->e:Ldc/f0;

    iget-object v2, v1, Ldc/f0;->a:[Ljava/lang/Object;

    iget v3, p0, Ldc/f0$a;->d:I

    aget-object v2, v2, v3

    iput-object v2, p0, Ldc/c;->b:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, p0, Ldc/c;->a:I

    add-int/2addr v3, v2

    iget v1, v1, Ldc/f0;->b:I

    rem-int/2addr v3, v1

    iput v3, p0, Ldc/f0$a;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldc/f0$a;->c:I

    return-void
.end method
