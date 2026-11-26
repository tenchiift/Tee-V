###### Class com.ctc.wstx.sr.StreamReaderImpl (com.ctc.wstx.sr.StreamReaderImpl)
.class public interface abstract Lcom/ctc/wstx/sr/StreamReaderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLStreamReader2;


# virtual methods
.method public abstract getAttributeCollector()Lcom/ctc/wstx/sr/AttributeCollector;
.end method

.method public abstract getCurrentEntityDecl()Lcom/ctc/wstx/ent/EntityDecl;
.end method

.method public abstract getInputElementStack()Lcom/ctc/wstx/sr/InputElementStack;
.end method

.method public abstract isNamespaceAware()Z
.end method

.method public abstract withStartElement(Lcom/ctc/wstx/sr/ElemCallback;Ljavax/xml/stream/Location;)Ljava/lang/Object;
.end method
