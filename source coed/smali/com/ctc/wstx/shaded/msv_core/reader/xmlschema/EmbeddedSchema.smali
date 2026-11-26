###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.EmbeddedSchema (com.ctc.wstx.shaded.msv_core.reader.xmlschema.EmbeddedSchema)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;
.super Ljava/lang/Object;


# instance fields
.field private schemaElement:Lorg/w3c/dom/Element;

.field private systemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/w3c/dom/Element;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->systemId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->schemaElement:Lorg/w3c/dom/Element;

    return-void
.end method


# virtual methods
.method public getSchemaElement()Lorg/w3c/dom/Element;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->schemaElement:Lorg/w3c/dom/Element;

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->systemId:Ljava/lang/String;

    return-object v0
.end method
