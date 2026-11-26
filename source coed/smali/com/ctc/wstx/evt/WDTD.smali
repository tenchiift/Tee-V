###### Class com.ctc.wstx.evt.WDTD (com.ctc.wstx.evt.WDTD)
.class public Lcom/ctc/wstx/evt/WDTD;
.super Lorg/codehaus/stax2/ri/evt/DTDEventImpl;


# instance fields
.field mEntities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/EntityDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field mNotations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field final mSubset:Lcom/ctc/wstx/dtd/DTDSubset;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/evt/WDTD;->mEntities:Ljava/util/List;

    iput-object p1, p0, Lcom/ctc/wstx/evt/WDTD;->mNotations:Ljava/util/List;

    iput-object p1, p0, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/evt/WDTD;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/evt/WDTD;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/ctc/wstx/evt/WDTD;->mEntities:Ljava/util/List;

    iput-object p2, p1, Lcom/ctc/wstx/evt/WDTD;->mNotations:Ljava/util/List;

    iput-object p6, p1, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    return-void
.end method


# virtual methods
.method public getEntities()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/EntityDeclaration;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mEntities:Ljava/util/List;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    if-eqz v0, :cond_15

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mEntities:Ljava/util/List;

    :cond_15
    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mEntities:Ljava/util/List;

    return-object v0
.end method

.method public getNotations()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mNotations:Ljava/util/List;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    if-eqz v0, :cond_15

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ctc/wstx/evt/WDTD;->mSubset:Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/DTDSubset;->getNotationList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mNotations:Ljava/util/List;

    :cond_15
    iget-object v0, p0, Lcom/ctc/wstx/evt/WDTD;->mNotations:Ljava/util/List;

    return-object v0
.end method
