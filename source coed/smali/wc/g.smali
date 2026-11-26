###### Class wc.g (wc.g)
.class public final Lwc/g;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lch/m;


# direct methods
.method public constructor <init>(Lpc/a;Lch/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/g;->a:Lpc/a;

    iput-object p2, p0, Lwc/g;->b:Lch/m;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lwc/g$a;

    invoke-direct {v0, p0}, Lwc/g$a;-><init>(Lwc/g;)V

    return-object v0
.end method

###### Class wc.g.a (wc.g$a)
.class public final Lwc/g$a;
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
.field public a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public b:I

.field public final synthetic c:Lwc/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lwc/g<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lwc/g;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/g<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/g$a;->c:Lwc/g;

    const/4 p1, -0x2

    iput p1, p0, Lwc/g$a;->b:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget v0, p0, Lwc/g$a;->b:I

    const/4 v1, -0x2

    iget-object v2, p0, Lwc/g$a;->c:Lwc/g;

    if-ne v0, v1, :cond_e

    iget-object v0, v2, Lwc/g;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    goto :goto_18

    :cond_e
    iget-object v0, v2, Lwc/g;->b:Lch/m;

    iget-object v0, v0, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    :goto_18
    iput-object v0, p0, Lwc/g$a;->a:Ljava/lang/Object;

    if-nez v0, :cond_1e

    const/4 v0, 0x0

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    iput v0, p0, Lwc/g$a;->b:I

    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lwc/g$a;->b:I

    if-gez v0, :cond_7

    invoke-virtual {p0}, Lwc/g$a;->a()V

    :cond_7
    iget v0, p0, Lwc/g$a;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    return v1

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget v0, p0, Lwc/g$a;->b:I

    if-gez v0, :cond_7

    invoke-virtual {p0}, Lwc/g$a;->a()V

    :cond_7
    iget v0, p0, Lwc/g$a;->b:I

    if-eqz v0, :cond_11

    iget-object v0, p0, Lwc/g$a;->a:Ljava/lang/Object;

    const/4 v1, -0x1

    iput v1, p0, Lwc/g$a;->b:I

    return-object v0

    :cond_11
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
