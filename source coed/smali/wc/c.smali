###### Class wc.c (wc.c)
.class public final Lwc/c;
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

    iput-object p1, p0, Lwc/c;->a:Lwc/h;

    iput p2, p0, Lwc/c;->b:I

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
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    iget v0, p0, Lwc/c;->b:I

    add-int/2addr v0, p1

    if-gez v0, :cond_b

    new-instance v0, Lwc/c;

    invoke-direct {v0, p0, p1}, Lwc/c;-><init>(Lwc/h;I)V

    return-object v0

    :cond_b
    new-instance p1, Lwc/c;

    iget-object v1, p0, Lwc/c;->a:Lwc/h;

    invoke-direct {p1, v1, v0}, Lwc/c;-><init>(Lwc/h;I)V

    return-object p1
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

    iget v0, p0, Lwc/c;->b:I

    add-int v1, v0, p1

    if-gez v1, :cond_c

    new-instance v0, Lwc/s;

    invoke-direct {v0, p0, p1}, Lwc/s;-><init>(Lwc/h;I)V

    return-object v0

    :cond_c
    new-instance p1, Lwc/r;

    iget-object v2, p0, Lwc/c;->a:Lwc/h;

    invoke-direct {p1, v2, v0, v1}, Lwc/r;-><init>(Lwc/h;II)V

    return-object p1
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

    new-instance v0, Lwc/c$a;

    invoke-direct {v0, p0}, Lwc/c$a;-><init>(Lwc/c;)V

    return-object v0
.end method

###### Class wc.c.a (wc.c$a)
.class public final Lwc/c$a;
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


# direct methods
.method public constructor <init>(Lwc/c;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/c<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lwc/c;->a:Lwc/h;

    invoke-interface {v0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lwc/c$a;->a:Ljava/util/Iterator;

    iget p1, p1, Lwc/c;->b:I

    iput p1, p0, Lwc/c$a;->b:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 3

    :goto_0
    iget v0, p0, Lwc/c$a;->b:I

    iget-object v1, p0, Lwc/c$a;->a:Ljava/util/Iterator;

    if-lez v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    iget v0, p0, Lwc/c$a;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lwc/c$a;->b:I

    goto :goto_0

    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    :goto_0
    iget v0, p0, Lwc/c$a;->b:I

    iget-object v1, p0, Lwc/c$a;->a:Ljava/util/Iterator;

    if-lez v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    iget v0, p0, Lwc/c$a;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lwc/c$a;->b:I

    goto :goto_0

    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
