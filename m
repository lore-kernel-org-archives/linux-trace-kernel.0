Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437234;
	b=oN0QGky17vWB+wTc9zt2XX19hyoY6C9JzpLbmtL4Uv6Q3XzPQtAghdb/SqZKqtB28idZ
	 IYAbOkrA6QsicdKJkpqjajR58qU4zMbUDsWxza7xxCZ/ElQ8SfD0s+OtTmAvlKT+tvLQw
	 BhLu+HBUX1GKtSN3TOuJEnuWHkG7f+tp5BUWZdtN9m78QflTkPUCc28mzG805pXcKncNH
	 JC3VkHL+bV0r0aFgqFfy0HRCAVx45/s3A6wLj5tU7W1dFZ+G7IXvY7hx9IN7ZK1FQSLcD
	 7y9C+a4i4S5yMQRx/AJO4URWY9BGZeGlwEcXYosawleDnYDRJQmLPW8ur5k9oOaMiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DGYaqyw03TymBslkRTFZ33bl7f1XpPx5I2+ftIb0qo8=;
	b=gqLcEbpJaRybaMhFiGRRfkmHgTMkctTi8sUlWXHmmVH8RZOZA85I7wwsPdhA65tlQqZU
	 A+wJ6fFdTd5a9WTtWItPLeesmOrzwBJslBkEvzpf41KrcxjP5bAXS83mzT+QLrujEi+SU
	 YhBPGSSRlL/I8HoxGp0W/HvDOWQ3ZD39Nx9DoYdyUyW3UMbO5HkHG9mJf/u9qXJFbTTi0
	 SB05ZuAQyDJEyoO+PaKQkTAMlmopmeJKkgh7fzzDkJdJVRN3zeb3Ig3j4Dr1AyhAV/PVj
	 +3O8GhJgjKxFaxB6Hd/xLALkhuGNmJ87fcNcYLgWAWIyrWrJisE9nK9UNQ0nWvQJPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JiS4r/gd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20908606A336;
	Wed, 16 Dec 2026 16:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiS4r/gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F721F01562;
	Wed, 16 Dec 2026 16:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437233;
	bh=DGYaqyw03TymBslkRTFZ33bl7f1XpPx5I2+ftIb0qo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JiS4r/gdOhaitxmAHyT8uP5YYljPXC3ngHQv54RI2f8ZMuzMMq3iBfZ7UVORbiixy
	 lW+n6Cz4hVWCXZZ3QnxZePC512SKecElf8unQykwlKyE1cwXrNrzZ6OMj2gWkddZXU
	 N30sRi4dS3Bmw1fUpBM0c518uaIqov8TIW/Y9BxDzpXnHV8TwDEc/6n/7fE6jj96Q+
	 4uW+eGyx6jRvEBt8ovddVx5cAu6kwvjtvI1O/AysoA2GSTijd6AKnbQ8iadSs8fACF
	 ywqVtFyf/AKlcGGZAn4oaehBwJKQ1j4b8fpeS/gIcDBExA/zWaajdHbA4npdVGocvq
	 QtjPdZ/AHxr1A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/6] tracing: Publish trace_buffered_event with release barrier
Date: Thu, 17 Dec 2026 01:07:10 +0900
Message-ID: <20261216144524.46878-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261216144524.46878-1-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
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

trace_buffered_event_enable() allocates a per-CPU page without __GFP_ZERO,
zeroes only the ring_buffer_event header with memset(), and assigns the
pointer to per_cpu(trace_buffered_event, cpu) without a release barrier.
This leaves stale data in the rest of the page, while remote CPUs running
already-enabled events (for example when adding a filter or entering soft
mode) read trace_buffered_event with a plain per-CPU load and immediately
dereference event->type_len in trace_event_setup() -> rb_event_data().

Even when the page is zeroed with __GFP_ZERO, on weakly-ordered
architectures such as arm64 a remote CPU can observe the newly published
pointer before the page zeroing is visible, reading stale event->type_len
bits that can trigger WARN_ON_ONCE, corrupt the event header, or invoke
skip_time_extend() and write past the buffer near max_len. This ordering
guarantee is also required before deferring trace_buffered_event_enable()
until after event registration succeeds.

