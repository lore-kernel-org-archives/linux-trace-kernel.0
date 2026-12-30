Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644943;
	b=qvG11/NQYnsipASElS5lgQnTM4bqRn3BGyIn4ch87GyNyJMxs75DkkOamc2yv5S5J8kz
	 ZYS81rgi4ZTTK+sOu/Cl6/funOjvU3E2qaXBHlTmdQ6bSS6XX9za4832Z5vprB0FStj3L
	 fxfnu2v7CKrD0NB3i5QtWSrFHwsSm/S8JJK/MjcqAaPwlsqbvL4VbiyLQJVwwdD/w/2Sk
	 cIVkAna0qb8+Bfi9VPunTmsVW5zO8M18o+rUlV93qT7yIzzYht0LM3TQgvaz5vsYPHocd
	 IS+kJX1Ky26JJAYtOzjLgbXCz4vOnIW36S80gITgTYaLkiouAObVifJP6sBkg4T6IyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K7MGZ1W1fRVYGdRc92TB16ytKhVG2v/ALVZ92JPws94=;
	b=xHCWzuwLw2FdGsHvft+blvSKd53Ab88Itf4kO+LA9yGGv3oOMSbtN4D22DbGxYUISpV1
	 j/BvyiMw66H2Q5zTCJLSf0Ha2PcY1EeFvNzzuR1WBN9pW4eVNzyfO0wqLOLYWzy5GmLSl
	 RNYFE8/uMhL+Xt/QBzeb089cg1i0wjoa5+niJeIiM0N5dv35PcUZLvt6KBjTzc6MkVeDt
	 eEud2BH3p4Fcgcxv8bFKvKi9mq7iwEui+cWO4Xza+inypL3XATcLpSKOqDD/iHXaJnkTb
	 C1IWmsph4HzlyGibn/QYB/j+V+wDtjBBoTOnZFQy8+izwrROBCPpWDhu08u2lIxcssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFlC5Iln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3A1606A68C;
	Wed, 30 Dec 2026 15:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFlC5Iln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9D91F000D9;
	Wed, 30 Dec 2026 15:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644943;
	bh=K7MGZ1W1fRVYGdRc92TB16ytKhVG2v/ALVZ92JPws94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFlC5IlnEuDkkuMWFGGz28flj2WXPDmnmPKgHfPckxKMUBt1Ak3ncqMuAEvQo1qFB
	 0h42DnxaGln9Ig/sLdbwuD7FVqB9lOzLcyoZjwBHRQb12B3Ov52pGt7AZv9OW6ZezC
	 VmY/L3jbU3GjKsp8ccyFawzJ7mN/LiJVlXfwf926t8Wv8c/c3sjDh2VLSdi6ToXlVc
	 SGJhSFvTbG17z+uFHuwangT7T6fbx5bn8UzwwR6UGNnAVdAPHiysBpbUrVb5CksXXb
	 ompxkfKlJCCKWlWv52GsR9mW/eyZRDoxh/drC/wssmBDmtQktYaVR2EDc6cT5FcuN8
	 PewLRIw6p2u+A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 08/26] tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
Date: Thu, 31 Dec 2026 00:35:38 +0900
Message-ID: <20261230150245.82233-9-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

tracepoint_user_find_get() searched for the tracepoint before taking
tracepoint_user_mutex and adding the new tracepoint_user to the list, so
a module loading in between could be missed and leave tuser->tpoint
permanently NULL. In addition, __find_tracepoint_module_cb() called
try_module_get() on modules in MODULE_STATE_COMING; if module init
failed, the module could be freed despite references, leaving dangling
pointers.

Insert/lookup tracepoint_user under tracepoint_user_mutex before calling
find_tracepoint(), skip coming modules in __find_tracepoint_module_cb()
and return only a live pinned IP to __register_tracepoint_fprobe(), and
bind and register remaining unregistered tprobes on MODULE_STATE_LIVE.

Fixes: 2867495dea86 ("tracing: tprobe-events: Register tracepoint when enable tprobe event")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Check READ_ONCE(mod->state) != MODULE_STATE_LIVE in
   __find_tracepoint_module_cb().
 - Require tuser->tpoint == tpoint in tracepoint_user_find_get() before
   returning *pip and transferring *pmod.
 - Search only mod->tracepoints_ptrs in tprobe_bind_live_module() and
   skip MODULE_STATE_LIVE early when mod has no tracepoints or bad taint.

 kernel/trace/trace_fprobe.c | 157 ++++++++++++++++++++++++------------
 1 file changed, 106 insertions(+), 51 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 35915fdb2a5c..61c1d568539e 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -67,6 +67,18 @@ static int tracepoint_user_register(struct tracepoint_user *tuser)
 					tpoint->probestub, NULL, 0);
 }
 
