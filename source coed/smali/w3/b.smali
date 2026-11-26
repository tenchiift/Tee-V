###### Class w3.b (w3.b)
.class public final Lw3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lw3/d;


# static fields
.field public static final f:Ljava/util/logging/Logger;


# instance fields
.field public final a:Lx3/m;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Lt3/e;

.field public final d:Ly3/c;

.field public final e:Lz3/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ls3/k;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lw3/b;->f:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lt3/e;Lx3/m;Ly3/c;Lz3/b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw3/b;->b:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lw3/b;->c:Lt3/e;

    iput-object p3, p0, Lw3/b;->a:Lx3/m;

    iput-object p4, p0, Lw3/b;->d:Ly3/c;

    iput-object p5, p0, Lw3/b;->e:Lz3/b;

    return-void
.end method


# virtual methods
.method public final a(Ls3/c;Ls3/a;)V
    .registers 4

    new-instance v0, Lw3/a;

    invoke-direct {v0, p0, p1, p2}, Lw3/a;-><init>(Lw3/b;Ls3/c;Ls3/a;)V

    iget-object p1, p0, Lw3/b;->b:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class w3.a (w3.a)
.class public final synthetic Lw3/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lw3/b;

.field public final b:Ls3/c;

.field public final c:Ls3/a;


# direct methods
.method public constructor <init>(Lw3/b;Ls3/c;Ls3/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw3/a;->a:Lw3/b;

    iput-object p2, p0, Lw3/a;->b:Ls3/c;

    iput-object p3, p0, Lw3/a;->c:Ls3/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lw3/a;->a:Lw3/b;

    iget-object v1, p0, Lw3/a;->b:Ls3/c;

    iget-object v2, v1, Ls3/c;->a:Ljava/lang/String;

    iget-object v3, p0, Lw3/a;->c:Ls3/a;

    sget-object v4, Lw3/b;->f:Ljava/util/logging/Logger;

    const-string v5, "Transport backend \'"

    :try_start_c
    iget-object v6, v0, Lw3/b;->c:Lt3/e;

    invoke-interface {v6, v2}, Lt3/e;->get(Ljava/lang/String;)Lt3/k;

    move-result-object v6

    if-nez v6, :cond_30

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not registered"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-void

    :catch_2e
    move-exception v0

    goto :goto_3f

    :cond_30
    invoke-interface {v6, v3}, Lt3/k;->b(Ls3/a;)Ls3/a;

    move-result-object v2

    iget-object v3, v0, Lw3/b;->e:Lz3/b;

    new-instance v5, Li7/r;

    invoke-direct {v5, v0, v1, v2}, Li7/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v5}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_3e} :catch_2e

    return-void

    :goto_3f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error scheduling event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    return-void
.end method
