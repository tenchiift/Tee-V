###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;


# instance fields
.field private final baseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

.field private final facets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;",
            ">;"
        }
    .end annotation
.end field

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->facets:Ljava/util/List;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-object p0
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->facets:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 12

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->facets:Ljava/util/List;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->facets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-object p1

    :cond_b
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;

    invoke-direct {v3, p0, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;ILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, p1, p2, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    return-object v1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

.field final synthetic val$facetSize:I

.field final synthetic val$localName:Ljava/lang/String;

.field final synthetic val$nsUri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$facetSize:I

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$nsUri:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$localName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1a
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$facetSize:I

    if-ge v1, v2, :cond_32

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->value:Ljava/lang/String;

    iget-boolean v5, v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->fixed:Z

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->context:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;

    invoke-virtual {v0, v3, v4, v5, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_32
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$nsUri:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$1;->val$localName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator.Facet (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator$Facet)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Facet"
.end annotation


# instance fields
.field context:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;

.field fixed:Z

.field name:Ljava/lang/String;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

.field value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 6

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->value:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->fixed:Z

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator$Facet;->context:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;

    return-void
.end method
