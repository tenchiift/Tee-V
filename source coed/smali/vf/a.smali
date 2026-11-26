###### Class vf.a (vf.a)
.class public final Lvf/a;
.super Ljava/lang/Object;


# static fields
.field public static a:Lag/w;

.field public static b:Z

.field public static c:Lvf/b;

.field public static final d:Lvf/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lag/w;

    invoke-direct {v0}, Lag/w;-><init>()V

    sput-object v0, Lvf/a;->a:Lag/w;

    new-instance v0, Lvf/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lvf/a;->d:Lvf/a$a;

    return-void
.end method

###### Class vf.a.C0379a (vf.a$a)
.class public final Lvf/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation
