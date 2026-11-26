###### Class e4.d (e4.d)
.class public final Le4/d;
.super Ljava/lang/Object;

# interfaces
.implements Li4/f;
.implements Li4/m;


# instance fields
.field public final a:Li4/e;

.field public b:Z

.field public c:Le4/c;

.field public d:Z

.field public e:I


# direct methods
.method public constructor <init>(Li4/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/d;->a:Li4/e;

    return-void
.end method


# virtual methods
.method public final d(Li4/l;)V
    .registers 3

    iget-object v0, p0, Le4/d;->c:Le4/c;

    invoke-interface {v0, p1}, Le4/d$a;->d(Li4/l;)V

    return-void
.end method

.method public final e()V
    .registers 2

    iget-boolean v0, p0, Le4/d;->d:Z

    invoke-static {v0}, La1/h;->f(Z)V

    return-void
.end method

.method public final f(Lh4/a;)V
    .registers 3

    iget-object v0, p0, Le4/d;->c:Le4/c;

    invoke-interface {v0, p1}, Le4/d$a;->f(Lh4/a;)V

    return-void
.end method

.method public final g(JIII[B)V
    .registers 14

    iget-object v0, p0, Le4/d;->c:Le4/c;

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Li4/m;->g(JIII[B)V

    return-void
.end method

.method public final h(Lcom/google/android/exoplayer/MediaFormat;)V
    .registers 3

    iget-object v0, p0, Le4/d;->c:Le4/c;

    invoke-interface {v0, p1}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    return-void
.end method

.method public final i(ILb5/m;)V
    .registers 4

    iget-object v0, p0, Le4/d;->c:Le4/c;

    invoke-interface {v0, p1, p2}, Li4/m;->i(ILb5/m;)V

    return-void
.end method

.method public final j(Li4/b;IZ)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Le4/d;->c:Le4/c;

    invoke-interface {v0, p1, p2, p3}, Li4/m;->j(Li4/b;IZ)I

    move-result p1

    return p1
.end method

.method public final k(I)Li4/m;
    .registers 4

    iget-boolean v0, p0, Le4/d;->d:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    iget v0, p0, Le4/d;->e:I

    if-ne p1, v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 v0, 0x1

    :goto_d
    invoke-static {v0}, La1/h;->f(Z)V

    iput-boolean v1, p0, Le4/d;->d:Z

    iput p1, p0, Le4/d;->e:I

    return-object p0
.end method

###### Class e4.d.a (e4.d$a)
.class public interface abstract Le4/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Li4/m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract d(Li4/l;)V
.end method

.method public abstract f(Lh4/a;)V
.end method
