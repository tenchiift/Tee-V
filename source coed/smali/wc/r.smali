###### Class wc.r (wc.r)
.class public final Lwc/r;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;
.implements Lwc/d;


# instance fields
.field public final a:Lwc/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(Lwc/h;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/h<",
            "+TT;>;II)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/r;->a:Lwc/h;

    iput p2, p0, Lwc/r;->b:I

    iput p3, p0, Lwc/r;->c:I

    if-ltz p2, :cond_32

    if-ltz p3, :cond_22

    if-lt p3, p2, :cond_10

    return-void

    :cond_10
    const-string p1, "endIndex should be not less than startIndex, but was "

    const-string v0, " < "

    invoke-static {p3, p1, p2, v0}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_22
    const-string p1, "endIndex should be non-negative, but is "

    invoke-static {p3, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_32
    const-string p1, "startIndex should be non-negative, but is "

    invoke-static {p2, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final a(I)Lwc/h;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    iget v0, p0, Lwc/r;->c:I

    iget v1, p0, Lwc/r;->b:I

    sub-int v2, v0, v1

    if-lt p1, v2, :cond_b

    sget-object p1, Lwc/e;->a:Lwc/e;

    return-object p1

    :cond_b
    new-instance v2, Lwc/r;

    iget-object v3, p0, Lwc/r;->a:Lwc/h;

    add-int/2addr v1, p1

    invoke-direct {v2, v3, v1, v0}, Lwc/r;-><init>(Lwc/h;II)V

    return-object v2
.end method

.method public final b(I)Lwc/h;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    iget v0, p0, Lwc/r;->c:I

    iget v1, p0, Lwc/r;->b:I

    sub-int/2addr v0, v1

    if-lt p1, v0, :cond_8

    return-object p0

    :cond_8
    new-instance v0, Lwc/r;

    iget-object v2, p0, Lwc/r;->a:Lwc/h;

    add-int/2addr p1, v1

    invoke-direct {v0, v2, v1, p1}, Lwc/r;-><init>(Lwc/h;II)V

    return-object v0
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

    new-instance v0, Lwc/r$a;

    invoke-direct {v0, p0}, Lwc/r$a;-><init>(Lwc/r;)V

    return-object v0
.end method

###### Class wc.r.a (wc.r$a)
.class public final Lwc/r$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public final a:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end field

.field public b:I

.field public final synthetic c:Lwc/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lwc/r<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lwc/r;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/r<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/r$a;->c:Lwc/r;

    iget-object p1, p1, Lwc/r;->a:Lwc/h;

    invoke-interface {p1}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lwc/r$a;->a:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 6

    :goto_0
    iget v0, p0, Lwc/r$a;->b:I

    iget-object v1, p0, Lwc/r$a;->c:Lwc/r;

    iget v2, v1, Lwc/r;->b:I

    const/4 v3, 0x1

    iget-object v4, p0, Lwc/r$a;->a:Ljava/util/Iterator;

    if-ge v0, v2, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    iget v0, p0, Lwc/r$a;->b:I

    add-int/2addr v0, v3

    iput v0, p0, Lwc/r$a;->b:I

    goto :goto_0

    :cond_1a
    iget v0, p0, Lwc/r$a;->b:I

    iget v1, v1, Lwc/r;->c:I

    if-ge v0, v1, :cond_27

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    return v3

    :cond_27
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    :goto_0
    iget v0, p0, Lwc/r$a;->b:I

    iget-object v1, p0, Lwc/r$a;->c:Lwc/r;

    iget v2, v1, Lwc/r;->b:I

    iget-object v3, p0, Lwc/r$a;->a:Ljava/util/Iterator;

    if-ge v0, v2, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    iget v0, p0, Lwc/r$a;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lwc/r$a;->b:I

    goto :goto_0

    :cond_1a
    iget v0, p0, Lwc/r$a;->b:I

    iget v1, v1, Lwc/r;->c:I

    if-ge v0, v1, :cond_29

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lwc/r$a;->b:I

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_29
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
