###### Class gh.i (gh.i)
.class public final synthetic Lgh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;I)V
    .registers 3

    iput p2, p0, Lgh/i;->a:I

    iput-object p1, p0, Lgh/i;->b:Lkotlin/jvm/internal/a0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lgh/i;->a:I

    iget-object v1, p0, Lgh/i;->b:Lkotlin/jvm/internal/a0;

    packed-switch v0, :pswitch_data_42

    check-cast p1, Ljava/io/Reader;

    const-wide v2, 0x492700000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_19
    new-instance v0, Lhh/i;

    const/4 v2, 0x3

    invoke-direct {v0, v2, p1, v1}, Lhh/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_24
    .catchall {:try_start_19 .. :try_end_24} :catchall_2a

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_2a
    move-exception v0

    :try_start_2b
    throw v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2c

    :catchall_2c
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_31
    check-cast p1, Ljava/lang/String;

    iget-object v0, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_31
    .end packed-switch
.end method
