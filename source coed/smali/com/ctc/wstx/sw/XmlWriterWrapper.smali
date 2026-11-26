###### Class com.ctc.wstx.sw.XmlWriterWrapper (com.ctc.wstx.sw.XmlWriterWrapper)
.class public abstract Lcom/ctc/wstx/sw/XmlWriterWrapper;
.super Ljava/io/Writer;


# instance fields
.field private mBuffer:[C

.field protected final mWriter:Lcom/ctc/wstx/sw/XmlWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;)V
    .registers 3

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mBuffer:[C

    iput-object p1, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    return-void
.end method

.method public static wrapWriteCharacters(Lcom/ctc/wstx/sw/XmlWriter;)Lcom/ctc/wstx/sw/XmlWriterWrapper;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/sw/XmlWriterWrapper$TextWrapper;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/sw/XmlWriterWrapper$TextWrapper;-><init>(Lcom/ctc/wstx/sw/XmlWriter;)V

    return-object v0
.end method

.method public static wrapWriteRaw(Lcom/ctc/wstx/sw/XmlWriter;)Lcom/ctc/wstx/sw/XmlWriterWrapper;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/sw/XmlWriterWrapper$RawWrapper;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/sw/XmlWriterWrapper$RawWrapper;-><init>(Lcom/ctc/wstx/sw/XmlWriter;)V

    return-object v0
.end method


# virtual methods
.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/sw/XmlWriter;->close(Z)V

    return-void
.end method

.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->flush()V

    return-void
.end method

.method public final write(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mBuffer:[C

    const/4 v1, 0x1

    if-nez v0, :cond_9

    new-array v0, v1, [C

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mBuffer:[C

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mBuffer:[C

    int-to-char p1, p1

    const/4 v2, 0x0

    aput-char p1, v0, v2

    invoke-virtual {p0, v0, v2, v1}, Lcom/ctc/wstx/sw/XmlWriterWrapper;->write([CII)V

    return-void
.end method

.method public abstract write(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract write(Ljava/lang/String;II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final write([C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/XmlWriterWrapper;->write([CII)V

    return-void
.end method

.method public abstract write([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class com.ctc.wstx.sw.XmlWriterWrapper.RawWrapper (com.ctc.wstx.sw.XmlWriterWrapper$RawWrapper)
.class final Lcom/ctc/wstx/sw/XmlWriterWrapper$RawWrapper;
.super Lcom/ctc/wstx/sw/XmlWriterWrapper;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RawWrapper"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/XmlWriterWrapper;-><init>(Lcom/ctc/wstx/sw/XmlWriter;)V

    return-void
.end method


# virtual methods
.method public final write(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public write([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw([CII)V

    return-void
.end method

###### Class com.ctc.wstx.sw.XmlWriterWrapper.TextWrapper (com.ctc.wstx.sw.XmlWriterWrapper$TextWrapper)
.class Lcom/ctc/wstx/sw/XmlWriterWrapper$TextWrapper;
.super Lcom/ctc/wstx/sw/XmlWriterWrapper;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextWrapper"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/XmlWriterWrapper;-><init>(Lcom/ctc/wstx/sw/XmlWriter;)V

    return-void
.end method


# virtual methods
.method public write(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters(Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    add-int/2addr p3, p2

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters(Ljava/lang/String;)V

    return-void
.end method

.method public write([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriterWrapper;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters([CII)V

    return-void
.end method
