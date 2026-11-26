###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser (com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser)
.class public Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;
.super Ljava/lang/Object;


# static fields
.field public static final TYPE_CDATA:Ljava/lang/String; = "CDATA"

.field public static final TYPE_ENTITIES:Ljava/lang/String; = "ENTITIES"

.field public static final TYPE_ENTITY:Ljava/lang/String; = "ENTITY"

.field public static final TYPE_ENUMERATION:Ljava/lang/String; = "ENUMERATION"

.field public static final TYPE_ID:Ljava/lang/String; = "ID"

.field public static final TYPE_IDREF:Ljava/lang/String; = "IDREF"

.field public static final TYPE_IDREFS:Ljava/lang/String; = "IDREFS"

.field public static final TYPE_NMTOKEN:Ljava/lang/String; = "NMTOKEN"

.field public static final TYPE_NMTOKENS:Ljava/lang/String; = "NMTOKENS"

.field public static final TYPE_NOTATION:Ljava/lang/String; = "NOTATION"

.field private static final XmlLang:Ljava/lang/String; = "xml:lang"

.field static final messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

.field static final strANY:Ljava/lang/String; = "ANY"

.field static final strEMPTY:Ljava/lang/String; = "EMPTY"


# instance fields
.field private charTmp:[C

.field protected final declaredElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private doLexicalPE:Z

.field private dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

.field entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

.field private ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

.field private in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

.field private locale:Ljava/util/Locale;

.field private nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

.field private nameTmp:[C

.field notations:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

.field private resolver:Lorg/xml/sax/EntityResolver;

.field private strTmp:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->charTmp:[C

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0, v1}, Ljava/util/Hashtable;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    return-void
.end method

.method private builtin(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;-><init>(Ljava/lang/String;[C)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private expandEntityInLiteral(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    const/4 v2, 0x1

    if-eqz v1, :cond_14

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    iget-object p2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;->buf:[C

    iget-boolean p3, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isPE:Z

    xor-int/2addr p3, v2

    invoke-direct {p0, p2, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader([CLjava/lang/String;Z)V

    return-void

    :cond_14
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    const/4 v3, 0x0

    if-eqz v1, :cond_2a

    if-nez p3, :cond_24

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "P-013"

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_24
    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)Z

    return-void

    :cond_2a
    if-nez v0, :cond_3c

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne p2, p3, :cond_33

    const-string p2, "V-022"

    goto :goto_35

    :cond_33
    const-string p2, "P-014"

    :goto_35
    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v3

    invoke-direct {p0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3c
    return-void
.end method

.method private externalParameterEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeTextDecl()V

    :cond_5
    :goto_5
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_5

    :cond_1e
    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_5

    :cond_27
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybePEReference()Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_5

    :cond_2e
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeMarkupDecl()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeConditionalSect()Z

    move-result v0

    if-eqz v0, :cond_3d

    goto :goto_5

    :cond_3d
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result p1

    if-nez p1, :cond_52

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "P-059"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_52
    return-void
.end method

.method private fatal(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private fatal(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {v1, v2, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->fatalError(Lorg/xml/sax/SAXParseException;)V

    throw v0
.end method

.method private getFrequency()S
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v0, 0x2

    return v0

    :cond_f
    const/16 v1, 0x2b

    if-ne v0, v1, :cond_1a

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_25

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    return v0

    :cond_25
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    const/4 v0, 0x3

    return v0
.end method

.method private getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1c

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "P-005"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1c
    return-object p2
.end method

.method private getMixed(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const-string v0, ")*"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x29

    const-string v5, "V-014"

    if-nez v1, :cond_9a

    const-string v1, ")"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto/16 :goto_9a

    :cond_1b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_20
    const-string v6, "|"

    invoke-direct {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_6f

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    const/16 v8, 0x7c

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_4e

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p1, v7, v2

    aput-object v8, v7, v3

    const-string v8, "P-042"

    invoke-direct {p0, v8, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4e
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5e

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v2

    const-string v8, "V-015"

    invoke-virtual {p0, v8, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_66

    :cond_5e
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {v7, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->mixedElement(Ljava/lang/String;)V

    :goto_66
    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    goto :goto_20

    :cond_6f
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_89

    new-instance v0, Ljava/lang/Character;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Character;-><init>(C)V

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v2

    aput-object v0, v1, v3

    const-string v0, "P-043"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_89
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, p2, :cond_94

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v2

    invoke-virtual {p0, v5, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_94
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void

    :cond_9a
    :goto_9a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, p2, :cond_a5

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v2

    invoke-virtual {p0, v5, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a5
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void
.end method

.method private getMixedOrChildren(Ljava/lang/String;)S
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    const-string v0, "F-028"

    const/16 v1, 0x28

    invoke-direct {p0, v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string v1, "#PCDATA"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    const/4 v2, 0x2

    invoke-interface {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startContentModel(Ljava/lang/String;S)V

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMixed(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    return v2

    :cond_2f
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    const/4 v2, 0x3

    invoke-interface {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startContentModel(Ljava/lang/String;S)V

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getcps(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    return v2
.end method

.method private getNmtoken()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isNameChar(C)Z

    move-result v1

    if-nez v1, :cond_1a

    new-instance v1, Ljava/lang/Character;

    invoke-direct {v1, v0}, Ljava/lang/Character;-><init>(C)V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "P-006"

    invoke-direct {p0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCharString(C)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method private getQuotedString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v0

    const/16 v1, 0x27

    if-eq v0, v1, :cond_25

    const/16 v1, 0x22

    if-eq v0, v1, :cond_25

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p2, v4, v5

    invoke-virtual {v1, v2, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v5

    const-string p1, "P-015"

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    :goto_2c
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result p1

    if-eq p1, v0, :cond_3a

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2c

    :cond_3a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getc()C
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v0

    return v0

    :cond_b
    :goto_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v0

    if-nez v0, :cond_3a

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isDocument()Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_3a

    :cond_29
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "P-064"

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b

    :cond_3a
    :goto_3a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_b

    :cond_43
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v0

    const/16 v2, 0x25

    if-ne v0, v2, :cond_a4

    iget-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    if-eqz v2, :cond_a4

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5c

    const-string v2, "P-011"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_5c
    const/16 v2, 0x3b

    const-string v3, "F-021"

    invoke-direct {p0, v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {p0, v4, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader([CLjava/lang/String;Z)V

    instance-of v4, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    if-eqz v4, :cond_7f

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;->buf:[C

    invoke-direct {p0, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader([CLjava/lang/String;Z)V

    goto :goto_90

    :cond_7f
    instance-of v0, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    if-eqz v0, :cond_89

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)Z

    goto :goto_90

    :cond_89
    if-nez v2, :cond_9e

    const-string v0, "V-022"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :goto_90
    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    invoke-direct {p0, v0, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader([CLjava/lang/String;Z)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v0

    return v0

    :cond_9e
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0

    :cond_a4
    return v0
.end method

.method private getcps(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startModelGroup()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_8
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const/16 v5, 0x2c

    if-eqz v3, :cond_20

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getFrequency()S

    move-result v7

    invoke-interface {v6, v3, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->childElement(Ljava/lang/String;S)V

    goto :goto_54

    :cond_20
    const-string v3, "("

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_38

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    const/16 v7, 0x28

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getcps(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    goto :goto_54

    :cond_38
    if-nez v1, :cond_3d

    const-string v3, "P-039"

    goto :goto_44

    :cond_3d
    if-ne v1, v5, :cond_42

    const-string v3, "P-037"

    goto :goto_44

    :cond_42
    const-string v3, "P-038"

    :goto_44
    new-instance v6, Ljava/lang/Character;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v7

    invoke-direct {v6, v7}, Ljava/lang/Character;-><init>(C)V

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v0

    invoke-direct {p0, v3, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_54
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const/16 v3, 0x29

    if-eqz v2, :cond_8f

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v5

    if-ne v5, v1, :cond_6d

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->reportConnector(C)V

    goto :goto_a9

    :cond_6d
    if-ne v5, v3, :cond_73

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    goto :goto_a9

    :cond_73
    if-nez v1, :cond_78

    const-string v6, "P-041"

    goto :goto_7a

    :cond_78
    const-string v6, "P-040"

    :goto_7a
    new-instance v7, Ljava/lang/Character;

    invoke-direct {v7, v5}, Ljava/lang/Character;-><init>(C)V

    new-instance v5, Ljava/lang/Character;

    invoke-direct {v5, v1}, Ljava/lang/Character;-><init>(C)V

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v7, v8, v0

    aput-object v5, v8, v4

    invoke-direct {p0, v6, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_a6

    :cond_8f
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v1

    if-eq v1, v5, :cond_9d

    const/16 v5, 0x7c

    if-eq v1, v5, :cond_9d

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    goto :goto_a9

    :cond_9d
    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->reportConnector(C)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    :goto_a6
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    :goto_a9
    const-string v5, ")"

    invoke-direct {p0, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v1, p2, :cond_be

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "V-014"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_be
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getFrequency()S

    move-result p2

    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->endModelGroup(S)V

    return-void
.end method

.method private init()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    const/16 v0, 0x14

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const-string v0, "amp"

    const-string v1, "&#38;"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->builtin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "lt"

    const-string v1, "&#60;"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->builtin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "gt"

    const-string v1, ">"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->builtin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "quot"

    const-string v1, "\""

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->builtin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "apos"

    const-string v1, "\'"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->builtin(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    if-nez v0, :cond_5b

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    :cond_5b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    if-nez v0, :cond_66

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    :cond_66
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    if-nez v0, :cond_71

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDHandlerBase;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDHandlerBase;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    :cond_71
    return-void
.end method

.method private isXmlLang(Ljava/lang/String;)Z
    .registers 12

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_9

    return v1

    :cond_9
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5a

    const/16 v5, 0x41

    const/16 v6, 0x7a

    const/16 v7, 0x61

    const/16 v8, 0x2d

    if-ne v3, v8, :cond_32

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x69

    if-eq v2, v3, :cond_2f

    const/16 v3, 0x49

    if-eq v2, v3, :cond_2f

    const/16 v3, 0x78

    if-eq v2, v3, :cond_2f

    const/16 v3, 0x58

    if-eq v2, v3, :cond_2f

    return v1

    :cond_2f
    move v3, v2

    const/4 v2, 0x1

    goto :goto_47

    :cond_32
    if-lt v3, v7, :cond_36

    if-le v3, v6, :cond_3a

    :cond_36
    if-lt v3, v5, :cond_71

    if-gt v3, v4, :cond_71

    :cond_3a
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v7, :cond_42

    if-le v3, v6, :cond_47

    :cond_42
    if-lt v3, v5, :cond_71

    if-le v3, v4, :cond_47

    goto :goto_71

    :cond_47
    :goto_47
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v2, v9, :cond_68

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v8, :cond_54

    goto :goto_68

    :cond_54
    add-int/2addr v2, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v2, v9, :cond_47

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v7, :cond_63

    if-le v3, v6, :cond_54

    :cond_63
    if-lt v3, v5, :cond_47

    if-le v3, v4, :cond_54

    goto :goto_47

    :cond_68
    :goto_68
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v2, :cond_71

    if-eq v3, v8, :cond_71

    return v0

    :cond_71
    :goto_71
    return v1
.end method

.method private maybeAttlistDecl()Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "!ATTLIST"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peekDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    const-string v2, "F-016"

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    :goto_11
    const-string v2, ">"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_1cb

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v2

    const/16 v6, 0x25

    if-ne v2, v6, :cond_3b

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_36

    const/16 v4, 0x3b

    const-string v6, "F-021"

    invoke-direct {p0, v4, v6, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    goto :goto_11

    :cond_36
    const-string v2, "P-011"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_3b
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_56

    new-instance v2, Ljava/lang/Character;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v7

    invoke-direct {v2, v7}, Ljava/lang/Character;-><init>(C)V

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v2, v7, v1

    const-string v2, "P-044"

    invoke-direct {p0, v2, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_56
    const-string v2, "F-001"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    const-string v2, "CDATA"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x2

    const-string v9, "ID"

    if-eqz v7, :cond_6a

    move-object v7, v2

    :goto_67
    move-object v10, v4

    goto/16 :goto_13a

    :cond_6a
    const-string v7, "IDREFS"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_73

    :goto_72
    goto :goto_67

    :cond_73
    const-string v7, "IDREF"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7c

    goto :goto_72

    :cond_7c
    invoke-direct {p0, v9}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_86

    move-object v10, v4

    move-object v7, v9

    goto/16 :goto_13a

    :cond_86
    const-string v7, "ENTITY"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8f

    goto :goto_72

    :cond_8f
    const-string v7, "ENTITIES"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_98

    goto :goto_72

    :cond_98
    const-string v7, "NMTOKENS"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a1

    goto :goto_72

    :cond_a1
    const-string v7, "NMTOKEN"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_aa

    goto :goto_72

    :cond_aa
    const-string v7, "NOTATION"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v10

    const-string v11, ")"

    const-string v12, "|"

    if-eqz v10, :cond_f8

    const-string v10, "F-002"

    invoke-direct {p0, v10}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    const/16 v10, 0x28

    const-string v13, "F-029"

    invoke-direct {p0, v10, v13, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    new-instance v10, Ljava/util/Vector;

    invoke-direct {v10}, Ljava/util/Vector;-><init>()V

    :cond_ca
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_d5

    const-string v14, "P-068"

    invoke-direct {p0, v14}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_d5
    iget-object v14, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v14, v13}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_e2

    iget-object v14, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v14, v13, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e2
    invoke-virtual {v10, v13}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0, v12}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_f1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    :cond_f1
    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_ca

    goto :goto_13a

    :cond_f8
    const-string v7, "("

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_124

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    new-instance v10, Ljava/util/Vector;

    invoke-direct {v10}, Ljava/util/Vector;-><init>()V

    :cond_108
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getNmtoken()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0, v12}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_11b

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    :cond_11b
    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_108

    const-string v7, "ENUMERATION"

    goto :goto_13a

    :cond_124
    new-instance v7, Ljava/lang/Character;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v10

    invoke-direct {v7, v10}, Ljava/lang/Character;-><init>(C)V

    new-array v10, v8, [Ljava/lang/Object;

    aput-object v6, v10, v1

    aput-object v7, v10, v3

    const-string v7, "P-045"

    invoke-direct {p0, v7, v10}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v7, v4

    move-object v10, v7

    :goto_13a
    const-string v11, "F-003"

    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    const-string v11, "#REQUIRED"

    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_14b

    const/4 v8, 0x3

    move-object v2, v4

    const/4 v9, 0x3

    goto :goto_19c

    :cond_14b
    const-string v11, "#FIXED"

    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_175

    if-ne v7, v9, :cond_15e

    new-array v9, v3, [Ljava/lang/Object;

    aput-object v6, v9, v1

    const-string v11, "V-017"

    invoke-virtual {p0, v11, v9}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15e
    const-string v9, "F-004"

    invoke-direct {p0, v9}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseLiteral(Z)V

    if-ne v7, v2, :cond_16e

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->normalize(Z)Ljava/lang/String;

    move-result-object v2

    :goto_16c
    const/4 v9, 0x2

    goto :goto_19c

    :cond_16e
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_16c

    :cond_175
    const-string v8, "#IMPLIED"

    invoke-direct {p0, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_19a

    if-ne v7, v9, :cond_188

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v6, v8, v1

    const-string v9, "V-018"

    invoke-virtual {p0, v9, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_188
    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseLiteral(Z)V

    if-ne v7, v2, :cond_193

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->normalize(Z)Ljava/lang/String;

    move-result-object v2

    :goto_191
    const/4 v9, 0x1

    goto :goto_19c

    :cond_193
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_191

    :cond_19a
    move-object v2, v4

    const/4 v9, 0x0

    :goto_19c
    const-string v8, "xml:lang"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1b5

    if-eqz v2, :cond_1b5

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->isXmlLang(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1b5

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v2, v8, v1

    const-string v11, "P-033"

    invoke-virtual {p0, v11, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1b5
    if-eqz v10, :cond_1bf

    new-array v4, v1, [Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    :cond_1bf
    move-object v8, v4

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    move-object v10, v2

    invoke-interface/range {v4 .. v10}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->attributeDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;SLjava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    goto/16 :goto_11

    :cond_1cb
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, v1, :cond_1d4

    const-string v0, "V-013"

    invoke-virtual {p0, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1d4
    return v3
.end method

.method private maybeComment(Z)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz p1, :cond_7

    const-string p1, "!--"

    goto :goto_9

    :cond_7
    const-string p1, "<!--"

    :goto_9
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_12

    return v0

    :cond_12
    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    :cond_16
    :goto_16
    :try_start_16
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    const/16 v2, 0x2d

    if-ne v0, v2, :cond_16

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    if-eq v0, v2, :cond_2a

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    goto :goto_16

    :catch_28
    nop

    goto :goto_35

    :cond_2a
    const-string v0, "F-022"

    const/16 v2, 0x3e

    invoke-direct {p0, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V
    :try_end_31
    .catch Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EndOfInputException; {:try_start_16 .. :try_end_31} :catch_28

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    const/4 p1, 0x1

    return p1

    :goto_35
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v0

    if-eqz v0, :cond_42

    const-string v0, "V-021"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_42
    const-string v0, "P-017"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto :goto_16
.end method

.method private maybeConditionalSect()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "<!["

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    const-string v3, "P-046"

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_1a
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const/16 v3, 0x5b

    const-string v4, "F-030"

    const/4 v5, 0x0

    invoke-direct {p0, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    const-string v3, "INCLUDE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7c

    :cond_2e
    :goto_2e
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v2

    if-eqz v2, :cond_41

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v2, v0, :cond_41

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_2e

    :cond_41
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v2

    if-eqz v2, :cond_4e

    const-string v2, "V-020"

    invoke-virtual {p0, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4e
    const-string v2, "]]>"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_57

    goto :goto_b4

    :cond_57
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v2

    if-eqz v2, :cond_60

    goto :goto_2e

    :cond_60
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybePEReference()Z

    move-result v2

    if-eqz v2, :cond_67

    goto :goto_2e

    :cond_67
    iput-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeMarkupDecl()Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeConditionalSect()Z

    move-result v2

    if-eqz v2, :cond_76

    goto :goto_2e

    :cond_76
    const-string v2, "P-047"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto :goto_2e

    :cond_7c
    const-string v0, "IGNORE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    const/4 v0, 0x1

    :cond_87
    :goto_87
    if-lez v0, :cond_b4

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v1

    const/16 v2, 0x3c

    if-ne v1, v2, :cond_9c

    const-string v1, "!["

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_87

    add-int/lit8 v0, v0, 0x1

    goto :goto_87

    :cond_9c
    const/16 v2, 0x5d

    if-ne v1, v2, :cond_87

    const-string v1, "]>"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_87

    add-int/lit8 v0, v0, -0x1

    goto :goto_87

    :cond_ab
    new-array v0, v4, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v1, "P-048"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b4
    :goto_b4
    return v4
.end method

.method private maybeElementDecl()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "!ELEMENT"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peekDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    const-string v2, "F-015"

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v2, v4, v1

    const-string v5, "V-012"

    invoke-virtual {p0, v5, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_28

    :cond_23
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_28
    const-string v4, "F-000"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    const-string v4, "EMPTY"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3c

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {v4, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startContentModel(Ljava/lang/String;S)V

    const/4 v4, 0x0

    goto :goto_4f

    :cond_3c
    const-string v4, "ANY"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {v4, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startContentModel(Ljava/lang/String;S)V

    const/4 v4, 0x1

    goto :goto_4f

    :cond_4b
    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMixedOrChildren(Ljava/lang/String;)S

    move-result v4

    :goto_4f
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {v5, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->endContentModel(Ljava/lang/String;S)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v4

    const/16 v5, 0x3e

    if-eq v4, v5, :cond_70

    new-instance v5, Ljava/lang/Character;

    invoke-direct {v5, v4}, Ljava/lang/Character;-><init>(C)V

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v1

    aput-object v5, v4, v3

    const-string v1, "P-036"

    invoke-direct {p0, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_70
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, v1, :cond_7a

    const-string v0, "V-013"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7a
    return v3
.end method

.method private maybeEntityDecl()Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "!ENTITY"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peekDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    const-string v2, "F-005"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 v3, 0x25

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peekc(C)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "F-006"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    goto :goto_25

    :cond_23
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    :goto_25
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    const-string v4, "F-017"

    invoke-direct {p0, v4, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "F-007"

    invoke-direct {p0, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeExternalID()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    move-result-object v5

    invoke-virtual {v2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_42

    const/4 v6, 0x1

    goto :goto_43

    :cond_42
    const/4 v6, 0x0

    :goto_43
    if-nez v6, :cond_52

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v7, :cond_52

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v4, v7, v1

    const-string v8, "P-054"

    invoke-direct {p0, v8, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->warning(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_52
    if-nez v5, :cond_8e

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseLiteral(Z)V

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    if-eqz v6, :cond_e6

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    new-array v6, v5, [C

    if-eqz v5, :cond_6c

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v7, v1, v5, v6, v1}, Ljava/lang/StringBuffer;->getChars(II[CI)V

    :cond_6c
    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    invoke-direct {v5, v4, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;-><init>(Ljava/lang/String;[C)V

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v7, :cond_77

    const/4 v7, 0x1

    goto :goto_78

    :cond_77
    const/4 v7, 0x0

    :goto_78
    iput-boolean v7, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isPE:Z

    iput-boolean v1, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isFromInternalSubset:Z

    invoke-virtual {v2, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v1, :cond_e6

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v6}, Ljava/lang/String;-><init>([C)V

    invoke-interface {v1, v4, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->internalGeneralEntityDecl(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e6

    :cond_8e
    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v7, :cond_b9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v7

    if-eqz v7, :cond_b9

    const-string v7, "NDATA"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b9

    const-string v7, "F-018"

    invoke-direct {p0, v7, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->notation:Ljava/lang/String;

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v8, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_b9

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    iget-object v8, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->notation:Ljava/lang/String;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v8, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b9
    iput-object v4, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->name:Ljava/lang/String;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v7, :cond_c1

    const/4 v7, 0x1

    goto :goto_c2

    :cond_c1
    const/4 v7, 0x0

    :goto_c2
    iput-boolean v7, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isPE:Z

    iput-boolean v1, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isFromInternalSubset:Z

    if-eqz v6, :cond_e6

    invoke-virtual {v2, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->notation:Ljava/lang/String;

    if-eqz v1, :cond_d9

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-interface {v2, v4, v6, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e6

    :cond_d9
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    if-ne v2, v1, :cond_e6

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v2, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-interface {v1, v4, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->externalGeneralEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e6
    :goto_e6
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const/16 v1, 0x3e

    const-string v2, "F-031"

    invoke-direct {p0, v1, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, v1, :cond_fa

    const-string v0, "V-013"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_fa
    return v3
.end method

.method private maybeExternalID()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "PUBLIC"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "F-009"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parsePublicId()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    :cond_12
    const-string v0, "SYSTEM"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    return-object v1

    :cond_1c
    move-object v0, v1

    :goto_1d
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;-><init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    const-string v0, "F-008"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseSystemId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    return-object v1
.end method

.method private maybeGetName()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetNameCacheEntry()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method private maybeGetNameCacheEntry()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isLetter(C)Z

    move-result v1

    if-nez v1, :cond_17

    const/16 v1, 0x3a

    if-eq v0, v1, :cond_17

    const/16 v1, 0x5f

    if-eq v0, v1, :cond_17

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    const/4 v0, 0x0

    return-object v0

    :cond_17
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCharString(C)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    move-result-object v0

    return-object v0
.end method

.method private maybeMarkupDecl()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeElementDecl()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeAttlistDecl()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeEntityDecl()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeNotationDecl()Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybePI(Z)Z

    move-result v1

    if-nez v1, :cond_27

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeComment(Z)Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_27

    :cond_26
    return v0

    :cond_27
    :goto_27
    const/4 v0, 0x1

    return v0
.end method

.method private maybeNotationDecl()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "!NOTATION"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peekDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    const-string v2, "F-019"

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getMarkupDeclname(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;-><init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    const-string v4, "F-011"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    const-string v4, "PUBLIC"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_48

    const-string v4, "F-009"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parsePublicId()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v4

    if-eqz v4, :cond_61

    const-string v4, ">"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_44

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseSystemId()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    goto :goto_61

    :cond_44
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    goto :goto_61

    :cond_48
    const-string v4, "SYSTEM"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5c

    const-string v4, "F-008"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->whitespace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseSystemId()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    goto :goto_61

    :cond_5c
    const-string v4, "P-062"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_61
    :goto_61
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const/16 v4, 0x3e

    const-string v5, "F-032"

    invoke-direct {p0, v4, v5, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v0, v4, :cond_75

    const-string v0, "V-013"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_75
    iget-object v0, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    const/4 v4, 0x1

    if-eqz v0, :cond_8e

    const/16 v5, 0x23

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v5, -0x1

    if-eq v0, v5, :cond_8e

    iget-object v0, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v0, v5, v1

    const-string v0, "P-056"

    invoke-virtual {p0, v0, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v0, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a4

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    if-eqz v0, :cond_a4

    new-array v0, v4, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v1, "P-063"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->warning(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b2

    :cond_a4
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v0, v2, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v1, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-interface {v0, v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_b2
    return v4
.end method

.method private maybePEReference()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 v1, 0x25

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peekc(C)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    const-string v2, "P-011"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_17
    const/16 v2, 0x3b

    const-string v3, "F-021"

    invoke-direct {p0, v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    const/4 v4, 0x1

    if-eqz v3, :cond_31

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;->buf:[C

    invoke-direct {p0, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader([CLjava/lang/String;Z)V

    goto :goto_49

    :cond_31
    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    if-eqz v3, :cond_3e

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->pushReader(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)Z

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->externalParameterEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)V

    goto :goto_49

    :cond_3e
    if-nez v2, :cond_49

    new-array v2, v4, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "V-022"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_49
    :goto_49
    return v4
.end method

.method private maybePI(Z)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz p1, :cond_9

    const-string p1, "?"

    goto :goto_b

    :cond_9
    const-string p1, "<?"

    :goto_b
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_14

    return v1

    :cond_14
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_21

    const-string v3, "P-018"

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_21
    const-string v3, "xml"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const-string v4, "P-019"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_2e
    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3e

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v1

    const-string v1, "P-020"

    invoke-direct {p0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3e
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v1

    if-eqz v1, :cond_77

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    :goto_4b
    :try_start_4b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v1

    const/16 v2, 0x3f

    if-ne v1, v2, :cond_60

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 v3, 0x3e

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peekc(C)Z

    move-result v2

    if-eqz v2, :cond_60

    goto :goto_6b

    :cond_60
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_65
    .catch Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EndOfInputException; {:try_start_4b .. :try_end_65} :catch_66

    goto :goto_4b

    :catch_66
    const-string v1, "P-021"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :goto_6b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8d

    :cond_77
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const-string v3, "?>"

    invoke-virtual {v1, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result v1

    if-nez v1, :cond_86

    const-string v1, "P-022"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_86
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    const-string v2, ""

    invoke-interface {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8d
    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    return v4
.end method

.method private maybeReadAttribute(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "P-024"

    const/4 v4, 0x0

    if-nez v0, :cond_15

    if-nez p2, :cond_e

    return-object v4

    :cond_e
    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    invoke-direct {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    if-eqz p2, :cond_25

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    invoke-direct {p0, v3, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    :cond_25
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    return-object v4

    :cond_29
    :goto_29
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const/16 p2, 0x3d

    const-string v0, "F-023"

    invoke-direct {p0, p2, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const-string p2, "F-035"

    invoke-direct {p0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getQuotedString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private maybeTextDecl()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "<?xml"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x0

    const-string v1, "1.0"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->readVersion(ZLjava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->readEncoding(Z)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    const-string v0, "?>"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->peek(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "P-057"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method private maybeWhitespace()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->doLexicalPE:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->maybeWhitespace()Z

    move-result v0

    return v0

    :cond_b
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    const/4 v1, 0x0

    :goto_10
    const/16 v2, 0x20

    if-eq v0, v2, :cond_25

    const/16 v2, 0x9

    if-eq v0, v2, :cond_25

    const/16 v2, 0xa

    if-eq v0, v2, :cond_25

    const/16 v2, 0xd

    if-ne v0, v2, :cond_21

    goto :goto_25

    :cond_21
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    return v1

    :cond_25
    :goto_25
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v0

    if-nez v0, :cond_37

    return v1

    :cond_37
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    goto :goto_10
.end method

.method private nameCharString(C)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    const/4 v1, 0x0

    aput-char p1, v0, v1

    const/4 p1, 0x1

    :goto_6
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getNameChar()C

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;->lookupEntry([CI)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    array-length v3, v2

    if-lt p1, v3, :cond_27

    array-length v3, v2

    add-int/lit8 v3, v3, 0xa

    new-array v3, v3, [C

    array-length v4, v2

    invoke-static {v2, v1, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    :cond_27
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    add-int/lit8 v3, p1, 0x1

    aput-char v0, v2, p1

    move p1, v3

    goto :goto_6
.end method

.method private nextChar(CLjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    :goto_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isDocument()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_0

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peekc(C)Z

    move-result v0

    if-nez v0, :cond_4c

    new-instance v0, Ljava/lang/Character;

    invoke-direct {v0, p1}, Ljava/lang/Character;-><init>(C)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {p1, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p3, :cond_33

    const-string p2, ""

    goto :goto_3b

    :cond_33
    const-string p2, "\""

    const/16 v1, 0x22

    invoke-static {v1, p2, p3}, La3/c;->d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_3b
    const/4 p3, 0x3

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    const/4 v0, 0x1

    aput-object p1, p3, v0

    const/4 p1, 0x2

    aput-object p2, p3, p1

    const-string p1, "P-008"

    invoke-direct {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4c
    return-void
.end method

.method private normalize(Z)Ljava/lang/String;
    .registers 7

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_11

    move-object p1, v0

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    :goto_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4d

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isSpace(C)Z

    move-result v4

    if-nez v4, :cond_2f

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_4b

    :cond_2f
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_36
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4b

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isSpace(C)Z

    move-result v4

    if-eqz v4, :cond_4b

    move v2, v3

    const/4 v0, 0x1

    goto :goto_36

    :cond_4b
    :goto_4b
    add-int/2addr v2, v1

    goto :goto_19

    :cond_4d
    if-eqz v0, :cond_55

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_55
    return-object p1
.end method

.method private parseCharNumber()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    const/16 v1, 0x78

    const/16 v2, 0x3b

    const/16 v3, 0x39

    const/16 v4, 0x30

    const/4 v5, 0x0

    if-eq v0, v1, :cond_29

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ungetc()V

    :goto_12
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    if-lt v0, v4, :cond_20

    if-gt v0, v3, :cond_20

    mul-int/lit8 v5, v5, 0xa

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v5, v0

    goto :goto_12

    :cond_20
    if-ne v0, v2, :cond_23

    return v5

    :cond_23
    const-string v0, "P-049"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto :goto_12

    :cond_29
    :goto_29
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    if-lt v0, v4, :cond_38

    if-gt v0, v3, :cond_38

    shl-int/lit8 v1, v5, 0x4

    add-int/lit8 v0, v0, -0x30

    :goto_35
    add-int v5, v0, v1

    goto :goto_29

    :cond_38
    const/16 v1, 0x61

    if-lt v0, v1, :cond_45

    const/16 v1, 0x66

    if-gt v0, v1, :cond_45

    shl-int/lit8 v1, v5, 0x4

    add-int/lit8 v0, v0, -0x57

    goto :goto_35

    :cond_45
    const/16 v1, 0x41

    if-lt v0, v1, :cond_52

    const/16 v1, 0x46

    if-gt v0, v1, :cond_52

    shl-int/lit8 v1, v5, 0x4

    add-int/lit8 v0, v0, -0x37

    goto :goto_35

    :cond_52
    if-ne v0, v2, :cond_55

    return v5

    :cond_55
    const-string v0, "P-050"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto :goto_29
.end method

.method private parseInternal(Lorg/xml/sax/InputSource;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p1, :cond_7

    const-string v0, "P-000"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_7
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_a
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getInputEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;Ljava/util/Locale;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v3

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v3, p1, v2, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->init(Lorg/xml/sax/InputSource;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;Z)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-interface {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startDTD(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;-><init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->externalParameterEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result p1

    if-nez p1, :cond_49

    const-string p1, "P-001"

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    aput-object v3, v4, v1

    invoke-direct {p0, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_49

    :catchall_42
    move-exception v0

    move-object p1, v0

    goto/16 :goto_e6

    :catch_46
    move-exception v0

    move-object p1, v0

    goto :goto_7a

    :cond_49
    :goto_49
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->afterRoot()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->endDTD()V
    :try_end_51
    .catch Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EndOfInputException; {:try_start_a .. :try_end_51} :catch_af
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_51} :catch_46
    .catchall {:try_start_a .. :try_end_51} :catchall_42

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz p1, :cond_60

    :goto_5b
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->close()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    :cond_60
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {p1}, Ljava/util/Hashtable;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    return-void

    :goto_7a
    :try_start_7a
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Internal DTD parser error: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v3, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_92

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_90
    move-object v4, p1

    goto :goto_9b

    :cond_92
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_90

    :goto_9b
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v7

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v8

    invoke-direct/range {v3 .. v8}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    throw v3

    :catch_af
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isDocument()Z

    move-result p1

    if-nez p1, :cond_d5

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getName()Ljava/lang/String;

    move-result-object p1

    :cond_bd
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v3

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v3

    if-nez v3, :cond_bd

    const-string v3, "P-002"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    invoke-direct {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_da

    :cond_d5
    const-string p1, "P-003"

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_da
    .catchall {:try_start_7a .. :try_end_da} :catchall_42

    :goto_da
    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz p1, :cond_60

    goto/16 :goto_5b

    :goto_e6
    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameTmp:[C

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nameCache:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz v0, :cond_f5

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->close()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    :cond_f5
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->notations:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->declaredElements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->clear()V

    throw p1
.end method

.method private parseLiteral(Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 v2, 0x27

    if-eq v0, v2, :cond_13

    const/16 v2, 0x22

    if-eq v0, v2, :cond_13

    const-string v2, "P-007"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_13
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    :cond_1a
    :goto_1a
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eq v2, v1, :cond_2d

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v2

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_1a

    :cond_2d
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v2

    if-ne v2, v0, :cond_38

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-ne v3, v1, :cond_38

    return-void

    :cond_38
    const/16 v3, 0x26

    const/16 v4, 0x3b

    if-ne v2, v3, :cond_9c

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_61

    const-string v5, "F-020"

    invoke-direct {p0, v4, v5, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_5b

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1a

    :cond_5b
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->entities:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-direct {p0, v2, v3, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->expandEntityInLiteral(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;Z)V

    goto :goto_1a

    :cond_61
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getc()C

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_95

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseCharNumber()I

    move-result v2

    const v3, 0xffff

    if-le v2, v3, :cond_8e

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->surrogatesToCharTmp(I)I

    move-result v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->charTmp:[C

    const/4 v5, 0x0

    aget-char v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1a

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->charTmp:[C

    const/4 v4, 0x1

    aget-char v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1a

    :cond_8e
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    int-to-char v2, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1a

    :cond_95
    const-string v2, "P-009"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_9c
    const/16 v3, 0x25

    if-ne v2, v3, :cond_b9

    if-eqz p1, :cond_b9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeGetName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b4

    const-string v2, "F-021"

    invoke-direct {p0, v4, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->nextChar(CLjava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->params:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-direct {p0, v3, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->expandEntityInLiteral(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;Z)V

    goto/16 :goto_1a

    :cond_b4
    const-string v3, "P-011"

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    :cond_b9
    if-nez p1, :cond_dd

    const/16 v3, 0x20

    if-eq v2, v3, :cond_d6

    const/16 v4, 0x9

    if-eq v2, v4, :cond_d6

    const/16 v4, 0xa

    if-eq v2, v4, :cond_d6

    const/16 v4, 0xd

    if-ne v2, v4, :cond_cc

    goto :goto_d6

    :cond_cc
    const/16 v3, 0x3c

    if-ne v2, v3, :cond_dd

    const-string v3, "P-012"

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;)V

    goto :goto_dd

    :cond_d6
    :goto_d6
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto/16 :goto_1a

    :cond_dd
    :goto_dd
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto/16 :goto_1a
.end method

.method private parsePublicId()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "F-033"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getQuotedString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3e

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const-string v4, " \r\n-\'()+,./:=?;!*#@$_%0123456789"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_3b

    const/16 v4, 0x41

    if-lt v3, v4, :cond_24

    const/16 v4, 0x5a

    if-le v3, v4, :cond_3b

    :cond_24
    const/16 v4, 0x61

    if-lt v3, v4, :cond_2c

    const/16 v4, 0x7a

    if-le v3, v4, :cond_3b

    :cond_2c
    new-instance v4, Ljava/lang/Character;

    invoke-direct {v4, v3}, Ljava/lang/Character;-><init>(C)V

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v1

    const-string v4, "P-016"

    invoke-direct {p0, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_3e
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->strTmp:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->normalize(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private parseSystemId()Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "F-034"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getQuotedString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x2f

    const/4 v5, -0x1

    if-eq v1, v5, :cond_1a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ge v6, v1, :cond_46

    :cond_1a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getSystemId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2b

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v0, v6, v3

    const-string v7, "P-055"

    invoke-direct {p0, v7, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_33

    const-string v0, "."

    :cond_33
    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {v1, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v6, v4, :cond_58

    invoke-static {v1, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_46
    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v5, :cond_57

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v3

    const-string v2, "P-056"

    invoke-virtual {p0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_57
    return-object v0

    :cond_58
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0
.end method

.method private peek(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result p1

    return p1
.end method

.method private peekDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peekc(C)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result p1

    if-eqz p1, :cond_15

    return-object v0

    :cond_15
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->ungetc()V

    return-object v1
.end method

.method private pushReader([CLjava/lang/String;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getInputEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;Ljava/util/Locale;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    xor-int/lit8 p3, p3, 0x1

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->init([CLjava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;Z)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    return-void
.end method

.method private pushReader(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getInputEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;Ljava/util/Locale;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    :try_start_8
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->getInputSource(Lorg/xml/sax/EntityResolver;)Lorg/xml/sax/InputSource;

    move-result-object v1
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_e} :catch_1b

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->name:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    iget-boolean p1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->isPE:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->init(Lorg/xml/sax/InputSource;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;Z)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/4 p1, 0x1

    return p1

    :catch_1b
    move-exception v0

    move-object v7, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to open the external entity from :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    if-eqz v1, :cond_3f

    const-string v1, " (public id:"

    invoke-static {v0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    const-string v1, ")"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3f
    move-object v2, v0

    new-instance v1, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v5

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v6

    invoke-direct/range {v1 .. v7}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Exception;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->fatalError(Lorg/xml/sax/SAXParseException;)V

    throw v7
.end method

.method private readEncoding(Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "encoding"

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeReadAttribute(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_69

    :cond_9
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4f

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x41

    if-lt v2, v4, :cond_1e

    const/16 v4, 0x5a

    if-le v2, v4, :cond_4c

    :cond_1e
    const/16 v4, 0x61

    if-lt v2, v4, :cond_27

    const/16 v4, 0x7a

    if-gt v2, v4, :cond_27

    goto :goto_4c

    :cond_27
    if-eqz v1, :cond_3e

    const/16 v4, 0x30

    if-lt v2, v4, :cond_31

    const/16 v4, 0x39

    if-le v2, v4, :cond_4c

    :cond_31
    const/16 v4, 0x2d

    if-eq v2, v4, :cond_4c

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_4c

    const/16 v4, 0x2e

    if-ne v2, v4, :cond_3e

    goto :goto_4c

    :cond_3e
    new-instance v4, Ljava/lang/Character;

    invoke-direct {v4, v2}, Ljava/lang/Character;-><init>(C)V

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v4, v2, v0

    const-string v3, "P-060"

    invoke-direct {p0, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4c
    :goto_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_4f
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getEncoding()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_69

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_69

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    aput-object v1, v2, v3

    const-string p1, "P-061"

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->warning(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_69
    :goto_69
    return-void
.end method

.method private readVersion(ZLjava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "version"

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeReadAttribute(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_15

    if-nez v0, :cond_15

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p2, p1, v1

    const-string v3, "P-025"

    invoke-direct {p0, v3, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, p1, :cond_56

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_2a

    const/16 v5, 0x39

    if-le v4, v5, :cond_53

    :cond_2a
    const/16 v5, 0x5f

    if-eq v4, v5, :cond_53

    const/16 v5, 0x2e

    if-eq v4, v5, :cond_53

    const/16 v5, 0x61

    if-lt v4, v5, :cond_3a

    const/16 v5, 0x7a

    if-le v4, v5, :cond_53

    :cond_3a
    const/16 v5, 0x41

    if-lt v4, v5, :cond_42

    const/16 v5, 0x5a

    if-le v4, v5, :cond_53

    :cond_42
    const/16 v5, 0x3a

    if-eq v4, v5, :cond_53

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_53

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v5, "P-026"

    invoke-direct {p0, v5, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_56
    if-eqz v0, :cond_6a

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6a

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p2, p1, v1

    aput-object v0, p1, v2

    const-string p2, "P-027"

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6a
    return-void
.end method

.method private reportConnector(C)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_15

    const/16 v0, 0x7c

    if-ne p1, v0, :cond_f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->connector(S)V

    return-void

    :cond_f
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_15
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->connector(S)V

    return-void
.end method

.method private surrogatesToCharTmp(I)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const v0, 0xffff

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt p1, v0, :cond_13

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isChar(I)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->charTmp:[C

    int-to-char p1, p1

    aput-char p1, v0, v2

    return v1

    :cond_13
    const v0, 0x10ffff

    if-gt p1, v0, :cond_33

    const/high16 v0, 0x10000

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->charTmp:[C

    shr-int/lit8 v3, p1, 0xa

    and-int/lit16 v3, v3, 0x3ff

    const v4, 0xd800

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, v0, v2

    const v2, 0xdc00

    and-int/lit16 p1, p1, 0x3ff

    or-int/2addr p1, v2

    int-to-char p1, p1

    aput-char p1, v0, v1

    const/4 p1, 0x2

    return p1

    :cond_33
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "P-051"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, -0x1

    return p1
.end method

.method private ungetc()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->ungetc()V

    return-void
.end method

.method private warning(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {v1, v2, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->warning(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method private whitespace(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->maybeWhitespace()Z

    move-result v0

    if-nez v0, :cond_19

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "P-004"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    return-void
.end method


# virtual methods
.method public afterRoot()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->keys()Ljava/util/Enumeration;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->ids:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    if-ne v3, v2, :cond_6

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "V-024"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6

    :cond_2a
    return-void
.end method

.method public chooseLocale([Ljava/lang/String;)Ljava/util/Locale;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->chooseLocale([Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->setLocale(Ljava/util/Locale;)V

    :cond_b
    return-object p1
.end method

.method public error(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    invoke-virtual {v1, v2, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public getColumnNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getColumnNumber()I

    move-result v0

    return v0
.end method

.method public getDtdHandler()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    return-object v0
.end method

.method public getEntityResolver()Lorg/xml/sax/EntityResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    return-object v0
.end method

.method public getLineNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getLineNumber()I

    move-result v0

    return v0
.end method

.method public getLocale()Ljava/util/Locale;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->in:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public parse(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->init()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lorg/xml/sax/EntityResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object v0

    if-nez v0, :cond_17

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->createInputSource(Ljava/net/URL;Z)Lorg/xml/sax/InputSource;

    move-result-object v0

    goto :goto_25

    :cond_17
    invoke-virtual {v0}, Lorg/xml/sax/InputSource;->getSystemId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_25

    const-string v2, "P-065"

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->warning(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    :cond_25
    :goto_25
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseInternal(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public parse(Lorg/xml/sax/InputSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->init()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parseInternal(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public setDtdHandler(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->dtdHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    if-eqz p1, :cond_c

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;)V

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    :cond_c
    return-void
.end method

.method public setEntityResolver(Lorg/xml/sax/EntityResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->resolver:Lorg/xml/sax/EntityResolver;

    return-void
.end method

.method public setLocale(Ljava/util/Locale;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_23

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    invoke-virtual {p1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->isLocaleSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_23

    :cond_f
    new-instance v1, Lorg/xml/sax/SAXException;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "P-078"

    invoke-virtual {v0, v2, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_23
    :goto_23
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->locale:Ljava/util/Locale;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser$1)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/Locator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getColumnNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getColumnNumber()I

    move-result v0

    return v0
.end method

.method public getLineNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getLineNumber()I

    move-result v0

    return v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser.Catalog (com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser$Catalog)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Catalog"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    const-class v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;-><init>(Ljava/lang/Class;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser.NameCache (com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser$NameCache)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NameCache"
.end annotation


# instance fields
.field hashtable:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x21d

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;->hashtable:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    return-void
.end method


# virtual methods
.method public lookup([CI)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;->lookupEntry([CI)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->name:Ljava/lang/String;

    return-object p1
.end method

.method public lookupEntry([CI)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v1, p2, :cond_d

    mul-int/lit8 v2, v2, 0x1f

    aget-char v3, p1, v1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_d
    const v1, 0x7fffffff

    and-int/2addr v1, v2

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;->hashtable:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    array-length v3, v2

    rem-int/2addr v1, v3

    aget-object v2, v2, v1

    :goto_17
    if-eqz v2, :cond_23

    invoke-virtual {v2, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->matches([CI)Z

    move-result v3

    if-eqz v3, :cond_20

    return-object v2

    :cond_20
    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    goto :goto_17

    :cond_23
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    invoke-direct {v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;-><init>()V

    new-array v3, p2, [C

    iput-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->chars:[C

    invoke-static {p1, v0, v3, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p1, Ljava/lang/String;

    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->chars:[C

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([C)V

    iput-object p1, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->name:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->name:Ljava/lang/String;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCache;->hashtable:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    aget-object p2, p1, v1

    iput-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;

    aput-object v2, p1, v1

    return-object v2
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser.NameCacheEntry (com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser$NameCacheEntry)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NameCacheEntry"
.end annotation


# instance fields
.field chars:[C

.field name:Ljava/lang/String;

.field next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matches([CI)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->chars:[C

    array-length v0, v0

    const/4 v1, 0x0

    if-eq v0, p2, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    :goto_8
    if-ge v0, p2, :cond_16

    aget-char v2, p1, v0

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$NameCacheEntry;->chars:[C

    aget-char v3, v3, v0

    if-eq v2, v3, :cond_13

    return v1

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_16
    const/4 p1, 0x1

    return p1
.end method
