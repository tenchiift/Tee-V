###### Class le.j (le.j)
.class public abstract Lle/j;
.super Lle/h;


# instance fields
.field public final c:[B

.field public transient d:Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TIA;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-object p1, p0, Lle/j;->c:[B

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/DataOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lle/j;->c:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final c()Ljava/net/InetAddress;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TIA;"
        }
    .end annotation

    iget-object v0, p0, Lle/j;->d:Ljava/net/InetAddress;

    if-nez v0, :cond_14

    :try_start_4
    iget-object v0, p0, Lle/j;->c:[B

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lle/j;->d:Ljava/net/InetAddress;
    :try_end_c
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_c} :catch_d

    goto :goto_14

    :catch_d
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_14
    :goto_14
    iget-object v0, p0, Lle/j;->d:Ljava/net/InetAddress;

    return-object v0
.end method
