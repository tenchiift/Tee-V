###### Class le.p (le.p)
.class public final Lle/p;
.super Lle/h;


# instance fields
.field public final c:[B

.field public transient d:Ljava/lang/String;


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-object p1, p0, Lle/p;->c:[B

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

    iget-object v0, p0, Lle/p;->c:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lle/p;->d:Ljava/lang/String;

    if-nez v0, :cond_c

    iget-object v0, p0, Lle/p;->c:[B

    invoke-static {v0}, Lne/b;->a([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lle/p;->d:Ljava/lang/String;

    :cond_c
    iget-object v0, p0, Lle/p;->d:Ljava/lang/String;

    return-object v0
.end method
