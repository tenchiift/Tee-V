###### Class b5.h (b5.h)
.class public final Lb5/h;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "La5/p$a;"
    }
.end annotation


# instance fields
.field public final a:La5/s$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La5/s$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:La5/r;

.field public final c:I

.field public volatile d:Ljava/lang/String;

.field public e:I

.field public f:La5/p;

.field public g:La5/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La5/s<",
            "TT;>;"
        }
    .end annotation
.end field

.field public h:J

.field public i:I

.field public j:J

.field public k:Lb5/h$b;

.field public volatile l:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public volatile m:J

.field public volatile n:J


# direct methods
.method public constructor <init>(Ljava/lang/String;La5/r;La5/s$a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "La5/r;",
            "La5/s$a<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lb5/h;->a:La5/s$a;

    iput-object p1, p0, Lb5/h;->d:Ljava/lang/String;

    iput-object p2, p0, Lb5/h;->b:La5/r;

    const/4 p1, 0x3

    iput p1, p0, Lb5/h;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9

    iget-object v0, p0, Lb5/h;->k:Lb5/h$b;

    if-eqz v0, :cond_20

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lb5/h;->j:J

    iget v4, p0, Lb5/h;->i:I

    int-to-long v4, v4

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    const-wide/16 v6, 0x1388

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    add-long/2addr v4, v2

    cmp-long v2, v0, v4

    if-gez v2, :cond_20

    goto :goto_4d

    :cond_20
    iget-object v0, p0, Lb5/h;->f:La5/p;

    if-nez v0, :cond_2d

    new-instance v0, La5/p;

    const-string v1, "manifestLoader"

    invoke-direct {v0, v1}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lb5/h;->f:La5/p;

    :cond_2d
    iget-object v0, p0, Lb5/h;->f:La5/p;

    iget-boolean v0, v0, La5/p;->c:Z

    if-nez v0, :cond_4d

    new-instance v0, La5/s;

    iget-object v1, p0, Lb5/h;->d:Ljava/lang/String;

    iget-object v2, p0, Lb5/h;->b:La5/r;

    iget-object v3, p0, Lb5/h;->a:La5/s$a;

    invoke-direct {v0, v1, v2, v3}, La5/s;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object v0, p0, Lb5/h;->g:La5/s;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lb5/h;->h:J

    iget-object v0, p0, Lb5/h;->f:La5/p;

    iget-object v1, p0, Lb5/h;->g:La5/s;

    invoke-virtual {v0, v1, p0}, La5/p;->c(La5/p$c;La5/p$a;)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method public final b(Landroid/os/Looper;Lb5/h$a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Lb5/h$a<",
            "TT;>;)V"
        }
    .end annotation

    new-instance v0, Lb5/h$d;

    new-instance v1, La5/s;

    iget-object v2, p0, Lb5/h;->d:Ljava/lang/String;

    iget-object v3, p0, Lb5/h;->b:La5/r;

    iget-object v4, p0, Lb5/h;->a:La5/s$a;

    invoke-direct {v1, v2, v3, v4}, La5/s;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    invoke-direct {v0, p0, v1, p1, p2}, Lb5/h$d;-><init>(Lb5/h;La5/s;Landroid/os/Looper;Lb5/h$a;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lb5/h$d;->d:J

    iget-object p2, v0, Lb5/h$d;->c:La5/p;

    iget-boolean v2, p2, La5/p;->c:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-static {v2}, La1/h;->f(Z)V

    iput-boolean v3, p2, La5/p;->c:Z

    new-instance v2, La5/p$b;

    invoke-direct {v2, p2, p1, v1, v0}, La5/p$b;-><init>(La5/p;Landroid/os/Looper;La5/p$c;La5/p$a;)V

    iput-object v2, p2, La5/p;->b:La5/p$b;

    iget-object p1, p2, La5/p;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public final i(La5/p$c;)V
    .registers 2

    return-void
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 5

    iget-object v0, p0, Lb5/h;->g:La5/s;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    iget p1, p0, Lb5/h;->i:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lb5/h;->i:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lb5/h;->j:J

    new-instance p1, Lb5/h$b;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    iput-object p1, p0, Lb5/h;->k:Lb5/h$b;

    return-void
.end method

.method public final r(La5/p$c;)V
    .registers 4

    iget-object v0, p0, Lb5/h;->g:La5/s;

    if-eq v0, p1, :cond_5

    goto :goto_2f

    :cond_5
    iget-object p1, v0, La5/s;->d:Ljava/lang/Object;

    iput-object p1, p0, Lb5/h;->l:Ljava/lang/Object;

    iget-wide v0, p0, Lb5/h;->h:J

    iput-wide v0, p0, Lb5/h;->m:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lb5/h;->n:J

    const/4 p1, 0x0

    iput p1, p0, Lb5/h;->i:I

    const/4 p1, 0x0

    iput-object p1, p0, Lb5/h;->k:Lb5/h$b;

    iget-object p1, p0, Lb5/h;->l:Ljava/lang/Object;

    instance-of p1, p1, Lb5/h$c;

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lb5/h;->l:Ljava/lang/Object;

    check-cast p1, Lb5/h$c;

    invoke-interface {p1}, Lb5/h$c;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    iput-object p1, p0, Lb5/h;->d:Ljava/lang/String;

    :cond_2f
    :goto_2f
    return-void
.end method

###### Class b5.h.a (b5.h$a)
.class public interface abstract Lb5/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/io/IOException;)V
.end method

.method public abstract b(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

###### Class b5.h.b (b5.h$b)
.class public final Lb5/h$b;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

###### Class b5.h.c (b5.h$c)
.class public interface abstract Lb5/h$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a()Ljava/lang/String;
.end method

###### Class b5.h.d (b5.h$d)
.class public final Lb5/h$d;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final a:La5/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La5/s<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lb5/h$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb5/h$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:La5/p;

.field public d:J

.field public final synthetic e:Lb5/h;


# direct methods
.method public constructor <init>(Lb5/h;La5/s;Landroid/os/Looper;Lb5/h$a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La5/s<",
            "TT;>;",
            "Landroid/os/Looper;",
            "Lb5/h$a<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/h$d;->e:Lb5/h;

    iput-object p2, p0, Lb5/h$d;->a:La5/s;

    iput-object p4, p0, Lb5/h$d;->b:Lb5/h$a;

    new-instance p1, La5/p;

    const-string p2, "manifestLoader:single"

    invoke-direct {p1, p2}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lb5/h$d;->c:La5/p;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lb5/h$d;->c:La5/p;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La5/p;->b(Li4/g$a;)V

    return-void
.end method

.method public final i(La5/p$c;)V
    .registers 3

    :try_start_0
    new-instance p1, Lb5/h$b;

    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0}, Ljava/util/concurrent/CancellationException;-><init>()V

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    iget-object v0, p0, Lb5/h$d;->b:Lb5/h$a;

    invoke-interface {v0, p1}, Lb5/h$a;->a(Ljava/io/IOException;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_13

    invoke-virtual {p0}, Lb5/h$d;->a()V

    return-void

    :catchall_13
    move-exception p1

    invoke-virtual {p0}, Lb5/h$d;->a()V

    throw p1
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 3

    :try_start_0
    iget-object p1, p0, Lb5/h$d;->b:Lb5/h$a;

    invoke-interface {p1, p2}, Lb5/h$a;->a(Ljava/io/IOException;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_9

    invoke-virtual {p0}, Lb5/h$d;->a()V

    return-void

    :catchall_9
    move-exception p1

    invoke-virtual {p0}, Lb5/h$d;->a()V

    throw p1
.end method

.method public final r(La5/p$c;)V
    .registers 5

    :try_start_0
    iget-object p1, p0, Lb5/h$d;->a:La5/s;

    iget-object p1, p1, La5/s;->d:Ljava/lang/Object;

    iget-object v0, p0, Lb5/h$d;->e:Lb5/h;

    iget-wide v1, p0, Lb5/h$d;->d:J

    iput-object p1, v0, Lb5/h;->l:Ljava/lang/Object;

    iput-wide v1, v0, Lb5/h;->m:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lb5/h;->n:J

    iget-object v0, p0, Lb5/h$d;->b:Lb5/h$a;

    invoke-interface {v0, p1}, Lb5/h$a;->b(Ljava/lang/Object;)V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_1b

    invoke-virtual {p0}, Lb5/h$d;->a()V

    return-void

    :catchall_1b
    move-exception p1

    invoke-virtual {p0}, Lb5/h$d;->a()V

    throw p1
.end method
