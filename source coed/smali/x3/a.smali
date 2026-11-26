###### Class x3.a (x3.a)
.class public final synthetic Lx3/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final a:Lx3/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lx3/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lx3/a;->a:Lx3/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    sget v0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/AlarmManagerSchedulerBroadcastReceiver;->a:I

    return-void
.end method
