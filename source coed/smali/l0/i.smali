###### Class l0.i (l0.i)
.class public Ll0/i;
.super Ll0/g;


# instance fields
.field public final f:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public final g:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field public final h:Ljava/lang/reflect/Method;

.field public final i:Ljava/lang/reflect/Method;

.field public final j:Ljava/lang/reflect/Method;

.field public final k:Ljava/lang/reflect/Method;

.field public final l:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>()V
    .registers 11

    invoke-direct {p0}, Ll0/m;-><init>()V

    const/4 v0, 0x0

    :try_start_4
    const-string v1, "android.graphics.FontFamily"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-static {v1}, Ll0/i;->l(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "addFontFromBuffer"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/nio/ByteBuffer;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    const-class v7, [Landroid/graphics/fonts/FontVariationAxis;

    const/4 v8, 0x2

    aput-object v7, v5, v8

    const/4 v7, 0x3

    aput-object v6, v5, v7

    const/4 v7, 0x4

    aput-object v6, v5, v7

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const-string v5, "freeze"

    invoke-virtual {v1, v5, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const-string v6, "abortCreation"

    invoke-virtual {v1, v6, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {p0, v1}, Ll0/i;->m(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_40
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_40} :catch_46
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_40} :catch_44

    move-object v9, v1

    move-object v1, v0

    move-object v0, v9

    goto :goto_60

    :catch_44
    move-exception v1

    goto :goto_47

    :catch_46
    move-exception v1

    :goto_47
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Unable to collect necessary methods for class "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "TypefaceCompatApi26Impl"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v1, v0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    :goto_60
    iput-object v0, p0, Ll0/i;->f:Ljava/lang/Class;

    iput-object v2, p0, Ll0/i;->g:Ljava/lang/reflect/Constructor;

    iput-object v3, p0, Ll0/i;->h:Ljava/lang/reflect/Method;

    iput-object v4, p0, Ll0/i;->i:Ljava/lang/reflect/Method;

    iput-object v5, p0, Ll0/i;->j:Ljava/lang/reflect/Method;

    iput-object v6, p0, Ll0/i;->k:Ljava/lang/reflect/Method;

    iput-object v1, p0, Ll0/i;->l:Ljava/lang/reflect/Method;

    return-void
.end method

.method public static l(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Landroid/content/res/AssetManager;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x3

    aput-object v1, v0, v3

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const-class v1, [Landroid/graphics/fonts/FontVariationAxis;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const-string v1, "addFontFromAssetManager"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lk0/f$b;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;
    .registers 14

    iget-object v0, p0, Ll0/i;->h:Ljava/lang/reflect/Method;

    if-nez v0, :cond_b

    const-string v1, "TypefaceCompatApi26Impl"

    const-string v2, "Unable to collect necessary private methods. Fallback to legacy implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    if-eqz v0, :cond_52

    const/4 p3, 0x0

    :try_start_e
    iget-object p4, p0, Ll0/i;->g:Ljava/lang/reflect/Constructor;

    invoke-virtual {p4, p3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4
    :try_end_14
    .catch Ljava/lang/IllegalAccessException; {:try_start_e .. :try_end_14} :catch_16
    .catch Ljava/lang/InstantiationException; {:try_start_e .. :try_end_14} :catch_16
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_e .. :try_end_14} :catch_16

    move-object v2, p4

    goto :goto_18

    :catch_16
    nop

    move-object v2, p3

    :goto_18
    if-nez v2, :cond_1c

    move-object v0, p0

    goto :goto_4c

    :cond_1c
    iget-object p2, p2, Lk0/f$b;->a:[Lk0/f$c;

    array-length p4, p2

    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_21
    if-ge v8, p4, :cond_45

    aget-object v0, p2, v8

    iget-object v3, v0, Lk0/f$c;->a:Ljava/lang/String;

    iget v4, v0, Lk0/f$c;->e:I

    iget v5, v0, Lk0/f$c;->b:I

    iget-boolean v6, v0, Lk0/f$c;->c:Z

    iget-object v0, v0, Lk0/f$c;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/fonts/FontVariationAxis;->fromFontVariationSettings(Ljava/lang/String;)[Landroid/graphics/fonts/FontVariationAxis;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Ll0/i;->i(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;III[Landroid/graphics/fonts/FontVariationAxis;)Z

    move-result p1

    if-nez p1, :cond_41

    :try_start_3b
    iget-object p1, v0, Ll0/i;->k:Ljava/lang/reflect/Method;

    invoke-virtual {p1, v2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catch Ljava/lang/IllegalAccessException; {:try_start_3b .. :try_end_40} :catch_4c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3b .. :try_end_40} :catch_4c

    goto :goto_4c

    :cond_41
    add-int/lit8 v8, v8, 0x1

    move-object p1, v1

    goto :goto_21

    :cond_45
    move-object v0, p0

    invoke-virtual {p0, v2}, Ll0/i;->k(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    :catch_4c
    :goto_4c
    return-object p3

    :cond_4d
    invoke-virtual {p0, v2}, Ll0/i;->j(Ljava/lang/Object;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_52
    move-object v0, p0

    move-object v1, p1

    invoke-super {p0, v1, p2, p3, p4}, Ll0/g;->a(Landroid/content/Context;Lk0/f$b;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public final b(Landroid/content/Context;[Lq0/j;I)Landroid/graphics/Typeface;
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v2, p3

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge v3, v5, :cond_d

    goto/16 :goto_106

    :cond_d
    iget-object v3, v1, Ll0/i;->h:Ljava/lang/reflect/Method;

    if-nez v3, :cond_18

    const-string v6, "TypefaceCompatApi26Impl"

    const-string v7, "Unable to collect necessary private methods. Fallback to legacy implementation."

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    if-eqz v3, :cond_c4

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    array-length v6, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_22
    if-ge v8, v6, :cond_42

    aget-object v9, v0, v8

    iget v10, v9, Lq0/j;->f:I

    if-eqz v10, :cond_2d

    :goto_2a
    move-object/from16 v10, p1

    goto :goto_3f

    :cond_2d
    iget-object v9, v9, Lq0/j;->a:Landroid/net/Uri;

    invoke-virtual {v3, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_36

    goto :goto_2a

    :cond_36
    move-object/from16 v10, p1

    invoke-static {v10, v9}, Ll0/n;->e(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3f
    add-int/lit8 v8, v8, 0x1

    goto :goto_22

    :cond_42
    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    :try_start_46
    iget-object v6, v1, Ll0/i;->g:Ljava/lang/reflect/Constructor;

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_4c
    .catch Ljava/lang/IllegalAccessException; {:try_start_46 .. :try_end_4c} :catch_4d
    .catch Ljava/lang/InstantiationException; {:try_start_46 .. :try_end_4c} :catch_4d
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_46 .. :try_end_4c} :catch_4d

    goto :goto_4f

    :catch_4d
    nop

    move-object v6, v4

    :goto_4f
    if-nez v6, :cond_53

    goto/16 :goto_106

    :cond_53
    array-length v8, v0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_56
    iget-object v11, v1, Ll0/i;->k:Ljava/lang/reflect/Method;

    if-ge v9, v8, :cond_ab

    aget-object v12, v0, v9

    iget-object v13, v12, Lq0/j;->a:Landroid/net/Uri;

    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/nio/ByteBuffer;

    if-nez v13, :cond_69

    const/16 v16, 0x1

    goto :goto_a7

    :cond_69
    iget v10, v12, Lq0/j;->b:I

    iget v14, v12, Lq0/j;->c:I

    iget-boolean v12, v12, Lq0/j;->d:Z

    :try_start_6f
    iget-object v15, v1, Ll0/i;->i:Ljava/lang/reflect/Method;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12
    :try_end_7d
    .catch Ljava/lang/IllegalAccessException; {:try_start_6f .. :try_end_7d} :catch_9c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6f .. :try_end_7d} :catch_9c

    const/16 v16, 0x1

    const/4 v5, 0x5

    :try_start_80
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v13, v5, v7

    aput-object v10, v5, v16

    const/4 v10, 0x2

    aput-object v4, v5, v10

    const/4 v10, 0x3

    aput-object v14, v5, v10

    const/4 v10, 0x4

    aput-object v12, v5, v10

    invoke-virtual {v15, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_99
    .catch Ljava/lang/IllegalAccessException; {:try_start_80 .. :try_end_99} :catch_9a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_80 .. :try_end_99} :catch_9a

    goto :goto_a0

    :catch_9a
    :goto_9a
    nop

    goto :goto_9f

    :catch_9c
    const/16 v16, 0x1

    goto :goto_9a

    :goto_9f
    const/4 v5, 0x0

    :goto_a0
    if-nez v5, :cond_a6

    :try_start_a2
    invoke-virtual {v11, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_106

    :cond_a6
    const/4 v10, 0x1

    :goto_a7
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    goto :goto_56

    :cond_ab
    if-nez v10, :cond_b1

    invoke-virtual {v11, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b0
    .catch Ljava/lang/IllegalAccessException; {:try_start_a2 .. :try_end_b0} :catch_106
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a2 .. :try_end_b0} :catch_106

    goto :goto_106

    :cond_b1
    invoke-virtual {v1, v6}, Ll0/i;->k(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b8

    goto :goto_106

    :cond_b8
    invoke-virtual {v1, v6}, Ll0/i;->j(Ljava/lang/Object;)Landroid/graphics/Typeface;

    move-result-object v0

    if-nez v0, :cond_bf

    goto :goto_106

    :cond_bf
    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    :cond_c4
    move-object/from16 v10, p1

    invoke-virtual {v1, v0, v2}, Ll0/m;->f([Lq0/j;I)Lq0/j;

    move-result-object v0

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    :try_start_ce
    iget-object v3, v0, Lq0/j;->a:Landroid/net/Uri;

    const-string v5, "r"

    invoke-virtual {v2, v3, v5, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    if-nez v2, :cond_de

    if-eqz v2, :cond_106

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_dd
    .catch Ljava/io/IOException; {:try_start_ce .. :try_end_dd} :catch_106

    return-object v4

    :cond_de
    :try_start_de
    new-instance v3, Landroid/graphics/Typeface$Builder;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/FileDescriptor;)V

    iget v5, v0, Lq0/j;->c:I

    invoke-virtual {v3, v5}, Landroid/graphics/Typeface$Builder;->setWeight(I)Landroid/graphics/Typeface$Builder;

    move-result-object v3

    iget-boolean v0, v0, Lq0/j;->d:Z

    invoke-virtual {v3, v0}, Landroid/graphics/Typeface$Builder;->setItalic(Z)Landroid/graphics/Typeface$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_f7
    .catchall {:try_start_de .. :try_end_f7} :catchall_fb

    :try_start_f7
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_fa
    .catch Ljava/io/IOException; {:try_start_f7 .. :try_end_fa} :catch_106

    return-object v0

    :catchall_fb
    move-exception v0

    move-object v3, v0

    :try_start_fd
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_100
    .catchall {:try_start_fd .. :try_end_100} :catchall_101

    goto :goto_105

    :catchall_101
    move-exception v0

    :try_start_102
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_105
    throw v3
    :try_end_106
    .catch Ljava/io/IOException; {:try_start_102 .. :try_end_106} :catch_106

    :catch_106
    :cond_106
    :goto_106
    return-object v4
.end method

.method public final e(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;I)Landroid/graphics/Typeface;
    .registers 15

    iget-object v0, p0, Ll0/i;->h:Ljava/lang/reflect/Method;

    if-nez v0, :cond_b

    const-string v1, "TypefaceCompatApi26Impl"

    const-string v2, "Unable to collect necessary private methods. Fallback to legacy implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    if-eqz v0, :cond_3b

    const/4 p2, 0x0

    :try_start_e
    iget-object p3, p0, Ll0/i;->g:Ljava/lang/reflect/Constructor;

    invoke-virtual {p3, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3
    :try_end_14
    .catch Ljava/lang/IllegalAccessException; {:try_start_e .. :try_end_14} :catch_16
    .catch Ljava/lang/InstantiationException; {:try_start_e .. :try_end_14} :catch_16
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_e .. :try_end_14} :catch_16

    move-object v2, p3

    goto :goto_18

    :catch_16
    nop

    move-object v2, p2

    :goto_18
    if-nez v2, :cond_1c

    move-object v0, p0

    goto :goto_35

    :cond_1c
    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p4

    invoke-virtual/range {v0 .. v7}, Ll0/i;->i(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;III[Landroid/graphics/fonts/FontVariationAxis;)Z

    move-result p1

    if-nez p1, :cond_2f

    :try_start_29
    iget-object p1, v0, Ll0/i;->k:Ljava/lang/reflect/Method;

    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_29 .. :try_end_2e} :catch_35
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_29 .. :try_end_2e} :catch_35

    goto :goto_35

    :cond_2f
    invoke-virtual {p0, v2}, Ll0/i;->k(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    :catch_35
    :goto_35
    return-object p2

    :cond_36
    invoke-virtual {p0, v2}, Ll0/i;->j(Ljava/lang/Object;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_3b
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    move v8, p5

    invoke-super/range {v3 .. v8}, Ll0/m;->e(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public final i(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;III[Landroid/graphics/fonts/FontVariationAxis;)Z
    .registers 12

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ll0/i;->h:Ljava/lang/reflect/Method;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const/16 v3, 0x8

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    const/4 p1, 0x1

    aput-object p3, v3, p1

    const/4 p1, 0x2

    aput-object v2, v3, p1

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 p3, 0x3

    aput-object p1, v3, p3

    const/4 p1, 0x4

    aput-object p4, v3, p1

    const/4 p1, 0x5

    aput-object p5, v3, p1

    const/4 p1, 0x6

    aput-object p6, v3, p1

    const/4 p1, 0x7

    aput-object p7, v3, p1

    invoke-virtual {v1, p2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_3e
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_3e} :catch_3f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_3e} :catch_3f

    return p1

    :catch_3f
    return v0
.end method

.method public j(Ljava/lang/Object;)Landroid/graphics/Typeface;
    .registers 8

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_6
    iget-object v2, p0, Ll0/i;->f:Ljava/lang/Class;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v2, v4, p1}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Ll0/i;->l:Ljava/lang/reflect/Method;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v4

    aput-object v0, v5, v3

    const/4 v2, 0x2

    aput-object v0, v5, v2

    invoke-virtual {p1, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;
    :try_end_23
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_23} :catch_24
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6 .. :try_end_23} :catch_24

    return-object p1

    :catch_24
    return-object v1
.end method

.method public final k(Ljava/lang/Object;)Z
    .registers 4

    :try_start_0
    iget-object v0, p0, Ll0/i;->j:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_d
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_d} :catch_e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_d} :catch_e

    return p1

    :catch_e
    const/4 p1, 0x0

    return p1
.end method

.method public m(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v1, v0

    const/4 v2, 0x2

    aput-object p1, v1, v2

    const-class p1, Landroid/graphics/Typeface;

    const-string v2, "createFromFamiliesWithDefault"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    return-object p1
.end method
