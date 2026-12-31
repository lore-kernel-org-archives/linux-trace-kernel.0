Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720755;
	b=GX9AdukZ5DgfN5B5LwO4/a6mbo2LRNk1mZ/Khiz2Tj5wX0KuFakWQwMP4/sUIDLQyJDc
	 4+l0afOT71koatebMarekpNVJpjmrJGSsJu+l+cPZUKQbDr51cVeVgxUZBcHOLB2fmh7w
	 DSdC8dJ9fFkqYw19EJrMy295tt8SCaC3UeI5Xm18IllUE9djOLQpMQ4wUSYaVNcMHqATl
	 I7mfTV5HfKO8GemcND/Z6RKF/1+c/zwEmOzFX8GyeRH5Q3ca8Q1DIulFYSDkORh2ttR27
	 VL+aVeLTaRNJWfcP2L4caRAnUyZCb5cod5ZrzYc317GGXdch7jNRK7kA+rCYNfafjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7C28mmsnE8aUcWEAhVlgLl7fqSAyGGz6cGULQwezD08=;
	b=uPcpTK4sQRsBOx3XXunPDSNDJaNy33bEPAI47lDQU34L2I5ZKXvlM0Znhd/l8Z0SvvfL
	 JZx2ODhz2psU3rM56/RS8utyKkh+bF6m/mODY6rfGOwR6gca9xGeLRPKV4SXtR8yvofrz
	 pr8NQef2U9EHuirog5KDNogqWKh8SOrY4miWlxiK0NiwtizLnReFJJFz+6Wup3spSnS2o
	 UPEYH7Fbcy8DkXrYgEjdfm6sBfT8PvWjl/lIdCbrxzaoRM5/B9vM4en6CzPCITst1QmUm
	 I464nVbviuZIQo1OQWWtYQuGePG8NvVMHhcMtmEcYCT4OejHpNep1JwzOaVDLKueuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY3c9Ve5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C5C606A31F;
	Thu, 31 Dec 2026 12:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY3c9Ve5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16DD91F000DA;
	Thu, 31 Dec 2026 12:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720755;
	bh=7C28mmsnE8aUcWEAhVlgLl7fqSAyGGz6cGULQwezD08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VY3c9Ve5I8OUmuK5MX+5iZT6UTrGbSgjKfdNc/o0wKTbNixntifqr3ZHmnW6jXm7d
	 dWoFjaiR3CgOhoYuL5+yW+bjvGKZDc0yKp/jQ1rGG2zt2WWw7jWrjnkO4AUcewAo3l
	 PQO9bDIu80V95dCajQz82s0jEI+yY5qvnCMrAPt/uYRS7p7OXkBy+qS4FL2k1G6gBb
	 ePHbeF6Ky0BaWRf9SJ3L+HjhmeL8PxSVmnWss04kmZ34+u/TddaxoakHtdEUcKr5en
	 J2fP9jGckVU//S2rJCLt0kxBsB3xbxcm8zkakCrQw/FOH9rU0eYMvAhE4j9xnTZ13R
	 R4KRRV2TAj1Uw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 08/26] tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
Date: Thu, 31 Dec 2026 21:39:09 +0900
Message-ID: <20261231121228.93954-9-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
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
find_tracepoint_target(), pin only MODULE_STATE_LIVE modules (matching
an already-bound tuser->tpoint directly so same-named tracepoints in
other modules do not shadow it), return only a live pinned IP to
__register_tracepoint_fprobe(), and bind and register remaining
unregistered tprobes on MODULE_STATE_LIVE.

Fixes: 2867495dea86 ("tracing: tprobe-events: Register tracepoint when enable tprobe event")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Add find_tracepoint_target() to match an already-bound tuser->tpoint
   directly so same-named tracepoints in other modules do not shadow it.
 - Keep tracepoint_user_mutex held across tprobe_bind_live_module() in
   __tprobe_event_module_cb() instead of dropping and re-acquiring it.

