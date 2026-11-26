###### Class ah.u3 (ah.u3)
.class public final synthetic Lah/u3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/u3;->a:I

    iput-object p1, p0, Lah/u3;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/u3;->a:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v5, p0, Lah/u3;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_1f6

    check-cast v5, Lz2/o;

    iget-object v0, v5, Lz2/o;->a:Lz2/r;

    iget-object v2, v5, Lz2/o;->b:Lh3/l;

    new-instance v5, Lz2/m;

    invoke-virtual {v0}, Lz2/r;->h()Lvd/g;

    move-result-object v0

    invoke-direct {v5, v0}, Lz2/m;-><init>(Lvd/g;)V

    new-instance v0, Lvd/c0;

    invoke-direct {v0, v5}, Lvd/c0;-><init>(Lvd/i0;)V

    :try_start_1f
    invoke-interface {v0}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Movie;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Movie;

    move-result-object v5
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_9a

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    if-eqz v5, :cond_92

    invoke-virtual {v5}, Landroid/graphics/Movie;->width()I

    move-result v0

    if-lez v0, :cond_92

    invoke-virtual {v5}, Landroid/graphics/Movie;->height()I

    move-result v0

    if-lez v0, :cond_92

    new-instance v0, Lb3/b;

    invoke-virtual {v5}, Landroid/graphics/Movie;->isOpaque()Z

    move-result v6

    if-eqz v6, :cond_47

    iget-boolean v6, v2, Lh3/l;->g:Z

    if-eqz v6, :cond_47

    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_54

    :cond_47
    iget-object v6, v2, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    invoke-static {v6}, Lm3/c;->a(Landroid/graphics/Bitmap$Config;)Z

    move-result v6

    if-eqz v6, :cond_52

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_54

    :cond_52
    iget-object v6, v2, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    :goto_54
    iget-object v7, v2, Lh3/l;->e:Li3/f;

    iget-object v2, v2, Lh3/l;->l:Lh3/m;

    invoke-direct {v0, v5, v6, v7}, Lb3/b;-><init>(Landroid/graphics/Movie;Landroid/graphics/Bitmap$Config;Li3/f;)V

    iget-object v5, v2, Lh3/m;->a:Ljava/util/Map;

    iget-object v2, v2, Lh3/m;->a:Ljava/util/Map;

    const-string v6, "coil#repeat_count"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh3/m$b;

    iput v1, v0, Lb3/b;->q:I

    const-string v1, "coil#animation_start_callback"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/m$b;

    const-string v1, "coil#animation_end_callback"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/m$b;

    const-string v1, "coil#animated_transformation"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/m$b;

    iput-object v3, v0, Lb3/b;->r:Landroid/graphics/Picture;

    sget-object v1, Lk3/a;->a:Lk3/a;

    iput-object v1, v0, Lb3/b;->s:Lk3/a;

    iput-boolean v4, v0, Lb3/b;->t:Z

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    new-instance v1, Lz2/e;

    invoke-direct {v1, v0, v4}, Lz2/e;-><init>(Landroid/graphics/drawable/Drawable;Z)V

    return-object v1

    :cond_92
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Failed to decode GIF."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_9a
    move-exception v1

    :try_start_9b
    throw v1
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9c

    :catchall_9c
    move-exception v2

    invoke-static {v0, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :pswitch_a1
    check-cast v5, Lkotlin/jvm/internal/a0;

    iget-object v0, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_a8

    goto :goto_a9

    :cond_a8
    const/4 v2, 0x0

    :goto_a9
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_ae
    check-cast v5, Lsh/p3;

    iget-object v0, v5, Lsh/p3;->f:Lpc/a;

    if-eqz v0, :cond_b7

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_b7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ba
    check-cast v5, Lnh/u;

    invoke-static {v5, v4}, Lvh/h0;->c(Lnh/u;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c2
    check-cast v5, Log/a0$a;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-virtual {v1, v5}, Lah/i0;->o(Log/a0$a;)V

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lah/l4;

    invoke-direct {v2, v4, v1, v5}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_de
    check-cast v5, Lqh/a;

    iget-object v0, v5, Lqh/a;->c:Lmg/s;

    sget-object v1, Log/a0;->a:Log/a0;

    const-wide v1, 0x792b00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f9
    check-cast v5, Loh/k4;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v2}, Lah/d5;->f(Z)Lah/d5$a;

    move-result-object v0

    new-instance v1, Lkotlin/jvm/internal/y;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lsh/b3;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130497

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljh/z;

    const/4 v6, 0x4

    invoke-direct {v4, v0, v1, v5, v6}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-direct {v2, v3, v4}, Lsh/b3;-><init>(Ljava/lang/String;Lpc/a;)V

    iget-object v0, v5, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v2, v0}, Lsh/b3;->a(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12f
    check-cast v5, Lah/b0;

    const-string v0, "year"

    invoke-virtual {v5, v0}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_139
    check-cast v5, Loh/d4;

    iget-boolean v0, v5, Loh/d4;->m0:Z

    if-eqz v0, :cond_140

    goto :goto_146

    :cond_140
    sget-object v0, Lkg/g3;->z4:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v4

    :goto_146
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_14b
    check-cast v5, Lnh/u$b;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    iget-object v2, v5, Lnh/u$b;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;-><init>(Landroid/content/Context;)V

    iget-object v2, v5, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    return-object v0

    :pswitch_167
    check-cast v5, Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Loh/h3;

    invoke-direct {v0}, Loh/h3;-><init>()V

    invoke-virtual {v0, v5}, Loh/h3;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_174
    check-cast v5, Lstudio/scillarium/ottnavigator/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v5}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_187
    check-cast v5, Lstudio/scillarium/ottnavigator/b;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/b;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a2

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->a()V

    :cond_1a2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1a5
    check-cast v5, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    sget-object v0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d:[Ljava/lang/String;

    const-string v0, "content://"

    :try_start_1ab
    invoke-virtual {v5}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1dc

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz v1, :cond_1dc

    iget-object v2, v5, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/search_suggest_query"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1d7
    .catch Ljava/lang/Exception; {:try_start_1ab .. :try_end_1d7} :catch_1d8

    goto :goto_1dc

    :catch_1d8
    move-exception v0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1dc
    :goto_1dc
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1df
    check-cast v5, Ljava/lang/String;

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v0

    if-eqz v0, :cond_1ea

    invoke-virtual {v0, v5, v3, v3}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_1ea
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1ed
    check-cast v5, Lpc/a;

    invoke-interface {v5}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_1f6
    .packed-switch 0x0
        :pswitch_1ed
        :pswitch_1df
        :pswitch_1a5
        :pswitch_187
        :pswitch_174
        :pswitch_167
        :pswitch_14b
        :pswitch_139
        :pswitch_12f
        :pswitch_f9
        :pswitch_de
        :pswitch_c2
        :pswitch_ba
        :pswitch_ae
        :pswitch_a1
    .end packed-switch
.end method
