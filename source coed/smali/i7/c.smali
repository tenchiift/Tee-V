###### Class i7.c (i7.c)
.class public final Li7/c;
.super Ljava/lang/Object;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Li7/z0;

    invoke-direct {v0}, Lr7/a$a;-><init>()V

    sget-object v0, Lo7/i;->a:Lr7/a$f;

    new-instance v0, Lcom/google/android/gms/internal/cast/d0;

    new-instance v0, Lcom/google/android/gms/internal/cast/b0;

    const-string v1, "com.google.android.gms.cast.remote_display.ICastRemoteDisplaySessionCallbacks"

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class i7.c.a (i7.c$a)
.class public final Li7/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation
