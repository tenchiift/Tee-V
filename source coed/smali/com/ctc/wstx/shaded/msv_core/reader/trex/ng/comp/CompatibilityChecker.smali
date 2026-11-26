###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompatibilityChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompatibilityChecker)
.class abstract Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;
.super Ljava/lang/Object;


# instance fields
.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

.field protected final reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    return-void
.end method


# virtual methods
.method public reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->setCompatibility(Z)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v0, p2, p3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public abstract setCompatibility(Z)V
.end method
