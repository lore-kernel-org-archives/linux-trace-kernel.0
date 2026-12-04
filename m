Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360823;
	b=xuCMxCn+z3Ex1bf7ZQ7k199d7hzNb5N4Mrr7jb3vNQlbHSqmEtoSlJ/pgdoWtq6G0emo
	 I4SRCnpQw+X07vENBo94mk7v76RuA3CrWkpUbfzfp6qriNdsEB0BO2Oc8Wh9Xyz5EtS6q
	 bAfSI7k/eMZIemHtqrDBF7EgsrSQiZV2MSonnUeuTKtDDFi4/+QzzbxxcStoqawyRs6Kf
	 JobO6jZMpYNoYuz9m7Y6yAkS5aFgb/jxjJhCB+b8XJDbluG+b9VxLmQEvOeqBaTkaaJsb
	 Hm8zqcccc7njULK42M0CO4Xn6UW8krkspnzKfOt1Xj+s5t94l2oj9dCF8YpDacBb5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360823;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ciYIhaj4sikU5Jv3fpdw29FUkl2ajKWSvUhcWouT228=;
	b=qHGgJGPutQyN5PFaUUg5db2NcskiDRlfqMsGR/RbZe51pTHa5Q0z+kClGjJc3B923om7
	 gvODGX1baxkQVKLn852uUxZ3I8oVai4tuhFhYNaFrs9XgVVJMAGb2UAPKBFlQqbtNc0v8
	 bvW9VoQu27iqQ6s7EmcOKxCHNHWODB6VBFxPfcpeC2es15tRIv4ZXxGwIPT2Ly/obONH8
	 5HdFKomiUyX0stcIv4UVGU3TLLMKGEqmdTwnRRr6ZEKk/f+5i8UKzoHP4cB2CNZvim79u
	 1aGXd4wCf0unA2O6gtNkwelQkstzNAjUuLCcBMNZD9kW6FHUyyDZ6sRMiHA3h+w2Gxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="ZnKUGQE/";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Hy6jSLWX;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14702606A335
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14702606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ZnKUGQE/;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Hy6jSLWX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360821;
	bh=CdZqb9FtUb/cxX7xo0I9SASS/f8dJK34+Nuz4vDJb5s=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ZnKUGQE/8Pu5/lY8U0dS6Xr26LT2goAAoeQ2s/bAQ4vISpvOA/Y/0MJ6aH4zACcV7
	 o+SkwEPOe0cMfxKY3ljSVeuYcoGLlJxA27pxu+vOEoxeT73rdW5trx24wJUgf00M1u
	 Svrdijl7/QlLaocF+ty6RpsnilQh/RYKUdIzTKLd5sdwuxVyBn7fsli5iby5RHQj7S
	 4NBUaEf/TcWR8L1lCaxR6TTh3kzEdCKrfR5rb2RIqSuAU4DZKoMwGFK1mlSQIevjXO
	 QDpmzMV13WdWCuajz+QjodrLOmbF/nrXLrVdEZ46sAWIby4XjYP2Y2h3fnVpfrhrTg
	 SBSzi+XlCH49g==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id kAn7M74MQ62w8jCT13jrYA
  for <linux-trace-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 05:07:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360821; bh=CdZqb9FtUb/cxX7xo0I9SASS/f8dJK34+Nuz4vDJb5s=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Hy6jSLWXdDfwpCWPVTFsTGFta34/rwpUGDyi/Z3RP6wsDH1YcHTwh59NIZg+pS38A
	 QHErOGl8q8Hdn3dlitSm6/m+5gmStoXJldt9Y6vLlBbBtFHMEJmVdtAGKTzS12Rdz5
	 aib+8Kw/yxBbjkhe41hMt4XoBmepEzZ3UW0nAR7XhT9u2EFzFRiM3gnc1eYi+ClESm
	 CpMFDvj+dCPAPZFc3GHxkJ+OViFv4WYTJRXM/nM2qUGEGReyEYSgBluakcuHISW7BB
	 hW+ixRVFCS0O7KqqHJHH4fHqyhdefvcgRCu70rGC9+IOIJbGEuLNeJdnK0j4altG5s
	 xs78vO4wLo7Hw==
X-Session-ID: T-yW33QwTZqBaJeMHSfi9Q
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YZnZKqMlFqJZ+HmmKot/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id T-yW33QwTZqBaJeMHSfi9Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:07:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3] tracing: unwind trigger state when event enable fails
Date: Fri,  4 Dec 2026 14:07:00 +0900
Message-ID: <179633353385.76038.9601717840954822239@skku.edu>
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

