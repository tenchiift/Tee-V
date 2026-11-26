###### Class zc.x1 (zc.x1)
.class public final Lzc/x1;
.super Lzc/o1;


# instance fields
.field public final e:Lzc/p1$a;


# direct methods
.method public constructor <init>(Lzc/p1$a;)V
    .registers 2

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p1, p0, Lzc/x1;->e:Lzc/p1$a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 4

    iget-object p1, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz p1, :cond_5

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    invoke-virtual {p1}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lzc/s;

    iget-object v1, p0, Lzc/x1;->e:Lzc/p1$a;

    if-eqz v0, :cond_1d

    check-cast p1, Lzc/s;

    iget-object p1, p1, Lzc/s;->a:Ljava/lang/Throwable;

    new-instance v0, Lcc/k$a;

    invoke-direct {v0, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v1, v0}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_1d
    invoke-static {p1}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
