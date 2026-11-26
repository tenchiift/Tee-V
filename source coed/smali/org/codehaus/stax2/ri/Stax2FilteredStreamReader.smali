###### Class org.codehaus.stax2.ri.Stax2FilteredStreamReader (org.codehaus.stax2.ri.Stax2FilteredStreamReader)
.class public Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;
.super Lorg/codehaus/stax2/util/StreamReader2Delegate;

# interfaces
.implements Ljavax/xml/stream/XMLStreamConstants;


# instance fields
.field final mFilter:Ljavax/xml/stream/StreamFilter;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/StreamFilter;)V
    .registers 3

    invoke-static {p1}, Lorg/codehaus/stax2/ri/Stax2ReaderAdapter;->wrapIfNecessary(Ljavax/xml/stream/XMLStreamReader;)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/util/StreamReader2Delegate;-><init>(Lorg/codehaus/stax2/XMLStreamReader2;)V

    iput-object p2, p0, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;->mFilter:Ljavax/xml/stream/StreamFilter;

    return-void
.end method


# virtual methods
.method public next()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lorg/codehaus/stax2/util/StreamReader2Delegate;->_delegate2:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;->mFilter:Ljavax/xml/stream/StreamFilter;

    invoke-interface {v1, p0}, Ljavax/xml/stream/StreamFilter;->accept(Ljavax/xml/stream/XMLStreamReader;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_13

    :cond_f
    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    :goto_13
    return v0
.end method

.method public nextTag()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lorg/codehaus/stax2/util/StreamReader2Delegate;->_delegate2:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->nextTag()I

    move-result v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;->mFilter:Ljavax/xml/stream/StreamFilter;

    invoke-interface {v1, p0}, Ljavax/xml/stream/StreamFilter;->accept(Ljavax/xml/stream/XMLStreamReader;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0
.end method
