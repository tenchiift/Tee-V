###### Class zc.d (zc.d)
.class public final Lzc/d;
.super Lzc/a;


# instance fields
.field public final d:Ljava/lang/Thread;

.field public final e:Lzc/w0;


# direct methods
.method public constructor <init>(Lgc/f;Ljava/lang/Thread;Lzc/w0;)V
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    iput-object p2, p0, Lzc/d;->d:Ljava/lang/Thread;

    iput-object p3, p0, Lzc/d;->e:Lzc/w0;

    return-void
.end method


# virtual methods
.method public final y(Ljava/lang/Object;)V
    .registers 3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v0, p0, Lzc/d;->d:Ljava/lang/Thread;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_f
    return-void
.end method