Changes in v2:
 - Check READ_ONCE(mod->state) != MODULE_STATE_LIVE in
   __find_tracepoint_module_cb().
 - Require tuser->tpoint == tpoint in tracepoint_user_find_get() before
   returning *pip and transferring *pmod.
 - Search only mod->tracepoints_ptrs in tprobe_bind_live_module() and
   skip MODULE_STATE_LIVE early when mod has no tracepoints or bad taint.

 kernel/trace/trace_fprobe.c | 193 +++++++++++++++++++++++++-----------
 1 file changed, 136 insertions(+), 57 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 35915fdb2a5c..5191072eaf59 100644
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
@@ -121,40 +124,81 @@ static struct tracepoint_user *__tracepoint_user_init(const char *name, struct t
 	return_ptr(tuser);
 }
 
-static struct tracepoint *find_tracepoint(const char *tp_name,
-	struct module **tp_mod);
+static struct tracepoint *find_tracepoint_target(const char *tp_name,
+						 struct tracepoint *target,
+						 struct module **tp_mod);
+
+static void tracepoint_user_put(struct tracepoint_user *tuser);
 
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
+	struct tracepoint *target = NULL;
 	struct tracepoint_user *tuser;
 	struct tracepoint *tpoint;
+	int ret = 0;
 
-	if (!name || !pmod)
+	lockdep_assert_held(&event_mutex);
+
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
+				target = tuser->tpoint;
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
+found:
+	/*
+	 * Search outside tracepoint_user_mutex to preserve lock order:
+	 * tracepoint_module_list_mutex -> tracepoint_user_mutex.
+	 * Coming modules are skipped here and bound on MODULE_STATE_LIVE.
+	 * If tuser->tpoint is already bound, match that exact pointer to pin
+	 * its owning module. (TODO: properly support same-named tracepoints
+	 * across different modules.)
+	 * If a concurrent MODULE_STATE_COMING notifier binds tuser->tpoint to
+	 * another tracepoint while the mutex is dropped, its tprobe event
+	 * notifier is serialized behind event_mutex and will register the
+	 * fprobe once we return with *pip == 0.
+	 */
+	tpoint = find_tracepoint_target(name, target, &mod);
+	if (!tpoint)
+		return tuser;
+
+	mutex_lock(&tracepoint_user_mutex);
+	if (!tuser->tpoint)
+		ret = tracepoint_user_register_again(tuser, tpoint);
+	if (!ret && tuser->tpoint == tpoint) {
+		*pip = tracepoint_user_ip(tuser);
 		*pmod = no_free_ptr(mod);
+	}
+	mutex_unlock(&tracepoint_user_mutex);
+	if (ret) {
+		tracepoint_user_put(tuser);
+		return ERR_PTR(ret);
+	}
 
 	return tuser;
 }
@@ -781,17 +825,14 @@ static int __register_tracepoint_fprobe(struct trace_fprobe *tf)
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
@@ -990,19 +1031,28 @@ static int register_trace_fprobe_event(struct trace_fprobe *tf)
 
 struct __find_tracepoint_cb_data {
 	const char *tp_name;
+	struct tracepoint *target;
 	struct tracepoint *tpoint;
 	struct module *mod;
 };
 
