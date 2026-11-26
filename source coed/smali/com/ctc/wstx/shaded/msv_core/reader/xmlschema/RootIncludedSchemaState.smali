###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.RootIncludedSchemaState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.RootIncludedSchemaState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# instance fields
.field protected topLevelState:Lcom/ctc/wstx/shaded/msv_core/reader/State;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;->topLevelState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "schema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;->topLevelState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    return-object p1

    :cond_d
    const/4 p1, 0x0

    return-object p1
.end method
