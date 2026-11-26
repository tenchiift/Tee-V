###### Class ce.b (ce.b)
.class public final Lce/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lde/a;

.field public final b:Lle/u$b;

.field public final c:Lle/u$a;

.field public d:[B


# direct methods
.method public constructor <init>(Lde/a;Lle/u$b;)V
    .registers 4

    sget-object v0, Lle/u$a;->b:Lle/u$a;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lce/b;-><init>(Lde/a;Lle/u$b;I)V

    return-void
.end method

.method public constructor <init>(Lde/a;Lle/u$b;I)V
    .registers 4

    sget-object p3, Lle/u$a;->b:Lle/u$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lce/b;->a:Lde/a;

    iput-object p2, p0, Lce/b;->b:Lle/u$b;

    iput-object p3, p0, Lce/b;->c:Lle/u$a;

    return-void
.end method

.method public constructor <init>(Ljava/io/DataInputStream;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1, p2}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object p2

    iput-object p2, p0, Lce/b;->a:Lde/a;

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p2

    invoke-static {p2}, Lle/u$b;->a(I)Lle/u$b;

    move-result-object p2

    iput-object p2, p0, Lce/b;->b:Lle/u$b;

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    sget-object p2, Lle/u$a;->e:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lle/u$a;

    iput-object p1, p0, Lce/b;->c:Lle/u$a;

    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 4

    iget-object v0, p0, Lce/b;->d:[B

    if-nez v0, :cond_34

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_10
    iget-object v2, p0, Lce/b;->a:Lde/a;

    invoke-virtual {v2, v1}, Lde/a;->z(Ljava/io/DataOutputStream;)V

    iget-object v2, p0, Lce/b;->b:Lle/u$b;

    iget v2, v2, Lle/u$b;->a:I

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-object v2, p0, Lce/b;->c:Lle/u$a;

    iget v2, v2, Lle/u$a;->a:I

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_26} :catch_2d

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lce/b;->d:[B

    goto :goto_34

    :catch_2d
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_34
    :goto_34
    iget-object v0, p0, Lce/b;->d:[B

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lce/b;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    invoke-virtual {p0}, Lce/b;->a()[B

    move-result-object v0

    check-cast p1, Lce/b;

    invoke-virtual {p1}, Lce/b;->a()[B

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    invoke-virtual {p0}, Lce/b;->a()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lce/b;->a:Lde/a;

    iget-object v0, v0, Lde/a;->b:Ljava/lang/String;

    iget-object v1, p0, Lce/b;->c:Lle/u$a;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lce/b;->b:Lle/u$b;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".\t"

    const-string v4, "\t"

    invoke-static {v0, v3, v1, v4, v2}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
