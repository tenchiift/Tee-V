###### Class q0.h (q0.h)
.class public final Lq0/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lv/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/f<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static final c:Ljava/lang/Object;

.field public static final d:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ls0/b<",
            "Lq0/h$a;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 10

    new-instance v0, Lv/f;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lv/f;-><init>(I)V

    sput-object v0, Lq0/h;->a:Lv/f;

    new-instance v9, Lq0/k;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    const/16 v0, 0x2710

    int-to-long v5, v0

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    sput-object v2, Lq0/h;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq0/h;->c:Ljava/lang/Object;

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    sput-object v0, Lq0/h;->d:Lv/g;

    return-void
.end method

.method public static a(ILjava/util/List;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2f

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq0/c;

    iget-object v2, v2, Lq0/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_2c

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)Lq0/h$a;
    .registers 12

    sget-object v0, Lq0/h;->a:Lv/f;

    const-string v1, "getFontSync"

    invoke-static {v1}, Lc2/a;->a(Ljava/lang/String;)V

    :try_start_7
    invoke-virtual {v0, p3}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    if-eqz v1, :cond_18

    new-instance p0, Lq0/h$a;

    invoke-direct {p0, v1}, Lq0/h$a;-><init>(Landroid/graphics/Typeface;)V
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_b5

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :cond_18
    :try_start_18
    invoke-static {p0, p2}, Lq0/b;->a(Landroid/content/Context;Ljava/util/List;)Lq0/i;

    move-result-object p2
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_1c} :catch_ab
    .catchall {:try_start_18 .. :try_end_1c} :catchall_b5

    :try_start_1c
    iget-object v1, p2, Lq0/i;->b:Ljava/util/List;

    iget p2, p2, Lq0/i;->a:I

    const/4 v2, 0x1

    const/4 v3, -0x3

    const/4 v4, 0x0

    if-eqz p2, :cond_2b

    if-eq p2, v2, :cond_29

    :goto_27
    const/4 p2, -0x3

    goto :goto_4c

    :cond_29
    const/4 p2, -0x2

    goto :goto_4c

    :cond_2b
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lq0/j;

    if-eqz p2, :cond_4b

    array-length v5, p2

    if-nez v5, :cond_37

    goto :goto_4b

    :cond_37
    array-length v5, p2

    const/4 v6, 0x0

    :goto_39
    if-ge v6, v5, :cond_49

    aget-object v7, p2, v6

    iget v7, v7, Lq0/j;->f:I

    if-eqz v7, :cond_46

    if-gez v7, :cond_44

    goto :goto_27

    :cond_44
    move p2, v7

    goto :goto_4c

    :cond_46
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    :cond_49
    const/4 p2, 0x0

    goto :goto_4c

    :cond_4b
    :goto_4b
    const/4 p2, 0x1

    :goto_4c
    if-eqz p2, :cond_57

    new-instance p0, Lq0/h$a;

    invoke-direct {p0, p2}, Lq0/h$a;-><init>(I)V
    :try_end_53
    .catchall {:try_start_1c .. :try_end_53} :catchall_b5

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :cond_57
    :try_start_57
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v2, :cond_79

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt p2, v2, :cond_79

    sget-object p2, Ll0/f;->a:Ll0/m;

    const-string p2, "TypefaceCompat.createFromFontInfoWithFallback"

    invoke-static {p2}, Lc2/a;->a(Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_57 .. :try_end_6a} :catchall_b5

    :try_start_6a
    sget-object p2, Ll0/f;->a:Ll0/m;

    invoke-virtual {p2, p0, v1, p1}, Ll0/m;->c(Landroid/content/Context;Ljava/util/List;I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_70
    .catchall {:try_start_6a .. :try_end_70} :catchall_74

    :try_start_70
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_8f

    :catchall_74
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :cond_79
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lq0/j;

    sget-object v1, Ll0/f;->a:Ll0/m;

    const-string v1, "TypefaceCompat.createFromFontInfo"

    invoke-static {v1}, Lc2/a;->a(Ljava/lang/String;)V
    :try_end_86
    .catchall {:try_start_70 .. :try_end_86} :catchall_b5

    :try_start_86
    sget-object v1, Ll0/f;->a:Ll0/m;

    invoke-virtual {v1, p0, p2, p1}, Ll0/m;->b(Landroid/content/Context;[Lq0/j;I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_8c
    .catchall {:try_start_86 .. :try_end_8c} :catchall_a6

    :try_start_8c
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :goto_8f
    if-eqz p0, :cond_9d

    invoke-virtual {v0, p3, p0}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lq0/h$a;

    invoke-direct {p1, p0}, Lq0/h$a;-><init>(Landroid/graphics/Typeface;)V
    :try_end_99
    .catchall {:try_start_8c .. :try_end_99} :catchall_b5

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :cond_9d
    :try_start_9d
    new-instance p0, Lq0/h$a;

    invoke-direct {p0, v3}, Lq0/h$a;-><init>(I)V
    :try_end_a2
    .catchall {:try_start_9d .. :try_end_a2} :catchall_b5

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :catchall_a6
    move-exception p0

    :try_start_a7
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :catch_ab
    new-instance p0, Lq0/h$a;

    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lq0/h$a;-><init>(I)V
    :try_end_b1
    .catchall {:try_start_a7 .. :try_end_b1} :catchall_b5

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :catchall_b5
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

###### Class q0.h.a (q0.h$a)
.class public final Lq0/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Typeface;

.field public final b:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lq0/h$a;->a:Landroid/graphics/Typeface;

    iput p1, p0, Lq0/h$a;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;)V
    .registers 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/h$a;->a:Landroid/graphics/Typeface;

    const/4 p1, 0x0

    iput p1, p0, Lq0/h$a;->b:I

    return-void
.end method
