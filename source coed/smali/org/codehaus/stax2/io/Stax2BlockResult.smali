###### Class org.codehaus.stax2.io.Stax2BlockResult (org.codehaus.stax2.io.Stax2BlockResult)
.class public abstract Lorg/codehaus/stax2/io/Stax2BlockResult;
.super Lorg/codehaus/stax2/io/Stax2Result;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/io/Stax2Result;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract constructOutputStream()Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract constructWriter()Ljava/io/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
