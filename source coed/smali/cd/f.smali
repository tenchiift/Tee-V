###### Class cd.f (cd.f)
.class public final Lcd/f;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final b(Ltf/d;Ljava/util/List;)V
    .registers 3

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lag/h0;->D(Ljava/lang/Iterable;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "session_states"

    invoke-virtual {p0, p1, v0}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static final c(Lcd/k0;)Lbg/g;
    .registers 3

    new-instance v0, Lbg/g;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lbg/g;-><init>(Lcd/k0;Lzc/z1;)V

    return-object v0
.end method

.method public static final d(Landroid/view/View;)V
    .registers 4

    new-instance v0, Lt0/n0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lt0/n0;-><init>(Landroid/view/View;Lgc/d;)V

    invoke-static {v0}, Lag/w;->i(Lpc/p;)Lwc/i;

    move-result-object p0

    :cond_a
    invoke-virtual {p0}, Lwc/i;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, Lwc/i;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const v1, 0x7f0a0ead

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly0/b;

    if-nez v2, :cond_29

    new-instance v2, Ly0/b;

    invoke-direct {v2}, Ly0/b;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_29
    iget-object v0, v2, Ly0/b;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/l;->H(Ljava/util/List;)I

    move-result v1

    :goto_2f
    const/4 v2, -0x1

    if-ge v2, v1, :cond_a

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly0/a;

    invoke-interface {v2}, Ly0/a;->a()V

    add-int/lit8 v1, v1, -0x1

    goto :goto_2f

    :cond_3e
    return-void
.end method

.method public static final e(Lcd/d;Lcd/e;Lic/c;)Ljava/io/Serializable;
    .registers 7

    instance-of v0, p2, Lcd/m;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/m;

    iget v1, v0, Lcd/m;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/m;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/m;

    invoke-direct {v0, p2}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/m;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/m;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p0, v0, Lcd/m;->a:Lkotlin/jvm/internal/a0;

    :try_start_23
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_4b

    :catchall_27
    move-exception p1

    goto :goto_4f

    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/a0;

    invoke-direct {p2}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_39
    new-instance v1, Lcd/n;

    invoke-direct {v1, p1, p2}, Lcd/n;-><init>(Lcd/e;Lkotlin/jvm/internal/a0;)V

    iput-object p2, v0, Lcd/m;->a:Lkotlin/jvm/internal/a0;

    iput v2, v0, Lcd/m;->c:I

    invoke-interface {p0, v1, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p0
    :try_end_46
    .catchall {:try_start_39 .. :try_end_46} :catchall_4d

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_4b

    return-object p1

    :cond_4b
    :goto_4b
    const/4 p0, 0x0

    return-object p0

    :catchall_4d
    move-exception p1

    move-object p0, p2

    :goto_4f
    iget-object p0, p0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Throwable;

    if-eqz p0, :cond_5b

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7d

    :cond_5b
    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object p2

    sget-object v0, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p2, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p2

    check-cast p2, Lzc/j1;

    if-eqz p2, :cond_7e

    invoke-interface {p2}, Lzc/j1;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_70

    goto :goto_7e

    :cond_70
    invoke-interface {p2}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p2

    if-eqz p2, :cond_7e

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7d

    goto :goto_7e

    :cond_7d
    throw p1

    :cond_7e
    :goto_7e
    if-nez p0, :cond_81

    return-object p1

    :cond_81
    instance-of p2, p1, Ljava/util/concurrent/CancellationException;

    if-eqz p2, :cond_89

    invoke-static {p0, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw p0

    :cond_89
    invoke-static {p1, p0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static f(Ljava/lang/String;Z)V
    .registers 2

    if-eqz p1, :cond_3

    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static g(I)V
    .registers 1

    if-ltz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static h(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final i(Lvd/l;Lvd/z;)V
    .registers 5

    :try_start_0
    invoke-virtual {p0, p1}, Lvd/l;->f(Lvd/z;)Ljava/util/List;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_4} :catch_2f

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvd/z;

    :try_start_15
    invoke-virtual {p0, v1}, Lvd/l;->g(Lvd/z;)Lvd/k;

    move-result-object v2

    iget-boolean v2, v2, Lvd/k;->b:Z

    if-eqz v2, :cond_23

    invoke-static {p0, v1}, Lcd/f;->i(Lvd/l;Lvd/z;)V

    goto :goto_23

    :catch_21
    move-exception v1

    goto :goto_27

    :cond_23
    :goto_23
    invoke-virtual {p0, v1}, Lvd/l;->d(Lvd/z;)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_26} :catch_21

    goto :goto_9

    :goto_27
    if-nez v0, :cond_9

    move-object v0, v1

    goto :goto_9

    :cond_2b
    if-nez v0, :cond_2e

    return-void

    :cond_2e
    throw v0

    :catch_2f
    return-void
.end method

.method public static j(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ne p0, p1, :cond_7

    goto :goto_31

    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_f

    goto :goto_30

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_31

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v3, v4, :cond_1d

    goto :goto_2d

    :cond_1d
    or-int/lit8 v3, v3, 0x20

    add-int/lit8 v3, v3, -0x61

    int-to-char v3, v3

    const/16 v5, 0x1a

    if-ge v3, v5, :cond_30

    or-int/lit8 v4, v4, 0x20

    add-int/lit8 v4, v4, -0x61

    int-to-char v4, v4

    if-ne v3, v4, :cond_30

    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_30
    :goto_30
    return v2

    :cond_31
    :goto_31
    const/4 p0, 0x1

    return p0
.end method

.method public static final k(Lcd/d;Lgc/d;)Ljava/lang/Object;
    .registers 6

    instance-of v0, p1, Lcd/v;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcd/v;

    iget v1, v0, Lcd/v;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/v;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/v;

    invoke-direct {v0, p1}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p1, v0, Lcd/v;->c:Ljava/lang/Object;

    iget v1, v0, Lcd/v;->d:I

    sget-object v2, Ldd/m;->a:Led/z;

    const/4 v3, 0x1

    if-eqz v1, :cond_35

    if-ne v1, v3, :cond_2d

    iget-object p0, v0, Lcd/v;->b:Lcd/t;

    iget-object v0, v0, Lcd/v;->a:Lkotlin/jvm/internal/a0;

    :try_start_27
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_2a
    .catch Ldd/a; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_5d

    :catch_2b
    move-exception p1

    goto :goto_59

    :cond_2d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_35
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/a0;

    invoke-direct {p1}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object v2, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v1, Lcd/t;

    invoke-direct {v1, p1}, Lcd/t;-><init>(Lkotlin/jvm/internal/a0;)V

    :try_start_44
    iput-object p1, v0, Lcd/v;->a:Lkotlin/jvm/internal/a0;

    iput-object v1, v0, Lcd/v;->b:Lcd/t;

    iput v3, v0, Lcd/v;->d:I

    invoke-interface {p0, v1, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4e
    .catch Ldd/a; {:try_start_44 .. :try_end_4e} :catch_55

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p0, v0, :cond_53

    return-object v0

    :cond_53
    move-object v0, p1

    goto :goto_5d

    :catch_55
    move-exception p0

    move-object v0, p1

    move-object p1, p0

    move-object p0, v1

    :goto_59
    iget-object v1, p1, Ldd/a;->a:Ljava/lang/Object;

    if-ne v1, p0, :cond_6a

    :goto_5d
    iget-object p0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eq p0, v2, :cond_62

    return-object p0

    :cond_62
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "Expected at least one element"

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6a
    throw p1
.end method

.method public static final l(Lcd/d;Lpc/p;Lic/c;)Ljava/lang/Object;
    .registers 8

    instance-of v0, p2, Lcd/w;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/w;

    iget v1, v0, Lcd/w;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/w;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/w;

    invoke-direct {v0, p2}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/w;->d:Ljava/lang/Object;

    iget v1, v0, Lcd/w;->e:I

    sget-object v2, Ldd/m;->a:Led/z;

    const/4 v3, 0x1

    if-eqz v1, :cond_39

    if-ne v1, v3, :cond_31

    iget-object p0, v0, Lcd/w;->c:Lcd/u;

    iget-object p1, v0, Lcd/w;->b:Lkotlin/jvm/internal/a0;

    iget-object v0, v0, Lcd/w;->a:Lic/i;

    check-cast v0, Lpc/p;

    :try_start_2b
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_2e
    .catch Ldd/a; {:try_start_2b .. :try_end_2e} :catch_2f

    goto :goto_68

    :catch_2f
    move-exception p2

    goto :goto_64

    :cond_31
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_39
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/a0;

    invoke-direct {p2}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object v2, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v1, Lcd/u;

    invoke-direct {v1, p1, p2}, Lcd/u;-><init>(Lpc/p;Lkotlin/jvm/internal/a0;)V

    :try_start_48
    move-object v4, p1

    check-cast v4, Lic/i;

    iput-object v4, v0, Lcd/w;->a:Lic/i;

    iput-object p2, v0, Lcd/w;->b:Lkotlin/jvm/internal/a0;

    iput-object v1, v0, Lcd/w;->c:Lcd/u;

    iput v3, v0, Lcd/w;->e:I

    invoke-interface {p0, v1, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p0
    :try_end_57
    .catch Ldd/a; {:try_start_48 .. :try_end_57} :catch_5f

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p0, v0, :cond_5c

    return-object v0

    :cond_5c
    move-object v0, p1

    move-object p1, p2

    goto :goto_68

    :catch_5f
    move-exception p0

    move-object v0, p1

    move-object p1, p2

    move-object p2, p0

    move-object p0, v1

    :goto_64
    iget-object v1, p2, Ldd/a;->a:Ljava/lang/Object;

    if-ne v1, p0, :cond_81

    :goto_68
    iget-object p0, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eq p0, v2, :cond_6d

    return-object p0

    :cond_6d
    new-instance p0, Ljava/util/NoSuchElementException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected at least one element matching the predicate "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_81
    throw p2
.end method

.method public static m(Ljava/lang/String;)Lze/h;
    .registers 29

    new-instance v1, Lorg/json/JSONObject;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v0, "properties"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_1d

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    goto :goto_1e

    :cond_1d
    const/4 v5, 0x0

    :goto_1e
    const/4 v6, 0x0

    :goto_1f
    if-ge v6, v5, :cond_33

    if-eqz v3, :cond_30

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_30

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_30
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f

    :cond_33
    const-string v3, "versionName"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "versionCode"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v8, "packageName"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 v0, 0x0

    :goto_4d
    if-nez v0, :cond_6c

    :try_start_4f
    sget-object v0, Lze/i;->d:Landroid/content/Context;

    if-eqz v0, :cond_54

    goto :goto_55

    :cond_54
    const/4 v0, 0x0

    :goto_55
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_5a

    goto :goto_61

    :catchall_5a
    move-exception v0

    new-instance v9, Lcc/k$a;

    invoke-direct {v9, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v9

    :goto_61
    invoke-static {v0}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v9

    if-nez v9, :cond_68

    goto :goto_6a

    :cond_68
    const-string v0, "NA"

    :goto_6a
    check-cast v0, Ljava/lang/String;

    :cond_6c
    const-string v9, "environment"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_79

    goto :goto_7a

    :cond_79
    const/4 v11, 0x0

    :goto_7a
    const-string v12, "buildUuid"

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_87

    goto :goto_88

    :cond_87
    const/4 v13, 0x0

    :goto_88
    const-string v14, "sessionUuid"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_95

    goto :goto_96

    :cond_95
    const/4 v14, 0x0

    :goto_96
    if-nez v14, :cond_a0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_a0
    const-string v15, "device"

    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v4, "deviceId"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "vendor"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v17, v0

    const-string v0, "osVersion"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v0

    const-string v0, "inBackground"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    move/from16 v19, v0

    const-string v0, "isRooted"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    move/from16 v20, v0

    const-string v0, "hostedLibrariesInfo"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_da

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_e2

    :cond_da
    move-object/from16 v21, v2

    move-object/from16 v22, v4

    move-object/from16 v26, v5

    goto/16 :goto_149

    :cond_e2
    new-instance v1, Lec/g;

    invoke-direct {v1}, Lec/g;-><init>()V

    move-object/from16 v21, v2

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    move-object/from16 v22, v4

    const/4 v4, 0x0

    :goto_f0
    if-ge v4, v2, :cond_13a

    move/from16 p0, v2

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    move-object/from16 v23, v0

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move/from16 v24, v4

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v26

    if-lez v26, :cond_115

    move-object/from16 v27, v25

    move-object/from16 v25, v3

    move-object/from16 v3, v27

    goto :goto_118

    :cond_115
    move-object/from16 v25, v3

    const/4 v3, 0x0

    :goto_118
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v26

    if-lez v26, :cond_125

    :goto_122
    move-object/from16 v26, v5

    goto :goto_127

    :cond_125
    const/4 v2, 0x0

    goto :goto_122

    :goto_127
    new-instance v5, Lze/f;

    invoke-direct {v5, v0, v4, v3, v2}, Lze/f;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lec/g;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v24, 0x1

    move/from16 v2, p0

    move-object/from16 v0, v23

    move-object/from16 v3, v25

    move-object/from16 v5, v26

    goto :goto_f0

    :cond_13a
    move-object/from16 v26, v5

    iget-object v0, v1, Lec/g;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->k()Lec/c;

    iget v0, v0, Lec/c;->i:I

    if-lez v0, :cond_146

    goto :goto_14b

    :cond_146
    sget-object v1, Lec/g;->b:Lec/g;

    goto :goto_14b

    :goto_149
    sget-object v1, Ldc/w;->a:Ldc/w;

    :goto_14b
    new-instance v2, Lze/h;

    move-wide v4, v6

    move-object v12, v10

    move-object v7, v11

    move-object v8, v13

    move-object v9, v14

    move-object v10, v15

    move-object/from16 v6, v17

    move-object/from16 v13, v18

    move/from16 v14, v19

    move/from16 v15, v20

    move-object/from16 v16, v21

    move-object/from16 v11, v22

    move-object/from16 v3, v26

    move-object/from16 v17, v1

    invoke-direct/range {v2 .. v17}, Lze/h;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/util/Map;Ljava/util/Set;)V

    return-object v2
.end method

.method public static n(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_54

    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "unknown status code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_17
    const-string p0, "RECONNECTION_TIMED_OUT"

    return-object p0

    :pswitch_1a
    const-string p0, "RECONNECTION_TIMED_OUT_DURING_UPDATE"

    return-object p0

    :pswitch_1d
    const-string p0, "CONNECTION_SUSPENDED_DURING_CALL"

    return-object p0

    :pswitch_20
    const-string p0, "REMOTE_EXCEPTION"

    return-object p0

    :pswitch_23
    const-string p0, "DEAD_CLIENT"

    return-object p0

    :pswitch_26
    const-string p0, "API_NOT_CONNECTED"

    return-object p0

    :pswitch_29
    const-string p0, "CANCELED"

    return-object p0

    :pswitch_2c
    const-string p0, "TIMEOUT"

    return-object p0

    :pswitch_2f
    const-string p0, "INTERRUPTED"

    return-object p0

    :pswitch_32
    const-string p0, "ERROR"

    return-object p0

    :pswitch_35
    const-string p0, "DEVELOPER_ERROR"

    return-object p0

    :pswitch_38
    const-string p0, "INTERNAL_ERROR"

    return-object p0

    :pswitch_3b
    const-string p0, "NETWORK_ERROR"

    return-object p0

    :pswitch_3e
    const-string p0, "RESOLUTION_REQUIRED"

    return-object p0

    :pswitch_41
    const-string p0, "INVALID_ACCOUNT"

    return-object p0

    :pswitch_44
    const-string p0, "SIGN_IN_REQUIRED"

    return-object p0

    :pswitch_47
    const-string p0, "SERVICE_DISABLED"

    return-object p0

    :pswitch_4a
    const-string p0, "SERVICE_VERSION_UPDATE_REQUIRED"

    return-object p0

    :pswitch_4d
    const-string p0, "SUCCESS"

    return-object p0

    :pswitch_50
    const-string p0, "SUCCESS_CACHE"

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch -0x1
        :pswitch_50
        :pswitch_4d
        :pswitch_3
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_3
        :pswitch_35
        :pswitch_3
        :pswitch_3
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
    .end packed-switch
.end method

.method public static final o(Lcd/d;Lzc/c0;)V
    .registers 4

    new-instance v0, Lcd/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcd/h;-><init>(Lcd/d;Lgc/d;)V

    const/4 p0, 0x3

    invoke-static {p1, v1, v0, p0}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-void
.end method

.method public static p([B)Landroid/util/Pair;
    .registers 10

    new-instance v0, Lb5/m;

    invoke-direct {v0, p0}, Lb5/m;-><init>([B)V

    iget p0, v0, Lb5/m;->c:I

    const/16 v1, 0x20

    const/4 v2, 0x0

    if-ge p0, v1, :cond_d

    return-object v2

    :cond_d
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v1

    invoke-virtual {v0}, Lb5/m;->a()I

    move-result v3

    add-int/lit8 v3, v3, 0x4

    if-eq v1, v3, :cond_1e

    return-object v2

    :cond_1e
    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v1

    sget v3, Ll4/a;->V:I

    if-eq v1, v3, :cond_27

    return-object v2

    :cond_27
    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v1

    invoke-static {v1}, Ll4/a;->b(I)I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_46

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported pssh version: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PsshAtomUtil"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_46
    new-instance v4, Ljava/util/UUID;

    invoke-virtual {v0}, Lb5/m;->j()J

    move-result-wide v5

    invoke-virtual {v0}, Lb5/m;->j()J

    move-result-wide v7

    invoke-direct {v4, v5, v6, v7, v8}, Ljava/util/UUID;-><init>(JJ)V

    if-ne v1, v3, :cond_5e

    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    invoke-virtual {v0, v1}, Lb5/m;->x(I)V

    :cond_5e
    invoke-virtual {v0}, Lb5/m;->q()I

    move-result v1

    invoke-virtual {v0}, Lb5/m;->a()I

    move-result v3

    if-eq v1, v3, :cond_69

    return-object v2

    :cond_69
    new-array v2, v1, [B

    invoke-virtual {v0, p0, v2, v1}, Lb5/m;->c(I[BI)V

    invoke-static {v4, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static final q(Lzc/i;Lgc/d;Z)V
    .registers 6

    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lzc/i;->d(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_12

    new-instance p0, Lcc/k$a;

    invoke-direct {p0, v1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    goto :goto_16

    :cond_12
    invoke-virtual {p0, v0}, Lzc/i;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_16
    if-eqz p2, :cond_52

    check-cast p1, Led/h;

    iget-object p2, p1, Led/h;->e:Lic/c;

    iget-object v0, p1, Led/h;->g:Ljava/lang/Object;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    invoke-static {v1, v0}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Led/b0;->a:Led/z;

    if-eq v0, v2, :cond_2f

    invoke-static {p2, v1, v0}, Lzc/w;->c(Lgc/d;Lgc/f;Ljava/lang/Object;)Lzc/i2;

    move-result-object p2

    goto :goto_30

    :cond_2f
    const/4 p2, 0x0

    :goto_30
    :try_start_30
    iget-object p1, p1, Led/h;->e:Lic/c;

    invoke-interface {p1, p0}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_45

    if-eqz p2, :cond_41

    invoke-virtual {p2}, Lzc/i2;->m0()Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_41

    :cond_40
    return-void

    :cond_41
    :goto_41
    invoke-static {v1, v0}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    return-void

    :catchall_45
    move-exception p0

    if-eqz p2, :cond_4e

    invoke-virtual {p2}, Lzc/i2;->m0()Z

    move-result p1

    if-eqz p1, :cond_51

    :cond_4e
    invoke-static {v1, v0}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_51
    throw p0

    :cond_52
    invoke-interface {p1, p0}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method

.method public static final r(Lcd/d;Lzc/c0;I)Lbg/g;
    .registers 8

    sget-object v0, Lbd/g;->X8:Lbd/g$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v0, Lbd/g$a;->b:I

    if-ge p2, v0, :cond_a

    goto :goto_b

    :cond_a
    move v0, p2

    :goto_b
    sub-int/2addr v0, p2

    instance-of v1, p0, Lcd/c;

    const/4 v2, 0x1

    sget-object v3, Lbd/a;->a:Lbd/a;

    if-eqz v1, :cond_1b

    move-object v1, p0

    check-cast v1, Lcd/c;

    iget-object v4, v1, Lcd/c;->c:Lbd/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1b
    new-instance v1, Lcd/o0;

    sget-object v4, Lgc/g;->a:Lgc/g;

    invoke-direct {v1, p0, v0, v3, v4}, Lcd/o0;-><init>(Lcd/d;ILbd/a;Lgc/f;)V

    iget p0, v1, Lcd/o0;->b:I

    iget-object v0, v1, Lcd/o0;->c:Lbd/a;

    invoke-static {p2, p0, v0}, Lcd/m0;->a(IILbd/a;)Lcd/k0;

    move-result-object p0

    sget-object p2, Lcd/p0;->a:Lcd/q0;

    invoke-virtual {p2, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_35

    sget-object p2, Lzc/e0;->a:Lzc/e0;

    goto :goto_37

    :cond_35
    sget-object p2, Lzc/e0;->d:Lzc/e0;

    :goto_37
    new-instance v0, Lcd/z;

    const/4 v3, 0x0

    iget-object v4, v1, Lcd/o0;->a:Lcd/d;

    invoke-direct {v0, v4, p0, v3}, Lcd/z;-><init>(Lcd/d;Lcd/k0;Lgc/d;)V

    iget-object v1, v1, Lcd/o0;->d:Lgc/f;

    invoke-static {p1, v1}, Lzc/w;->b(Lzc/c0;Lgc/f;)Lgc/f;

    move-result-object p1

    sget-object v1, Lzc/e0;->b:Lzc/e0;

    if-ne p2, v1, :cond_4f

    new-instance v1, Lzc/r1;

    invoke-direct {v1, p1, v0}, Lzc/r1;-><init>(Lgc/f;Lpc/p;)V

    goto :goto_54

    :cond_4f
    new-instance v1, Lzc/z1;

    invoke-direct {v1, p1, v2}, Lzc/a;-><init>(Lgc/f;Z)V

    :goto_54
    invoke-virtual {v1, p2, v1, v0}, Lzc/a;->l0(Lzc/e0;Lzc/a;Lpc/p;)V

    new-instance p1, Lbg/g;

    invoke-direct {p1, p0, v1}, Lbg/g;-><init>(Lcd/k0;Lzc/z1;)V

    return-object p1
.end method

.method public static final s(Lcd/d;Lic/c;)Ljava/lang/Object;
    .registers 6

    instance-of v0, p1, Lcd/x;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcd/x;

    iget v1, v0, Lcd/x;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/x;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/x;

    invoke-direct {v0, p1}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p1, v0, Lcd/x;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/x;->c:I

    sget-object v2, Ldd/m;->a:Led/z;

    const/4 v3, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v3, :cond_29

    iget-object p0, v0, Lcd/x;->a:Lkotlin/jvm/internal/a0;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_4e

    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/a0;

    invoke-direct {p1}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object v2, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v1, Lcd/y;

    invoke-direct {v1, p1}, Lcd/y;-><init>(Lkotlin/jvm/internal/a0;)V

    iput-object p1, v0, Lcd/x;->a:Lkotlin/jvm/internal/a0;

    iput v3, v0, Lcd/x;->c:I

    invoke-interface {p0, v1, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p0, v0, :cond_4d

    return-object v0

    :cond_4d
    move-object p0, p1

    :goto_4e
    iget-object p0, p0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eq p0, v2, :cond_53

    return-object p0

    :cond_53
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "Flow is empty"

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static t(Lze/h;)Lorg/json/JSONObject;
    .registers 10

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lze/h;->a:Ljava/lang/String;

    const-string v2, "versionName"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "versionCode"

    iget-wide v3, p0, Lze/h;->b:J

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v1, p0, Lze/h;->c:Ljava/lang/String;

    const-string v3, "packageName"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lze/h;->d:Ljava/lang/String;

    const-string v4, "environment"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lze/h;->e:Ljava/lang/String;

    const-string v5, "buildUuid"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sessionUuid"

    iget-object v6, p0, Lze/h;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device"

    iget-object v6, p0, Lze/h;->g:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "deviceId"

    iget-object v6, p0, Lze/h;->h:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "vendor"

    iget-object v6, p0, Lze/h;->i:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "osVersion"

    iget-object v6, p0, Lze/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "inBackground"

    iget-boolean v6, p0, Lze/h;->k:Z

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "isRooted"

    iget-boolean v6, p0, Lze/h;->l:Z

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    iget-object v6, p0, Lze/h;->m:Ljava/util/Map;

    invoke-direct {v1, v6}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    const-string v6, "properties"

    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p0, p0, Lze/h;->n:Ljava/util/Set;

    if-eqz p0, :cond_a2

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_70

    goto :goto_a2

    :cond_70
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_79
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lze/f;

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    iget-object v8, v6, Lze/f;->a:Ljava/lang/String;

    invoke-virtual {v7, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v8, v6, Lze/f;->b:Ljava/lang/String;

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v8, v6, Lze/f;->c:Ljava/lang/String;

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v6, v6, Lze/f;->d:Ljava/lang/String;

    invoke-virtual {v7, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_79

    :cond_a2
    :goto_a2
    const/4 v1, 0x0

    :cond_a3
    const-string p0, "hostedLibrariesInfo"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public static u(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x41

    if-lt v2, v3, :cond_2c

    const/16 v4, 0x5a

    if-gt v2, v4, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    :goto_17
    if-ge v1, v0, :cond_27

    aget-char v2, p0, v1

    if-lt v2, v3, :cond_24

    if-gt v2, v4, :cond_24

    xor-int/lit8 v2, v2, 0x20

    int-to-char v2, v2

    aput-char v2, p0, v1

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_27
    invoke-static {p0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_2f
    return-object p0
.end method

.method public static v(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_2c

    const/16 v4, 0x7a

    if-gt v2, v4, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    :goto_17
    if-ge v1, v0, :cond_27

    aget-char v2, p0, v1

    if-lt v2, v3, :cond_24

    if-gt v2, v4, :cond_24

    xor-int/lit8 v2, v2, 0x20

    int-to-char v2, v2

    aput-char v2, p0, v1

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_27
    invoke-static {p0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_2f
    return-object p0
.end method
