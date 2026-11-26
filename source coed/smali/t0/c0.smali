###### Class t0.c0 (t0.c0)
.class public final Lt0/c0;
.super Ljava/lang/Object;


# instance fields
.field public final a:[F

.field public final b:[J

.field public c:F

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    new-array v1, v0, [F

    iput-object v1, p0, Lt0/c0;->a:[F

    new-array v0, v0, [J

    iput-object v0, p0, Lt0/c0;->b:[J

    const/4 v0, 0x0

    iput v0, p0, Lt0/c0;->c:F

    const/4 v0, 0x0

    iput v0, p0, Lt0/c0;->d:I

    iput v0, p0, Lt0/c0;->e:I

    return-void
.end method
