###### Class x3.k (x3.k)
.class public final Lx3/k;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# instance fields
.field public final a:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Landroid/content/Context;",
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

.field public final c:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ly3/c;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Li7/u;

.field public final e:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Lz3/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lbc/a;Lbc/a;Lbc/a;Li7/u;Lbc/a;Lbc/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/k;->a:Lbc/a;

    iput-object p2, p0, Lx3/k;->b:Lbc/a;

    iput-object p3, p0, Lx3/k;->c:Lbc/a;

    iput-object p4, p0, Lx3/k;->d:Li7/u;

    iput-object p5, p0, Lx3/k;->e:Lbc/a;

    iput-object p6, p0, Lx3/k;->f:Lbc/a;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Lx3/k;->a:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    iget-object v0, p0, Lx3/k;->b:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lt3/e;

    iget-object v0, p0, Lx3/k;->c:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ly3/c;

    iget-object v0, p0, Lx3/k;->d:Li7/u;

    invoke-virtual {v0}, Li7/u;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lx3/m;

    iget-object v0, p0, Lx3/k;->e:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/util/concurrent/Executor;

    iget-object v0, p0, Lx3/k;->f:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lz3/b;

    new-instance v8, La4/c;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lx3/j;

    invoke-direct/range {v1 .. v8}, Lx3/j;-><init>(Landroid/content/Context;Lt3/e;Ly3/c;Lx3/m;Ljava/util/concurrent/Executor;Lz3/b;La4/a;)V

    return-object v1
.end method
