###### Class g6.q (g6.q)
.class public interface abstract Lg6/q;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Landroid/os/Handler;Lg6/u;)V
.end method

.method public abstract b(Lg6/u;)V
.end method

.method public abstract c()Lc5/t0;
.end method

.method public abstract e(Lg6/q$b;Lc7/c0;)V
.end method

.method public abstract f(Lg6/q$b;)V
.end method

.method public abstract g(Lg6/q$b;)V
.end method

.method public abstract h(Lg6/q$b;)V
.end method

.method public abstract i(Landroid/os/Handler;Lcom/google/android/exoplayer2/drm/d;)V
.end method

.method public abstract j(Lcom/google/android/exoplayer2/drm/d;)V
.end method

.method public abstract k()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract l(Lg6/o;)V
.end method

.method public abstract n(Lg6/q$a;Lc7/m;J)Lg6/o;
.end method

###### Class g6.q.a (g6.q$a)
.class public final Lg6/q$a;
.super Lg6/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 9

    const/4 v3, -0x1

    const/4 v6, -0x1

    const/4 v2, -0x1

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lg6/p;-><init>(Ljava/lang/Object;IIJI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;JI)V
    .registers 12

    const/4 v2, -0x1

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lg6/p;-><init>(Ljava/lang/Object;IIJI)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Lg6/q$a;
    .registers 11

    new-instance v0, Lg6/q$a;

    iget-object v1, p0, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    move-object v2, p0

    goto :goto_1a

    :cond_c
    new-instance v2, Lg6/p;

    iget-wide v6, p0, Lg6/p;->d:J

    iget v8, p0, Lg6/p;->e:I

    iget v4, p0, Lg6/p;->b:I

    iget v5, p0, Lg6/p;->c:I

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lg6/p;-><init>(Ljava/lang/Object;IIJI)V

    :goto_1a
    invoke-direct {v0, v2}, Lg6/p;-><init>(Lg6/p;)V

    return-object v0
.end method

###### Class g6.q.b (g6.q$b)
.class public interface abstract Lg6/q$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Lg6/a;Lc5/q1;)V
.end method
