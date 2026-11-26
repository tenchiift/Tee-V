###### Class ue.b (ue.b)
.class public final Lue/b;
.super Lue/a;


# instance fields
.field public final f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lue/d;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lqe/b0;

    const-string v1, "XZ Stream or its Index has grown too big"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lue/a;-><init>(Lqe/b0;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lue/b;->f:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/b0;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lue/a;->a(JJ)V

    new-instance v0, Lue/d;

    invoke-direct {v0, p1, p2, p3, p4}, Lue/d;-><init>(JJ)V

    iget-object p1, p0, Lue/b;->f:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Ljava/io/OutputStream;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    new-instance v1, Ljava/util/zip/CheckedOutputStream;

    invoke-direct {v1, p1, v0}, Ljava/util/zip/CheckedOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Checksum;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/zip/CheckedOutputStream;->write(I)V

    iget-wide v3, p0, Lue/a;->e:J

    invoke-static {v1, v3, v4}, Lse/b;->s(Ljava/io/OutputStream;J)V

    iget-object v3, p0, Lue/b;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v4, :cond_2f

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lue/d;

    iget-wide v7, v6, Lue/d;->a:J

    invoke-static {v1, v7, v8}, Lse/b;->s(Ljava/io/OutputStream;J)V

    iget-wide v6, v6, Lue/d;->b:J

    invoke-static {v1, v6, v7}, Lse/b;->s(Ljava/io/OutputStream;J)V

    goto :goto_1a

    :cond_2f
    iget-wide v3, p0, Lue/a;->e:J

    invoke-static {v3, v4}, La8/d;->n(J)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    int-to-long v3, v3

    iget-wide v5, p0, Lue/a;->d:J

    add-long/2addr v3, v5

    const-wide/16 v5, 0x4

    add-long/2addr v3, v5

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x3

    and-long/2addr v3, v5

    long-to-int v4, v3

    :goto_43
    if-lez v4, :cond_4b

    invoke-virtual {v1, v2}, Ljava/util/zip/CheckedOutputStream;->write(I)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_43

    :cond_4b
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    :goto_4f
    const/4 v3, 0x4

    if-ge v2, v3, :cond_5e

    mul-int/lit8 v3, v2, 0x8

    ushr-long v3, v0, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4f

    :cond_5e
    return-void
.end method
