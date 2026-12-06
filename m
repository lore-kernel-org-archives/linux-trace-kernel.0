Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567513;
	b=B/jlv9WGbW19ooJMjU7nUbPvVCC7JY3zacYRhhKVO1Ol+AZTNS9G3B/3Y0fJeLgdvFhp
	 HXziUfcKv4zVrlVcwgCtg7Nwzqs8sKYxi1jyOeogKtK8mKSW8mJ/Ar6Fxeeu94j9sr89D
	 nOzfXlBrrPCojNbgysB3AXSPELN8d+uRPFY1qScZtOdESf+6hxxBhGuNFIc6yBO7kktC6
	 Q38nGsrxTsp/ObXtLYKqVGU+L2p/72MScr/JKQ2GdcmiR0usany1JQsf3YWtVP1GRnvNG
	 ydremeAzwgC6M+8YFVlOkJ6l64l5D0puZOlqfx/OHEUvjtZzFsc7bCL31QBSUoL/XMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TgfFB51Sact0iW7SzzJLDehsNE/duN6lkoG8zUcVGrU=;
	b=K8W9GbJs9Ib/fCpBDDrLaVlml1whPLmgImaAzP3mcvt8Lg4kkNlos4RSLvsobObegZnP
	 txXLakgQUA74jTL60bUUPeo6IRqiYj6cqSPdHuI4P/dzcNbS5oo7UKZd7SAJmFzfZweX+
	 AWvKnLQZ5nWATeLKygIXooScfYJvzzIfVpmDN8tXYyxIMrTSuFQRfDxv6FeNpXjJCSmDP
	 oGpZODTSexAeK/Kj1GLtNTCgFH40UQuwu//pJmdWwHAtO/PyOcWF3/LL8XPxr4o1wO/Ge
	 CTzlwzLWxTGWmFcCNJpwbE8vIyOygJiG8M1hb2TQfeVbOYLQSkcbLo3PwY43jdxUWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXWeHbow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF48606A321;
	Sun,  6 Dec 2026 14:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXWeHbow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFC91F0093B;
	Sun,  6 Dec 2026 14:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567513;
	bh=TgfFB51Sact0iW7SzzJLDehsNE/duN6lkoG8zUcVGrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kXWeHbownEAxdP3TLkzDqZ0yH2x77mYFnTyLnM1f222cdTrXMUyEby9RCqx6L/tAd
	 VeaXwgEZFEw2SH9CJH0NC1qWZXfqDMAOteSXyoA1QT/NJDWhBk+CS+d1I66TsIJcnd
	 PiLLuPJwj8R3njK/df7PPUqj3lWKimWjXMKiayp2VvtXFko557lew2KTJglitI7hl4
	 Xbn5HrFWaQBgjYbG6YvfngyID6pSZiZ+i0jE5ic8z1hhk3A6rZLro6w/5gmNuGq2VT
	 RyjipMlfUZsy5bnKMIBTrf9k47EI6hWQtBuVsXRXq1V3ZpFYL8Kfe/YdevX8HKZfn3
	 dX3ZO76mBvCzg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Sun, 06 Dec 2026 23:31:50 +0900
Message-ID: <20261206142805.70891-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206142805.70891-1-mhiramat@kernel.org>
References: <20261206142805.70891-1-mhiramat@kernel.org>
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

In __ftrace_event_enable_disable(), when enabling an event in soft mode
(soft_disable == 1), file->sm_ref is incremented,
trace_buffered_event_enable() is called, and
EVENT_FILE_FL_SOFT_DISABLED_BIT is set before calling
call->class->reg(call, TRACE_REG_REGISTER, file). If reg() fails, those
soft-mode updates are never rolled back.

Similarly, trace_event_trigger_enable_disable() increments file->tm_ref
and sets EVENT_FILE_FL_TRIGGER_MODE_BIT before calling
trace_event_enable_disable(file, 1, 1), leaving them leaked on error.

This leak allows a subsequent trigger registration on the same file to
bypass TRACE_REG_REGISTER via the refcount fast path (> 1). Moreover, if
the event is later enabled and the trace instance is removed,
event_trace_del_tracer() sees a stale sm_ref > 0, skips
TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
linked to the event, causing a use-after-free.

Deferring trace_buffered_event_enable() until after call->class->reg()
succeeds also avoids per-CPU page allocation and IPI/RCU teardown under
event_mutex on failure; trace_event_buffer_lock_reserve() safely falls
back to __trace_buffer_lock_reserve() if trace_buffered_event is NULL.

