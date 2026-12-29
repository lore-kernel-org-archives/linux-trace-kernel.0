Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563365;
	b=vBA2lADb2BnUwlIdIlw61AlY1BUk39rzT+rL1wQtBbxpmz6UudslJIqjc+wdw8fVM7F1
	 CtWpybOCUWcPFTi4x5/kiB+yCjuq7yOPq2oPlXcOnK8IUs+NYy9Z0Ehys0eazO3+ad8VZ
	 SBZh62BEnu10huLtvDFeDw+5unnh5n5XHeaVJLiGxfiYBt9iQnexCo3AD0I+bqRtiyKer
	 J23KowDZhgqQp0BgDDoMYjCeBqDqe2JGNNy5SFajb5er+3SKM4rhEhWS1in/t0HIaNnwv
	 Iz2sDMgtwD6FhIjgmMtH8WWt3PjCSy9itvnrtplPWPcTxAUAfxptH3akZ2C/4qg5DtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ytsb5sZzPU20kLiFiQD4iBmhCvn/tLipgu4Q++QuU2M=;
	b=DI739Kz+pTjFoDLZQnzqJXE1/9WQI+931j+13iFUAbY+mdqvRNRocgbnJ+A46SwakFD7
	 jTARvJfPWLBedhVmeyDG+/j+ySf1NQGMjS4MfiFeq6nL0ZxsUiBvYQcihSucjE8Pxgrsu
	 DGUBwajwAWgQKsIHHfPrKBp+oBrkanI6XRPXs1Cm5U4EIXLkc4jBQfV+dWt/tELO9tIr6
	 S7EGG4Uh8hFat6oLy+9l/0xN8pxI9TtQYK1MOHrCAX6gvCdT4loOl+Grjad0MPlHySOrp
	 3Xt1APq5g2NmyqTHF3U/fTpklJ8HAC7E0sg5QITEamBoluXR70AZI/uk4NhexiwrJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFCb5hLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2799606A31F;
	Tue, 29 Dec 2026 16:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFCb5hLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2E51F00936;
	Tue, 29 Dec 2026 16:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563364;
	bh=Ytsb5sZzPU20kLiFiQD4iBmhCvn/tLipgu4Q++QuU2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFCb5hLzZSPADA7qdQjw5IXpoYtq9e46kTiXlRZZqbyMhXejYRidmb/d5KPIeSOU2
	 FcSZeVxrCPYZc3Ce3SI2snuvvLqCN3hvkyseFt1Jv/CM44iEY5fw6fZ196kyWZPeOK
	 SPQ38gDpHg6VWyBBwNcFlfOmfa/XPVZ4eKEHkvg0dyDIjmQNo8e0o7Sir1p4dGn9PW
	 AwD4yGN0JdzGJNPyei4VKvBXqQ7BG7ufabc0aRwRB9w1b0HqeN1EW5wuv5/8onbC1D
	 ah87gVCenmSqTOoIKQL0pU115QS3C0TJ9Z/P3MlEynsxu2ulcqC/icdyiHW08GBLGF
	 X6L5Ea//DZ86w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 08/26] tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
Date: Wed, 30 Dec 2026 01:56:00 +0900
Message-ID: <20261229155540.78182-9-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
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
 kernel/trace/trace_fprobe.c | 142 +++++++++++++++++++++++-------------
 1 file changed, 91 insertions(+), 51 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 35915fdb2a5c..51a6748bdb3b 100644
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
@@ -124,38 +127,65 @@ static struct tracepoint_user *__tracepoint_user_init(const char *name, struct t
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
+		if (!ret)
+			*pip = tracepoint_user_ip(tuser);
+		mutex_unlock(&tracepoint_user_mutex);
+		if (ret) {
+			tracepoint_user_put(tuser);
+			return ERR_PTR(ret);
+		}
+	}
 
+	*pmod = no_free_ptr(mod);
 	return tuser;
 }
 
@@ -781,17 +811,14 @@ static int __register_tracepoint_fprobe(struct trace_fprobe *tf)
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
@@ -999,10 +1026,9 @@ static void __find_tracepoint_module_cb(struct tracepoint *tp, struct module *mo
 	struct __find_tracepoint_cb_data *data = priv;
 
 	if (!data->tpoint && !strcmp(data->tp_name, tp->name)) {
-		/* If module is not specified, try getting module refcount. */
+		/* If module is not specified, pin only live modules. */
 		if (!data->mod && mod) {
-			/* If failed to get refcount, ignore this tracepoint. */
-			if (!try_module_get(mod))
+			if (module_is_coming(mod) || !try_module_get(mod))
 				return;
 
 			data->mod = mod;
@@ -1020,9 +1046,9 @@ static void __find_tracepoint_cb(struct tracepoint *tp, void *priv)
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
@@ -1066,18 +1092,6 @@ static bool tracepoint_user_within_module(struct tracepoint_user *tuser,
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
@@ -1121,6 +1135,24 @@ static struct notifier_block tracepoint_module_nb = {
 	.notifier_call = __tracepoint_probe_module_cb,
 };
 
+static unsigned long tprobe_bind_live_module(struct tracepoint_user *tuser,
+					     struct module *mod)
+{
+	struct module *pin_mod __free(module_put) = NULL;
+	struct tracepoint *tpoint;
+	unsigned long ip = 0;
+
+	tpoint = find_tracepoint(tuser->name, &pin_mod);
+	if (tpoint && pin_mod == mod) {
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
@@ -1129,7 +1161,8 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 	struct dyn_event *pos;
 	struct module *mod = data;
 
-	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING)
+	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING &&
+	    val != MODULE_STATE_LIVE)
 		return NOTIFY_DONE;
 
 	mutex_lock(&event_mutex);
@@ -1149,6 +1182,13 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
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

