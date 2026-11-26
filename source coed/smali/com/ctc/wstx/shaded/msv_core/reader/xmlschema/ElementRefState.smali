###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementRefState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementRefState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "ref"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState$1;

    invoke-direct {v3, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveQNameRef(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_1d

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_1d
    return-object v0

    :cond_1e
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementRefState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementRefState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    return-object p1
.end method
