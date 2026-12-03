Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316924;
	b=P+LMvpuLtDfV5P8Q5DIbbnmc3Gy0FvqsNNvOz4os6t8WTi5Tc09eX2RSSAWgC7/uC76e
	 vYIF0qzFlEuANC1rnNQkgMwJgwSwhP91TOVks4rzaApPb8j11+kCUbUd6xtyxKyDd96Nb
	 qZvzghgs0mV9rvB3nOdAzqewgkYeCFZmSBsDZZ8Wi1yBYM1VEAfpGmzZFEUlEwj0fDvch
	 k8FhjJUoNb+3xMH+eGg0gZNiuBVT+JaFLPNAgDpfCDihS566U0BuoDtV1k/ruKlAWT6yq
	 kpryMBICmppUGG2ZgFtblCzOBy3Emvk71a/g+AkejXsPmW/QqSw5cXfSC+EgC8wtMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316924;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3lOsIL7u5+LF49x63+CWTp9UakBoN+Mr+rj61Pcb51k=;
	b=pueKH3XEcVkDVDl56TeLOLMfyimep3GkUNHS1J17a04PU3zrjBZCLW9BEMyxaWzpOZ85
	 fa7rMval9hRTDp+LrQhUiClTUkmObP+nv0Kwh6x78RrN1XXEYroYuxMWRtTGWNaYAW3oX
	 4h4maqUd00wlR3jbm8lmlTlGKeFns40s/aB4anG4YP8ZsS4v8KJ0cfPTHPdBt2bAsOghv
	 ZKxBtNgrQbC/Di5Lp55QY7iGWw5hPQJIvmDQDx/pQK1MVfrJCvcznoSyKumHdP8/7RDLy
	 3TBm6PGAZe+6BTMpMbBWvktk6QSuLkGI3EtwxinUqn48zko91N6ItU0CLRVXvPOZ9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hEPlsYMb;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ZWjbbfSR;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E47F606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E47F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hEPlsYMb;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ZWjbbfSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316921;
	bh=sQlCYb935UZeY8kpATJMK7XNj+0pomSstHCza6AcYQw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hEPlsYMborROAry1XNVzPJEcbkwzmjPlD0yMch8eUx0k4vMSIU1pOmH+CsdR+YgbK
	 NBiuhYdErJmXk8Ep6co+FiLbgDPxw0ftb1P9P9V6eT8dGMsy9LDeJe3CfalnKrlPFL
	 U4xsTLw/TDmCwjgllPoosmbLXmrb40ZCPic3Jha8ssxD/RmHzhlCFC+mmlEMfWK2oJ
	 AXUKtzNMP/flyybobSyM42eaVxhsOuFvPUu830btg9qpSD4dDrWWKWEXt/jl4px2Rb
	 WJ7EZuVHSAz4Yf0xdBhslhQWqkFznpvO+izOVgWG8cUJI3sQpleQITt4kSEf7tHVca
	 oDocgJXsvCKAQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id PMv68a3bQjKTeJQEGnUbxQ
  for <linux-trace-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:55:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316921; bh=sQlCYb935UZeY8kpATJMK7XNj+0pomSstHCza6AcYQw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ZWjbbfSRuKCcEAV5FZyH2+tsO6Ev1enC95hCIqFQ1ZHlXoEQ2Fk+4+mEW8k+tFCsj
	 YiSMR7rsJipgtLPcmxLZDGeF2atS9z4IwwfJ/si493hwmnYiSWwsWYJ4KROQ0AQUhO
	 ViRmq0YpH/JNR0fZ6keSUtOtN9OTYQJrnhYl83adNmMU5HbtvpAMC7WvHzL1QgGwp/
	 tfxkiuUPvobDykOtrzKOt/9B6/OJKvOsrDL75LCvj904jGZKbl7EWxWZ6PVpcHaqNF
	 7s62sP0UaasctP2Z0PpnArL58G+IyNh66fz0TND9Ry0e2FhHM05X9pJFrjw1kiWK0R
	 lfLcf+EPMXEBw==
X-Session-ID: o7B8QjtNRtqzdptBZ6aztg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZK/KoMlFqJZ+HmwKoEd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id o7B8QjtNRtqzdptBZ6aztg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:55:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: scope named triggers to a trace instance
Date: Fri,  4 Dec 2026 01:55:20 +0900
Message-ID: <179620737571.2194197.4278377734144085291@skku.edu>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Named histogram triggers are tracked on a single global list, so two trace
instances can attach to the same named trigger data. Removing the owner
instance then frees trace event state that the other instance still
references.

Include the trace array in named-trigger lookup and pause operations so
sharing remains local to one instance.

Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates two trace instances, installs histograms with the
same name in both, removes the instance that owns the shared histogram,
and then removes the alias instance. Access to tracefs requires root in
the initial namespace.

The decoded trace is:

  BUG: KASAN: slab-use-after-free in remove_hist_vars
  Read of size 8
  remove_hist_vars (kernel/trace/trace_events_hist.c:1110)
  event_hist_trigger_free (kernel/trace/trace_events_hist.c:6398)
  event_hist_trigger_named_free (kernel/trace/trace_events_hist.c:6430)
  clear_event_triggers (kernel/trace/trace_events_trigger.c:649)
  event_trace_del_tracer (kernel/trace/trace_events.c:4844)
  __remove_instance (kernel/trace/trace.c:8930)

