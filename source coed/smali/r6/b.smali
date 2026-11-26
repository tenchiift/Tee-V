###### Class r6.b (r6.b)
.class public abstract Lr6/b;
.super Lf5/j;

# interfaces
.implements Lr6/e;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x2

    new-array v1, v0, [Lr6/h;

    new-array v0, v0, [Lr6/i;

    invoke-direct {p0, v1, v0}, Lf5/j;-><init>([Lf5/g;[Lf5/i;)V

    iput-object p1, p0, Lr6/b;->a:Ljava/lang/String;

    const/16 p1, 0x400

    invoke-virtual {p0, p1}, Lf5/j;->setInitialInputBufferSize(I)V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    return-void
.end method

.method public abstract b(IZ[B)Lr6/d;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation
.end method

.method public final createInputBuffer()Lf5/g;
    .registers 2

    new-instance v0, Lr6/h;

    invoke-direct {v0}, Lr6/h;-><init>()V

    return-object v0
.end method

.method public final createOutputBuffer()Lf5/i;
    .registers 3

    new-instance v0, Lr6/c;

    new-instance v1, Lc5/u;

    invoke-direct {v1, p0}, Lc5/u;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lr6/c;-><init>(Lc5/u;)V

    return-object v0
.end method

.method public final createUnexpectedDecodeException(Ljava/lang/Throwable;)Lf5/f;
    .registers 4

    new-instance v0, Lr6/f;

    const-string v1, "Unexpected decode error"

    invoke-direct {v0, v1, p1}, Lf5/f;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final decode(Lf5/g;Lf5/i;Z)Lf5/f;
    .registers 10

    check-cast p1, Lr6/h;

    check-cast p2, Lr6/i;

    :try_start_4
    iget-object v0, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {p0, v0, p3, v1}, Lr6/b;->b(IZ[B)Lr6/d;

    move-result-object p3

    iget-wide v0, p1, Lf5/g;->e:J

    iget-wide v2, p1, Lr6/h;->i:J

    iput-wide v0, p2, Lf5/i;->b:J

    iput-object p3, p2, Lr6/i;->d:Lr6/d;

    const-wide v4, 0x7fffffffffffffffL

    cmp-long p1, v2, v4

    if-nez p1, :cond_27

    goto :goto_28

    :cond_27
    move-wide v0, v2

    :goto_28
    iput-wide v0, p2, Lr6/i;->e:J

    iget p1, p2, Lf5/a;->a:I

    const p3, 0x7fffffff

    and-int/2addr p1, p3

    iput p1, p2, Lf5/a;->a:I
    :try_end_32
    .catch Lr6/f; {:try_start_4 .. :try_end_32} :catch_34

    const/4 p1, 0x0

    return-object p1

    :catch_34
    move-exception p1

    return-object p1
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr6/b;->a:Ljava/lang/String;

    return-object v0
.end method
