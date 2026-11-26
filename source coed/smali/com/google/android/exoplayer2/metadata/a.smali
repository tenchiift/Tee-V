###### Class com.google.android.exoplayer2.metadata.a (com.google.android.exoplayer2.metadata.a)
.class public final Lcom/google/android/exoplayer2/metadata/a;
.super Lcom/google/android/exoplayer2/a;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final a:Ly5/a$a;

.field public final b:Lc5/n1$b;

.field public final c:Landroid/os/Handler;

.field public final d:Ly5/b;

.field public e:Lk7/c;

.field public f:Z

.field public g:Z

.field public h:J

.field public i:J

.field public j:Lcom/google/android/exoplayer2/metadata/Metadata;


# direct methods
.method public constructor <init>(Lc5/n1$b;Landroid/os/Looper;)V
    .registers 4

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/google/android/exoplayer2/a;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->b:Lc5/n1$b;

    if-nez p2, :cond_a

    const/4 p1, 0x0

    goto :goto_11

    :cond_a
    sget p1, Ld7/j0;->a:I

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    :goto_11
    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->c:Landroid/os/Handler;

    sget-object p1, Ly5/a;->a:Ly5/a$a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->a:Ly5/a$a;

    new-instance p1, Ly5/b;

    invoke-direct {p1}, Ly5/b;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->d:Ly5/b;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/exoplayer2/metadata/Metadata;Ljava/util/ArrayList;)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v2, v1

    if-ge v0, v2, :cond_48

    aget-object v2, v1, v0

    invoke-interface {v2}, Lcom/google/android/exoplayer2/metadata/Metadata$Entry;->p()Lcom/google/android/exoplayer2/Format;

    move-result-object v2

    if-eqz v2, :cond_40

    iget-object v3, p0, Lcom/google/android/exoplayer2/metadata/a;->a:Ly5/a$a;

    invoke-virtual {v3, v2}, Ly5/a$a;->b(Lcom/google/android/exoplayer2/Format;)Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-virtual {v3, v2}, Ly5/a$a;->a(Lcom/google/android/exoplayer2/Format;)Lk7/c;

    move-result-object v2

    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/google/android/exoplayer2/metadata/Metadata$Entry;->F()[B

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lcom/google/android/exoplayer2/metadata/a;->d:Ly5/b;

    invoke-virtual {v3}, Lf5/g;->f()V

    array-length v4, v1

    invoke-virtual {v3, v4}, Lf5/g;->i(I)V

    iget-object v4, v3, Lf5/g;->c:Ljava/nio/ByteBuffer;

    sget v5, Ld7/j0;->a:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Lf5/g;->j()V

    invoke-virtual {v2, v3}, Lk7/c;->h(Ly5/b;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v1

    if-eqz v1, :cond_45

    invoke-virtual {p0, v1, p2}, Lcom/google/android/exoplayer2/metadata/a;->a(Lcom/google/android/exoplayer2/metadata/Metadata;Ljava/util/ArrayList;)V

    goto :goto_45

    :cond_40
    aget-object v1, v1, v0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_45
    :goto_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_48
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "MetadataRenderer"

    return-object v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_f

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->b:Lc5/n1$b;

    invoke-virtual {v0, p1}, Lc5/n1$b;->r(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    const/4 p1, 0x1

    return p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final isEnded()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/metadata/a;->g:Z

    return v0
.end method

.method public final isReady()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final onDisabled()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    iput-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->e:Lk7/c;

    return-void
.end method

.method public final onPositionReset(JZ)V
    .registers 4

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/metadata/a;->f:Z

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/metadata/a;->g:Z

    return-void
.end method

.method public final onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V
    .registers 6

    const/4 p2, 0x0

    aget-object p1, p1, p2

    iget-object p2, p0, Lcom/google/android/exoplayer2/metadata/a;->a:Ly5/a$a;

    invoke-virtual {p2, p1}, Ly5/a$a;->a(Lcom/google/android/exoplayer2/Format;)Lk7/c;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/a;->e:Lk7/c;

    return-void
.end method

.method public final render(JJ)V
    .registers 9

    const/4 p3, 0x1

    const/4 p4, 0x1

    :cond_2
    :goto_2
    if-eqz p4, :cond_95

    iget-boolean p4, p0, Lcom/google/android/exoplayer2/metadata/a;->f:Z

    const/4 v0, 0x0

    if-nez p4, :cond_61

    iget-object p4, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez p4, :cond_61

    iget-object p4, p0, Lcom/google/android/exoplayer2/metadata/a;->d:Ly5/b;

    invoke-virtual {p4}, Lf5/g;->f()V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object v1

    invoke-virtual {p0, v1, p4, v0}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result v2

    const/4 v3, -0x4

    if-ne v2, v3, :cond_55

    const/4 v1, 0x4

    invoke-virtual {p4, v1}, Lf5/a;->g(I)Z

    move-result v1

    if-eqz v1, :cond_27

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/metadata/a;->f:Z

    goto :goto_61

    :cond_27
    iget-wide v1, p0, Lcom/google/android/exoplayer2/metadata/a;->h:J

    iput-wide v1, p4, Ly5/b;->i:J

    invoke-virtual {p4}, Lf5/g;->j()V

    iget-object v1, p0, Lcom/google/android/exoplayer2/metadata/a;->e:Lk7/c;

    sget v2, Ld7/j0;->a:I

    invoke-virtual {v1, p4}, Lk7/c;->h(Ly5/b;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v1

    if-eqz v1, :cond_61

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v3, v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0, v1, v2}, Lcom/google/android/exoplayer2/metadata/a;->a(Lcom/google/android/exoplayer2/metadata/Metadata;Ljava/util/ArrayList;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_61

    new-instance v1, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v1, v2}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-wide v1, p4, Lf5/g;->e:J

    iput-wide v1, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    goto :goto_61

    :cond_55
    const/4 p4, -0x5

    if-ne v2, p4, :cond_61

    iget-object p4, v1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p4, Lcom/google/android/exoplayer2/Format;->p:J

    iput-wide v1, p0, Lcom/google/android/exoplayer2/metadata/a;->h:J

    :cond_61
    :goto_61
    iget-object p4, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz p4, :cond_88

    iget-wide v1, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    cmp-long v3, v1, p1

    if-gtz v3, :cond_88

    iget-object v1, p0, Lcom/google/android/exoplayer2/metadata/a;->c:Landroid/os/Handler;

    if-eqz v1, :cond_77

    invoke-virtual {v1, v0, p4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    goto :goto_7c

    :cond_77
    iget-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->b:Lc5/n1$b;

    invoke-virtual {v0, p4}, Lc5/n1$b;->r(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    :goto_7c
    const/4 p4, 0x0

    iput-object p4, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/metadata/a;->i:J

    const/4 p4, 0x1

    goto :goto_89

    :cond_88
    const/4 p4, 0x0

    :goto_89
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/metadata/a;->f:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v0, :cond_2

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/metadata/a;->g:Z

    goto/16 :goto_2

    :cond_95
    return-void
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)I
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/metadata/a;->a:Ly5/a$a;

    invoke-virtual {v0, p1}, Ly5/a$a;->b(Lcom/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->E:Ljava/lang/Class;

    if-nez p1, :cond_e

    const/4 p1, 0x4

    return p1

    :cond_e
    const/4 p1, 0x2

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method
