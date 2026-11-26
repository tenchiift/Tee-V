###### Class l0.h (l0.h)
.class public final Ll0/h;
.super Ll0/m;


# static fields
.field public static final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final b:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field public static final c:Ljava/lang/reflect/Method;

.field public static final d:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.graphics.FontFamily"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    const-string v3, "addFontWeightStyle"

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/nio/ByteBuffer;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const-class v8, Ljava/util/List;

    const/4 v9, 0x2

    aput-object v8, v4, v9

    const/4 v8, 0x3

    aput-object v5, v4, v8

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x4

    aput-object v5, v4, v8

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v1, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    const-class v5, Landroid/graphics/Typeface;

    const-string v8, "createFromFamiliesWithDefault"

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    new-array v7, v7, [Ljava/lang/Class;

    aput-object v4, v7, v6

    invoke-virtual {v5, v8, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3f
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_3f} :catch_45
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_3f} :catch_43

    move-object v10, v2

    move-object v2, v0

    move-object v0, v10

    goto :goto_56

    :catch_43
    move-exception v1

    goto :goto_46

    :catch_45
    move-exception v1

    :goto_46
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TypefaceCompatApi24Impl"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v1, v0

    move-object v2, v1

    move-object v3, v2

    :goto_56
    sput-object v0, Ll0/h;->b:Ljava/lang/reflect/Constructor;

    sput-object v1, Ll0/h;->a:Ljava/lang/Class;

    sput-object v3, Ll0/h;->c:Ljava/lang/reflect/Method;

    sput-object v2, Ll0/h;->d:Ljava/lang/reflect/Method;

    return-void
.end method

.method public static g(Ljava/lang/Object;Ljava/nio/ByteBuffer;IIZ)Z
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Ll0/h;->c:Ljava/lang/reflect/Method;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    const/4 p1, 0x1

    aput-object p2, v2, p1

    const/4 p1, 0x2

    const/4 p2, 0x0

    aput-object p2, v2, p1

    const/4 p1, 0x3

    aput-object p3, v2, p1

    const/4 p1, 0x4

    aput-object p4, v2, p1

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_2b
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_2b} :catch_2c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_2b} :catch_2c

    return p0

    :catch_2c
    return v0
.end method

.method public static h(Ljava/lang/Object;)Landroid/graphics/Typeface;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Ll0/h;->a:Ljava/lang/Class;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3, p0}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p0, Ll0/h;->d:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v3

    invoke-virtual {p0, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Typeface;
    :try_end_18
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_18} :catch_19
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lk0/f$b;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;
    .registers 21

    const/4 v1, 0x0

    :try_start_1
    sget-object v0, Ll0/h;->b:Ljava/lang/reflect/Constructor;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_7} :catch_9
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_7} :catch_9
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_7} :catch_9

    move-object v2, v0

    goto :goto_b

    :catch_9
    nop

    move-object v2, v1

    :goto_b
    if-nez v2, :cond_e

    goto :goto_68

    :cond_e
    move-object/from16 v0, p2

    iget-object v3, v0, Lk0/f$b;->a:[Lk0/f$c;

    array-length v4, v3

    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v4, :cond_71

    aget-object v6, v3, v5

    iget v0, v6, Lk0/f$c;->f:I

    invoke-static/range {p1 .. p1}, Ll0/n;->d(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    if-nez v7, :cond_25

    move-object/from16 v8, p3

    :goto_23
    move-object v0, v1

    goto :goto_59

    :cond_25
    move-object/from16 v8, p3

    :try_start_27
    invoke-static {v7, v8, v0}, Ll0/n;->b(Ljava/io/File;Landroid/content/res/Resources;I)Z

    move-result v0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_6c

    if-nez v0, :cond_31

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    goto :goto_23

    :cond_31
    :try_start_31
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_36} :catch_55
    .catchall {:try_start_31 .. :try_end_36} :catchall_6c

    :try_start_36
    invoke-virtual {v9}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v14

    sget-object v11, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v12, 0x0

    invoke-virtual/range {v10 .. v15}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0
    :try_end_46
    .catchall {:try_start_36 .. :try_end_46} :catchall_4a

    :try_start_46
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_55
    .catchall {:try_start_46 .. :try_end_49} :catchall_6c

    goto :goto_56

    :catchall_4a
    move-exception v0

    move-object v10, v0

    :try_start_4c
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_54

    :catchall_50
    move-exception v0

    :try_start_51
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_54
    throw v10
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_55} :catch_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_6c

    :catch_55
    move-object v0, v1

    :goto_56
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    :goto_59
    if-nez v0, :cond_5c

    goto :goto_68

    :cond_5c
    iget v7, v6, Lk0/f$c;->e:I

    iget v9, v6, Lk0/f$c;->b:I

    iget-boolean v6, v6, Lk0/f$c;->c:Z

    invoke-static {v2, v0, v7, v9, v6}, Ll0/h;->g(Ljava/lang/Object;Ljava/nio/ByteBuffer;IIZ)Z

    move-result v0

    if-nez v0, :cond_69

    :goto_68
    return-object v1

    :cond_69
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :catchall_6c
    move-exception v0

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    throw v0

    :cond_71
    invoke-static {v2}, Ll0/h;->h(Ljava/lang/Object;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method public final b(Landroid/content/Context;[Lq0/j;I)Landroid/graphics/Typeface;
    .registers 13

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Ll0/h;->b:Ljava/lang/reflect/Constructor;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_7
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_7} :catch_8
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_7} :catch_8
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_7} :catch_8

    goto :goto_a

    :catch_8
    nop

    move-object v1, v0

    :goto_a
    if-nez v1, :cond_d

    goto :goto_42

    :cond_d
    new-instance v2, Lv/g;

    invoke-direct {v2}, Lv/g;-><init>()V

    array-length v3, p2

    const/4 v4, 0x0

    :goto_14
    if-ge v4, v3, :cond_3c

    aget-object v5, p2, v4

    iget-object v6, v5, Lq0/j;->a:Landroid/net/Uri;

    invoke-virtual {v2, v6}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;

    if-nez v7, :cond_29

    invoke-static {p1, v6}, Ll0/n;->e(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_29
    if-nez v7, :cond_2c

    goto :goto_42

    :cond_2c
    iget v6, v5, Lq0/j;->b:I

    iget v8, v5, Lq0/j;->c:I

    iget-boolean v5, v5, Lq0/j;->d:Z

    invoke-static {v1, v7, v6, v8, v5}, Ll0/h;->g(Ljava/lang/Object;Ljava/nio/ByteBuffer;IIZ)Z

    move-result v5

    if-nez v5, :cond_39

    goto :goto_42

    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_3c
    invoke-static {v1}, Ll0/h;->h(Ljava/lang/Object;)Landroid/graphics/Typeface;

    move-result-object p1

    if-nez p1, :cond_43

    :goto_42
    return-object v0

    :cond_43
    invoke-static {p1, p3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method
