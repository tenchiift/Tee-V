###### Class ah.o (ah.o)
.class public final synthetic Lah/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/o;->a:I

    iput-object p1, p0, Lah/o;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Lah/o;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_186

    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    return-void

    :pswitch_f
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Ll6/l;

    iput-boolean v2, v0, Ll6/l;->B:Z

    invoke-virtual {v0}, Ll6/l;->B()V

    return-void

    :pswitch_19
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lfg/b;

    iget-object v0, v0, Lfg/b;->a:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void

    :pswitch_23
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/g;

    invoke-static {v0}, Lcom/applovin/impl/sdk/g;->a(Lcom/applovin/impl/sdk/g;)V

    return-void

    :pswitch_2b
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->p(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_33
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g5;

    invoke-static {v0}, Lcom/applovin/impl/g5;->b(Lcom/applovin/impl/g5;)V

    return-void

    :pswitch_3b
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_ba

    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "androidx.appcompat.app.AppLocalesMetadataHolderService"

    invoke-direct {v5, v0, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v6

    if-eq v6, v2, :cond_ba

    const-string v6, "locale"

    if-lt v3, v4, :cond_93

    sget-object v3, Landroidx/appcompat/app/k;->g:Lv/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lv/b$a;

    invoke-direct {v4, v3}, Lv/b$a;-><init>(Lv/b;)V

    :cond_64
    invoke-virtual {v4}, Lv/c;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-virtual {v4}, Lv/c;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/app/k;

    if-eqz v3, :cond_64

    invoke-virtual {v3}, Landroidx/appcompat/app/k;->e()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_64

    invoke-virtual {v3, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :cond_82
    if-eqz v1, :cond_98

    invoke-static {v1}, Landroidx/appcompat/app/k$b;->a(Ljava/lang/Object;)Landroid/os/LocaleList;

    move-result-object v1

    new-instance v3, Lp0/f;

    new-instance v4, Lp0/i;

    invoke-direct {v4, v1}, Lp0/i;-><init>(Ljava/lang/Object;)V

    invoke-direct {v3, v4}, Lp0/f;-><init>(Lp0/h;)V

    goto :goto_9a

    :cond_93
    sget-object v3, Landroidx/appcompat/app/k;->c:Lp0/f;

    if-eqz v3, :cond_98

    goto :goto_9a

    :cond_98
    sget-object v3, Lp0/f;->b:Lp0/f;

    :goto_9a
    iget-object v1, v3, Lp0/f;->a:Lp0/h;

    invoke-interface {v1}, Lp0/h;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-static {v0}, Lh0/f;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_b3

    invoke-static {v1}, Landroidx/appcompat/app/k$a;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/appcompat/app/k$b;->b(Ljava/lang/Object;Landroid/os/LocaleList;)V

    :cond_b3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v5, v2, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :cond_ba
    sput-boolean v2, Landroidx/appcompat/app/k;->f:Z

    return-void

    :pswitch_bd
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Lah/d5;

    iget-object v2, v0, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    sget-object v3, Ldc/u;->a:Ldc/u;

    sget-object v4, Lcg/l;->u:Lcg/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v4

    if-nez v4, :cond_d1

    goto :goto_113

    :cond_d1
    iget-object v4, v4, Lcg/w;->d:Lcg/r;

    check-cast v4, Lcg/s;

    if-eqz v4, :cond_113

    iget-object v4, v4, Lcg/s;->b:[B

    if-nez v4, :cond_dc

    goto :goto_113

    :cond_dc
    :try_start_dc
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_e6} :catch_100

    :try_start_e6
    invoke-static {v6}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v4
    :try_end_ea
    .catchall {:try_start_e6 .. :try_end_ea} :catchall_109

    :try_start_ea
    new-instance v7, Lag/m;

    invoke-direct {v7, v4}, Lag/m;-><init>(Loe/m;)V

    invoke-virtual {v7}, Lag/m;->b()Ljava/util/ArrayList;

    move-result-object v7

    if-eqz v7, :cond_f8

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_f8
    .catchall {:try_start_ea .. :try_end_f8} :catchall_102

    :cond_f8
    :try_start_f8
    invoke-virtual {v4}, Loe/m;->close()V
    :try_end_fb
    .catchall {:try_start_f8 .. :try_end_fb} :catchall_109

    :try_start_fb
    invoke-virtual {v6}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_fe} :catch_100

    move-object v3, v5

    goto :goto_113

    :catch_100
    move-exception v4

    goto :goto_110

    :catchall_102
    move-exception v5

    :try_start_103
    throw v5
    :try_end_104
    .catchall {:try_start_103 .. :try_end_104} :catchall_104

    :catchall_104
    move-exception v7

    :try_start_105
    invoke-static {v4, v5}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v7
    :try_end_109
    .catchall {:try_start_105 .. :try_end_109} :catchall_109

    :catchall_109
    move-exception v4

    :try_start_10a
    throw v4
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_10b

    :catchall_10b
    move-exception v5

    :try_start_10c
    invoke-static {v6, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_110} :catch_100

    :goto_110
    invoke-static {v4, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_113
    :goto_113
    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    sget-object v2, Ldc/w;->a:Ldc/w;

    sget-object v3, Lcg/l;->t:Lcg/l;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v3

    if-nez v3, :cond_126

    goto :goto_16b

    :cond_126
    iget-object v3, v3, Lcg/w;->d:Lcg/r;

    check-cast v3, Lcg/s;

    if-eqz v3, :cond_16b

    iget-object v3, v3, Lcg/s;->b:[B

    if-nez v3, :cond_131

    goto :goto_16b

    :cond_131
    :try_start_131
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_13b
    .catch Ljava/lang/Exception; {:try_start_131 .. :try_end_13b} :catch_158

    :try_start_13b
    invoke-static {v5}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v3
    :try_end_13f
    .catchall {:try_start_13b .. :try_end_13f} :catchall_161

    :try_start_13f
    new-instance v6, Lag/m;

    invoke-direct {v6, v3}, Lag/m;-><init>(Loe/m;)V

    invoke-virtual {v3}, Loe/m;->v()B

    invoke-virtual {v6}, Lag/m;->b()Ljava/util/ArrayList;

    move-result-object v6

    if-eqz v6, :cond_150

    invoke-interface {v4, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_150
    .catchall {:try_start_13f .. :try_end_150} :catchall_15a

    :cond_150
    :try_start_150
    invoke-virtual {v3}, Loe/m;->close()V
    :try_end_153
    .catchall {:try_start_150 .. :try_end_153} :catchall_161

    :try_start_153
    invoke-virtual {v5}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_156
    .catch Ljava/lang/Exception; {:try_start_153 .. :try_end_156} :catch_158

    move-object v2, v4

    goto :goto_16b

    :catch_158
    move-exception v3

    goto :goto_168

    :catchall_15a
    move-exception v4

    :try_start_15b
    throw v4
    :try_end_15c
    .catchall {:try_start_15b .. :try_end_15c} :catchall_15c

    :catchall_15c
    move-exception v6

    :try_start_15d
    invoke-static {v3, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_161
    .catchall {:try_start_15d .. :try_end_161} :catchall_161

    :catchall_161
    move-exception v3

    :try_start_162
    throw v3
    :try_end_163
    .catchall {:try_start_162 .. :try_end_163} :catchall_163

    :catchall_163
    move-exception v4

    :try_start_164
    invoke-static {v5, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_168
    .catch Ljava/lang/Exception; {:try_start_164 .. :try_end_168} :catch_158

    :goto_168
    invoke-static {v3, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_16b
    :goto_16b
    iput-object v2, v0, Lah/d5;->g:Ljava/util/Set;

    return-void

    :pswitch_16e
    iget-object v0, p0, Lah/o;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    :try_start_172
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    iget-boolean v1, v1, Lstudio/scillarium/ottnavigator/b;->c:Z

    if-eqz v1, :cond_17d

    goto :goto_185

    :cond_17d
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_180
    .catch Ljava/lang/InterruptedException; {:try_start_172 .. :try_end_180} :catch_185
    .catch Ljava/lang/Exception; {:try_start_172 .. :try_end_180} :catch_181

    goto :goto_185

    :catch_181
    move-exception v0

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    :catch_185
    :goto_185
    return-void

    :pswitch_data_186
    .packed-switch 0x0
        :pswitch_16e
        :pswitch_bd
        :pswitch_3b
        :pswitch_33
        :pswitch_2b
        :pswitch_23
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method
