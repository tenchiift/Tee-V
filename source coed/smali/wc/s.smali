###### Class wc.s (wc.s)
.class public final Lwc/s;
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


# direct methods
.method public constructor <init>(Lwc/h;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/h<",
            "+TT;>;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/s;->a:Lwc/h;

    iput p2, p0, Lwc/s;->b:I

    if-ltz p2, :cond_a

    return-void

    :cond_a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "count must be non-negative, but was "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p2, 0x2e

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final a(I)Lwc/h;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    iget v0, p0, Lwc/s;->b:I

    if-lt p1, v0, :cond_7

    sget-object p1, Lwc/e;->a:Lwc/e;

    return-object p1

    :cond_7
    new-instance v1, Lwc/r;

    iget-object v2, p0, Lwc/s;->a:Lwc/h;

    invoke-direct {v1, v2, p1, v0}, Lwc/r;-><init>(Lwc/h;II)V

    return-object v1
.end method

.method public final b(I)Lwc/h;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    iget v0, p0, Lwc/s;->b:I

    if-lt p1, v0, :cond_5

    return-object p0

    :cond_5
    new-instance v0, Lwc/s;

    iget-object v1, p0, Lwc/s;->a:Lwc/h;

    invoke-direct {v0, v1, p1}, Lwc/s;-><init>(Lwc/h;I)V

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

    new-instance v0, Lwc/s$a;

    invoke-direct {v0, p0}, Lwc/s$a;-><init>(Lwc/s;)V

    return-object v0
.end method

###### Class wc.s.a (wc.s$a)
.class public final Lwc/s$a;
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
.field public a:I

.field public final b:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lwc/s;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/s<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lwc/s;->b:I

    iput v0, p0, Lwc/s$a;->a:I

    iget-object p1, p1, Lwc/s;->a:Lwc/h;

    invoke-interface {p1}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lwc/s$a;->b:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 2

    iget v0, p0, Lwc/s$a;->a:I

    if-lez v0, :cond_e

    iget-object v0, p0, Lwc/s$a;->b:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget v0, p0, Lwc/s$a;->a:I

    if-eqz v0, :cond_f

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lwc/s$a;->a:I

    iget-object v0, p0, Lwc/s$a;->b:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_f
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
