###### Class com.ctc.wstx.util.EmptyNamespaceContext (com.ctc.wstx.util.EmptyNamespaceContext)
.class public final Lcom/ctc/wstx/util/EmptyNamespaceContext;
.super Lcom/ctc/wstx/util/BaseNsContext;


# static fields
.field static final sInstance:Lcom/ctc/wstx/util/EmptyNamespaceContext;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/util/EmptyNamespaceContext;

    invoke-direct {v0}, Lcom/ctc/wstx/util/EmptyNamespaceContext;-><init>()V

    sput-object v0, Lcom/ctc/wstx/util/EmptyNamespaceContext;->sInstance:Lcom/ctc/wstx/util/EmptyNamespaceContext;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/util/BaseNsContext;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/ctc/wstx/util/EmptyNamespaceContext;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/util/EmptyNamespaceContext;->sInstance:Lcom/ctc/wstx/util/EmptyNamespaceContext;

    return-object v0
.end method


# virtual methods
.method public doGetNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public doGetPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public doGetPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public outputNamespaceDeclarations(Ljava/io/Writer;)V
    .registers 2

    return-void
.end method

.method public outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V
    .registers 2

    return-void
.end method
