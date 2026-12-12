Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067656;
	b=cYjU3/r6YS2e+fuLTatn/gaS9f4Pgje1bpqc/3GZuoOLEvzBLYe9i49dx6l0VyEGv2GZ
	 0mSssoau4V3uK0TO3ltLKTvX2Fzi6q7M3W1Tl6e0v8nzHdMIPeK2cSOaTVJz4yAddxI0P
	 eOn4NQkCUzRuKm+beyLSRw4aW2ZSgpuEeyLyxIHOdCs5fL4fFXGEnnfGGH75mmc3ol5U1
	 AXLLlXkA0wZ9UB+l4cypKRGUmbRXeUNJaUoV1xEahXDBTj9F19kBqLUT7gdBpkAmh55Ic
	 x2fYJUrEpSifgCI/aybm7qkdV2SARtNAKJ7w1XeXBM00X0bBdQza2waKTU1Wy6E9NwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067656;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WAIavEyNzkqGt7zMgeQCZ4FB/q+tHmHenhnMF/MkOVk=;
	b=CEBhb9yqLbM/uoxzD1Ns17+c4UZD6YFHz7EyLxw0bGNUQuwUiOQThh9SuMDDv3kimZQJ
	 KYnea9F1aQLYv0oyNyR40W0AABFk1Ma2NVYLlPHkrHunq10AV8W6/K76YTNIAAXnPg2rx
	 OiQMN+Afog9riiX33CXS/A+0wWYipNUs7osOhkEJUTijmmGQ5daEcvkEU+KvDuab9mJ6v
	 vmHXUagd0/YZ8/XzB7AIlngfurWe4jHdJtLD+F2B5f1DznephZmZDbTnEQHlhlVb5vMOp
	 hQEkwEU0RXl8sFhZ+vab98VbcBNMzfkIC9D9XeDsBmh6c0Y7RPlSGOQHEHViJPx0aEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HCxyv+YT;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FtlQVcjb;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C99B606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C99B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HCxyv+YT;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FtlQVcjb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067653;
	bh=vjYLfOu/oz/hmMNDZuIhdgcnIMuP+ej7dm/W9vaf1Jw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HCxyv+YTaH5XAuYTNlVuTfL3Qhsn8kpCCHlmTnJSjjtJvPshBto86owZBYwiJeMTz
	 UoNq5cqHz80E9mZr6Hb7Pste+Y45bgeR1YLaxZpsukyJnDS4w8hl5+9ShyQqLmhPpE
	 9ompv8KybzjgF7m4WYI/09yESRfp7qosrrViblsJjccAL2v1VPvHsua5Kuk/j4AEQL
	 Y249Zdavm5VXiiXcZz6QWTp94GAvlK4qW6L9h+tXJvwBaVPFT56GI7uSIMTg4zAKl5
	 sSE+b+D90JWhWPOS/pMEdtdwtgysqSTgnlVLEDPftzziC8IaZtexUxAW9NRBoAzEsP
	 emu9CvPHvDD2Q==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id lrYk1twJTOuN-P8Lt4u9SA
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:27:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067653; bh=vjYLfOu/oz/hmMNDZuIhdgcnIMuP+ej7dm/W9vaf1Jw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FtlQVcjbwVmZzAPe/m36gkKuZnzSvXP6KujzBTz8+MNyRnCkJRmgjYtUyLrjo1Dqo
	 q2VXoyZHNmNQyU4aptqKNiRbUGx1Ig5V1pkFVWEa7/V3u9a39tPKjTPiQWZi1Z6UKY
	 1eyZ6kA0PoJOcCiwF817Jv3TtMzHar1Qb1FEz+Ze02CwRAc/butATTehKpV6xdLZld
	 BOdRRTyShWT5Mm2oRYXgADnsgW+DYU/vUkthaxr31o7WseCPGb/k/eUEdwTPPSReFX
	 ielxt9qZuToOJOvHj/HPCOEKp3EMCU3yfNzjWYhS8JTK24u07CIDOI6iW0Jh45SWaP
	 vaYPhDryRwQGA==
X-Session-ID: XRdS87rkQja--M-QJ52ChA
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZnqKAblFqJZ+HmZFxU9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id XRdS87rkQja--M-QJ52ChA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:27:32 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: Scope named triggers to a trace instance
Date: Sat, 12 Dec 2026 18:27:32 +0900
Message-ID: <48053d2e32ba87c92c20d80e40f7690a3e3a56a7.1797037024.git.kyuwon.cho@skku.edu>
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
Changes in v2:
- Move the tr field after list, next to the other named-trigger fields,
  so that list stays in the first cache line, as pointed out by the
  Sashiko review and requested by Steven Rostedt. On x86_64, list stays
  at offset 56 and the structure grows from 120 to 128 bytes, still in
  kmalloc-128.
- Capitalize the subject after the subsystem prefix.
- Rebase onto the current trace/for-next tip.

v1: https://lore.kernel.org/all/179620737571.2194197.4278377734144085291@skku.edu/
v1 review: https://lore.kernel.org/all/20261211164304.5d518a66@gandalf.local.home/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates two trace instances, installs histograms with the
same name in both, removes the instance that owns the shared histogram,
and then removes the alias instance. Access to tracefs requires root in
the initial namespace. A reproducer is available on request.

The decoded trace on v7.4-rc5 is:

  BUG: KASAN: slab-use-after-free in remove_hist_vars
  Read of size 8
  remove_hist_vars (kernel/trace/trace_events_hist.c:1110)
  event_hist_trigger_free (kernel/trace/trace_events_hist.c:6398)
  event_hist_trigger_named_free (kernel/trace/trace_events_hist.c:6430)
  clear_event_triggers (kernel/trace/trace_events_trigger.c:649)
  event_trace_del_tracer (kernel/trace/trace_events.c:4844)
  __remove_instance (kernel/trace/trace.c:8930)

 kernel/trace/trace.h                |  4 +++-
 kernel/trace/trace_events_hist.c    | 11 ++++++-----
 kernel/trace/trace_events_trigger.c |  9 ++++++---
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..ebcc27ac8969 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1941,6 +1941,7 @@ struct event_trigger_data {
 	char				*name;
 	struct list_head		named_list;
 	struct event_trigger_data	*named_data;
+	struct trace_array		*tr;
 	struct llist_node		llist;
 	void				(*private_data_free)(struct event_trigger_data *data);
 };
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

