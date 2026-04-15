.class public Lcn/hutool/json/JSONParser;
.super Ljava/lang/Object;
.source "JSONParser.java"


# instance fields
.field private final tokener:Lcn/hutool/json/JSONTokener;


# direct methods
.method public constructor <init>(Lcn/hutool/json/JSONTokener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/hutool/json/JSONParser;->tokener:Lcn/hutool/json/JSONTokener;

    return-void
.end method

.method public static of(Lcn/hutool/json/JSONTokener;)Lcn/hutool/json/JSONParser;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONParser;

    invoke-direct {v0, p0}, Lcn/hutool/json/JSONParser;-><init>(Lcn/hutool/json/JSONTokener;)V

    return-object v0
.end method


# virtual methods
.method public parseTo(Lcn/hutool/json/JSONArray;Lcn/hutool/core/lang/Filter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/json/JSONArray;",
            "Lcn/hutool/core/lang/Filter<",
            "Lcn/hutool/core/lang/mutable/Mutable<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/json/JSONParser;->tokener:Lcn/hutool/json/JSONTokener;

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    const/16 v2, 0x5b

    if-ne v1, v2, :cond_5

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    const/16 v2, 0x5d

    if-eq v1, v2, :cond_4

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    :goto_0
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    const/16 v3, 0x2c

    if-ne v1, v3, :cond_0

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    sget-object v1, Lcn/hutool/json/JSONNull;->NULL:Lcn/hutool/json/JSONNull;

    invoke-virtual {p1, v1, p2}, Lcn/hutool/json/JSONArray;->addRaw(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Z

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Lcn/hutool/json/JSONArray;->addRaw(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Z

    :goto_1
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    goto :goto_2

    :cond_1
    const p1, 0xb2e

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1

    :cond_2
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    if-ne v1, v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    goto :goto_0

    :cond_4
    :goto_2
    return-void

    :cond_5
    const p1, 0xb2f

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1
.end method

.method public parseTo(Lcn/hutool/json/JSONObject;Lcn/hutool/core/lang/Filter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/json/JSONObject;",
            "Lcn/hutool/core/lang/Filter<",
            "Lcn/hutool/core/lang/mutable/MutablePair<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/json/JSONParser;->tokener:Lcn/hutool/json/JSONTokener;

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_8

    :goto_0
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->getPrevious()C

    move-result v1

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v3

    if-eqz v3, :cond_7

    const/16 v4, 0x5b

    const/16 v5, 0x7d

    if-eq v3, v4, :cond_0

    if-eq v3, v2, :cond_0

    if-eq v3, v5, :cond_3

    goto :goto_1

    :cond_0
    if-eq v1, v2, :cond_6

    :goto_1
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextStringValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v3

    const/16 v4, 0x3a

    if-ne v3, v4, :cond_5

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1}, Lcn/hutool/json/JSONObject;->getConfig()Lcn/hutool/json/JSONConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcn/hutool/json/JSONConfig;->isCheckDuplicate()Z

    move-result v4

    invoke-virtual {p1, v1, v3, p2, v4}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;Lcn/hutool/core/lang/Filter;Z)Lcn/hutool/json/JSONObject;

    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    const/16 v3, 0x2c

    if-eq v1, v3, :cond_2

    const/16 v3, 0x3b

    if-eq v1, v3, :cond_2

    if-ne v1, v5, :cond_1

    goto :goto_2

    :cond_1
    const p1, 0xb30

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1

    :cond_2
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->nextClean()C

    move-result v1

    if-ne v1, v5, :cond_4

    :cond_3
    :goto_2
    return-void

    :cond_4
    invoke-virtual {v0}, Lcn/hutool/json/JSONTokener;->back()V

    goto :goto_0

    :cond_5
    const p1, 0xb31

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1

    :cond_6
    const p1, 0xb32

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1

    :cond_7
    const p1, 0xb33

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1

    :cond_8
    const p1, 0xb34

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/hutool/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcn/hutool/json/JSONException;

    move-result-object p1

    throw p1
.end method
