###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.trex.TREXIslandSchemaReader (com.ctc.wstx.shaded.msv_core.relaxns.reader.trex.TREXIslandSchemaReader)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/trex/TREXIslandSchemaReader;
.super Lorg/xml/sax/helpers/XMLFilterImpl;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;


# instance fields
.field private final baseReader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;)V
    .registers 2

    invoke-direct {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/trex/TREXIslandSchemaReader;->baseReader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    invoke-virtual {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method


# virtual methods
.method public final getSchema()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/trex/TREXIslandSchemaReader;->baseReader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V

    return-object v1
.end method
