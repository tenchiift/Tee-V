###### Class org.codehaus.stax2.io.Stax2StringSource (org.codehaus.stax2.io.Stax2StringSource)
.class public Lorg/codehaus/stax2/io/Stax2StringSource;
.super Lorg/codehaus/stax2/io/Stax2BlockSource;


# instance fields
.field final mText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/io/Stax2BlockSource;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/io/Stax2StringSource;->mText:Ljava/lang/String;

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
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/StringReader;

    iget-object v1, p0, Lorg/codehaus/stax2/io/Stax2StringSource;->mText:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/io/Stax2StringSource;->mText:Ljava/lang/String;

    return-object v0
.end method