+static bool __match_tracepoint(struct tracepoint *tp,
+			       struct __find_tracepoint_cb_data *data)
+{
+	if (data->target)
+		return tp == data->target;
+	return !strcmp(data->tp_name, tp->name);
+}
+
 static void __find_tracepoint_module_cb(struct tracepoint *tp, struct module *mod, void *priv)
 {
 	struct __find_tracepoint_cb_data *data = priv;
 
-	if (!data->tpoint && !strcmp(data->tp_name, tp->name)) {
-		/* If module is not specified, try getting module refcount. */
+	if (!data->tpoint && __match_tracepoint(tp, data)) {
+		/* If module is not specified, pin only live modules. */
 		if (!data->mod && mod) {
-			/* If failed to get refcount, ignore this tracepoint. */
-			if (!try_module_get(mod))
+			if (READ_ONCE(mod->state) != MODULE_STATE_LIVE ||
+			    !try_module_get(mod))
 				return;
 
 			data->mod = mod;
@@ -1015,20 +1065,24 @@ static void __find_tracepoint_cb(struct tracepoint *tp, void *priv)
 {
 	struct __find_tracepoint_cb_data *data = priv;
 
-	if (!data->tpoint && !strcmp(data->tp_name, tp->name))
+	if (!data->tpoint && __match_tracepoint(tp, data))
 		data->tpoint = tp;
 }
 
 /*
- * Find a tracepoint from kernel and module. If the tracepoint is on the module,
- * the module's refcount is incremented and returned as *@tp_mod. Thus, if it is
- * not NULL, caller must call module_put(*tp_mod) after used the tracepoint.
+ * Find a tracepoint from kernel and live modules. If @target is non-NULL,
+ * match that exact tracepoint pointer; otherwise match by @tp_name. If the
+ * tracepoint is on a module, the module's refcount is incremented and returned
+ * as *@tp_mod. Thus, if it is not NULL, caller must call module_put(*tp_mod)
+ * after use.
  */
-static struct tracepoint *find_tracepoint(const char *tp_name,
-					  struct module **tp_mod)
+static struct tracepoint *find_tracepoint_target(const char *tp_name,
+						 struct tracepoint *target,
+						 struct module **tp_mod)
 {
 	struct __find_tracepoint_cb_data data = {
 		.tp_name = tp_name,
+		.target = target,
 		.mod = NULL,
 	};
 
@@ -1042,6 +1096,12 @@ static struct tracepoint *find_tracepoint(const char *tp_name,
 	return data.tpoint;
 }
 
+static struct tracepoint *find_tracepoint(const char *tp_name,
+					  struct module **tp_mod)
+{
+	return find_tracepoint_target(tp_name, NULL, tp_mod);
+}
+
 #ifdef CONFIG_MODULES
 /*
  * Find a tracepoint from specified module. In this case, this does not get the
@@ -1066,18 +1126,6 @@ static bool tracepoint_user_within_module(struct tracepoint_user *tuser,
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
@@ -1121,6 +1169,28 @@ static struct notifier_block tracepoint_module_nb = {
 	.notifier_call = __tracepoint_probe_module_cb,
 };
 
+static unsigned long tprobe_bind_live_module(struct tracepoint_user *tuser,
+					     struct module *mod)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&tracepoint_user_mutex);
+
+	if (tuser->tpoint)
+		return tracepoint_user_ip(tuser);
+
+	for (i = 0; i < mod->num_tracepoints; i++) {
+		struct tracepoint *tp =
+			tracepoint_ptr_deref(&mod->tracepoints_ptrs[i]);
+
+		if (!strcmp(tuser->name, tp->name)) {
+			WARN_ON_ONCE(tracepoint_user_register_again(tuser, tp));
+			return tracepoint_user_ip(tuser);
+		}
+	}
+	return 0;
+}
+
 /* module callback for tprobe events */
 static int __tprobe_event_module_cb(struct notifier_block *self,
 				     unsigned long val, void *data)
@@ -1129,7 +1199,12 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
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
@@ -1142,10 +1217,14 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 
 		mutex_lock(&tracepoint_user_mutex);
 		ip = tracepoint_user_ip(tf->tuser);
+		/* Bind tusers added while this module was still coming. */
+		if (val == MODULE_STATE_LIVE &&
+		    !trace_fprobe_is_registered(tf) && !ip)
+			ip = tprobe_bind_live_module(tf->tuser, mod);
 		mutex_unlock(&tracepoint_user_mutex);
 
 		/* Before this notification, tracepoint notifier has already done. */
-		if (val == MODULE_STATE_COMING &&
+		if ((val == MODULE_STATE_COMING || val == MODULE_STATE_LIVE) &&
 		    !trace_fprobe_is_registered(tf) &&
 		    within_module(ip, mod)) {
 			WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
-- 
2.53.0

