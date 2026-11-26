###### Class com.ctc.wstx.dtd.DTDElement (com.ctc.wstx.dtd.DTDElement)
.class public final Lcom/ctc/wstx/dtd/DTDElement;
.super Ljava/lang/Object;


# instance fields
.field mAllowedContent:I

.field mAnyDefaults:Z

.field mAnyFixed:Z

.field mAttrMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation
.end field

.field mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

.field final mLocation:Ljavax/xml/stream/Location;

.field final mName:Lcom/ctc/wstx/util/PrefixedName;

.field mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

.field final mNsAware:Z

.field mNsDefaults:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation
.end field

.field mSpecAttrList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation
.end field

.field mValidateAttrs:Z

.field mValidator:Lcom/ctc/wstx/dtd/StructValidator;

.field final mXml11:Z


# direct methods
.method private constructor <init>(Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;IZZ)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mLocation:Ljavax/xml/stream/Location;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidator:Lcom/ctc/wstx/dtd/StructValidator;

    iput p4, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    iput-boolean p5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iput-boolean p6, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    return-void
.end method

.method public static createDefined(Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;I)Lcom/ctc/wstx/dtd/DTDElement;
    .registers 13

    const/4 v0, 0x5

    if-ne p4, v0, :cond_8

    const-string v0, "trying to use XMLValidator.CONTENT_ALLOW_UNDEFINED via createDefined()"

    invoke-static {v0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_8
    new-instance v1, Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result v6

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->isXml11()Z

    move-result v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/dtd/DTDElement;-><init>(Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;IZZ)V

    return-object v1
.end method

.method public static createPlaceholder(Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/DTDElement;
    .registers 10

    new-instance v0, Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result v5

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->isXml11()Z

    move-result v6

    const/4 v3, 0x0

    const/4 v4, 0x5

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/dtd/DTDElement;-><init>(Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;IZZ)V

    return-object v0
.end method

.method private doAddAttribute(Ljava/util/Map;Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDAttribute;Ljava/util/List;Z)Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;",
            "Lcom/ctc/wstx/sr/InputProblemReporter;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;Z)",
            "Lcom/ctc/wstx/dtd/DTDAttribute;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/ctc/wstx/dtd/DTDAttribute;

    if-eqz v6, :cond_19

    sget-object v2, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_ATTR_DECL:Ljava/lang/String;

    sget-object v3, Lcom/ctc/wstx/cfg/ErrorConsts;->W_DTD_DUP_ATTR:Ljava/lang/String;

    iget-object v5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    const/4 v1, 0x0

    move-object v0, p2

    invoke-interface/range {v0 .. v5}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportProblem(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v6

    :cond_19
    move-object v0, p2

    invoke-virtual {p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->getValueType()I

    move-result p2

    const/4 v1, 0x2

    if-eq p2, v1, :cond_5c

    const/4 v1, 0x7

    if-eq p2, v1, :cond_25

    goto :goto_82

    :cond_25
    if-eqz p5, :cond_59

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    if-eqz p2, :cond_59

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p5, "Invalid notation attribute \'"

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, "\' for element <"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, ">: already had notation attribute \'"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {p5}, Lcom/ctc/wstx/dtd/DTDAttribute;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, "\'"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;)V

    :cond_59
    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    goto :goto_82

    :cond_5c
    if-eqz p5, :cond_80

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    if-eqz p2, :cond_80

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p5, "Invalid id attribute \"{0}\" for element <{1}>: already had id attribute \""

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {p5}, Lcom/ctc/wstx/dtd/DTDAttribute;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, "\""

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-interface {v0, p2, v4, p5}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_80
    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    :goto_82
    invoke-interface {p1, v4, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_8a

    invoke-interface {p4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8a
    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    if-nez p1, :cond_94

    invoke-virtual {p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->isFixed()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    :cond_94
    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    if-nez p1, :cond_9e

    invoke-virtual {p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->needsValidation()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    :cond_9e
    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    if-nez p1, :cond_a8

    invoke-virtual {p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->hasDefaultValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    :cond_a8
    const/4 p1, 0x0

    return-object p1
.end method

.method private getSpecialList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    :cond_b
    return-object v0
.end method

.method private verifyUndefined()V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_a

    const-string v0, "redefining defined element spec"

    invoke-static {v0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_a
    return-void
.end method


# virtual methods
.method public addAttribute(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/PrefixedName;ILcom/ctc/wstx/dtd/DefaultAttrValue;Lcom/ctc/wstx/util/WordResolver;Z)Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    if-nez v1, :cond_b

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    :cond_b
    invoke-virtual/range {p4 .. p4}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->isSpecial()Z

    move-result v2

    const/4 v6, 0x0

    if-eqz v2, :cond_18

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialList()Ljava/util/List;

    move-result-object v2

    move-object v4, v2

    goto :goto_19

    :cond_18
    move-object v4, v6

    :goto_19
    if-nez v4, :cond_1e

    const/4 v2, -0x1

    const/4 v10, -0x1

    goto :goto_23

    :cond_1e
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    move v10, v2

    :goto_23
    packed-switch p3, :pswitch_data_d0

    invoke-static {}, Lcom/ctc/wstx/util/ExceptionUtil;->throwGenericInternal()V

    move-object v0, p0

    move-object v2, p1

    move/from16 v5, p6

    move-object v3, v6

    goto/16 :goto_c7

    :pswitch_30
    new-instance v7, Lcom/ctc/wstx/dtd/DTDNmTokensAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDNmTokensAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    :goto_3d
    move-object v0, p0

    move-object v2, p1

    move/from16 v5, p6

    move-object v3, v7

    goto/16 :goto_c7

    :pswitch_44
    new-instance v7, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_52
    new-instance v7, Lcom/ctc/wstx/dtd/DTDNotationAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    move-object/from16 v13, p5

    invoke-direct/range {v7 .. v13}, Lcom/ctc/wstx/dtd/DTDNotationAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZLcom/ctc/wstx/util/WordResolver;)V

    goto :goto_3d

    :pswitch_62
    new-instance v7, Lcom/ctc/wstx/dtd/DTDEntitiesAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDEntitiesAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_70
    new-instance v7, Lcom/ctc/wstx/dtd/DTDEntityAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDEntityAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_7e
    new-instance v7, Lcom/ctc/wstx/dtd/DTDIdRefsAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDIdRefsAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_8c
    new-instance v7, Lcom/ctc/wstx/dtd/DTDIdRefAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDIdRefAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_9a
    new-instance v7, Lcom/ctc/wstx/dtd/DTDIdAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDIdAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto :goto_3d

    :pswitch_a8
    new-instance v7, Lcom/ctc/wstx/dtd/DTDEnumAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    move-object/from16 v13, p5

    invoke-direct/range {v7 .. v13}, Lcom/ctc/wstx/dtd/DTDEnumAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZLcom/ctc/wstx/util/WordResolver;)V

    goto :goto_3d

    :pswitch_b8
    new-instance v7, Lcom/ctc/wstx/dtd/DTDCdataAttr;

    iget-boolean v11, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v12, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDCdataAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    goto/16 :goto_3d

    :goto_c7
    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDElement;->doAddAttribute(Ljava/util/Map;Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDAttribute;Ljava/util/List;Z)Lcom/ctc/wstx/dtd/DTDAttribute;

    move-result-object v1

    move-object v7, v3

    if-nez v1, :cond_cf

    return-object v7

    :cond_cf
    return-object v6

    :pswitch_data_d0
    .packed-switch 0x0
        :pswitch_b8
        :pswitch_a8
        :pswitch_9a
        :pswitch_8c
        :pswitch_7e
        :pswitch_70
        :pswitch_62
        :pswitch_52
        :pswitch_44
        :pswitch_30
    .end packed-switch
.end method

.method public addNsDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/PrefixedName;ILcom/ctc/wstx/dtd/DefaultAttrValue;Z)Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p3, :cond_10

    new-instance v0, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    const/4 v3, -0x1

    move-object v1, p2

    move-object v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    move-object p1, v1

    goto :goto_1f

    :cond_10
    move-object p1, p2

    move-object v2, p4

    new-instance v1, Lcom/ctc/wstx/dtd/DTDCdataAttr;

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v6, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    const/4 v4, -0x1

    move-object v3, v2

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/dtd/DTDCdataAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    move-object v0, v1

    :goto_1f
    invoke-virtual {p1}, Lcom/ctc/wstx/util/PrefixedName;->getPrefix()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_31

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_2c

    goto :goto_31

    :cond_2c
    invoke-virtual {p1}, Lcom/ctc/wstx/util/PrefixedName;->getLocalName()Ljava/lang/String;

    move-result-object p1

    goto :goto_33

    :cond_31
    :goto_31
    const-string p1, ""

    :goto_33
    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    if-nez p2, :cond_3f

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    goto :goto_47

    :cond_3f
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_47

    const/4 p1, 0x0

    return-object p1

    :cond_47
    :goto_47
    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public attrsNeedValidation()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    return v0
.end method

.method public define(Ljavax/xml/stream/Location;Lcom/ctc/wstx/dtd/StructValidator;I)Lcom/ctc/wstx/dtd/DTDElement;
    .registers 12

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDElement;->verifyUndefined()V

    const/4 v0, 0x5

    if-ne p3, v0, :cond_b

    const-string v0, "trying to use CONTENT_ALLOW_UNDEFINED via define()"

    invoke-static {v0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_b
    new-instance v1, Lcom/ctc/wstx/dtd/DTDElement;

    iget-object v3, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-boolean v6, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsAware:Z

    iget-boolean v7, p0, Lcom/ctc/wstx/dtd/DTDElement;->mXml11:Z

    move-object v2, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/dtd/DTDElement;-><init>(Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;IZZ)V

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    iput-object p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    iput-object p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    iput-boolean p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    iput-boolean p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mValidateAttrs:Z

    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    iput-boolean p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    iput-object p1, v1, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    return-object v1
.end method

.method public defineFrom(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDElement;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p3, :cond_5

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDElement;->verifyUndefined()V

    :cond_5
    iget-object v0, p2, Lcom/ctc/wstx/dtd/DTDElement;->mValidator:Lcom/ctc/wstx/dtd/StructValidator;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidator:Lcom/ctc/wstx/dtd/StructValidator;

    iget v0, p2, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/dtd/DTDElement;->mergeMissingAttributesFrom(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDElement;Z)V

    return-void
.end method

.method public getAllowedContent()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    return v0
.end method

.method public getAllowedContentIfSpace()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_7

    const/4 v0, 0x2

    return v0

    :cond_7
    const/4 v0, 0x4

    return v0
.end method

.method public getAttributes()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public getDisplayName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdAttribute()Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mIdAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    return-object v0
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mLocation:Ljavax/xml/stream/Location;

    return-object v0
.end method

.method public getName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public getNotationAttribute()Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNotationAttr:Lcom/ctc/wstx/dtd/DTDAttribute;

    return-object v0
.end method

.method public getNsDefaults()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    return-object v0
.end method

.method public getSpecialAttrs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getSpecialCount()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mSpecAttrList:Ljava/util/ArrayList;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getValidator()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mValidator:Lcom/ctc/wstx/dtd/StructValidator;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/StructValidator;->newInstance()Lcom/ctc/wstx/dtd/StructValidator;

    move-result-object v0

    return-object v0
.end method

.method public hasAttrDefaultValues()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyDefaults:Z

    return v0
.end method

.method public hasFixedAttrs()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAnyFixed:Z

    return v0
.end method

.method public hasNsDefaults()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isDefined()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAllowedContent:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public mergeMissingAttributesFrom(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDElement;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/DTDElement;->getAttributes()Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    if-nez v1, :cond_f

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/dtd/DTDElement;->mAttrMap:Ljava/util/HashMap;

    :cond_f
    move-object v3, v1

    if-eqz v0, :cond_62

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_62

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5c

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/DTDAttribute;->isSpecial()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/ctc/wstx/dtd/DTDAttribute;->cloneWith(I)Lcom/ctc/wstx/dtd/DTDAttribute;

    move-result-object v1

    :goto_50
    move-object v4, p1

    move v7, p3

    move-object v5, v1

    move-object v6, v2

    move-object v2, p0

    goto :goto_58

    :cond_56
    const/4 v2, 0x0

    goto :goto_50

    :goto_58
    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/dtd/DTDElement;->doAddAttribute(Ljava/util/Map;Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDAttribute;Ljava/util/List;Z)Lcom/ctc/wstx/dtd/DTDAttribute;

    goto :goto_5f

    :cond_5c
    move-object v2, p0

    move-object v4, p1

    move v7, p3

    :goto_5f
    move-object p1, v4

    move p3, v7

    goto :goto_20

    :cond_62
    move-object v2, p0

    iget-object p1, p2, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    if-eqz p1, :cond_a0

    iget-object p2, v2, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    if-nez p2, :cond_72

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, v2, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    :cond_72
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7a
    :goto_7a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    iget-object v0, v2, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    invoke-virtual {v0, p3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    iget-object v0, v2, Lcom/ctc/wstx/dtd/DTDElement;->mNsDefaults:Ljava/util/HashMap;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    :cond_a0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDElement;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
