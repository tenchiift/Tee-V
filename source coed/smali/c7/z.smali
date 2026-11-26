###### Class c7.z (c7.z)
.class public final Lc7/z;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lc7/x$d;"
    }
.end annotation


# instance fields
.field public final a:J

.field public final b:Lc7/l;

.field public final c:I

.field public final d:Lc7/b0;

.field public final e:Lc7/z$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/z$a<",
            "+TT;>;"
        }
    .end annotation
.end field

.field public volatile f:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc7/i;",
            "Landroid/net/Uri;",
            "I",
            "Lc7/z$a<",
            "+TT;>;)V"
        }
    .end annotation

    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const-string v0, "The uri must be set."

    invoke-static {p2, v0}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lc7/l;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v1, p2

    invoke-direct/range {v0 .. v10}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lc7/b0;

    invoke-direct {p2, p1}, Lc7/b0;-><init>(Lc7/i;)V

    iput-object p2, p0, Lc7/z;->d:Lc7/b0;

    iput-object v0, p0, Lc7/z;->b:Lc7/l;

    iput p3, p0, Lc7/z;->c:I

    iput-object p4, p0, Lc7/z;->e:Lc7/z$a;

    sget-object p1, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide p1

    iput-wide p1, p0, Lc7/z;->a:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/z;->d:Lc7/b0;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lc7/b0;->b:J

    new-instance v0, Lc7/k;

    iget-object v1, p0, Lc7/z;->d:Lc7/b0;

    iget-object v2, p0, Lc7/z;->b:Lc7/l;

    invoke-direct {v0, v1, v2}, Lc7/k;-><init>(Lc7/i;Lc7/l;)V

    :try_start_f
    invoke-virtual {v0}, Lc7/k;->a()V

    iget-object v1, p0, Lc7/z;->d:Lc7/b0;

    iget-object v1, v1, Lc7/b0;->a:Lc7/i;

    invoke-interface {v1}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lc7/z;->e:Lc7/z$a;

    invoke-interface {v2, v1, v0}, Lc7/z$a;->a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lc7/z;->f:Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_29

    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    return-void

    :catchall_29
    move-exception v1

    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    throw v1
.end method

.method public final b()V
    .registers 1

    return-void
.end method

###### Class c7.z.a (c7.z$a)
.class public interface abstract Lc7/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
