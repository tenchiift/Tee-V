###### Class org.codehaus.stax2.io.Stax2ReferentialSource (org.codehaus.stax2.io.Stax2ReferentialSource)
.class public abstract Lorg/codehaus/stax2/io/Stax2ReferentialSource;
.super Lorg/codehaus/stax2/io/Stax2Source;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/io/Stax2Source;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract constructInputStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract constructReader()Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getReference()Ljava/net/URL;
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    invoke-super {p0}, Lorg/codehaus/stax2/io/Stax2Source;->getSystemId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lorg/codehaus/stax2/io/Stax2ReferentialSource;->getReference()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    :cond_e
    return-object v0
.end method
