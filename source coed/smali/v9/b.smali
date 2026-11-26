###### Class v9.b (v9.b)
.class public final synthetic Lv9/b;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/f;


# static fields
.field public static final a:Lv9/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lv9/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv9/b;->a:Lv9/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv9/e;)V
    .registers 4

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lv9/d;->e:Lv9/d$a;

    invoke-interface {p2, p1}, Lu9/g;->a(Ljava/lang/String;)Lv9/e;

    return-void
.end method