Note that commit 92383cef6679 ("tracing: Undo the registration when
enabling the histogram trigger fails") and enable_eprobe() previously
called trace_event_trigger_enable_disable(file, 0) on failure to pair
the leaked refs, so those callers must be updated atomically in this
patch to avoid underflowing tm_ref and sm_ref.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  cat instances/B/events/fprobes/testfp/enable
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger

  # UAF / leaked-file reproducer (skip the second trigger write above):
  modprobe trace-events-sample
  echo 1 > instances/B/events/fprobes/testfp/enable
  rmdir instances/B
  sleep 2
  echo > dynamic_events

Before:
  1) After the first failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0*
  2) The second `echo 'traceon' > .../trigger` bypasses TRACE_REG_REGISTER
     via tm_ref > 1 and succeeds (exit status 0).
  3) In the UAF sequence, `rmdir instances/B` skips TRACE_REG_UNREGISTER
     due to stale sm_ref == 1 and frees trace_event_file while it is still
     linked to testfp, causing a use-after-free when sample_timer_cb fires
     and leaving `echo > dynamic_events` failing with -EBUSY.

Expected:
  1) After the first failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0
  2) The second `echo 'traceon' > .../trigger` also fails with -ENOENT.
  3) `rmdir instances/B` cleanly unregisters testfp before freeing
     trace_event_file, and `echo > dynamic_events` succeeds with no
     warnings or use-after-free.

Defer trace_buffered_event_enable() until after registration succeeds,
roll back sm_ref, tm_ref, and mode flags on failure, and update
hist_trigger_enable() / event_hist_trigger_parse() and enable_eprobe()
so they do not double-decrement tm_ref.

Fixes: 1cf4c0732db3 ("tracing: Modify soft-mode only if there's no other referrer")
Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Defer trace_buffered_event_enable() until after call->class->reg()
   succeeds to avoid per-CPU page and IPI/RCU teardown churn on error.
 - Remove the temporary trace_event_trigger_enable_disable(file, 0)
   from enable_eprobe() now that rollback happens inside the callee.

 kernel/trace/trace_eprobe.c         |  1 -
 kernel/trace/trace_events.c         | 16 ++++++++++------
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 4 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index 61733cefc4d6..88ea0ca3083d 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -597,7 +597,6 @@ static int enable_eprobe(struct trace_eprobe *ep,
 		struct event_filter *filter = rcu_access_pointer(trigger->filter);
 
 		list_del_rcu(&trigger->list);
-		trace_event_trigger_enable_disable(file, 0);
 		tracepoint_synchronize_unregister();
 		if (filter)
 			free_event_filter(filter);
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index f33fd00d2604..294f1688a8b1 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 		 */
 		if (!soft_disable)
 			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
-		else {
-			if (atomic_inc_return(&file->sm_ref) > 1)
-				break;
-			/* Enable use of trace_buffered_event */
-			trace_buffered_event_enable();
-		}
+		else if (atomic_inc_return(&file->sm_ref) > 1)
+			break;
 
 		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
 			bool cmd = false, tgid = false;
@@ -922,6 +918,11 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 						  &file->flags);
 					tracing_stop_tgid_record();
 				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
@@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 			/* WAS_ENABLED gets set but never cleared. */
 			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
 		}
+		if (soft_disable)
+			/* Enable use of trace_buffered_event */
+			trace_buffered_event_enable();
 		break;
 	}
 
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..6fdcfd804a65 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6704,18 +6704,17 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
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
+	if (ret < 0) {
+		list_del_rcu(&data->list);
+		update_cond_flag(file);
+	}
 
 	return ret;
 }
@@ -6992,8 +6991,15 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		goto out_free;
 
 	ret = hist_trigger_enable(trigger_data, file);
-	if (ret)
-		goto out_unreg;
+	if (ret) {
+		struct hist_trigger_data *td = trigger_data->private_data;
+
+		if (td->enable_timestamps)
+			tracing_set_filter_buffering(file->tr, false);
+		if (trigger_data->cmd_ops->free)
+			trigger_data->cmd_ops->free(trigger_data);
+		goto out;
+	}
 
 	se = find_synth_event_call(file->event_call);
 	if (se)
@@ -7003,10 +7009,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		hist_err_clear();
 
 	return ret;
- out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
-	goto out;
  out_free:
 	remove_hist_vars(hist_data);
 
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 96203ba72ab9..34943c648fa8 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret < 0) {
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