Allocate the per-CPU page with __GFP_ZERO (dropping memset()), publish
per_cpu(trace_buffered_event, cpu) with smp_store_release(), clear it with
WRITE_ONCE() before freeing in trace_buffered_event_disable(), and pair
with READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) on reader fast paths.

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Allocate trace_buffered_event pages with __GFP_ZERO and drop the
   redundant memset().
 - Reorganize and tighten the commit description.
Changes in v3:
 - Newly added prerequisite patch publishing trace_buffered_event
   with smp_store_release() and pairing with READ_ONCE() / WRITE_ONCE()
   for weakly-ordered SMP architectures.

 kernel/trace/trace.c | 20 +++++++++++++-------
 kernel/trace/trace.h |  4 ++--
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bfe405f1fbe9..c37a5f3e58e9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1794,7 +1794,7 @@ void trace_buffered_event_enable(void)
 
 	for_each_tracing_cpu(cpu) {
 		page = alloc_pages_node(cpu_to_node(cpu),
-					GFP_KERNEL | __GFP_NORETRY, 0);
+					GFP_KERNEL | __GFP_NORETRY | __GFP_ZERO, 0);
 		/* This is just an optimization and can handle failures */
 		if (!page) {
 			pr_err("Failed to allocate event buffer\n");
@@ -1802,9 +1802,12 @@ void trace_buffered_event_enable(void)
 		}
 
 		event = page_address(page);
-		memset(event, 0, sizeof(*event));
 
-		per_cpu(trace_buffered_event, cpu) = event;
+		/*
+		 * Order page zeroing before publishing the buffer pointer
+		 * to remote CPUs.
+		 */
+		smp_store_release(&per_cpu(trace_buffered_event, cpu), event);
 
 		scoped_guard(preempt) {
 			if (cpu == smp_processor_id() &&
@@ -1853,8 +1856,10 @@ void trace_buffered_event_disable(void)
 	synchronize_rcu();
 
 	for_each_tracing_cpu(cpu) {
-		free_page((unsigned long)per_cpu(trace_buffered_event, cpu));
-		per_cpu(trace_buffered_event, cpu) = NULL;
+		struct ring_buffer_event *event = per_cpu(trace_buffered_event, cpu);
+
+		WRITE_ONCE(per_cpu(trace_buffered_event, cpu), NULL);
+		free_page((unsigned long)event);
 	}
 
 	/*
@@ -1906,7 +1911,8 @@ trace_event_buffer_lock_reserve(struct trace_buffer **current_rb,
 		 * is still quicker than no copy on match, but having
 		 * to discard out of the ring buffer on a failed match.
 		 */
-		if ((entry = __this_cpu_read(trace_buffered_event))) {
+		entry = READ_ONCE(*this_cpu_ptr(&trace_buffered_event));
+		if (entry) {
 			int max_len = PAGE_SIZE - struct_size(entry, array, 1);
 
 			val = this_cpu_inc_return(trace_buffered_event_cnt);
@@ -6613,7 +6619,7 @@ static int tracing_time_stamp_mode_open(struct inode *inode, struct file *file)
 
 u64 tracing_event_time_stamp(struct trace_buffer *buffer, struct ring_buffer_event *rbe)
 {
-	if (rbe == this_cpu_read(trace_buffered_event))
+	if (rbe == READ_ONCE(*this_cpu_ptr(&trace_buffered_event)))
 		return ring_buffer_time_stamp(buffer);
 
 	return ring_buffer_event_time_stamp(buffer, rbe);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 0211db62d6a1..f01ffe4e5fd4 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1693,7 +1693,7 @@ __buffer_unlock_commit(struct trace_buffer *buffer, struct ring_buffer_event *ev
 	__this_cpu_write(trace_taskinfo_save, true);
 
 	/* If this is the temp buffer, we need to commit fully */
-	if (this_cpu_read(trace_buffered_event) == event) {
+	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
 		/* Length is in event->array[0] */
 		ring_buffer_write(buffer, event->array[0], &event->array[1]);
 		/* Release the temp buffer */
@@ -1708,7 +1708,7 @@ static inline void
 __trace_event_discard_commit(struct trace_buffer *buffer,
 			     struct ring_buffer_event *event)
 {
-	if (this_cpu_read(trace_buffered_event) == event) {
+	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
 		/* Simply release the temp buffer and enable preemption */
 		this_cpu_dec(trace_buffered_event_cnt);
 		preempt_enable_notrace();
-- 
2.43.0

