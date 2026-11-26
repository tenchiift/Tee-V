###### Class c5.l (c5.l)
.class public Lc5/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:I

.field public c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/l;->a:Landroid/content/Context;

    const/4 p1, 0x0

    iput p1, p0, Lc5/l;->b:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Handler;Lc5/n1$b;Lc5/n1$b;Lc5/n1$b;Lc5/n1$b;)[Lc5/j1;
    .registers 20

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v1, p0, Lc5/l;->c:Z

    move-object v2, p0

    check-cast v2, Lpg/h;

    new-instance v3, Lpg/k;

    iget-object v4, p0, Lc5/l;->a:Landroid/content/Context;

    move-object/from16 v5, p2

    invoke-direct {v3, v4, v1, p1, v5}, Le7/e;-><init>(Landroid/content/Context;ZLandroid/os/Handler;Lc5/n1$b;)V

    iget-boolean v1, v2, Lpg/h;->d:Z

    iput-boolean v1, v3, Lpg/k;->j1:Z

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    const/4 v3, 0x0

    iget-object v2, v2, Lpg/h;->e:Lpg/c;

    if-nez v2, :cond_32

    new-instance v2, Le5/t;

    invoke-static {v4}, Le5/e;->a(Landroid/content/Context;)Le5/e;

    move-result-object v4

    new-instance v5, Le5/t$c;

    new-array v6, v3, [Le5/g;

    invoke-direct {v5, v6}, Le5/t$c;-><init>([Le5/g;)V

    invoke-direct {v2, v4, v5}, Le5/t;-><init>(Le5/e;Le5/t$c;)V

    move-object v13, v2

    goto :goto_45

    :cond_32
    new-instance v5, Le5/t;

    invoke-static {v4}, Le5/e;->a(Landroid/content/Context;)Le5/e;

    move-result-object v4

    new-instance v6, Le5/t$c;

    new-array v7, v1, [Le5/g;

    aput-object v2, v7, v3

    invoke-direct {v6, v7}, Le5/t$c;-><init>([Le5/g;)V

    invoke-direct {v5, v4, v6}, Le5/t;-><init>(Le5/e;Le5/t$c;)V

    move-object v13, v5

    :goto_45
    iget v2, p0, Lc5/l;->b:I

    iget-boolean v10, p0, Lc5/l;->c:Z

    const-string v4, "DefaultRenderersFactory"

    const-class v5, Le5/m;

    const-class v6, Le5/l;

    const-class v7, Landroid/os/Handler;

    new-instance v8, Le5/w;

    iget-object v9, p0, Lc5/l;->a:Landroid/content/Context;

    move-object v11, p1

    move-object/from16 v12, p3

    invoke-direct/range {v8 .. v13}, Le5/w;-><init>(Landroid/content/Context;ZLandroid/os/Handler;Lc5/n1$b;Le5/t;)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v2, :cond_62

    goto/16 :goto_10d

    :cond_62
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x2

    if-ne v2, v9, :cond_6b

    add-int/lit8 v8, v8, -0x1

    :cond_6b
    const/4 v2, 0x3

    :try_start_6c
    const-string v10, "com.google.android.exoplayer2.ext.opus.LibopusAudioRenderer"

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    new-array v11, v2, [Ljava/lang/Class;

    aput-object v7, v11, v3

    aput-object v6, v11, v1

    aput-object v5, v11, v9

    invoke-virtual {v10, v11}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v10

    new-array v11, v2, [Ljava/lang/Object;

    aput-object p1, v11, v3

    aput-object p3, v11, v1

    aput-object v13, v11, v9

    invoke-virtual {v10, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lc5/j1;
    :try_end_8c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6c .. :try_end_8c} :catch_a4
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_8c} :catch_97

    add-int/lit8 v11, v8, 0x1

    :try_start_8e
    invoke-virtual {v0, v8, v10}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const-string v8, "Loaded LibopusAudioRenderer."

    invoke-static {v4, v8}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_96
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8e .. :try_end_96} :catch_9a
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_96} :catch_97

    goto :goto_a5

    :catch_97
    move-exception v0

    move-object p1, v0

    goto :goto_9c

    :catch_9a
    move v8, v11

    goto :goto_a4

    :goto_9c
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating Opus extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_a4
    :goto_a4
    move v11, v8

    :goto_a5
    :try_start_a5
    const-string v8, "com.google.android.exoplayer2.ext.flac.LibflacAudioRenderer"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    new-array v10, v2, [Ljava/lang/Class;

    aput-object v7, v10, v3

    aput-object v6, v10, v1

    aput-object v5, v10, v9

    invoke-virtual {v8, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v8

    new-array v10, v2, [Ljava/lang/Object;

    aput-object p1, v10, v3

    aput-object p3, v10, v1

    aput-object v13, v10, v9

    invoke-virtual {v8, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lc5/j1;
    :try_end_c5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a5 .. :try_end_c5} :catch_dd
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_c5} :catch_d0

    add-int/lit8 v10, v11, 0x1

    :try_start_c7
    invoke-virtual {v0, v11, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const-string v8, "Loaded LibflacAudioRenderer."

    invoke-static {v4, v8}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_cf
    .catch Ljava/lang/ClassNotFoundException; {:try_start_c7 .. :try_end_cf} :catch_d3
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_cf} :catch_d0

    goto :goto_de

    :catch_d0
    move-exception v0

    move-object p1, v0

    goto :goto_d5

    :catch_d3
    move v11, v10

    goto :goto_dd

    :goto_d5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating FLAC extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_dd
    :goto_dd
    move v10, v11

    :goto_de
    :try_start_de
    const-class v8, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;

    new-array v11, v2, [Ljava/lang/Class;

    aput-object v7, v11, v3

    aput-object v6, v11, v1

    aput-object v5, v11, v9

    invoke-virtual {v8, v11}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v3

    aput-object p3, v2, v1

    aput-object v13, v2, v9

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/j1;

    invoke-virtual {v0, v10, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const-string v1, "Loaded FfmpegAudioRenderer."

    invoke-static {v4, v1}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_102
    .catch Ljava/lang/ClassNotFoundException; {:try_start_de .. :try_end_102} :catch_10d
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_102} :catch_103

    goto :goto_10d

    :catch_103
    move-exception v0

    move-object p1, v0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating FFmpeg extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_10d
    :goto_10d
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lr6/k;

    move-object/from16 v4, p4

    invoke-direct {v2, v4, v1}, Lr6/k;-><init>(Lc5/n1$b;Landroid/os/Looper;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    new-instance v1, Lcom/google/android/exoplayer2/metadata/a;

    move-object/from16 v2, p5

    invoke-direct {v1, v2, p1}, Lcom/google/android/exoplayer2/metadata/a;-><init>(Lc5/n1$b;Landroid/os/Looper;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lf7/b;

    invoke-direct {p1}, Lf7/b;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array p1, v3, [Lc5/j1;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lc5/j1;

    return-object p1
.end method
