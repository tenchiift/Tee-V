###### Class ch.j (ch.j)
.class public final synthetic Lch/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/j;->a:I

    iput-object p1, p0, Lch/j;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lch/j;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_126

    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    check-cast p1, Luc/f;

    iget v1, p1, Luc/d;->a:I

    iget p1, p1, Luc/d;->b:I

    add-int/2addr p1, v2

    invoke-interface {v0, v1, p1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1b
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Lah/u1;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    invoke-virtual {v0}, Lah/u1;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_30
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/scillarium/ottnavigator/c;

    if-eqz p1, :cond_4e

    new-instance v1, Loh/d4;

    invoke-direct {v1}, Loh/d4;-><init>()V

    check-cast v0, Ljh/j;

    iput-object v0, v1, Loh/d4;->q0:Ljh/j;

    sget-object v0, Lcc/r;->a:Lcc/r;

    new-instance v0, Ljd/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v2, "vod"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v1, v3, v0}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :cond_4e
    return-object v1

    :pswitch_4f
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Lsh/g2;

    check-cast p1, Lsh/h$c;

    iget-object v0, v0, Lsh/g2;->b:Lpc/a;

    if-eqz v0, :cond_5c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_5c
    sget-object v0, Lkg/g3;->S2:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_68
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1;

    check-cast p1, Ljh/j;

    invoke-virtual {v0, p1, v2}, Loh/p1;->W(Ljh/j;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_74
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    check-cast p1, Lkg/k;

    const-wide v1, 0x65ed00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lah/x3;->a:Lcc/n;

    iget-object p1, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lah/u1;

    const/4 v2, 0x5

    invoke-direct {v1, v0, v2}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_94
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Ljh/a0;

    check-cast p1, Ljava/io/Reader;

    const-string v1, "ERROR: "

    sget-object v2, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_a2
    new-instance v2, Lah/v;

    const/4 v3, 0x4

    invoke-direct {v2, v3, p1, v0}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v2}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_ad} :catch_b0
    .catchall {:try_start_a2 .. :try_end_ad} :catchall_ae

    goto :goto_de

    :catchall_ae
    move-exception v0

    goto :goto_e2

    :catch_b0
    move-exception v2

    :try_start_b1
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    iget-object v0, v0, Ljh/a0;->b:Lah/d5$a;

    iget-object v0, v0, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " at "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_de
    .catchall {:try_start_b1 .. :try_end_de} :catchall_ae

    :goto_de
    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    return-object v0

    :goto_e2
    :try_start_e2
    throw v0
    :try_end_e3
    .catchall {:try_start_e2 .. :try_end_e3} :catchall_e3

    :catchall_e3
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_e8
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->Z()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f6
    iget-object v0, p0, Lch/j;->b:Ljava/lang/Object;

    check-cast v0, Ljg/w;

    check-cast p1, Lch/o$a;

    const-wide v2, 0x849e00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v2, p1, Lch/o$a;->a:Z

    iget-object p1, p1, Lch/o$a;->b:Ljava/lang/String;

    if-eqz v2, :cond_11f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_113

    goto :goto_11f

    :cond_113
    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljg/w;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_124

    :cond_11f
    :goto_11f
    invoke-virtual {v0, v1}, Ljg/w;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_124
    return-object p1

    nop

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_f6
        :pswitch_e8
        :pswitch_94
        :pswitch_74
        :pswitch_68
        :pswitch_4f
        :pswitch_30
        :pswitch_1b
    .end packed-switch
.end method
