Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863019;
	b=Xhf0F3XedgMwjOcGMSCwsD/D6SRpFtscEir4VaKlyqCRZ9IcJgAWhcWG6hI+PO1nFjTx
	 sA3gCW1vbrJQzNvjYCuISOv/8rCHkU8GL8vdu2i/gPXV5cCigwK93LdYtrD2JDwqAxLCz
	 X+IDzKLl08OCVoyQBWe40k4Hin0pCEaMWaoQ+WwH5b9F0r3x0xmfEh9u6l1yWT2fZrhDF
	 teumgsCftwcgKGHaLeZWOYRbbQnr48TCPNfuKTrB8rliu73HWBIKpXKL33LlccFr2rJ4x
	 712L/RxzKz6A3M4Oc9+zVrS8FA+o2xY7udL1LPBWmNygZkJN8dl0HzcCpjF8UEUd/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q9bHcG43eROxcZA6w6cxWlUcbkbTMdUVbl3LC+9ggyM=;
	b=rxpCwQ602+TSwhFvg4a0PNWTNNe2tOnWI5OvkwFFhMQW6RIxTykbyOakcntIqjijqdaU
	 7+oGR93Ce0YvEuwk6xTsfeB1rLywyGIZiarvcgAaCDHQ8a6bGM2i6aoN38INwUtv70siN
	 kOvCsi12Shco/8A4gzu+K2i8wgK1m5MjaMVf1fADbRyOtODPVDrHOQ4oRD3T2aJHJgDQk
	 mSTVDtPDN45egCZYtvvFSsGsnrK6zoXL7tfVrRtcG22CGuKsSHCFZ5XKlLRAJlYAjnQid
	 XtkCXvbyBh8+SxVe6nbDM3xuaKKigQsfFnohvkhPuBZzetde2X6r2Zg52lwaSL3xOKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpZmyRZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30A3606A31A;
	Thu, 10 Dec 2026 00:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpZmyRZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD591F00936;
	Thu, 10 Dec 2026 00:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863019;
	bh=q9bHcG43eROxcZA6w6cxWlUcbkbTMdUVbl3LC+9ggyM=;
	h=From:To:Cc:Subject:Date;
	b=TpZmyRZ5qyEhX4zq6hI0TjYQO/QsqlnggN/zN+PmOPSiioDqLMTCNxXVehCI0KtAB
	 SKmtUz0lDVeQDNy3m1zXfnJ9+Yj9DwgvdXdKrV7iGJ8na8K+uTETlhc+414GIQ3gqS
	 agPupUT18fcMj5Eggwgib4YLogP0r/tBY3/oAhZcL/vFxn5M9PYjGXt3TZ6M9rkjK2
	 l/csoWgbRkp18Z8C7TdwEE/z0VhxMMyGa/BzRjjYQiaJ6EUdk0fJdaIiHAD8iL6RJA
	 EECDWf75OHfs+QwLbfBzuVpw/4edQlairv7gcZ4eFbgdlYVZj1JWg9zX604lWfNk1s
	 f8PznFRfAaBMQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Antoine Tenart <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
Date: Thu, 10 Dec 2026 09:36:56 +0900
Message-ID: <20261210003246.83683-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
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

Since commit a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of
__DO_TRACE_CALL() with SRCU-fast"), tracepoint_synchronize_unregister()
waits only on rcu_tasks_trace and tracepoint_srcu, and no longer waits
for a standard RCU grace period.

However, kprobe, kretprobe, fentry, and fexit event dispatchers still
execute only under standard RCU protection. Because
trace_probe_remove_file() only unlinks and defers freeing the link
without an inline synchronize_rcu() since commit a6ed2aee5464
("tracing: Switch to kvfree_rcu() API"), teardown paths that
synchronize via tracepoint_synchronize_unregister() -- such as
event_trace_del_tracer(), __ftrace_clear_event_pids(),
trigger_data_free(), and perf_trace_event_unreg() -- can free
trace_array (file->tr), ring buffers, PID filter lists, trigger data,
or perf state while a kprobe or fprobe handler is running.

Guard the kprobe, kretprobe, fentry, and fexit dispatchers with
guard(srcu_fast_notrace)(&tracepoint_srcu) so that probe execution is
synchronized with tracepoint_synchronize_unregister() while keeping
standard RCU protection for RCU-freed objects and avoiding an inline
synchronize_rcu() in trace_probe_remove_file().