trace_event_trigger_enable_disable() increments the trigger and soft-mode
references before enabling the event. If event registration fails, it
returns the error while leaving those references and the corresponding
flags set.

Trigger registration callers remove the failed trigger from their lists,
so later cleanup cannot balance the leaked state. A callback can remain
registered after its trace instance and event file are freed.

Undo the soft enable, clear the recorded and trigger-mode flags, and drop
the trigger reference before returning an enable error. Have histogram
and event-probe registration remove failed triggers without disabling the
already unwound state.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Move the soft-mode rollback into __ftrace_event_enable_disable(), as
  identified by the Sashiko review, so direct callers also balance sm_ref,
  trace_buffered_event_ref, and the recorded flags on registration failure.
- Leave trace_event_trigger_enable_disable() to unwind only its trigger-mode
  bit and tm_ref.
- Rebase onto trace/for-next.

v2: https://lore.kernel.org/all/179632407670.3855722.18244996359414774386@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.8563884881260690416@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_eprobe.c         | 36 +++++++++++++++++++----------
 kernel/trace/trace_events.c         | 16 +++++++++++--
 kernel/trace/trace_events_hist.c    | 25 ++++++++++----------
 kernel/trace/trace_events_trigger.c |  4 ++++
 4 files changed, 55 insertions(+), 26 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..6f1b5bef0427 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -575,12 +575,27 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
 	return ERR_PTR(ret);
 }
 
+static void free_eprobe_trigger(struct event_trigger_data *trigger)
+{
+	struct event_filter *filter;
+
+	/* Make sure nothing is using the trigger or its private data. */
+	tracepoint_synchronize_unregister();
+
+	filter = rcu_access_pointer(trigger->filter);
+	if (filter)
+		free_event_filter(filter);
+	kfree(trigger->private_data);
+	kfree(trigger);
+}
+
 static int enable_eprobe(struct trace_eprobe *ep,
 			 struct trace_event_file *eprobe_file)
 {
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,9 +606,15 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
-	update_cond_flag(file);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret) {
+		list_del_rcu(&trigger->list);
+		update_cond_flag(file);
+		free_eprobe_trigger(trigger);
+		return ret;
+	}
 
+	update_cond_flag(file);
 	return 0;
 }
 
@@ -606,7 +627,6 @@ static int disable_eprobe(struct trace_eprobe *ep,
 {
 	struct event_trigger_data *trigger = NULL, *iter;
 	struct trace_event_file *file;
-	struct event_filter *filter;
 	struct eprobe_data *edata;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
@@ -630,15 +650,7 @@ static int disable_eprobe(struct trace_eprobe *ep,
 	trace_event_trigger_enable_disable(file, 0);
 	update_cond_flag(file);
 
-	/* Make sure nothing is using the edata or trigger */
-	tracepoint_synchronize_unregister();
-
-	filter = rcu_access_pointer(trigger->filter);
-
-	if (filter)
-		free_event_filter(filter);
-	kfree(edata);
-	kfree(trigger);
+	free_eprobe_trigger(trigger);
 
 	return 0;
 }
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..efa9641dd6cb 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -912,10 +912,22 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 
 			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
 			if (ret) {
-				if (cmd)
+				if (cmd) {
 					tracing_stop_cmdline_record();
-				if (tgid)
+					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
+						  &file->flags);
+				}
+				if (tgid) {
 					tracing_stop_tgid_record();
+					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
+						  &file->flags);
+				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					trace_buffered_event_disable();
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..0fe78eda3f45 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6701,18 +6701,23 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
+	struct hist_trigger_data *hist_data = data->private_data;
+	int ret;
 
 	list_add_tail_rcu(&data->list, &file->triggers);
 
 	update_cond_flag(file);
 
-	/*
-	 * On failure the caller undoes the registration, and
-	 * hist_unregister_trigger() can only find the trigger here.
-	 */
-	if (trace_event_trigger_enable_disable(file, 1) < 0)
-		ret--;
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret >= 0)
+		return ret;
+
+	list_del_rcu(&data->list);
+	update_cond_flag(file);
+	if (hist_data->enable_timestamps)
+		tracing_set_filter_buffering(file->tr, false);
+	if (data->cmd_ops->free)
+		data->cmd_ops->free(data);
 
 	return ret;
 }
@@ -6990,7 +6995,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 
 	ret = hist_trigger_enable(trigger_data, file);
 	if (ret)
-		goto out_unreg;
+		goto out;
 
 	se = find_synth_event_call(file->event_call);
 	if (se)
@@ -7000,10 +7005,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		hist_err_clear();
 
 	return ret;
- out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
-	goto out;
  out_free:
 	remove_hist_vars(hist_data);
 
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..bb917fb0df56 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret) {
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

