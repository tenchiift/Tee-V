###### Class org.codehaus.stax2.io.Stax2Source (org.codehaus.stax2.io.Stax2Source)
.class public abstract Lorg/codehaus/stax2/io/Stax2Source;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/transform/Source;


# instance fields
.field protected mEncoding:Ljava/lang/String;

.field protected mPublicId:Ljava/lang/String;

.field protected mSystemId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

.method public getEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/io/Stax2Source;->mEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/io/Stax2Source;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getReference()Ljava/net/URL;
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/io/Stax2Source;->mSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/io/Stax2Source;->mEncoding:Ljava/lang/String;

    return-void
.end method

.method public setPublicId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/io/Stax2Source;->mPublicId:Ljava/lang/String;

    return-void
.end method

.method public setSystemId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/io/Stax2Source;->mSystemId:Ljava/lang/String;

    return-void
.end method
