###### Class l5.f (l5.f)
.class public final Ll5/f;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/l;


# static fields
.field public static final c:[I

.field public static final d:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Ll5/h;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:Z

.field public b:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_48

    sput-object v0, Ll5/f;->c:[I

    const/4 v0, 0x0

    :try_start_a
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "com.google.android.exoplayer2.ext.flac.FlacLibrary"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isAvailable"

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    const-string v1, "com.google.android.exoplayer2.ext.flac.FlacExtractor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ll5/h;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_3a} :catch_44
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3a} :catch_3b

    goto :goto_44

    :catch_3b
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Error instantiating FLAC extension"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_44
    :cond_44
    :goto_44
    sput-object v0, Ll5/f;->d:Ljava/lang/reflect/Constructor;

    return-void

    nop

    :array_48
    .array-data 4
        0x5
        0x4
        0xc
        0x8
        0x3
        0xa
        0x9
        0xb
        0x6
        0x2
        0x0
        0x1
        0x7
        0xe
    .end array-data
.end method


# virtual methods
.method public final a(ILjava/util/ArrayList;)V
    .registers 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_ce

    :pswitch_5
    return-void

    :pswitch_6
    new-instance p1, Lp5/a;

    invoke-direct {p1}, Lp5/a;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_f
    new-instance p1, Lw5/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p1, Lw5/a;->d:I

    const-wide/16 v0, -0x1

    iput-wide v0, p1, Lw5/a;->e:J

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_1f
    new-instance p1, Lv5/c0;

    iget v1, p0, Ll5/f;->b:I

    new-instance v2, Ld7/g0;

    const-wide/16 v3, 0x0

    invoke-direct {v2, v3, v4}, Ld7/g0;-><init>(J)V

    new-instance v3, Lv5/g;

    invoke-direct {v3, v1}, Lv5/g;-><init>(I)V

    invoke-direct {p1, v0, v2, v3}, Lv5/c0;-><init>(ILd7/g0;Lv5/g;)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_36
    new-instance p1, Lv5/w;

    invoke-direct {p1}, Lv5/w;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_3f
    new-instance p1, Lt5/c;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_48
    new-instance v2, Ls5/d;

    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Ls5/d;-><init>(ILd7/g0;Ls5/j;Ljava/util/List;Lcom/google/android/exoplayer2/source/dash/d$c;)V

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Ls5/f;

    invoke-direct {p1, v1}, Ls5/f;-><init>(I)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_5f
    new-instance p1, Lr5/d;

    iget-boolean v0, p0, Ll5/f;->a:Z

    invoke-direct {p1, v0}, Lr5/d;-><init>(I)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_6a
    new-instance p1, Lq5/b;

    invoke-direct {p1, v1}, Lq5/b;-><init>(I)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_73
    new-instance p1, Lo5/b;

    invoke-direct {p1}, Lo5/b;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_7c
    sget-object p1, Ll5/f;->d:Ljava/lang/reflect/Constructor;

    if-eqz p1, :cond_9c

    :try_start_80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ll5/h;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_91} :catch_92

    return-void

    :catch_92
    move-exception v0

    move-object p1, v0

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Unexpected error creating FLAC extractor"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_9c
    new-instance p1, Ln5/b;

    invoke-direct {p1}, Ln5/b;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_a5
    new-instance p1, Lm5/a;

    iget-boolean v0, p0, Ll5/f;->a:Z

    invoke-direct {p1, v0}, Lm5/a;-><init>(I)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_b0
    new-instance p1, Lv5/e;

    iget-boolean v0, p0, Ll5/f;->a:Z

    invoke-direct {p1, v0}, Lv5/e;-><init>(I)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_bb
    new-instance p1, Lv5/c;

    invoke-direct {p1}, Lv5/c;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_c4
    new-instance p1, Lv5/a;

    invoke-direct {p1}, Lv5/a;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_bb
        :pswitch_b0
        :pswitch_a5
        :pswitch_7c
        :pswitch_73
        :pswitch_6a
        :pswitch_5f
        :pswitch_48
        :pswitch_3f
        :pswitch_36
        :pswitch_1f
        :pswitch_f
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method public final declared-synchronized b(Landroid/net/Uri;Ljava/util/Map;)[Ll5/h;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)[",
            "Ll5/h;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v2, "Content-Type"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz p2, :cond_21

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_21

    :cond_1a
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_22

    :cond_21
    :goto_21
    const/4 p2, 0x0

    :goto_22
    invoke-static {p2}, La1/h;->k(Ljava/lang/String;)I

    move-result p2

    const/4 v3, -0x1

    if-eq p2, v3, :cond_2f

    invoke-virtual {p0, p2, v0}, Ll5/f;->a(ILjava/util/ArrayList;)V

    goto :goto_2f

    :catchall_2d
    move-exception p1

    goto :goto_58

    :cond_2f
    :goto_2f
    invoke-static {p1}, La1/h;->l(Landroid/net/Uri;)I

    move-result p1

    if-eq p1, v3, :cond_3a

    if-eq p1, p2, :cond_3a

    invoke-virtual {p0, p1, v0}, Ll5/f;->a(ILjava/util/ArrayList;)V

    :cond_3a
    sget-object v3, Ll5/f;->c:[I

    :goto_3c
    if-ge v2, v1, :cond_4a

    aget v4, v3, v2

    if-eq v4, p2, :cond_47

    if-eq v4, p1, :cond_47

    invoke-virtual {p0, v4, v0}, Ll5/f;->a(ILjava/util/ArrayList;)V

    :cond_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_4a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ll5/h;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ll5/h;
    :try_end_56
    .catchall {:try_start_1 .. :try_end_56} :catchall_2d

    monitor-exit p0

    return-object p1

    :goto_58
    :try_start_58
    monitor-exit p0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_2d

    throw p1
.end method

.method public final declared-synchronized c()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Ll5/f;->a:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public final declared-synchronized d(I)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput p1, p0, Ll5/f;->b:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method
