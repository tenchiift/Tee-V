###### Class fa.e (fa.e)
.class public final Lfa/e;
.super Ljava/lang/Object;

# interfaces
.implements Lea/a;


# instance fields
.field public final a:Lea/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lea/c<",
            "TTResult;>;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lfa/a$a;Lea/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lfa/e;->c:Ljava/lang/Object;

    iput-object p2, p0, Lfa/e;->a:Lea/c;

    iput-object p1, p0, Lfa/e;->b:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public final a(Lfa/f;)V
    .registers 4

    invoke-virtual {p1}, Lfa/f;->d()Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Lfa/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lfa/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lfa/e;->b:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_11
    return-void
.end method