The patch was tested on v7.4-rc5, rebased onto tracing commit
175e5f3eddc6 ("tracing: Use test_bit() in event_enable_count_probe()"),
and built there.

 kernel/trace/trace.h                |  4 +++-
 kernel/trace/trace_events_hist.c    | 11 ++++++-----
 kernel/trace/trace_events_trigger.c |  9 ++++++---
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..67e904b8bc03 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1935,6 +1935,7 @@ struct event_trigger_data {
 	struct event_filter __rcu	*filter;
 	char				*filter_str;
 	void				*private_data;
+	struct trace_array		*tr;
 	bool				paused;
 	bool				paused_tmp;
 	struct list_head		list;
@@ -1986,7 +1987,8 @@ extern void update_cond_flag(struct trace_event_file *file);
 extern int set_trigger_filter(char *filter_str,
 			      struct event_trigger_data *trigger_data,
 			      struct trace_event_file *file);
-extern struct event_trigger_data *find_named_trigger(const char *name);
+struct event_trigger_data *find_named_trigger(const char *name,
+					      struct trace_array *tr);
 extern bool is_named_trigger(struct event_trigger_data *test);
 extern int save_named_trigger(const char *name,
 			      struct event_trigger_data *data);
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..eb01f85c0653 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6558,7 +6558,7 @@ static bool existing_hist_update_only(char *glob,
 		goto out;
 
 	if (hist_data->attrs->name) {
-		named_data = find_named_trigger(hist_data->attrs->name);
+		named_data = find_named_trigger(hist_data->attrs->name, file->tr);
 		if (named_data) {
 			if (!hist_trigger_match(data, named_data, named_data,
 						true))
@@ -6617,7 +6617,7 @@ static int hist_register_trigger(char *glob,
 	int ret = 0;
 
 	if (hist_data->attrs->name) {
-		named_data = find_named_trigger(hist_data->attrs->name);
+		named_data = find_named_trigger(hist_data->attrs->name, file->tr);
 		if (named_data) {
 			if (!hist_trigger_match(data, named_data, named_data,
 						true)) {
@@ -6727,7 +6727,7 @@ static bool have_hist_trigger_match(struct event_trigger_data *data,
 	lockdep_assert_held(&event_mutex);
 
 	if (hist_data->attrs->name)
-		named_data = find_named_trigger(hist_data->attrs->name);
+		named_data = find_named_trigger(hist_data->attrs->name, file->tr);
 
 	list_for_each_entry(test, &file->triggers, list) {
 		if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
@@ -6750,7 +6750,7 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
 	lockdep_assert_held(&event_mutex);
 
 	if (hist_data->attrs->name)
-		named_data = find_named_trigger(hist_data->attrs->name);
+		named_data = find_named_trigger(hist_data->attrs->name, file->tr);
 
 	list_for_each_entry(test, &file->triggers, list) {
 		if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
@@ -6787,7 +6787,7 @@ static void hist_unregister_trigger(char *glob,
 	lockdep_assert_held(&event_mutex);
 
 	if (hist_data->attrs->name)
-		named_data = find_named_trigger(hist_data->attrs->name);
+		named_data = find_named_trigger(hist_data->attrs->name, file->tr);
 
 	list_for_each_entry(iter, &file->triggers, list) {
 		if (iter->cmd_ops->trigger_type == ETT_EVENT_HIST) {
@@ -6944,6 +6944,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		ret = -ENOMEM;
 		goto out_free;
 	}
+	trigger_data->tr = file->tr;
 
 	ret = event_trigger_set_filter(cmd_ops, file, filter, trigger_data);
 	if (ret < 0)
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..895a82dacb1b 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -1261,6 +1261,7 @@ static LIST_HEAD(named_triggers);
 /**
  * find_named_trigger - Find the common named trigger associated with @name
  * @name: The name of the set of named triggers to find the common data for
+ * @tr: The trace array containing the named trigger
  *
  * Named triggers are sets of triggers that share a common set of
  * trigger data.  The first named trigger registered with a given name
@@ -1272,7 +1273,8 @@ static LIST_HEAD(named_triggers);
  * Return: the common trigger data for the given named trigger on
  * success, NULL otherwise.
  */
-struct event_trigger_data *find_named_trigger(const char *name)
+struct event_trigger_data *find_named_trigger(const char *name,
+					      struct trace_array *tr)
 {
 	struct event_trigger_data *data;
 
@@ -1282,7 +1284,7 @@ struct event_trigger_data *find_named_trigger(const char *name)
 	list_for_each_entry(data, &named_triggers, named_list) {
 		if (data->named_data)
 			continue;
-		if (strcmp(data->name, name) == 0)
+		if (data->tr == tr && strcmp(data->name, name) == 0)
 			return data;
 	}
 
@@ -1342,7 +1344,8 @@ static void __pause_named_trigger(struct event_trigger_data *data, bool pause)
 	struct event_trigger_data *test;
 
 	list_for_each_entry(test, &named_triggers, named_list) {
-		if (strcmp(test->name, data->name) == 0) {
+		if (test->tr == data->tr &&
+		    strcmp(test->name, data->name) == 0) {
 			if (pause) {
 				test->paused_tmp = test->paused;
 				test->paused = true;
-- 
2.43.0

