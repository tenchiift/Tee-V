###### Class le.h (le.h)
.class public abstract Lle/h;
.super Ljava/lang/Object;


# instance fields
.field public a:[B

.field public transient b:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/io/DataOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lle/h;->a:[B

    if-eqz v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_f
    invoke-virtual {p0, v1}, Lle/h;->a(Ljava/io/DataOutputStream;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_12} :catch_19

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lle/h;->a:[B

    return-void

    :catch_19
    move-exception v0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lle/h;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    if-ne p1, p0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    check-cast p1, Lle/h;

    invoke-virtual {p1}, Lle/h;->b()V

    invoke-virtual {p0}, Lle/h;->b()V

    iget-object v0, p0, Lle/h;->a:[B

    iget-object p1, p1, Lle/h;->a:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lle/h;->b:Ljava/lang/Integer;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lle/h;->b()V

    iget-object v0, p0, Lle/h;->a:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lle/h;->b:Ljava/lang/Integer;

    :cond_13
    iget-object v0, p0, Lle/h;->b:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
