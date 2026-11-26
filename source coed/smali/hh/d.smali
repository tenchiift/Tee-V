###### Class hh.d (hh.d)
.class public final synthetic Lhh/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lhh/d;->a:I

    iput-object p2, p0, Lhh/d;->b:Ljava/lang/Object;

    iput-object p3, p0, Lhh/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljh/j;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 p3, 0x1

    iput p3, p0, Lhh/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/d;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/d;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lhh/d;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    iget-object v4, p0, Lhh/d;->c:Ljava/lang/Object;

    iget-object v5, p0, Lhh/d;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_21e

    check-cast v5, Lvh/r0;

    iget-object v0, v5, Lvh/r0;->b:Log/a0$a;

    check-cast v4, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0xa3e00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_29

    iget-object p1, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {p1, v4, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2e

    :cond_29
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v4, p1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2e
    invoke-static {v1}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v5}, Lvh/r0;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_37
    check-cast v5, Lvg/f;

    check-cast v4, Ljava/lang/String;

    check-cast p1, Ljava/io/Reader;

    const-wide v0, 0x4dae00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_4b
    new-instance v0, Lah/s2;

    invoke-direct {v0, p1, v5, v4, v2}, Lah/s2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_5b

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_5b
    move-exception v0

    move-object v1, v0

    :try_start_5d
    throw v1
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5e

    :catchall_5e
    move-exception v0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_63
    check-cast v5, Loh/s2$a;

    check-cast v4, Loh/s2;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0x7af500000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x7aff00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x7b0200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {p1, v0, v6, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const-wide v8, 0x7b0400000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x7b0700000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v0, v6, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const-wide v8, 0x7b0800000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x7b0b00000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v0, v6, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v5, Loh/s2$a;->b:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v0}, Loh/s2$a;->a(Landroid/view/View;)V

    invoke-virtual {v4, v2}, Loh/s2;->Y(Z)V

    :try_start_bf
    iget-object v0, v4, Loh/s2;->W:Log/v;

    if-nez v0, :cond_d0

    const-wide v5, 0x7b0c00000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    goto :goto_d0

    :catch_cd
    move-exception v0

    move-object p1, v0

    goto :goto_10b

    :cond_d0
    :goto_d0
    iget-object v0, v0, Log/v;->a:Ljava/lang/String;

    sget-object v2, Log/a0;->a:Log/a0;

    const/16 v2, 0x1a

    invoke-static {v2}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e5

    invoke-static {v4, p1}, Loh/s2;->T(Loh/s2;Ljava/lang/String;)Z

    move-result v7

    goto :goto_f7

    :cond_e5
    const-wide v5, 0x7b1000000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f7

    invoke-static {v4, p1}, Loh/s2;->U(Loh/s2;Ljava/lang/String;)V

    :cond_f7
    :goto_f7
    if-nez v7, :cond_10e

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10e

    sget-object v0, Lvh/y0;->a:Lvh/y0;

    new-instance v2, Lah/c0;

    const/4 v3, 0x5

    invoke-direct {v2, v4, v3}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, p1, v2}, Lvh/y0;->b(Ljava/lang/String;Lah/c0;)V
    :try_end_10a
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_10a} :catch_cd

    goto :goto_10e

    :goto_10b
    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_10e
    :goto_10e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_111
    move-object v0, v5

    check-cast v0, Ljava/util/ArrayList;

    move-object v6, v4

    check-cast v6, Lkg/k;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_138

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v7, Lkg/g3;->m4:Lkg/g3;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ";"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v7, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_138
    invoke-static {v6}, Lkg/d0;->b(Lkg/k;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13e
    check-cast v5, Ljh/j;

    check-cast v4, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_22c

    goto :goto_1ad

    :sswitch_14c
    const-string v0, "playlist_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_155

    goto :goto_1ad

    :cond_155
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "submenu"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_166

    sget-object p1, Lng/j;->f:Lng/j;

    iput-object p1, v5, Ljh/j;->b:Lng/j;

    goto :goto_1bd

    :cond_166
    iput-object p1, v5, Ljh/j;->l:Ljava/lang/String;

    goto :goto_1bd

    :sswitch_169
    const-string v0, "title"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_172

    goto :goto_1ad

    :cond_172
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljh/j;->k(Ljava/lang/String;)V

    goto :goto_1bd

    :sswitch_186
    const-string v0, "ident"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18f

    goto :goto_1ad

    :cond_18f
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1bd

    :sswitch_193
    const-string v0, "logo_30x30"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19c

    goto :goto_1ad

    :cond_19c
    iget-object p1, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    goto :goto_1bd

    :sswitch_1a5
    const-string v0, "stream_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b3

    :goto_1ad
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1bd

    :cond_1b3
    sget-object p1, Lng/j;->g:Lng/j;

    iput-object p1, v5, Ljh/j;->b:Lng/j;

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Ljh/j;->j:Ljava/lang/String;

    :goto_1bd
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1c0
    check-cast v5, Lkotlin/jvm/internal/y;

    check-cast v4, Ljava/lang/Long;

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0, p1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object p1

    if-nez p1, :cond_1f0

    iget p1, v5, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr p1, v2

    iput p1, v5, Lkotlin/jvm/internal/y;->a:I

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const-wide/32 v2, 0x5265c00

    long-to-double v2, v2

    const/4 p1, 0x7

    int-to-double v4, p1

    mul-double v2, v2, v4

    double-to-long v2, v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_21d

    :cond_1f0
    if-nez v4, :cond_1f7

    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v0

    goto :goto_20d

    :cond_1f7
    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v0

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v2, v5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_20d
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide/32 v2, 0x36ee80

    long-to-double v2, v2

    const/4 p1, 0x6

    int-to-double v4, p1

    mul-double v2, v2, v4

    double-to-long v2, v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_21d
    return-object p1

    :pswitch_data_21e
    .packed-switch 0x0
        :pswitch_1c0
        :pswitch_13e
        :pswitch_111
        :pswitch_63
        :pswitch_37
    .end packed-switch

    :sswitch_data_22c
    .sparse-switch
        -0x47317bd0 -> :sswitch_1a5
        -0x46e8ba3c -> :sswitch_193
        0x5f6a1f0 -> :sswitch_186
        0x6942258 -> :sswitch_169
        0x229a3d82 -> :sswitch_14c
    .end sparse-switch
.end method