+static int tracepoint_user_register_again(struct tracepoint_user *tuser,
+					  struct tracepoint *tpoint)
+{
+	int ret;
+
+	tuser->tpoint = tpoint;
+	ret = tracepoint_user_register(tuser);
+	if (ret)
+		tuser->tpoint = NULL;
+	return ret;
+}
+
 static void tracepoint_user_unregister(struct tracepoint_user *tuser)
 {
 	if (!tuser->tpoint)
@@ -94,10 +106,9 @@ static void __tracepoint_user_free(struct tracepoint_user *tuser)
 
 DEFINE_FREE(tuser_free, struct tracepoint_user *, __tracepoint_user_free(_T))
 
-static struct tracepoint_user *__tracepoint_user_init(const char *name, struct tracepoint *tpoint)
+static struct tracepoint_user *__tracepoint_user_init(const char *name)
 {
 	struct tracepoint_user *tuser __free(tuser_free) = NULL;
-	int ret;
 
 	tuser = kzalloc_obj(*tuser);
 	if (!tuser)
@@ -106,14 +117,6 @@ static struct tracepoint_user *__tracepoint_user_init(const char *name, struct t
 	if (!tuser->name)
 		return NULL;
 
-	/* Register tracepoint if it is loaded. */
-	if (tpoint) {
-		tuser->tpoint = tpoint;
-		ret = tracepoint_user_register(tuser);
-		if (ret)
-			return ERR_PTR(ret);
-	}
-
 	tuser->refcount = 1;
 	INIT_LIST_HEAD(&tuser->list);
 	list_add(&tuser->list, &tracepoint_user_list);
@@ -124,37 +127,66 @@ static struct tracepoint_user *__tracepoint_user_init(const char *name, struct t
 static struct tracepoint *find_tracepoint(const char *tp_name,
 	struct module **tp_mod);
 
+static void tracepoint_user_put(struct tracepoint_user *tuser);
+
 /*
  * Get tracepoint_user if exist, or allocate new one and register it.
- * If tracepoint is on a module, get its refcounter too.
- * This returns errno or NULL (not loaded yet) or tracepoint_user.
+ * If tracepoint is on a live module, get its refcounter too.
+ * This returns errno or NULL (ENOMEM) or tracepoint_user.
  */
-static struct tracepoint_user *tracepoint_user_find_get(const char *name, struct module **pmod)
+static struct tracepoint_user *tracepoint_user_find_get(const char *name,
+							struct module **pmod,
+							unsigned long *pip)
 {
 	struct module *mod __free(module_put) = NULL;
 	struct tracepoint_user *tuser;
 	struct tracepoint *tpoint;
+	int ret;
 
-	if (!name || !pmod)
+	if (!name || !pmod || !pip)
 		return ERR_PTR(-EINVAL);
 
-	/* Get and lock the module which has tracepoint. */
-	tpoint = find_tracepoint(name, &mod);
+	*pmod = NULL;
+	*pip = 0;
 
-	guard(mutex)(&tracepoint_user_mutex);
-	/* Search existing tracepoint_user */
-	for_each_tracepoint_user(tuser) {
-		if (!strcmp(tuser->name, name)) {
-			tuser->refcount++;
-			*pmod = no_free_ptr(mod);
-			return tuser;
+	/*
+	 * Register tuser on tracepoint_user_list before searching modules so a
+	 * concurrent MODULE_STATE_COMING notifier cannot miss it.
+	 */
+	scoped_guard(mutex, &tracepoint_user_mutex) {
+		for_each_tracepoint_user(tuser) {
+			if (!strcmp(tuser->name, name)) {
+				tuser->refcount++;
+				goto found;
+			}
 		}
+		tuser = __tracepoint_user_init(name);
+		if (!tuser)
+			return NULL;
 	}
 
-	/* The corresponding tracepoint_user is not found. */
-	tuser = __tracepoint_user_init(name, tpoint);
-	if (!IS_ERR_OR_NULL(tuser))
-		*pmod = no_free_ptr(mod);
+found:
+	/*
+	 * Search outside tracepoint_user_mutex to preserve lock order:
+	 * tracepoint_module_list_mutex -> tracepoint_user_mutex.
+	 * Coming modules are skipped here and bound on MODULE_STATE_LIVE.
+	 */
+	tpoint = find_tracepoint(name, &mod);
+	if (tpoint) {
+		ret = 0;
+		mutex_lock(&tracepoint_user_mutex);
+		if (!tuser->tpoint)
+			ret = tracepoint_user_register_again(tuser, tpoint);
+		if (!ret && tuser->tpoint == tpoint)
+			*pip = tracepoint_user_ip(tuser);
+		mutex_unlock(&tracepoint_user_mutex);
+		if (ret) {
+			tracepoint_user_put(tuser);
+			return ERR_PTR(ret);
+		}
+		if (*pip)
+			*pmod = no_free_ptr(mod);
+	}
 
 	return tuser;
 }
@@ -781,17 +813,14 @@ static int __register_tracepoint_fprobe(struct trace_fprobe *tf)
 		return -EINVAL;
 
 	/* If the tracepoint is in a module, it must be locked in this function. */
-	tuser = tracepoint_user_find_get(tf->symbol, &mod);
+	tuser = tracepoint_user_find_get(tf->symbol, &mod, &ip);
 	/* This tracepoint is not loaded yet */
 	if (IS_ERR(tuser))
 		return PTR_ERR(tuser);
 	if (!tuser)
 		return -ENOMEM;
 
-	/* Register fprobe only if the tracepoint is loaded. */
-	mutex_lock(&tracepoint_user_mutex);
-	ip = tracepoint_user_ip(tuser);
-	mutex_unlock(&tracepoint_user_mutex);
+	/* Register fprobe only if the tracepoint is live and pinned. */
 	if (ip) {
 		ret = register_fprobe_ips(&tf->fp, &ip, 1);
 		if (ret < 0)
@@ -999,10 +1028,10 @@ static void __find_tracepoint_module_cb(struct tracepoint *tp, struct module *mo
 	struct __find_tracepoint_cb_data *data = priv;
 
 	if (!data->tpoint && !strcmp(data->tp_name, tp->name)) {
-		/* If module is not specified, try getting module refcount. */
+		/* If module is not specified, pin only live modules. */
 		if (!data->mod && mod) {
-			/* If failed to get refcount, ignore this tracepoint. */
-			if (!try_module_get(mod))
+			if (READ_ONCE(mod->state) != MODULE_STATE_LIVE ||
+			    !try_module_get(mod))
 				return;
 
 			data->mod = mod;
@@ -1020,9 +1049,9 @@ static void __find_tracepoint_cb(struct tracepoint *tp, void *priv)
 }
 
 /*
- * Find a tracepoint from kernel and module. If the tracepoint is on the module,
- * the module's refcount is incremented and returned as *@tp_mod. Thus, if it is
- * not NULL, caller must call module_put(*tp_mod) after used the tracepoint.
+ * Find a tracepoint from kernel and live modules. If the tracepoint is on a
+ * module, the module's refcount is incremented and returned as *@tp_mod. Thus,
+ * if it is not NULL, caller must call module_put(*tp_mod) after use.
  */
 static struct tracepoint *find_tracepoint(const char *tp_name,
 					  struct module **tp_mod)
@@ -1066,18 +1095,6 @@ static bool tracepoint_user_within_module(struct tracepoint_user *tuser,
 	return within_module(tracepoint_user_ip(tuser), mod);
 }
 
-static int tracepoint_user_register_again(struct tracepoint_user *tuser,
-					  struct tracepoint *tpoint)
-{
-	int ret;
-
-	tuser->tpoint = tpoint;
-	ret = tracepoint_user_register(tuser);
-	if (ret)
-		tuser->tpoint = NULL;
-	return ret;
-}
-
 static void tracepoint_user_unregister_clear(struct tracepoint_user *tuser)
 {
 	tracepoint_user_unregister(tuser);
@@ -1121,6 +1138,32 @@ static struct notifier_block tracepoint_module_nb = {
 	.notifier_call = __tracepoint_probe_module_cb,
 };
 
+static unsigned long tprobe_bind_live_module(struct tracepoint_user *tuser,
+					     struct module *mod)
+{
+	struct tracepoint *tpoint = NULL;
+	unsigned long ip = 0;
+	unsigned int i;
+
+	for (i = 0; i < mod->num_tracepoints; i++) {
+		struct tracepoint *tp =
+			tracepoint_ptr_deref(&mod->tracepoints_ptrs[i]);
+
+		if (!strcmp(tuser->name, tp->name)) {
+			tpoint = tp;
+			break;
+		}
+	}
+	if (tpoint) {
+		mutex_lock(&tracepoint_user_mutex);
+		if (!tuser->tpoint)
+			WARN_ON_ONCE(tracepoint_user_register_again(tuser, tpoint));
+		ip = tracepoint_user_ip(tuser);
+		mutex_unlock(&tracepoint_user_mutex);
+	}
+	return ip;
+}
+
 /* module callback for tprobe events */
 static int __tprobe_event_module_cb(struct notifier_block *self,
 				     unsigned long val, void *data)
@@ -1129,7 +1172,12 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 	struct dyn_event *pos;
 	struct module *mod = data;
 
-	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING)
+	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING &&
+	    val != MODULE_STATE_LIVE)
+		return NOTIFY_DONE;
+
+	if (val == MODULE_STATE_LIVE &&
+	    (!mod->num_tracepoints || trace_module_has_bad_taint(mod)))
 		return NOTIFY_DONE;
 
 	mutex_lock(&event_mutex);
@@ -1149,6 +1197,13 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 		    !trace_fprobe_is_registered(tf) &&
 		    within_module(ip, mod)) {
 			WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
+		} else if (val == MODULE_STATE_LIVE &&
+			   !trace_fprobe_is_registered(tf)) {
+			/* Bind tusers added while this module was still coming. */
+			if (!ip)
+				ip = tprobe_bind_live_module(tf->tuser, mod);
+			if (within_module(ip, mod))
+				WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
 		} else if (val == MODULE_STATE_GOING &&
 			   /*
 			    * tracepoint_user_within_module() does not work here because
-- 
2.53.0

