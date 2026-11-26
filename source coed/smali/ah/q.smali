###### Class ah.q (ah.q)
.class public final synthetic Lah/q;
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

    iput p1, p0, Lah/q;->a:I

    iput-object p2, p0, Lah/q;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 30

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, Lah/q;->a:I

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x4

    const/4 v5, 0x6

    const/16 v6, 0x8

    const/4 v7, 0x0

    iget-object v8, v1, Lah/q;->c:Ljava/lang/Object;

    iget-object v9, v1, Lah/q;->b:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_2d6

    check-cast v9, Ljava/util/ArrayList;

    check-cast v8, Lvg/a1;

    check-cast v0, Ljava/io/Reader;

    sget-object v2, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v2

    :try_start_20
    invoke-virtual {v2}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_23
    .catch Ljava/io/EOFException; {:try_start_20 .. :try_end_23} :catch_48
    .catchall {:try_start_20 .. :try_end_23} :catchall_59

    :try_start_23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Landroid/util/JsonReader;->beginArray()V

    :goto_2b
    invoke-virtual {v2}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_44

    new-instance v3, Lvg/a1$d;

    invoke-direct {v3}, Lvg/a1$d;-><init>()V

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lah/g;

    invoke-direct {v4, v3, v2, v8}, Lah/g;-><init>(Lvg/a1$d;Landroid/util/JsonReader;Lvg/a1;)V

    invoke-static {v2, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_44
    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    goto :goto_4c

    :catch_48
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_4c
    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_53
    .catchall {:try_start_23 .. :try_end_53} :catchall_59

    invoke-virtual {v2}, Landroid/util/JsonReader;->close()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_59
    move-exception v0

    move-object v3, v0

    :try_start_5b
    throw v3
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_61
    check-cast v9, Ljava/util/LinkedHashMap;

    check-cast v8, Lhh/n;

    check-cast v0, Ljava/io/Reader;

    sget-object v2, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v2

    :try_start_6d
    new-instance v0, Lag/i;

    invoke-direct {v0, v2, v9, v8, v6}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_77
    .catchall {:try_start_6d .. :try_end_77} :catchall_7d

    invoke-virtual {v2}, Landroid/util/JsonReader;->close()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_7d
    move-exception v0

    move-object v3, v0

    :try_start_7f
    throw v3
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_80

    :catchall_80
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_85
    check-cast v9, Lsh/a3;

    check-cast v8, Landroid/app/Activity;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_92

    goto :goto_f2

    :cond_92
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_b1

    iget-object v2, v9, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v2, :cond_9e

    move-object v2, v7

    :cond_9e
    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v9, Lsh/a3;->m:Landroid/view/View;

    if-nez v0, :cond_ac

    goto :goto_ad

    :cond_ac
    move-object v7, v0

    :goto_ad
    invoke-virtual {v7}, Landroid/view/View;->requestFocus()Z

    goto :goto_f2

    :cond_b1
    new-instance v10, Lsh/h;

    invoke-direct {v10, v7, v7, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_bc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ef

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    new-instance v2, Lkg/k1;

    invoke-direct {v2, v4, v9, v11}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xfffe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_bc

    :cond_ef
    invoke-virtual {v10, v8}, Lsh/h;->g(Landroid/app/Activity;)V

    :goto_f2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f5
    check-cast v9, Ljava/lang/String;

    check-cast v8, Loh/s2;

    check-cast v0, Ljava/lang/String;

    const-wide v4, 0x6ea300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0xad300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0xad700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v9, v0, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_11d

    move-object v0, v9

    goto :goto_123

    :cond_11d
    const-string v0, "http://"

    invoke-static {v0, v9}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_123
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v2, v8, Loh/s2;->V:Loh/s2$a;

    if-nez v2, :cond_134

    const-wide v4, 0x6ea600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v7

    :cond_134
    iget-object v2, v2, Loh/s2$a;->b:Landroid/widget/TextView;

    const-wide v4, 0x6ea800000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v8, Loh/s2;->V:Loh/s2$a;

    if-nez v2, :cond_153

    const-wide v4, 0x6eb000000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v7

    :cond_153
    iget-object v2, v2, Loh/s2$a;->d:Landroid/widget/TextView;

    const-wide v4, 0x6eb200000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v8, Loh/s2;->V:Loh/s2$a;

    if-nez v2, :cond_172

    const-wide v4, 0x6ebb00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_173

    :cond_172
    move-object v7, v2

    :goto_173
    iget-object v2, v7, Loh/s2$a;->f:Landroid/widget/TextView;

    const-wide v4, 0x6ebd00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_188
    check-cast v9, Lng/e;

    check-cast v8, Lpc/a;

    check-cast v0, Ljava/lang/String;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v9}, Lah/i0;->n(Ljava/lang/String;Lng/e;)V

    if-eqz v8, :cond_1a5

    invoke-interface {v8}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1a5
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1a8
    check-cast v9, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v8, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v2, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v10, 0x4b600000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    instance-of v2, v0, Lng/e;

    if-eqz v2, :cond_1be

    move-object v3, v0

    check-cast v3, Lng/e;

    goto :goto_1d2

    :cond_1be
    instance-of v3, v0, Lng/h;

    if-eqz v3, :cond_220

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    move-object v10, v0

    check-cast v10, Lng/h;

    iget-object v10, v10, Lng/h;->a:Ljava/lang/String;

    invoke-static {v3, v10}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    :goto_1d2
    iget-object v10, v9, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_1dd
    :goto_1dd
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1f3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v12}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v12

    if-eqz v12, :cond_1dd

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1dd

    :cond_1f3
    invoke-static {v9, v3, v11}, Lfh/i;->a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;

    move-result-object v3

    if-eqz v3, :cond_220

    if-eqz v2, :cond_207

    if-nez v8, :cond_201

    invoke-static {v9, v3, v7, v5}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    goto :goto_220

    :cond_201
    const/16 v0, 0xc

    invoke-static {v9, v8, v3, v7, v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V

    goto :goto_220

    :cond_207
    instance-of v2, v0, Lng/h;

    if-eqz v2, :cond_220

    if-nez v8, :cond_217

    check-cast v0, Lng/h;

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v0

    invoke-static {v9, v3, v0, v4}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    goto :goto_220

    :cond_217
    check-cast v0, Lng/h;

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v0

    invoke-static {v9, v8, v3, v0, v6}, Lstudio/scillarium/ottnavigator/StudioActivity;->A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V

    :cond_220
    :goto_220
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_223
    check-cast v9, Lah/r;

    check-cast v8, Landroid/util/JsonReader;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_2e6

    goto/16 :goto_2c0

    :sswitch_232
    const-string v2, "order"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23c

    goto/16 :goto_2c0

    :cond_23c
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v9, Lah/r;->e:Ljava/lang/Integer;

    goto/16 :goto_2d2

    :sswitch_248
    const-string v2, "type"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_252

    goto/16 :goto_2c0

    :cond_252
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lah/r;->b:Ljava/lang/String;

    goto/16 :goto_2d2

    :sswitch_25a
    const-string v2, "sort"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_263

    goto :goto_2c0

    :cond_263
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v9, Lah/r;->f:Ljava/lang/Integer;

    goto :goto_2d2

    :sswitch_26e
    const-string v2, "hide"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_277

    goto :goto_2c0

    :cond_277
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {v8}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, v9, Lah/r;->c:Ljava/lang/Boolean;

    goto :goto_2d2

    :sswitch_284
    const-string v2, "cnt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28d

    goto :goto_2c0

    :cond_28d
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v9, Lah/r;->d:Ljava/lang/Integer;

    goto :goto_2d2

    :sswitch_298
    const-string v2, "id"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a1

    goto :goto_2c0

    :cond_2a1
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lah/r;->a:Ljava/lang/String;

    goto :goto_2d2

    :sswitch_2a8
    const-string v2, "folder"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b1

    goto :goto_2c0

    :cond_2b1
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lah/r;->g:Ljava/lang/String;

    goto :goto_2d2

    :sswitch_2b8
    const-string v2, "restricted"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c6

    :goto_2c0
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_2d2

    :cond_2c6
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {v8}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, v9, Lah/r;->h:Ljava/lang/Boolean;

    :goto_2d2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_2d6
    .packed-switch 0x0
        :pswitch_223
        :pswitch_1a8
        :pswitch_188
        :pswitch_f5
        :pswitch_85
        :pswitch_61
    .end packed-switch

    :sswitch_data_2e6
    .sparse-switch
        -0x4d52f7a5 -> :sswitch_2b8
        -0x4ba2e392 -> :sswitch_2a8
        0xd1b -> :sswitch_298
        0x18169 -> :sswitch_284
        0x30dd42 -> :sswitch_26e
        0x35f59e -> :sswitch_25a
        0x368f3a -> :sswitch_248
        0x651874e -> :sswitch_232
    .end sparse-switch
.end method
