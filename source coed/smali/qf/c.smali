###### Class qf.c (qf.c)
.class public final Lqf/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Object;

.field public volatile c:Lqf/c$b;

.field public d:Ljava/lang/Object;

.field public final e:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_1e

    iput-object p1, p0, Lqf/c;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqf/c;->b:Ljava/lang/Object;

    sget-object p1, Lqf/c$b;->a:Lqf/c$b;

    iput-object p1, p0, Lqf/c;->c:Lqf/c$b;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lqf/c;->e:Ljava/util/ArrayList;

    return-void

    :cond_1e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lqf/c$b;)V
    .registers 9

    iget-object v0, p0, Lqf/c;->c:Lqf/c$b;

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lqf/c;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lqf/c;->c:Lqf/c$b;

    invoke-virtual {v1, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_78

    if-ltz v2, :cond_16

    monitor-exit v0

    return-void

    :cond_16
    :try_start_16
    iget-object v2, p0, Lqf/c;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    const-string v3, "tracer"

    goto :goto_43

    :cond_29
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tracer-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x3a

    const/16 v6, 0x2d

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_43
    new-instance v4, Ljava/io/File;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "tags"

    invoke-static {v4, v2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_8a

    if-ne v1, v4, :cond_82

    sget-object v1, Lqf/c$c;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    if-ne p1, v3, :cond_7a

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_6a
    .catchall {:try_start_16 .. :try_end_6a} :catchall_78

    if-nez p1, :cond_6d

    goto :goto_74

    :cond_6d
    :try_start_6d
    invoke-static {v2}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_70} :catch_71
    .catchall {:try_start_6d .. :try_end_70} :catchall_78

    goto :goto_74

    :catch_71
    :try_start_71
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :goto_74
    const/4 p1, 0x0

    iput-object p1, p0, Lqf/c;->d:Ljava/lang/Object;

    goto :goto_bb

    :catchall_78
    move-exception p1

    goto :goto_bf

    :cond_7a
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_82
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_8a
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eq p1, v4, :cond_a9

    if-ne p1, v3, :cond_a1

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_96
    .catchall {:try_start_71 .. :try_end_96} :catchall_78

    if-nez p1, :cond_99

    goto :goto_bb

    :cond_99
    :try_start_99
    invoke-static {v2}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_9c} :catch_9d
    .catchall {:try_start_99 .. :try_end_9c} :catchall_78

    goto :goto_bb

    :catch_9d
    :try_start_9d
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    goto :goto_bb

    :cond_a1
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_a9
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_ad
    .catchall {:try_start_9d .. :try_end_ad} :catchall_78

    if-eqz p1, :cond_b7

    :try_start_af
    invoke-static {v2}, Lnc/d;->z(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b3} :catch_b4
    .catchall {:try_start_af .. :try_end_b3} :catchall_78

    goto :goto_b9

    :catch_b4
    :try_start_b4
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :cond_b7
    sget-object p1, Ldc/u;->a:Ldc/u;

    :goto_b9
    iput-object p1, p0, Lqf/c;->d:Ljava/lang/Object;

    :goto_bb
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_bd
    .catchall {:try_start_b4 .. :try_end_bd} :catchall_78

    monitor-exit v0

    return-void

    :goto_bf
    monitor-exit v0

    throw p1
.end method

.method public final b()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lqf/c$b;->b:Lqf/c$b;

    invoke-virtual {p0, v0}, Lqf/c;->a(Lqf/c$b;)V

    iget-object v0, p0, Lqf/c;->d:Ljava/lang/Object;

    if-eqz v0, :cond_a

    return-object v0

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot get prev tags after clear"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lqf/c;->e:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lqf/c;->e:Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    monitor-exit v0

    throw v1
.end method

###### Class qf.c.a (qf.c$a)
.class public final Lqf/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z
    .registers 10

    const/16 v0, 0x1f

    const/4 v1, 0x0

    const/16 v2, 0x3d

    const/4 v3, 0x1

    if-eqz p1, :cond_76

    invoke-static {v0, p0}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v0, p1}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, p0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_18

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v4, :cond_18

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v2, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    invoke-static {v5, p1, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v4

    add-int/2addr v6, v3

    if-ne v0, v6, :cond_51

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return v1

    :cond_51
    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :goto_69
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x1e

    if-le p0, p1, :cond_75

    invoke-interface {p2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_69

    :cond_75
    return v3

    :cond_76
    invoke-static {v0, p0}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_82
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_82

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, p1, :cond_82

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_82

    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    return v3

    :cond_a4
    return v1
.end method

###### Class qf.c.b (qf.c$b)
.class public final enum Lqf/c$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lqf/c$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lqf/c$b;

.field public static final enum b:Lqf/c$b;

.field public static final enum c:Lqf/c$b;

.field public static final synthetic d:[Lqf/c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lqf/c$b;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lqf/c$b;->a:Lqf/c$b;

    new-instance v1, Lqf/c$b;

    const-string v3, "LOADED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lqf/c$b;->b:Lqf/c$b;

    new-instance v3, Lqf/c$b;

    const-string v5, "CLEAN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lqf/c$b;->c:Lqf/c$b;

    const/4 v5, 0x3

    new-array v5, v5, [Lqf/c$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lqf/c$b;->d:[Lqf/c$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lqf/c$b;
    .registers 2

    const-class v0, Lqf/c$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lqf/c$b;

    return-object p0
.end method

.method public static values()[Lqf/c$b;
    .registers 1

    sget-object v0, Lqf/c$b;->d:[Lqf/c$b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lqf/c$b;

    return-object v0
.end method

###### Class qf.c.C0320c (qf.c$c)
.class public final synthetic Lqf/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "c"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lqf/c$b;->values()[Lqf/c$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_8
    aput v1, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_a} :catch_a

    :catch_a
    const/4 v1, 0x2

    :try_start_b
    aput v1, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_d} :catch_d

    :catch_d
    const/4 v1, 0x0

    const/4 v2, 0x3

    :try_start_f
    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_11} :catch_11

    :catch_11
    sput-object v0, Lqf/c$c;->a:[I

    return-void
.end method
