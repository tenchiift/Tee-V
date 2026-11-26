###### Class t7.f0 (t7.f0)
.class public final Lt7/f0;
.super Lt7/z;


# instance fields
.field public a:Lt7/a;

.field public final b:I


# direct methods
.method public constructor <init>(Lt7/a;I)V
    .registers 4

    const-string v0, "com.google.android.gms.common.internal.IGmsCallbacks"

    invoke-direct {p0, v0}, Lg8/b;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lt7/f0;->a:Lt7/a;

    iput p2, p0, Lt7/f0;->b:I

    return-void
.end method
