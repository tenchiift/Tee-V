###### Class ch.e (ch.e)
.class public final synthetic Lch/e;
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

    iput p1, p0, Lch/e;->a:I

    iput-object p2, p0, Lch/e;->b:Ljava/lang/Object;

    iput-object p3, p0, Lch/e;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Ljava/lang/String;)V
    .registers 4

    const/4 p3, 0x3

    iput p3, p0, Lch/e;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lch/e;->b:Ljava/lang/Object;

    iput-object p2, p0, Lch/e;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lch/e;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    sget-object v2, Ldc/u;->a:Ldc/u;

    iget-object v3, p0, Lch/e;->c:Ljava/lang/Object;

    iget-object v4, p0, Lch/e;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_282

    check-cast v4, Lkotlin/jvm/internal/a0;

    check-cast v3, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "1"

    sparse-switch v0, :sswitch_data_28c

    goto/16 :goto_f5

    :sswitch_1e
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_28

    goto/16 :goto_f5

    :cond_28
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_103

    :sswitch_34
    const-string v0, "message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    goto/16 :goto_f5

    :cond_3e
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->a:Ljava/lang/String;

    goto/16 :goto_103

    :sswitch_4a
    const-string v0, "is_trial"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_54

    goto/16 :goto_f5

    :cond_54
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p1, Lvg/a1$a;->e:Z

    goto/16 :goto_103

    :sswitch_64
    const-string v0, "auth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6e

    goto/16 :goto_f5

    :cond_6e
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p1, Lvg/a1$a;->b:Z

    goto/16 :goto_103

    :sswitch_7e
    const-string v0, "username"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_88

    goto/16 :goto_f5

    :cond_88
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_103

    :sswitch_94
    const-string v0, "max_connections"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9d

    goto :goto_f5

    :cond_9d
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    iput v0, p1, Lvg/a1$a;->f:I

    goto :goto_103

    :sswitch_a8
    const-string v0, "status"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b1

    goto :goto_f5

    :cond_b1
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->c:Ljava/lang/String;

    goto :goto_103

    :sswitch_bc
    const-string v0, "allowed_output_formats"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c5

    goto :goto_f5

    :cond_c5
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    sget-object v0, Lag/k;->a:Lcc/n;

    :try_start_cb
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_ce
    .catch Ljava/io/EOFException; {:try_start_cb .. :try_end_ce} :catch_e8

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_d6
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e4

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d6

    :cond_e4
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_ea

    :catch_e8
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_ea
    iput-object v2, p1, Lvg/a1$a;->g:Ljava/lang/Object;

    goto :goto_103

    :sswitch_ed
    const-string v0, "exp_date"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f9

    :goto_f5
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_103

    :cond_f9
    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->d:Ljava/lang/String;

    :goto_103
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_106
    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Lwg/d;

    check-cast p1, Ljava/lang/String;

    const-wide v5, 0x3dbb00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lch/f;

    const/16 v1, 0x10

    invoke-direct {v0, v4, v1}, Lch/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Lwg/d;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_127
    check-cast v4, Ljh/g;

    check-cast v3, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13f

    new-instance p1, Lah/m4;

    const/4 v0, 0x3

    invoke-direct {p1, v0, v3, v4}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, p1}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_144

    :cond_13f
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_144
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_147
    check-cast v4, Lpc/l;

    check-cast v3, Lch/o;

    check-cast p1, Lch/o$a;

    const-wide v5, 0x848300000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p1, Lch/o$a;->a:Z

    if-eqz v0, :cond_27f

    iget-object p1, p1, Lch/o$a;->b:Ljava/lang/String;

    const/4 v0, 0x1

    if-eqz p1, :cond_24c

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_166

    goto/16 :goto_24c

    :cond_166
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    rem-int/2addr v5, v6

    if-ne v5, v0, :cond_24a

    invoke-static {v0, p1}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x20

    invoke-static {v7}, La4/c;->e(I)V

    invoke-static {v5, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    invoke-static {v0, p1}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Lch/b;

    const/4 v7, 0x0

    invoke-direct {v5, v7}, Lch/b;-><init>(I)V

    invoke-static {v6, v6}, Lb5/i;->a(II)V

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    div-int/lit8 v8, v6, 0x2

    rem-int/lit8 v9, v6, 0x2

    if-nez v9, :cond_19d

    const/4 v9, 0x0

    goto :goto_19e

    :cond_19d
    const/4 v9, 0x1

    :goto_19e
    add-int/2addr v8, v9

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v8}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    :goto_1a5
    if-ltz v8, :cond_1be

    if-ge v8, v6, :cond_1be

    add-int/lit8 v10, v8, 0x2

    if-ltz v10, :cond_1af

    if-le v10, v6, :cond_1b0

    :cond_1af
    move v10, v6

    :cond_1b0
    invoke-interface {p1, v8, v10}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v5, v10}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x2

    goto :goto_1a5

    :cond_1be
    invoke-static {v9}, Ldc/s;->u0(Ljava/util/ArrayList;)[B

    move-result-object p1

    invoke-static {p1}, Ldc/k;->A([B)V

    array-length v5, p1

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_1c8
    if-ge v6, v5, :cond_1f3

    aget-byte v9, p1, v6

    add-int/lit8 v10, v8, 0x1

    and-int/lit16 v9, v9, 0xff

    rem-int/lit8 v11, v8, 0x8

    packed-switch v11, :pswitch_data_2b2

    const/16 v11, 0x36

    goto :goto_1eb

    :pswitch_1d8
    const/16 v11, 0x14

    goto :goto_1eb

    :pswitch_1db
    const/16 v11, 0x48

    goto :goto_1eb

    :pswitch_1de
    const/16 v11, 0x69

    goto :goto_1eb

    :pswitch_1e1
    const/16 v11, -0x11

    goto :goto_1eb

    :pswitch_1e4
    const/16 v11, -0x42

    goto :goto_1eb

    :pswitch_1e7
    const/4 v11, -0x2

    goto :goto_1eb

    :pswitch_1e9
    const/16 v11, -0x36

    :goto_1eb
    xor-int/2addr v9, v11

    int-to-byte v9, v9

    aput-byte v9, p1, v8

    add-int/lit8 v6, v6, 0x1

    move v8, v10

    goto :goto_1c8

    :cond_1f3
    new-instance v5, Ljava/util/zip/GZIPInputStream;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v5, v6}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_1fd
    invoke-static {v5}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_201
    .catchall {:try_start_1fd .. :try_end_201} :catchall_243

    invoke-virtual {v5}, Ljava/util/zip/GZIPInputStream;->close()V

    invoke-static {p1}, Ldc/k;->A([B)V

    invoke-static {p1}, Loe/g;->c([B)Loe/m;

    move-result-object p1

    :try_start_20b
    invoke-virtual {p1}, Loe/m;->r()I

    move-result v5

    const/4 v6, 0x0

    :goto_210
    if-ge v6, v5, :cond_21e

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_210

    :catchall_21c
    move-exception v0

    goto :goto_23d

    :cond_21e
    invoke-virtual {p1}, Loe/m;->A()I

    move-result v5

    :goto_222
    if-ge v7, v5, :cond_232

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_222

    :cond_232
    sget-object v5, Lcc/r;->a:Lcc/r;
    :try_end_234
    .catchall {:try_start_20b .. :try_end_234} :catchall_21c

    invoke-virtual {p1}, Loe/m;->close()V

    new-instance p1, Lcc/j;

    invoke-direct {p1, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_253

    :goto_23d
    :try_start_23d
    throw v0
    :try_end_23e
    .catchall {:try_start_23d .. :try_end_23e} :catchall_23e

    :catchall_23e
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :catchall_243
    move-exception p1

    :try_start_244
    throw p1
    :try_end_245
    .catchall {:try_start_244 .. :try_end_245} :catchall_245

    :catchall_245
    move-exception v0

    invoke-static {v5, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_24a
    const/4 p1, 0x0

    throw p1

    :cond_24c
    :goto_24c
    new-instance p1, Lcc/j;

    sget-object v1, Ldc/v;->a:Ldc/v;

    invoke-direct {p1, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_253
    iget-object v1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v5

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lag/h0;->m(JJ)J

    move-result-wide v5

    new-instance v0, Lch/f;

    invoke-direct {v0, p1, v3}, Lch/f;-><init>(Ljava/util/List;Lch/o;)V

    invoke-static {v5, v6, v0}, Lag/g0;->c(JLpc/a;)V

    if-eqz v4, :cond_27f

    invoke-interface {v4, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_282
    .packed-switch 0x0
        :pswitch_147
        :pswitch_127
        :pswitch_106
    .end packed-switch

    :sswitch_data_28c
    .sparse-switch
        -0x73b51770 -> :sswitch_ed
        -0x5f0ee26b -> :sswitch_bc
        -0x3532300e -> :sswitch_a8
        -0x19679506 -> :sswitch_94
        -0xfd6772a -> :sswitch_7e
        0x2ddda8 -> :sswitch_64
        0x77c77c1 -> :sswitch_4a
        0x38eb0007 -> :sswitch_34
        0x4889ba9b -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_2b2
    .packed-switch 0x0
        :pswitch_1e9
        :pswitch_1e7
        :pswitch_1e4
        :pswitch_1e1
        :pswitch_1de
        :pswitch_1db
        :pswitch_1d8
    .end packed-switch
.end method
