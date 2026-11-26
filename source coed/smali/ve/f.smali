###### Class ve.f (ve.f)
.class public final Lve/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:[I

.field public final b:[I

.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lve/f;->c:I

    new-array v0, p1, [I

    iput-object v0, p0, Lve/f;->a:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lve/f;->b:[I

    return-void
.end method
