###### Class com.ctc.wstx.api.EmptyElementHandler (com.ctc.wstx.api.EmptyElementHandler)
.class public interface abstract Lcom/ctc/wstx/api/EmptyElementHandler;
.super Ljava/lang/Object;


# virtual methods
.method public abstract allowEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
.end method

###### Class com.ctc.wstx.api.EmptyElementHandler.HtmlEmptyElementHandler (com.ctc.wstx.api.EmptyElementHandler$HtmlEmptyElementHandler)
.class public Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;
.super Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HtmlEmptyElementHandler"
.end annotation


# static fields
.field private static final sInstance:Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;

    invoke-direct {v0}, Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;-><init>()V

    sput-object v0, Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;->sInstance:Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    new-instance v0, Ljava/util/TreeSet;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;-><init>(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "area"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "base"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "basefont"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "br"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "col"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "frame"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "hr"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "input"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "img"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "isindex"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "link"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "meta"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    const-string v1, "param"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static getInstance()Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;->sInstance:Lcom/ctc/wstx/api/EmptyElementHandler$HtmlEmptyElementHandler;

    return-object v0
.end method

###### Class com.ctc.wstx.api.EmptyElementHandler.SetEmptyElementHandler (com.ctc.wstx.api.EmptyElementHandler$SetEmptyElementHandler)
.class public Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/api/EmptyElementHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SetEmptyElementHandler"
.end annotation


# instance fields
.field protected final mEmptyElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public allowEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    iget-object p1, p0, Lcom/ctc/wstx/api/EmptyElementHandler$SetEmptyElementHandler;->mEmptyElements:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
