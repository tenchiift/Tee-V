###### Class fa.c (fa.c)
.class public final Lfa/c;
.super Ljava/lang/Object;

# interfaces
.implements Lea/a;


# instance fields
.field public final a:Lea/b;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lfa/a$a;Lea/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lfa/c;->c:Ljava/lang/Object;

    iput-object p2, p0, Lfa/c;->a:Lea/b;

    iput-object p1, p0, Lfa/c;->b:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public final a(Lfa/f;)V
    .registers 3

    invoke-virtual {p1}, Lfa/f;->d()Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Lfa/b;

    invoke-direct {v0, p0, p1}, Lfa/b;-><init>(Lfa/c;Lfa/f;)V

    iget-object p1, p0, Lfa/c;->b:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_10
    return-void
.end method
