###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.RootState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.RootState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->wrapUp()V

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method
