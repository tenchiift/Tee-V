###### Class com.ctc.wstx.sr.Element (com.ctc.wstx.sr.Element)
.class final Lcom/ctc/wstx/sr/Element;
.super Ljava/lang/Object;


# instance fields
.field protected mChildCount:I

.field protected mDefaultNsURI:Ljava/lang/String;

.field protected mLocalName:Ljava/lang/String;

.field protected mNamespaceURI:Ljava/lang/String;

.field protected mNsOffset:I

.field protected mParent:Lcom/ctc/wstx/sr/Element;

.field protected mPrefix:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sr/Element;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sr/Element;->mParent:Lcom/ctc/wstx/sr/Element;

    iput p2, p0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    iput-object p3, p0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public relink(Lcom/ctc/wstx/sr/Element;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sr/Element;->mParent:Lcom/ctc/wstx/sr/Element;

    return-void
.end method

.method public reset(Lcom/ctc/wstx/sr/Element;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/sr/Element;->mParent:Lcom/ctc/wstx/sr/Element;

    iput p2, p0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    iput-object p3, p0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/sr/Element;->mChildCount:I

    return-void
.end method
