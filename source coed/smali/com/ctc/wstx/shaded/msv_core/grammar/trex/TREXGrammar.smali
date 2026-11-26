###### Class com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar (com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

.field public final namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

.field protected final parentGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

.field public final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->parentGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-void
.end method


# virtual methods
.method public final getParentGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->parentGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-object v0
.end method

.method public getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar.RefContainer (com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar$RefContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RefContainer"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    return-object p1
.end method
