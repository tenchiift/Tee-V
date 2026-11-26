###### Class b9.a (b9.a)
.class public final Lb9/a;
.super Ljava/lang/Object;


# static fields
.field public static final f:I


# instance fields
.field public final a:Z

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x4014666666666667L    # 5.1000000000000005

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    sput v1, Lb9/a;->f:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    const/4 v0, 0x0

    const v1, 0x7f04022a

    invoke-static {p1, v0, v1}, Li9/b;->b(Landroid/content/Context;ZI)Z

    move-result v1

    const v2, 0x7f040229

    invoke-static {p1, v2, v0}, Lah/a;->e(Landroid/content/Context;II)I

    move-result v2

    const v3, 0x7f040228

    invoke-static {p1, v3, v0}, Lah/a;->e(Landroid/content/Context;II)I

    move-result v3

    const v4, 0x7f040174

    invoke-static {p1, v4, v0}, Lah/a;->e(Landroid/content/Context;II)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, p0, Lb9/a;->a:Z

    iput v2, p0, Lb9/a;->b:I

    iput v3, p0, Lb9/a;->c:I

    iput v0, p0, Lb9/a;->d:I

    iput p1, p0, Lb9/a;->e:F

    return-void
.end method
