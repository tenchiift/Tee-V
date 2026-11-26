###### Class a5.s (a5.s)
.class public final La5/s;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "La5/p$c;"
    }
.end annotation


# instance fields
.field public final a:La5/g;

.field public final b:La5/r;

.field public final c:La5/s$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La5/s$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public volatile d:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public volatile e:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;La5/r;La5/s$a;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "La5/r;",
            "La5/s$a<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, La5/s;->b:La5/r;

    iput-object p3, p0, La5/s;->c:La5/s$a;

    new-instance v0, La5/g;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-wide/16 v6, -0x1

    const/4 v8, 0x0

    const-wide/16 v2, 0x0

    const/4 v9, 0x1

    move-wide v4, v2

    invoke-direct/range {v0 .. v9}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    iput-object v0, p0, La5/s;->a:La5/g;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    new-instance v0, La5/f;

    iget-object v1, p0, La5/s;->b:La5/r;

    iget-object v2, p0, La5/s;->a:La5/g;

    invoke-direct {v0, v1, v2}, La5/f;-><init>(La5/e;La5/g;)V

    :try_start_9
    iget-object v1, v0, La5/f;->a:La5/e;

    iget-object v2, v0, La5/f;->b:La5/g;

    invoke-interface {v1, v2}, La5/e;->a(La5/g;)J

    const/4 v1, 0x1

    iput-boolean v1, v0, La5/f;->d:Z

    iget-object v1, p0, La5/s;->c:La5/s$a;

    iget-object v2, p0, La5/s;->b:La5/r;

    invoke-interface {v2}, La5/r;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, La5/s$a;->a(Ljava/lang/String;La5/f;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, La5/s;->d:Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_27

    sget v1, Lb5/r;->a:I

    :try_start_23
    invoke-virtual {v0}, La5/f;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_26} :catch_26

    :catch_26
    return-void

    :catchall_27
    move-exception v1

    sget v2, Lb5/r;->a:I

    :try_start_2a
    invoke-virtual {v0}, La5/f;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2d} :catch_2d

    :catch_2d
    throw v1
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, La5/s;->e:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, La5/s;->e:Z

    return v0
.end method

###### Class a5.s.a (a5.s$a)
.class public interface abstract La5/s$a;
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
.method public abstract a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation
.end method