Before entering tracepoint_srcu (which uses SRCU-fast and relies on
synchronize_rcu() instead of a read-side smp_mb()), verify that
rcu_is_watching() and cpu_online(raw_smp_processor_id()) are true so
probes hitting functions in RCU-idle regions or after
rcutree_report_cpu_dead() do not race with synchronize_srcu().

NOTE: Uprobe and uretprobe dispatchers are intentionally not guarded
with tracepoint_srcu: all callers in kernel/events/uprobes.c already
hold rcu_read_lock_trace(), which tracepoint_synchronize_unregister()
waits on via synchronize_rcu_tasks_trace(), and uprobe handlers perform
faultable user-memory accesses and sleepable BPF execution that must
not stall non-faultable tracepoint_srcu grace periods.

Also update the stale synchronization comments in disable_trace_kprobe(),
disable_trace_fprobe(), and disable_trace_eprobe().

Fixes: a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Rebase onto v7.4-rc6.
 - Place trace_probe_can_trace() below trace_probe_is_enabled() so
   this patch does not conflict with Antoine's event_file_link patch.
 - Adjust comments and commit log to match v7.4-rc6 independently of
   Antoine's patch.

Changes in v2:
 - Drop tracepoint_srcu from uprobe/uretprobe dispatchers since
   uprobes already hold rcu_read_lock_trace().
 - Add trace_probe_can_trace() checking rcu_is_watching() and
   cpu_online() before acquiring tracepoint_srcu.
 - Clarify disable_trace_*() comments.

 kernel/trace/trace_eprobe.c |  5 ++++-
 kernel/trace/trace_fprobe.c | 24 ++++++++++++++++++------
 kernel/trace/trace_kprobe.c | 21 ++++++++++++++++-----
 kernel/trace/trace_probe.h  | 11 +++++++++++
 4 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..7ea0d0189a83 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -711,7 +711,10 @@ static int disable_trace_eprobe(struct trace_event_call *call,
 	for_each_trace_eprobe_tp(ep, tp)
 		disable_eprobe(ep, file->tr);
 
-	/* Synchronization is done in below function. */
+	/*
+	 * disable_eprobe() synchronizes via tracepoint_synchronize_unregister(),
+	 * and trace_probe_remove_file() only unlinks and defers freeing link.
+	 */
 	trace_probe_remove_file(tp, file);
 
 	return 0;
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 9ab0871a6461..0b8af2c22363 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -519,9 +519,14 @@ static int fentry_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
 	int ret = 0;
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fentry_trace_func(tf, entry_ip, fregs);
 
@@ -538,8 +543,13 @@ static void fexit_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
+
+	if (!trace_probe_can_trace())
+		return;
 
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fexit_trace_func(tf, entry_ip, ret_ip, fregs, entry_data);
 #ifdef CONFIG_PERF_EVENTS
@@ -1530,10 +1540,12 @@ static int disable_trace_fprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 1dd6a6942eb7..50c94e7d7358 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -437,10 +437,12 @@ static int disable_trace_kprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
@@ -1834,11 +1836,16 @@ static int kprobe_register(struct trace_event_call *event,
 static int kprobe_dispatcher(struct kprobe *kp, struct pt_regs *regs)
 {
 	struct trace_kprobe *tk = container_of(kp, struct trace_kprobe, rp.kp);
-	unsigned int flags = trace_probe_load_flag(&tk->tp);
+	unsigned int flags;
 	int ret = 0;
 
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kprobe_trace_func(tk, regs);
 #ifdef CONFIG_PERF_EVENTS
@@ -1867,6 +1874,10 @@ kretprobe_dispatcher(struct kretprobe_instance *ri, struct pt_regs *regs)
 	tk = container_of(rp, struct trace_kprobe, rp);
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
 	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kretprobe_trace_func(tk, ri, regs);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index d1fb3520700f..6ce0949f35a8 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -311,6 +311,17 @@ static inline bool trace_probe_is_enabled(struct trace_probe *tp)
 	return trace_probe_test_flag(tp, TP_FLAG_TRACE | TP_FLAG_PROFILE);
 }
 
+/*
+ * Check that this CPU is tracked by RCU before entering SRCU-fast
+ * (tracepoint_srcu) or RCU read-side critical sections. Checking
+ * cpu_online() is also required because rcutree_report_cpu_dead()
+ * leaves CT_RCU_WATCHING set after removing the CPU from RCU masks.
+ */
+static nokprobe_inline bool trace_probe_can_trace(void)
+{
+	return likely(rcu_is_watching() && cpu_online(raw_smp_processor_id()));
+}
+
 static inline const char *trace_probe_name(struct trace_probe *tp)
 {
 	return trace_event_name(&tp->event->call);
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
