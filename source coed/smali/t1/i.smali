###### Class t1.i (t1.i)
.class public final Lt1/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:[B

.field public final c:Z


# direct methods
.method public constructor <init>(IZ[B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt1/i;->a:I

    iput-object p3, p0, Lt1/i;->b:[B

    iput-boolean p2, p0, Lt1/i;->c:Z

    return-void
.end method
