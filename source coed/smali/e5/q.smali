###### Class e5.q (e5.q)
.class public abstract Le5/q;
.super Ljava/lang/Object;

# interfaces
.implements Le5/g;


# instance fields
.field public b:Le5/g$a;

.field public c:Le5/g$a;

.field public d:Le5/g$a;

.field public e:Le5/g$a;

.field public f:Ljava/nio/ByteBuffer;

.field public g:Ljava/nio/ByteBuffer;

.field public h:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    sget-object v0, Le5/g$a;->e:Le5/g$a;

    iput-object v0, p0, Le5/q;->d:Le5/g$a;

    iput-object v0, p0, Le5/q;->e:Le5/g$a;

    iput-object v0, p0, Le5/q;->b:Le5/g$a;

    iput-object v0, p0, Le5/q;->c:Le5/g$a;

    return-void
.end method


# virtual methods
.method public a()Ljava/nio/ByteBuffer;
    .registers 3

    iget-object v0, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    sget-object v1, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public final c(Le5/g$a;)Le5/g$a;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation

    iput-object p1, p0, Le5/q;->d:Le5/g$a;

    invoke-virtual {p0, p1}, Le5/q;->e(Le5/g$a;)Le5/g$a;

    move-result-object p1

    iput-object p1, p0, Le5/q;->e:Le5/g$a;

    invoke-virtual {p0}, Le5/q;->isActive()Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Le5/q;->e:Le5/g$a;

    return-object p1

    :cond_11
    sget-object p1, Le5/g$a;->e:Le5/g$a;

    return-object p1
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/q;->h:Z

    invoke-virtual {p0}, Le5/q;->g()V

    return-void
.end method

.method public abstract e(Le5/g$a;)Le5/g$a;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation
.end method

.method public f()V
    .registers 1

    return-void
.end method

.method public final flush()V
    .registers 2

    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/q;->h:Z

    iget-object v0, p0, Le5/q;->d:Le5/g$a;

    iput-object v0, p0, Le5/q;->b:Le5/g$a;

    iget-object v0, p0, Le5/q;->e:Le5/g$a;

    iput-object v0, p0, Le5/q;->c:Le5/g$a;

    invoke-virtual {p0}, Le5/q;->f()V

    return-void
.end method

.method public g()V
    .registers 1

    return-void
.end method

.method public h()V
    .registers 1

    return-void
.end method

.method public final i(I)Ljava/nio/ByteBuffer;
    .registers 3

    iget-object v0, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v0

    if-ge v0, p1, :cond_17

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    goto :goto_1c

    :cond_17
    iget-object p1, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_1c
    iget-object p1, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method public isActive()Z
    .registers 3

    iget-object v0, p0, Le5/q;->e:Le5/g$a;

    sget-object v1, Le5/g$a;->e:Le5/g$a;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isEnded()Z
    .registers 3

    iget-boolean v0, p0, Le5/q;->h:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    sget-object v1, Le5/g;->a:Ljava/nio/ByteBuffer;

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final reset()V
    .registers 2

    invoke-virtual {p0}, Le5/q;->flush()V

    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/q;->f:Ljava/nio/ByteBuffer;

    sget-object v0, Le5/g$a;->e:Le5/g$a;

    iput-object v0, p0, Le5/q;->d:Le5/g$a;

    iput-object v0, p0, Le5/q;->e:Le5/g$a;

    iput-object v0, p0, Le5/q;->b:Le5/g$a;

    iput-object v0, p0, Le5/q;->c:Le5/g$a;

    invoke-virtual {p0}, Le5/q;->h()V

    return-void
.end method
