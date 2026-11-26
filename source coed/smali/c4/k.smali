###### Class c4.k (c4.k)
.class public final Lc4/k;
.super Landroid/os/Handler;


# instance fields
.field public final synthetic a:Lc4/l;


# direct methods
.method public constructor <init>(Lc4/l;)V
    .registers 2

    iput-object p1, p0, Lc4/k;->a:Lc4/l;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 8

    iget-object v0, p0, Lc4/k;->a:Lc4/l;

    iget-object v1, v0, Lc4/l;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5e

    const/4 v4, 0x2

    if-eq v2, v4, :cond_46

    const/4 v4, 0x3

    if-eq v2, v4, :cond_2b

    const/4 v0, 0x4

    if-eq v2, v0, :cond_13

    goto :goto_7f

    :cond_13
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc4/h;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc4/j;

    invoke-interface {v1, p1}, Lc4/j;->k(Lc4/h;)V

    goto :goto_1b

    :cond_2b
    iget p1, v0, Lc4/l;->h:I

    sub-int/2addr p1, v3

    iput p1, v0, Lc4/l;->h:I

    if-nez p1, :cond_7f

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_36

    :cond_46
    iget p1, p1, Landroid/os/Message;->arg1:I

    iput p1, v0, Lc4/l;->g:I

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/j;

    invoke-interface {v0}, Lc4/j;->a()V

    goto :goto_4e

    :cond_5e
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v3, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v2, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    iput p1, v0, Lc4/l;->g:I

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/j;

    invoke-interface {v0}, Lc4/j;->a()V

    goto :goto_6f

    :cond_7f
    :goto_7f
    return-void
.end method
