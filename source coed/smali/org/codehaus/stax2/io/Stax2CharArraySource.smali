###### Class org.codehaus.stax2.io.Stax2CharArraySource (org.codehaus.stax2.io.Stax2CharArraySource)
.class public Lorg/codehaus/stax2/io/Stax2CharArraySource;
.super Lorg/codehaus/stax2/io/Stax2BlockSource;


# instance fields
.field final mBuffer:[C

.field final mLength:I

.field final mStart:I


# direct methods
.method public constructor <init>([CII)V
    .registers 4

    invoke-direct {p0}, Lorg/codehaus/stax2/io/Stax2BlockSource;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mBuffer:[C

    iput p2, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mStart:I

    iput p3, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mLength:I

    return-void
.end method


# virtual methods
.method public constructInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public constructReader()Ljava/io/Reader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/CharArrayReader;

    iget-object v1, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mBuffer:[C

    iget v2, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mStart:I

    iget v3, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mLength:I

    invoke-direct {v0, v1, v2, v3}, Ljava/io/CharArrayReader;-><init>([CII)V

    return-object v0
.end method

.method public getBuffer()[C
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mBuffer:[C

    return-object v0
.end method

.method public getBufferLength()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mLength:I

    return v0
.end method

.method public getBufferStart()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/io/Stax2CharArraySource;->mStart:I

    return v0
.end method
