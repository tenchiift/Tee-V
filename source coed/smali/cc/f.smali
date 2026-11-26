###### Class cc.f (cc.f)
.class public Lcc/f;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V
    .registers 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p0, p2, p3, v0}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    const/16 v3, 0x21

    if-ge v2, v1, :cond_28

    aget-object v4, v0, v2

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, p2, :cond_25

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, p3, :cond_25

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, v3, :cond_25

    invoke-interface {p0, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_28
    invoke-interface {p0, p1, p2, p3, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    const-string v0, "SecurityComp10105308: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    const-string v0, "SecurityComp10105308: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 3

    invoke-static {}, Landroidx/appcompat/widget/h0;->d()Landroidx/appcompat/widget/h0;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static final e(Lgc/d;)Lzc/i;
    .registers 7

    instance-of v0, p0, Led/h;

    if-nez v0, :cond_b

    new-instance v0, Lzc/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lzc/i;-><init>(ILgc/d;)V

    return-object v0

    :cond_b
    move-object v0, p0

    check-cast v0, Led/h;

    sget-object v1, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_10
    :goto_10
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    sget-object v4, Led/i;->b:Led/z;

    if-nez v2, :cond_1e

    invoke-virtual {v1, v0, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v3

    goto :goto_2a

    :cond_1e
    instance-of v5, v2, Lzc/i;

    if-eqz v5, :cond_60

    :cond_22
    invoke-virtual {v1, v0, v2, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_59

    check-cast v2, Lzc/i;

    :goto_2a
    if-eqz v2, :cond_52

    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v4, v1, Lzc/r;

    if-eqz v4, :cond_40

    check-cast v1, Lzc/r;

    iget-object v1, v1, Lzc/r;->d:Ljava/lang/Object;

    if-eqz v1, :cond_40

    invoke-virtual {v2}, Lzc/i;->n()V

    goto :goto_4e

    :cond_40
    sget-object v1, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const v3, 0x1fffffff

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    sget-object v1, Lzc/b;->a:Lzc/b;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v3, v2

    :goto_4e
    if-nez v3, :cond_51

    goto :goto_52

    :cond_51
    return-object v3

    :cond_52
    :goto_52
    new-instance v0, Lzc/i;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lzc/i;-><init>(ILgc/d;)V

    return-object v0

    :cond_59
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v2, :cond_22

    goto :goto_10

    :cond_60
    if-eq v2, v4, :cond_10

    instance-of v3, v2, Ljava/lang/Throwable;

    if-eqz v3, :cond_67

    goto :goto_10

    :cond_67
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Inconsistent state "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final f(Ljava/lang/Object;)Led/x;
    .registers 2

    sget-object v0, Led/c;->a:Led/z;

    if-eq p0, v0, :cond_7

    check-cast p0, Led/x;

    return-object p0

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Does not contain segment"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final g(Ljava/lang/Object;)Z
    .registers 2

    sget-object v0, Led/c;->a:Led/z;

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static h(Lcc/g;Lpc/a;)Lcc/e;
    .registers 4

    sget-object v0, Lcc/q;->a:Lcc/q;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_28

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_18

    new-instance p0, Lcc/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcc/s;->a:Lpc/a;

    iput-object v0, p0, Lcc/s;->b:Ljava/lang/Object;

    return-object p0

    :cond_18
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1e
    new-instance p0, Lcc/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcc/m;->a:Lpc/a;

    iput-object v0, p0, Lcc/m;->b:Ljava/lang/Object;

    return-object p0

    :cond_28
    new-instance p0, Lcc/n;

    invoke-direct {p0, p1}, Lcc/n;-><init>(Lpc/a;)V

    return-object p0
.end method

.method public static i(Lpc/a;)Lcc/n;
    .registers 2

    new-instance v0, Lcc/n;

    invoke-direct {v0, p0}, Lcc/n;-><init>(Lpc/a;)V

    return-object v0
.end method

.method public static j(Ljava/lang/Runnable;)V
    .registers 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
