###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.IncludeState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.IncludeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IncludeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;-><init>()V

    return-void
.end method


# virtual methods
.method public startSelf()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    :try_start_7
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    invoke-virtual {v2, p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->schemaIncluded(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    invoke-virtual {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    :try_end_19
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_7 .. :try_end_19} :catch_19

    :catch_19
    return-void
.end method
