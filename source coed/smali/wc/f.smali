###### Class wc.f (wc.f)
.class public final Lwc/f;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final a:Lwc/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Z

.field public final c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "TT;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lwc/h;ZLpc/l;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/h<",
            "+TT;>;Z",
            "Lpc/l<",
            "-TT;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/f;->a:Lwc/h;

    iput-boolean p2, p0, Lwc/f;->b:Z

    iput-object p3, p0, Lwc/f;->c:Lpc/l;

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

    new-instance v0, Lwc/f$a;

    invoke-direct {v0, p0}, Lwc/f$a;-><init>(Lwc/f;)V

    return-object v0
.end method

###### Class wc.f.a (wc.f$a)
.class public final Lwc/f$a;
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

.field public c:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final synthetic d:Lwc/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lwc/f<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lwc/f;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lwc/f<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/f$a;->d:Lwc/f;

    iget-object p1, p1, Lwc/f;->a:Lwc/h;

    invoke-interface {p1}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lwc/f$a;->a:Ljava/util/Iterator;

    const/4 p1, -0x1

    iput p1, p0, Lwc/f$a;->b:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    :cond_0
    iget-object v0, p0, Lwc/f$a;->a:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lwc/f$a;->d:Lwc/f;

    iget-object v2, v1, Lwc/f;->c:Lpc/l;

    invoke-interface {v2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget-boolean v1, v1, Lwc/f;->b:Z

    if-ne v2, v1, :cond_0

    iput-object v0, p0, Lwc/f$a;->c:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, p0, Lwc/f$a;->b:I

    return-void

    :cond_24
    const/4 v0, 0x0

    iput v0, p0, Lwc/f$a;->b:I

    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lwc/f$a;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lwc/f$a;->a()V

    :cond_8
    iget v0, p0, Lwc/f$a;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget v0, p0, Lwc/f$a;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lwc/f$a;->a()V

    :cond_8
    iget v0, p0, Lwc/f$a;->b:I

    if-eqz v0, :cond_14

    iget-object v0, p0, Lwc/f$a;->c:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, p0, Lwc/f$a;->c:Ljava/lang/Object;

    iput v1, p0, Lwc/f$a;->b:I

    return-object v0

    :cond_14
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
