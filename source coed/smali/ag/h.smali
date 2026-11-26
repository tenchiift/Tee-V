###### Class ag.h (ag.h)
.class public final synthetic Lag/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lag/h;->a:I

    iput-object p2, p0, Lag/h;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/h;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lag/h;->a:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, Lag/h;->c:Ljava/lang/Object;

    iget-object v6, p0, Lag/h;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_1b6

    check-cast v6, Ljava/lang/String;

    check-cast v5, Lvh/r0;

    iget-object v0, v5, Lvh/r0;->b:Log/a0$a;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v7, 0x7f13004d

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v7, 0x9de00000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v6, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v6, v0, Log/a0$a;->m:Lag/z;

    const-wide v7, 0x9ed00000000L

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4d

    :cond_3f
    iget-object v7, v0, Log/a0$a;->m:Lag/z;

    const-wide v10, 0x9f100000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4d
    invoke-static {v2}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v5}, Lvh/r0;->e()V

    if-nez v1, :cond_95

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v5, 0x33

    invoke-static {v1, v2, v4, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6d
    :goto_6d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_84

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/e;

    iget v6, v6, Lng/e;->m:I

    iget v7, v0, Log/a0$a;->a:I

    if-ne v6, v7, :cond_6d

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    :cond_84
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_88
    if-ge v4, v0, :cond_95

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    check-cast v1, Lng/e;

    iput-boolean v3, v1, Lng/e;->k:Z

    goto :goto_88

    :cond_95
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_98
    move-object v2, v6

    check-cast v2, Landroid/app/Activity;

    move-object v4, v5

    check-cast v4, Lpc/a;

    new-instance v1, Lsh/r2;

    const/4 v5, 0x0

    const/16 v6, 0x5e

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_aa
    check-cast v6, Lsh/q1;

    check-cast v5, Lpc/a;

    invoke-virtual {v6, v5}, Lsh/q1;->D(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b4
    check-cast v6, Loh/p1;

    check-cast v5, Ljh/j;

    invoke-virtual {v6, v5, v4}, Loh/p1;->W(Ljh/j;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_be
    check-cast v6, Lng/c;

    check-cast v5, Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    iget-object v1, v6, Lng/c;->c:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Lcg/z;

    sget-object v6, Lkg/f3;->f:Lcg/z;

    aput-object v6, v2, v4

    sget-object v4, Lkg/f3;->g:Lcg/z;

    aput-object v4, v2, v3

    sget-object v3, Lkg/f3;->h:Lcg/z;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v1, v2}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e3
    check-cast v6, Lnh/a0$a;

    check-cast v5, Lnh/y;

    invoke-static {v6, v5}, Lnh/a0;->a(Lnh/a0$a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ed
    check-cast v6, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v5, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v6, v5, v4}, Lstudio/scillarium/ottnavigator/StudioActivity;->s(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f9
    check-cast v6, Lsh/x;

    check-cast v5, Lstudio/scillarium/ottnavigator/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-boolean v3, v0, Lah/i0;->g:Z

    if-nez v3, :cond_10d

    sget-object v0, Ldc/u;->a:Ldc/u;

    goto :goto_154

    :cond_10d
    const/16 v3, 0x3b

    invoke-static {v0, v2, v4, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11e
    :goto_11e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lng/e;

    const-string v8, "type"

    invoke-virtual {v7, v8}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "radio"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13a

    goto :goto_146

    :cond_13a
    iget-object v7, v7, Lng/e;->f:Lng/c;

    if-eqz v7, :cond_141

    iget-object v7, v7, Lng/c;->a:Log/i;

    goto :goto_142

    :cond_141
    move-object v7, v2

    :goto_142
    sget-object v8, Log/i;->p:Log/i;

    if-ne v7, v8, :cond_11e

    :goto_146
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11e

    :cond_14a
    invoke-static {v3, v2}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    :goto_154
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lstudio/scillarium/ottnavigator/c$i;

    invoke-direct {v3, v6, v0, v5}, Lstudio/scillarium/ottnavigator/c$i;-><init>(Lsh/x;Ljava/util/List;Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_175

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_180

    :cond_175
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_180
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_183
    check-cast v6, Landroid/util/JsonReader;

    check-cast v5, Lorg/json/JSONArray;

    invoke-virtual {v6}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_18e

    goto :goto_196

    :cond_18e
    sget-object v1, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v1, v1, v0

    :goto_196
    const/4 v0, 0x4

    if-ne v1, v0, :cond_1ad

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lag/j;

    invoke-direct {v1, v4, v6, v0}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_1b5

    :cond_1ad
    invoke-virtual {v6}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    :goto_1b5
    return-object v0

    :pswitch_data_1b6
    .packed-switch 0x0
        :pswitch_183
        :pswitch_f9
        :pswitch_ed
        :pswitch_e3
        :pswitch_be
        :pswitch_b4
        :pswitch_aa
        :pswitch_98
    .end packed-switch
.end method
