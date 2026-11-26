###### Class w3.c (w3.c)
.class public final Lw3/c;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# instance fields
.field public final a:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Lt3/e;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Li7/u;

.field public final d:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ly3/c;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Lz3/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lbc/a;Lbc/a;Li7/u;Lbc/a;Lbc/a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw3/c;->a:Lbc/a;

    iput-object p2, p0, Lw3/c;->b:Lbc/a;

    iput-object p3, p0, Lw3/c;->c:Li7/u;

    iput-object p4, p0, Lw3/c;->d:Lbc/a;

    iput-object p5, p0, Lw3/c;->e:Lbc/a;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Lw3/c;->a:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/concurrent/Executor;

    iget-object v0, p0, Lw3/c;->b:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lt3/e;

    iget-object v0, p0, Lw3/c;->c:Li7/u;

    invoke-virtual {v0}, Li7/u;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lx3/m;

    iget-object v0, p0, Lw3/c;->d:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ly3/c;

    iget-object v0, p0, Lw3/c;->e:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lz3/b;

    new-instance v1, Lw3/b;

    invoke-direct/range {v1 .. v6}, Lw3/b;-><init>(Ljava/util/concurrent/Executor;Lt3/e;Lx3/m;Ly3/c;Lz3/b;)V

    return-object v1
.end method
