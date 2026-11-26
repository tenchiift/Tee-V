###### Class k2.i (k2.i)
.class public final Lk2/i;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lk2/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lk2/j<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lk2/j;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk2/j<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lk2/i;->a:Lk2/j;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Ljava/lang/Throwable;

    iget-object v0, p0, Lk2/i;->a:Lk2/j;

    if-nez p1, :cond_17

    iget-object p1, v0, Lk2/j;->a:Lv2/c;

    invoke-virtual {p1}, Lv2/a;->isDone()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_2f

    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    instance-of v1, p1, Ljava/util/concurrent/CancellationException;

    if-eqz v1, :cond_22

    iget-object p1, v0, Lk2/j;->a:Lv2/c;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lv2/a;->cancel(Z)Z

    goto :goto_2f

    :cond_22
    iget-object v0, v0, Lk2/j;->a:Lv2/c;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object p1, v1

    :goto_2c
    invoke-virtual {v0, p1}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    :goto_2f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
