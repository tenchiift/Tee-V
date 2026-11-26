###### Class com.unity3d.services.core.domain.task.ConfigFileFromLocalStorage$doWork$1 (com.unity3d.services.core.domain.task.ConfigFileFromLocalStorage$doWork$1)
.class final Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.services.core.domain.task.ConfigFileFromLocalStorage"
    f = "ConfigFileFromLocalStorage.kt"
    l = {
        0x1b
    }
    m = "doWork-gIAlu-s"
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;


# direct methods
.method public constructor <init>(Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;->this$0:Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;->label:I

    iget-object p1, p0, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$doWork$1;->this$0:Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage;->doWork-gIAlu-s(Lcom/unity3d/services/core/domain/task/ConfigFileFromLocalStorage$Params;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_15

    return-object p1

    :cond_15
    new-instance v0, Lcc/k;

    invoke-direct {v0, p1}, Lcc/k;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
