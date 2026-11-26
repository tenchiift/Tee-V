###### Class com.ctc.wstx.shaded.msv_core.reader.IgnoreState (com.ctc.wstx.shaded.msv_core.reader.IgnoreState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/State;


# instance fields
.field private depth:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;->depth:I

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 4

    return-void
.end method

.method public final endDocument()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popState()V

    return-void
.end method

.method public final endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;->depth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;->depth:I

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popState()V

    :cond_d
    return-void
.end method

.method public final startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;->depth:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;->depth:I

    return-void
.end method
