###### Class com.huawei.openalliance.ad.ppskit.constant.fb (com.huawei.openalliance.ad.ppskit.constant.fb)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/constant/fb;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3

.field public static final e:Ljava/lang/String; = "1"

.field public static final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "2"

    const-string v1, "3"

    const-string v2, "0"

    const-string v3, "1"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fb;->f:Ljava/util/List;

    return-void
.end method
