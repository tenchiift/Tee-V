###### Class c7.u (c7.u)
.class public interface abstract Lc7/u;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;

###### Class c7.u.a (c7.u$a)
.class public final Lc7/u$a;
.super Lc7/u$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

###### Class c7.u.b (c7.u$b)
.class public Lc7/u$b;
.super Lc7/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/IOException;II)V
    .registers 5

    const/16 v0, 0x7d0

    if-ne p2, v0, :cond_9

    const/4 v0, 0x1

    if-ne p3, v0, :cond_9

    const/16 p2, 0x7d1

    :cond_9
    invoke-direct {p0, p1, p2}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    return-void
.end method

.method public static a(ILjava/io/IOException;)Lc7/u$b;
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    instance-of v1, p1, Ljava/net/SocketTimeoutException;

    const/16 v2, 0x7d7

    if-eqz v1, :cond_d

    const/16 v0, 0x7d2

    goto :goto_27

    :cond_d
    instance-of v1, p1, Ljava/io/InterruptedIOException;

    if-eqz v1, :cond_14

    const/16 v0, 0x3ec

    goto :goto_27

    :cond_14
    if-eqz v0, :cond_25

    invoke-static {v0}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cleartext.*not permitted.*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const/16 v0, 0x7d7

    goto :goto_27

    :cond_25
    const/16 v0, 0x7d1

    :goto_27
    if-ne v0, v2, :cond_31

    new-instance p0, Lc7/u$a;

    const-string v0, "Cleartext HTTP traffic not permitted. See https://exoplayer.dev/issues/cleartext-not-permitted"

    invoke-direct {p0, v0, p1, v2}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    return-object p0

    :cond_31
    new-instance v1, Lc7/u$b;

    invoke-direct {v1, p1, v0, p0}, Lc7/u$b;-><init>(Ljava/io/IOException;II)V

    return-object v1
.end method

###### Class c7.u.c (c7.u$c)
.class public final Lc7/u$c;
.super Lc7/u$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final b:I

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILc7/j;Ljava/util/Map;)V
    .registers 6

    const-string v0, "Response code: "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d4

    invoke-direct {p0, v0, p2, v1}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    iput p1, p0, Lc7/u$c;->b:I

    iput-object p3, p0, Lc7/u$c;->c:Ljava/util/Map;

    return-void
.end method

###### Class c7.u.d (c7.u$d)
.class public final Lc7/u$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lc7/u$d;->a:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lc7/u$d;->b:Ljava/util/Map;

    if-nez v0, :cond_15

    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lc7/u$d;->a:Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lc7/u$d;->b:Ljava/util/Map;

    goto :goto_15

    :catchall_13
    move-exception v0

    goto :goto_19

    :cond_15
    :goto_15
    iget-object v0, p0, Lc7/u$d;->b:Ljava/util/Map;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_13

    monitor-exit p0

    return-object v0

    :goto_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_13

    throw v0
.end method
