###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.DataState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.DataState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field protected baseTypeName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

.field protected except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field protected typeBuilder:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "except"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->dataExcept(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "param"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->dataParam(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_2a
    const/4 p1, 0x0

    return-object p1
.end method

.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    :try_start_4
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v1, :cond_f

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_f

    :catch_d
    move-exception v1

    goto :goto_20

    :cond_f
    :goto_f
    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->typeBuilder:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;->createDatatype()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->baseTypeName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0
    :try_end_1f
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_4 .. :try_end_1f} :catch_d

    return-object v0

    :goto_20
    const-string v2, "RELAXNGReader.InvalidParameters"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v1, :cond_d

    const-string v1, "RELAXNGReader.MultipleExcept"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_d
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public startSelf()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "type"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getCollapsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_19

    const-string v1, "GrammarReader.MissingAttribute"

    const-string v3, "data"

    invoke-virtual {v0, v1, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_37

    :cond_19
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->baseTypeName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    :try_start_22
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getCurrentDatatypeLibrary()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatypeBuilder(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->typeBuilder:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;
    :try_end_2c
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_22 .. :try_end_2c} :catch_2d

    goto :goto_37

    :catch_2d
    move-exception v2

    const-string v3, "RELAXNGReader.UndefinedDataType1"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_37
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->typeBuilder:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;

    if-nez v0, :cond_3f

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;->typeBuilder:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;

    :cond_3f
    return-void
.end method
