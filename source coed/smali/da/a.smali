###### Class da.a (da.a)
.class public final Lda/a;
.super Lcom/huawei/appgallery/log/LogAdaptor;


# static fields
.field public static final a:Lda/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lda/a;

    invoke-direct {v0}, Lda/a;-><init>()V

    sput-object v0, Lda/a;->a:Lda/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const-string v0, "ServiceVerifyKit"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/huawei/appgallery/log/LogAdaptor;-><init>(Ljava/lang/String;I)V

    return-void
.end method
