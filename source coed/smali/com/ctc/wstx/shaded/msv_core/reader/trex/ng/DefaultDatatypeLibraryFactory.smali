###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.DefaultDatatypeLibraryFactory (com.ctc.wstx.shaded.msv_core.reader.trex.ng.DefaultDatatypeLibraryFactory)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;


# instance fields
.field private compatibilityLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

.field private final loader:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

.field private xsdlib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/helpers/DatatypeLibraryLoader;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/helpers/DatatypeLibraryLoader;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->loader:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-void
.end method


# virtual methods
.method public createDatatypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->loader:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;->createDatatypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/BuiltinDatatypeLibrary;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/BuiltinDatatypeLibrary;

    return-object p1

    :cond_14
    const-string v0, "http://www.w3.org/2001/XMLSchema-datatypes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_3d

    :cond_25
    const-string v0, "http://relaxng.org/ns/compatibility/datatypes/1.0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->compatibilityLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    if-nez p1, :cond_38

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/CompatibilityDatatypeLibrary;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/CompatibilityDatatypeLibrary;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->compatibilityLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    :cond_38
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->compatibilityLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    return-object p1

    :cond_3b
    const/4 p1, 0x0

    return-object p1

    :cond_3d
    :goto_3d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->xsdlib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    if-nez p1, :cond_48

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DataTypeLibraryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DataTypeLibraryImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->xsdlib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    :cond_48
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;->xsdlib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    return-object p1
.end method
