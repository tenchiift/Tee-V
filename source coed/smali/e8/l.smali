###### Class e8.l (e8.l)
.class public final Le8/l;
.super Lr7/c;

# interfaces
.implements Lcom/google/android/gms/appset/AppSetIdClient;


# static fields
.field public static final l:Lr7/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a<",
            "Lr7/a$c$c;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final j:Landroid/content/Context;

.field public final k:Lq7/d;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lr7/a$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Le8/j;

    invoke-direct {v1}, Lr7/a$a;-><init>()V

    new-instance v2, Lr7/a;

    const-string v3, "AppSet.API"

    invoke-direct {v2, v3, v1, v0}, Lr7/a;-><init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V

    sput-object v2, Le8/l;->l:Lr7/a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lq7/d;)V
    .registers 6

    sget-object v0, Lr7/a$c;->a:Lr7/a$c$c;

    sget-object v1, Lr7/c$a;->c:Lr7/c$a;

    sget-object v2, Le8/l;->l:Lr7/a;

    invoke-direct {p0, p1, v2, v0, v1}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    iput-object p1, p0, Le8/l;->j:Landroid/content/Context;

    iput-object p2, p0, Le8/l;->k:Lq7/d;

    return-void
.end method


# virtual methods
.method public final getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/tasks/Task<",
            "Lcom/google/android/gms/appset/AppSetIdInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Le8/l;->j:Landroid/content/Context;

    const v1, 0xcaf1200

    iget-object v2, p0, Le8/l;->k:Lq7/d;

    invoke-virtual {v2, v1, v0}, Lq7/d;->b(ILandroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_31

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/google/android/gms/common/Feature;

    sget-object v2, Lcom/google/android/gms/appset/zze;->zza:Lcom/google/android/gms/common/Feature;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iput-object v1, v0, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    new-instance v1, Lb5/i;

    invoke-direct {v1, p0}, Lb5/i;-><init>(Le8/l;)V

    iput-object v1, v0, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    iput-boolean v3, v0, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    const/16 v1, 0x6bd1

    iput v1, v0, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0

    :cond_31
    new-instance v0, Lr7/b;

    new-instance v1, Lcom/google/android/gms/common/api/Status;

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    invoke-direct {v0, v1}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0
.end method
