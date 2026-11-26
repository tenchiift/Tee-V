###### Class com.google.android.gms.internal.cast.a2 (com.google.android.gms.internal.cast.a2)
.class public final Lcom/google/android/gms/internal/cast/a2;
.super Ljava/lang/Object;


# static fields
.field public static final i:Lo7/b;

.field public static j:J


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:J

.field public d:I

.field public e:Ljava/lang/String;

.field public f:I

.field public g:Ljava/lang/String;

.field public h:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "ApplicationAnalyticsSession"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/a2;->i:Lo7/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/gms/internal/cast/a2;->j:J

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-wide v0, Lcom/google/android/gms/internal/cast/a2;->j:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/cast/a2;->c:J

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/cast/a2;->d:I

    return-void
.end method
