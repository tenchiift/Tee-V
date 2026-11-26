###### Class hh.e0 (hh.e0)
.class public final synthetic Lhh/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lhh/e0;->a:I

    iput-object p1, p0, Lhh/e0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lhh/e0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    iget-object v5, p0, Lhh/e0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_188

    check-cast v5, Ljava/util/ArrayList;

    check-cast p1, Ljava/io/Reader;

    const-wide v0, 0x497e00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_1e
    new-instance v0, Lvg/l;

    invoke-direct {v0, p1, v5}, Lvg/l;-><init>(Landroid/util/JsonReader;Ljava/util/ArrayList;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_2e

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_2e
    move-exception v0

    :try_start_2f
    throw v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_30

    :catchall_30
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_35
    check-cast v5, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x3de400000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, v5, Lkotlin/jvm/internal/y;->a:I

    if-lez v0, :cond_5b

    const-wide v0, 0x3de600000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_5b

    iget p1, v5, Lkotlin/jvm/internal/y;->a:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v5, Lkotlin/jvm/internal/y;->a:I

    goto :goto_5c

    :cond_5b
    const/4 v2, 0x0

    :goto_5c
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_61
    check-cast v5, Lkotlin/jvm/internal/w;

    check-cast p1, Ljava/io/Reader;

    const-wide v0, 0x53b500000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lnc/f;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x53bc00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_99

    const-wide v0, 0x53c400000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_99

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x400

    if-le p1, v0, :cond_99

    iput-boolean v2, v5, Lkotlin/jvm/internal/w;->a:Z

    :cond_99
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_9c
    check-cast v5, Lsh/w;

    check-cast p1, Lng/e;

    iget-object v0, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_a5

    move-object v1, v0

    :cond_a5
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, v5, Lsh/w;->g:Lpc/l;

    if-eqz v0, :cond_af

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_af
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b2
    check-cast v5, Ljava/lang/String;

    check-cast p1, Lxc/e;

    const-wide v0, 0x61ea00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x61f000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_e7
    check-cast v5, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Ljava/util/List;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {v5}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v2

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lstudio/scillarium/ottnavigator/c$h;

    invoke-direct {v2, v3, v5, p1}, Lstudio/scillarium/ottnavigator/c$h;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-gtz p1, :cond_119

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_124

    :cond_119
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_124
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_127
    check-cast v5, Lpc/p;

    check-cast p1, Ljava/lang/String;

    const-string v0, ":"

    invoke-static {p1, v0}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xa

    invoke-static {v4, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_156

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/16 v7, -0xc

    if-gt v7, v6, :cond_14e

    const/16 v7, 0xd

    if-ge v6, v7, :cond_14e

    goto :goto_14f

    :cond_14e
    move-object v2, v1

    :goto_14f
    if-eqz v2, :cond_156

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_157

    :cond_156
    const/4 v2, 0x0

    :goto_157
    invoke-static {p1, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_17a

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ltz v0, :cond_174

    const/16 v4, 0x3c

    if-ge v0, v4, :cond_174

    move-object v1, p1

    :cond_174
    if-eqz v1, :cond_17a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_17a
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, p1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_188
    .packed-switch 0x0
        :pswitch_127
        :pswitch_e7
        :pswitch_b2
        :pswitch_9c
        :pswitch_61
        :pswitch_35
    .end packed-switch
.end method
