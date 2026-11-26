###### Class hh.s (hh.s)
.class public final synthetic Lhh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(ILjava/util/ArrayList;)V
    .registers 3

    iput p1, p0, Lhh/s;->a:I

    iput-object p2, p0, Lhh/s;->b:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lhh/s;->a:I

    iget-object v1, p0, Lhh/s;->b:Ljava/util/ArrayList;

    packed-switch v0, :pswitch_data_88

    check-cast p1, Ljava/io/Reader;

    const-wide v2, 0x49f600000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_19
    new-instance v0, Lah/n2;

    const/4 v2, 0x2

    invoke-direct {v0, v2, p1, v1}, Lah/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V
    :try_end_22
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_22} :catch_25
    .catchall {:try_start_19 .. :try_end_22} :catchall_23

    goto :goto_2f

    :catchall_23
    move-exception v0

    goto :goto_37

    :catch_25
    move-exception v0

    :try_start_26
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_2f
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_31
    .catchall {:try_start_26 .. :try_end_31} :catchall_23

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_37
    :try_start_37
    throw v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_38

    :catchall_38
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_3d
    check-cast p1, Lag/n;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v0, 0x3e8

    int-to-long v4, v0

    div-long/2addr v2, v4

    long-to-int v0, v2

    invoke-virtual {p1, v0}, Lag/n;->d(I)V

    iget-object v0, p1, Lag/n;->a:Loe/i;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-virtual {v0}, Loe/i;->q()V

    goto :goto_84

    :cond_5c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Loe/i;->h(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_68
    if-ge v2, v0, :cond_84

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lhh/v$a;

    iget-object v4, v3, Lhh/v$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v4}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v4, v3, Lhh/v$a;->b:Ljava/lang/Object;

    invoke-virtual {p1, v4}, Lag/n;->a(Ljava/util/List;)V

    iget-object v3, v3, Lhh/v$a;->c:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lag/n;->e(Ljava/lang/String;)V

    sget-object v3, Lcc/r;->a:Lcc/r;

    goto :goto_68

    :cond_84
    :goto_84
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_88
    .packed-switch 0x0
        :pswitch_3d
    .end packed-switch
.end method
