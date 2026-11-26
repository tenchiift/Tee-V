###### Class com.huawei.openalliance.ad.ppskit.constant.dj (com.huawei.openalliance.ad.ppskit.constant.dj)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/constant/dj;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3

.field public static final e:I = 0x4

.field public static final f:I = 0x5

.field public static final g:I = 0x6

.field public static final h:Ljava/lang/Integer;

.field public static final i:Ljava/lang/Integer;

.field public static final j:Ljava/lang/Integer;

.field public static final k:Ljava/lang/Integer;

.field public static final l:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dj;->h:Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/dj;->i:Ljava/lang/Integer;

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dj;->j:Ljava/lang/Integer;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dj;->k:Ljava/lang/Integer;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dj;->l:Ljava/lang/Integer;

    return-void
.end method
