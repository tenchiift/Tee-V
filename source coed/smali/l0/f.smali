###### Class l0.f (l0.f)
.class public final Ll0/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ll0/m;

.field public static final b:Lv/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/f<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field public static c:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "TypefaceCompat static init"

    invoke-static {v0}, Lc2/a;->a(Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_13

    new-instance v0, Ll0/l;

    invoke-direct {v0}, Ll0/m;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    goto :goto_57

    :cond_13
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1f

    new-instance v0, Ll0/k;

    invoke-direct {v0}, Ll0/m;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    goto :goto_57

    :cond_1f
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2b

    new-instance v0, Ll0/j;

    invoke-direct {v0}, Ll0/i;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    goto :goto_57

    :cond_2b
    const/16 v1, 0x1a

    if-lt v0, v1, :cond_37

    new-instance v0, Ll0/i;

    invoke-direct {v0}, Ll0/i;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    goto :goto_57

    :cond_37
    const/16 v1, 0x18

    if-lt v0, v1, :cond_50

    sget-object v0, Ll0/h;->c:Ljava/lang/reflect/Method;

    if-nez v0, :cond_46

    const-string v1, "TypefaceCompatApi24Impl"

    const-string v2, "Unable to collect necessary private methods.Fallback to legacy implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_46
    if-eqz v0, :cond_50

    new-instance v0, Ll0/h;

    invoke-direct {v0}, Ll0/m;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    goto :goto_57

    :cond_50
    new-instance v0, Ll0/g;

    invoke-direct {v0}, Ll0/m;-><init>()V

    sput-object v0, Ll0/f;->a:Ll0/m;

    :goto_57
    new-instance v0, Lv/f;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lv/f;-><init>(I)V

    sput-object v0, Ll0/f;->b:Lv/f;

    const/4 v0, 0x0

    sput-object v0, Ll0/f;->c:Landroid/graphics/Paint;

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lk0/f$a;Landroid/content/res/Resources;ILjava/lang/String;IILk0/h$d;Z)Landroid/graphics/Typeface;
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    move-object/from16 v3, p7

    instance-of v4, v1, Lk0/f$d;

    const/4 v5, 0x2

    const/4 v6, -0x3

    if-eqz v4, :cond_24e

    check-cast v1, Lk0/f$d;

    const-string v4, "TypefaceCompat"

    iget-object v7, v1, Lk0/f$d;->d:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v8, :cond_25

    invoke-static {v7}, Ll0/f;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v7

    if-eqz v7, :cond_25

    goto/16 :goto_ea

    :cond_25
    iget-object v7, v1, Lk0/f$d;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ne v8, v10, :cond_3b

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lq0/c;

    iget-object v4, v4, Lq0/c;->e:Ljava/lang/String;

    invoke-static {v4}, Ll0/f;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v7

    goto/16 :goto_ea

    :cond_3b
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1f

    if-ge v8, v12, :cond_44

    :goto_41
    move-object v7, v9

    goto/16 :goto_ea

    :cond_44
    const/4 v8, 0x0

    :goto_45
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v8, v12, :cond_5d

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lq0/c;

    iget-object v12, v12, Lq0/c;->e:Ljava/lang/String;

    invoke-static {v12}, Ll0/f;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v12

    if-nez v12, :cond_5a

    goto :goto_41

    :cond_5a
    add-int/lit8 v8, v8, 0x1

    goto :goto_45

    :cond_5d
    move-object v12, v9

    const/4 v8, 0x0

    :goto_5f
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v8, v13, :cond_e6

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lq0/c;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v14

    sub-int/2addr v14, v10

    if-ne v8, v14, :cond_80

    iget-object v14, v13, Lq0/c;->f:Ljava/lang/String;

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_80

    iget-object v4, v13, Lq0/c;->e:Ljava/lang/String;

    invoke-virtual {v12, v4}, Landroid/graphics/Typeface$CustomFallbackBuilder;->setSystemFallback(Ljava/lang/String;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    goto :goto_e6

    :cond_80
    iget-object v14, v13, Lq0/c;->e:Ljava/lang/String;

    iget-object v15, v13, Lq0/c;->f:Ljava/lang/String;

    invoke-static {v14}, Ll0/f;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-static {v14}, Ll0/f;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    move-result-object v14

    if-nez v14, :cond_a7

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Unable identify the primary font for "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v13, Lq0/c;->e:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ". Falling back to provider font."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_41

    :cond_a7
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_ce

    :try_start_ad
    new-instance v13, Landroid/graphics/fonts/FontFamily$Builder;

    new-instance v13, Landroid/graphics/fonts/Font$Builder;

    invoke-static {v14}, Ll0/e;->a(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/Font$Builder;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    move-result-object v13

    invoke-virtual {v13}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object v13

    new-instance v14, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v14, v13}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v14}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v13
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_c6} :catch_c7

    goto :goto_d7

    :catch_c7
    const-string v7, "Failed to clone Font instance. Fall back to provider font."

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_41

    :cond_ce
    new-instance v13, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v13, v14}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v13}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v13

    :goto_d7
    if-nez v12, :cond_df

    new-instance v12, Landroid/graphics/Typeface$CustomFallbackBuilder;

    invoke-direct {v12, v13}, Landroid/graphics/Typeface$CustomFallbackBuilder;-><init>(Landroid/graphics/fonts/FontFamily;)V

    goto :goto_e2

    :cond_df
    invoke-virtual {v12, v13}, Landroid/graphics/Typeface$CustomFallbackBuilder;->addCustomFallback(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    :goto_e2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5f

    :cond_e6
    :goto_e6
    invoke-virtual {v12}, Landroid/graphics/Typeface$CustomFallbackBuilder;->build()Landroid/graphics/Typeface;

    move-result-object v7

    :goto_ea
    if-eqz v7, :cond_109

    if-eqz v3, :cond_ff

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/applovin/impl/mediation/ads/f;

    invoke-direct {v1, v5, v3, v7}, Lcom/applovin/impl/mediation/ads/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_ff
    sget-object v0, Ll0/f;->b:Lv/f;

    invoke-static/range {p2 .. p6}, Ll0/f;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v7}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v7

    :cond_109
    if-eqz p8, :cond_113

    iget v4, v1, Lk0/f$d;->c:I

    if-nez v4, :cond_111

    :goto_10f
    const/4 v4, 0x1

    goto :goto_116

    :cond_111
    const/4 v4, 0x0

    goto :goto_116

    :cond_113
    if-nez v3, :cond_111

    goto :goto_10f

    :goto_116
    const/4 v5, -0x1

    if-eqz p8, :cond_11c

    iget v7, v1, Lk0/f$d;->b:I

    goto :goto_11d

    :cond_11c
    const/4 v7, -0x1

    :goto_11d
    new-instance v8, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v12

    invoke-direct {v8, v12}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v12, Ll0/f$a;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v3, v12, Ll0/f$a;->a:Lk0/h$d;

    iget-object v1, v1, Lk0/f$d;->a:Ljava/util/ArrayList;

    new-instance v3, Lq0/a;

    new-instance v13, Lq0/l;

    invoke-direct {v13, v8}, Lq0/l;-><init>(Landroid/os/Handler;)V

    invoke-direct {v3, v12, v13}, Lq0/a;-><init>(Ll0/f$a;Lq0/l;)V

    if-eqz v4, :cond_1dd

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-gt v4, v10, :cond_1d5

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq0/c;

    sget-object v4, Lq0/h;->a:Lv/f;

    new-array v4, v10, [Ljava/lang/Object;

    aput-object v1, v4, v11

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v4, v4, v11

    invoke-static {v4}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v8}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {v2, v4}, Lq0/h;->a(ILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    sget-object v8, Lq0/h;->a:Lv/f;

    invoke-virtual {v8, v4}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Typeface;

    if-eqz v8, :cond_177

    new-instance v0, Lha/d0;

    invoke-direct {v0, v10, v12, v8}, Lha/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v13, v0}, Lq0/l;->execute(Ljava/lang/Runnable;)V

    move-object v9, v8

    goto/16 :goto_249

    :cond_177
    if-ne v7, v5, :cond_199

    new-array v5, v10, [Ljava/lang/Object;

    aput-object v1, v5, v11

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v10}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v5, v5, v11

    invoke-static {v5}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v2, v1, v4}, Lq0/h;->b(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)Lq0/h$a;

    move-result-object v0

    invoke-virtual {v3, v0}, Lq0/a;->a(Lq0/h$a;)V

    iget-object v9, v0, Lq0/h$a;->a:Landroid/graphics/Typeface;

    goto/16 :goto_249

    :cond_199
    new-instance v5, Lq0/d;

    invoke-direct {v5, v4, v0, v1, v2}, Lq0/d;-><init>(Ljava/lang/String;Landroid/content/Context;Lq0/c;I)V

    :try_start_19e
    sget-object v0, Lq0/h;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-interface {v0, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0
    :try_end_1a4
    .catch Ljava/lang/InterruptedException; {:try_start_19e .. :try_end_1a4} :catch_1c7

    int-to-long v4, v7

    :try_start_1a5
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v4, v5, v1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1ab
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1a5 .. :try_end_1ab} :catch_1b6
    .catch Ljava/lang/InterruptedException; {:try_start_1a5 .. :try_end_1ab} :catch_1b4
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1a5 .. :try_end_1ab} :catch_1b8

    :try_start_1ab
    check-cast v0, Lq0/h$a;

    invoke-virtual {v3, v0}, Lq0/a;->a(Lq0/h$a;)V

    iget-object v9, v0, Lq0/h$a;->a:Landroid/graphics/Typeface;

    goto/16 :goto_249

    :catch_1b4
    move-exception v0

    goto :goto_1c0

    :catch_1b6
    move-exception v0

    goto :goto_1c1

    :catch_1b8
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v1, "timeout"

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_1c0
    throw v0

    :goto_1c1
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1c7
    .catch Ljava/lang/InterruptedException; {:try_start_1ab .. :try_end_1c7} :catch_1c7

    :catch_1c7
    iget-object v0, v3, Lq0/a;->b:Lq0/l;

    iget-object v1, v3, Lq0/a;->a:Ll0/f$a;

    new-instance v3, Lcom/google/android/gms/common/api/internal/x;

    invoke-direct {v3, v6, v10, v1}, Lcom/google/android/gms/common/api/internal/x;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, v3}, Lq0/l;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_249

    :cond_1d5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Fallbacks with blocking fetches are not supported for performance reasons"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1dd
    invoke-static {v2, v1}, Lq0/h;->a(ILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lq0/h;->a:Lv/f;

    invoke-virtual {v5, v4}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Typeface;

    if-eqz v5, :cond_1f5

    new-instance v0, Lha/d0;

    invoke-direct {v0, v10, v12, v5}, Lha/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v13, v0}, Lq0/l;->execute(Ljava/lang/Runnable;)V

    move-object v9, v5

    goto :goto_249

    :cond_1f5
    new-instance v5, Lq0/e;

    invoke-direct {v5, v3}, Lq0/e;-><init>(Lq0/a;)V

    sget-object v7, Lq0/h;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_1fd
    sget-object v3, Lq0/h;->d:Lv/g;

    invoke-virtual {v3, v4}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    if-eqz v6, :cond_20e

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v7

    goto :goto_249

    :catchall_20c
    move-exception v0

    goto :goto_24c

    :cond_20e
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v4, v6}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v7
    :try_end_21a
    .catchall {:try_start_1fd .. :try_end_21a} :catchall_20c

    new-instance v3, Lq0/f;

    invoke-direct {v3, v4, v0, v1, v2}, Lq0/f;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;I)V

    sget-object v0, Lq0/h;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lq0/g;

    invoke-direct {v1, v4}, Lq0/g;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    if-nez v4, :cond_236

    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_23b

    :cond_236
    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    :goto_23b
    new-instance v5, Lq0/m;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v3, v5, Lq0/m;->a:Lq0/f;

    iput-object v1, v5, Lq0/m;->b:Lq0/g;

    iput-object v4, v5, Lq0/m;->c:Landroid/os/Handler;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :goto_249
    move-object/from16 v7, p2

    goto :goto_271

    :goto_24c
    :try_start_24c
    monitor-exit v7
    :try_end_24d
    .catchall {:try_start_24c .. :try_end_24d} :catchall_20c

    throw v0

    :cond_24e
    sget-object v4, Ll0/f;->a:Ll0/m;

    check-cast v1, Lk0/f$b;

    move-object/from16 v7, p2

    invoke-virtual {v4, v0, v1, v7, v2}, Ll0/m;->a(Landroid/content/Context;Lk0/f$b;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    move-result-object v9

    if-eqz v3, :cond_271

    if-eqz v9, :cond_26e

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/applovin/impl/mediation/ads/f;

    invoke-direct {v1, v5, v3, v9}, Lcom/applovin/impl/mediation/ads/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_271

    :cond_26e
    invoke-virtual {v3, v6}, Lk0/h$d;->a(I)V

    :cond_271
    :goto_271
    if-eqz v9, :cond_27c

    sget-object v0, Ll0/f;->b:Lv/f;

    invoke-static/range {p2 .. p6}, Ll0/f;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v9}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27c
    return-object v9
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1e

    :cond_a
    const/4 v1, 0x0

    invoke-static {p0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz p0, :cond_1e

    invoke-virtual {p0, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    return-object p0

    :cond_1e
    :goto_1e
    return-object v0
.end method

.method public static d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;
    .registers 11

    sget-object v0, Ll0/f;->c:Landroid/graphics/Paint;

    if-nez v0, :cond_b

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ll0/f;->c:Landroid/graphics/Paint;

    :cond_b
    sget-object v0, Ll0/f;->c:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v0, Ll0/f;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v8, 0x0

    sget-object v9, Ll0/f;->c:Landroid/graphics/Paint;

    const-string v1, " "

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Landroid/graphics/text/TextRunShaper;->shapeTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)Landroid/graphics/text/PositionedGlyphs;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    move-result v0

    if-nez v0, :cond_2e

    const/4 p0, 0x0

    return-object p0

    :cond_2e
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object p0

    return-object p0
.end method

###### Class l0.f.a (l0.f$a)
.class public final Ll0/f$a;
.super La4/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Lk0/h$d;
