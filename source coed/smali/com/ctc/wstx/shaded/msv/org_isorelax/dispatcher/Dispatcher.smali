###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher)
.class public interface abstract Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;
.super Ljava/lang/Object;


# virtual methods
.method public abstract attachXMLReader(Lorg/xml/sax/XMLReader;)V
.end method

.method public abstract countNotationDecls()I
.end method

.method public abstract countUnparsedEntityDecls()I
.end method

.method public abstract getErrorHandler()Lorg/xml/sax/ErrorHandler;
.end method

.method public abstract getNotationDecl(I)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;
.end method

.method public abstract getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;
.end method

.method public abstract getUnparsedEntityDecl(I)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;
.end method

.method public abstract setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
.end method

.method public abstract switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher.NotationDecl (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher$NotationDecl)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NotationDecl"
.end annotation


# instance fields
.field public final name:Ljava/lang/String;

.field public final publicId:Ljava/lang/String;

.field public final systemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;->publicId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;->systemId:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher.UnparsedEntityDecl (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher$UnparsedEntityDecl)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnparsedEntityDecl"
.end annotation


# instance fields
.field public final name:Ljava/lang/String;

.field public final notation:Ljava/lang/String;

.field public final publicId:Ljava/lang/String;

.field public final systemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;->publicId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;->systemId:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;->notation:Ljava/lang/String;

    return-void
.end method
