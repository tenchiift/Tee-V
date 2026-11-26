###### Class j7.z (j7.z)
.class public final Lj7/z;
.super Lj7/v;


# instance fields
.field public final a:Lj7/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj7/h<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/initialization/qual/NotOnlyInitialized;
    .end annotation
.end field

.field public final b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lj7/h;)V
    .registers 3

    const-string v0, "com.google.android.gms.cast.framework.ISessionManagerListener"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lj7/z;->a:Lj7/h;

    const-class p1, Lj7/c;

    iput-object p1, p0, Lj7/z;->b:Ljava/lang/Class;

    return-void
.end method
