###### Class s3.d (s3.d)
.class public final Ls3/d;
.super Ls3/l;


# instance fields
.field public a:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field public b:Lu3/c;

.field public c:Lbc/a;

.field public d:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ly3/g;",
            ">;"
        }
    .end annotation
.end field

.field public e:Lbc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbc/a<",
            "Ls3/k;",
            ">;"
        }
    .end annotation
.end field

###### Class s3.d.a (s3.d$a)
.class public final Ls3/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/content/Context;


# virtual methods
.method public final a()Ls3/d;
    .registers 12

    iget-object v0, p0, Ls3/d$a;->a:Landroid/content/Context;

    if-eqz v0, :cond_73

    new-instance v1, Ls3/d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sget-object v2, Ls3/g$a;->a:Ls3/g;

    invoke-static {v2}, Lu3/a;->a(Lu3/b;)Lbc/a;

    move-result-object v2

    iput-object v2, v1, Ls3/d;->a:Lbc/a;

    new-instance v2, Lu3/c;

    invoke-direct {v2, v0}, Lu3/c;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Ls3/d;->b:Lu3/c;

    new-instance v0, Lo7/t;

    invoke-direct {v0, v2}, Lo7/t;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lt3/j;

    invoke-direct {v3, v2, v0}, Lt3/j;-><init>(Lu3/c;Lo7/t;)V

    invoke-static {v3}, Lu3/a;->a(Lu3/b;)Lbc/a;

    move-result-object v0

    iput-object v0, v1, Ls3/d;->c:Lbc/a;

    iget-object v0, v1, Ls3/d;->b:Lu3/c;

    new-instance v2, Lcom/google/android/gms/internal/cast/m;

    invoke-direct {v2, v0}, Lcom/google/android/gms/internal/cast/m;-><init>(Ljava/lang/Object;)V

    new-instance v0, La7/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, La7/b;->a:Ljava/lang/Object;

    invoke-static {v0}, Lu3/a;->a(Lu3/b;)Lbc/a;

    move-result-object v6

    iput-object v6, v1, Ls3/d;->d:Lbc/a;

    new-instance v0, Ld7/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v2, v1, Ls3/d;->b:Lu3/c;

    new-instance v7, Li7/u;

    invoke-direct {v7, v2, v6, v0}, Li7/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v4, v1, Ls3/d;->a:Lbc/a;

    iget-object v5, v1, Ls3/d;->c:Lbc/a;

    new-instance v3, Lw3/c;

    move-object v8, v6

    move-object v10, v7

    move-object v7, v6

    move-object v6, v10

    invoke-direct/range {v3 .. v8}, Lw3/c;-><init>(Lbc/a;Lbc/a;Li7/u;Lbc/a;Lbc/a;)V

    move-object v0, v7

    move-object v7, v6

    move-object v6, v0

    move-object v0, v3

    new-instance v3, Lx3/k;

    move-object v9, v6

    move-object v8, v4

    move-object v4, v2

    invoke-direct/range {v3 .. v9}, Lx3/k;-><init>(Lbc/a;Lbc/a;Lbc/a;Li7/u;Lbc/a;Lbc/a;)V

    move-object v4, v8

    new-instance v2, Lqd/d;

    invoke-direct {v2, v4, v6, v7, v6}, Lqd/d;-><init>(Lbc/a;Lbc/a;Li7/u;Lbc/a;)V

    new-instance v4, Ls3/m;

    invoke-direct {v4, v0, v3, v2}, Ls3/m;-><init>(Lw3/c;Lx3/k;Lqd/d;)V

    invoke-static {v4}, Lu3/a;->a(Lu3/b;)Lbc/a;

    move-result-object v0

    iput-object v0, v1, Ls3/d;->e:Lbc/a;

    return-object v1

    :cond_73
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Landroid/content/Context;

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " must be set"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
