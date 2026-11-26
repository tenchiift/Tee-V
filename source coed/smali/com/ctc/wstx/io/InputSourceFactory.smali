###### Class com.ctc.wstx.io.InputSourceFactory (com.ctc.wstx.io.InputSourceFactory)
.class public final Lcom/ctc/wstx/io/InputSourceFactory;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructCharArraySource(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;[CIILjavax/xml/stream/Location;Ljava/net/URL;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 16

    invoke-interface {p5}, Ljavax/xml/stream/Location;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p6}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v8

    new-instance v1, Lcom/ctc/wstx/io/CharArraySource;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/ctc/wstx/io/CharArraySource;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;[CIILjavax/xml/stream/Location;Lcom/ctc/wstx/io/SystemId;)V

    return-object v1
.end method

.method public static constructDocumentSource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)Lcom/ctc/wstx/io/BranchingReaderSource;
    .registers 12

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getBaseURL()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-static {v0}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p3

    :cond_a
    move-object v3, p3

    new-instance v0, Lcom/ctc/wstx/io/BranchingReaderSource;

    move-object v1, p0

    move-object v2, p2

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/io/BranchingReaderSource;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)V

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputTotal()I

    move-result p0

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputRow()I

    move-result p2

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputColumn()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {v0, p0, p2, p1}, Lcom/ctc/wstx/io/ReaderSource;->setInputOffsets(III)V

    :cond_26
    return-object v0
.end method

.method public static constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;
    .registers 16

    new-instance v0, Lcom/ctc/wstx/io/ReaderSource;

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p4

    move-object v5, p5

    move-object v6, p7

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/io/ReaderSource;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)V

    if-eqz p3, :cond_1e

    invoke-virtual {p3}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputTotal()I

    move-result p0

    invoke-virtual {p3}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputRow()I

    move-result p1

    invoke-virtual {p3}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputColumn()I

    move-result p2

    neg-int p2, p2

    invoke-virtual {v0, p0, p1, p2}, Lcom/ctc/wstx/io/ReaderSource;->setInputOffsets(III)V

    :cond_1e
    return-object v0
.end method
