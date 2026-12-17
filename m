Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472860;
	b=s2Kwnx+8smDAYRP0L4gIyPXOgqqwrIPfQFu26refDnt/oi6QSfpMkDzcLFL1JFJ+16og
	 VjP8rQpz51fwsJDkRCtkedK00XfKlXU6a42+h8UDe13t0KcMvfSosn7vwuLTv3lcCduQX
	 x+naLb2gXrAl7Uy0X0YnG5CgnTAc2IE8k7gCbQ9T66PzpkBQQfjtHF9UpmZl7yVmFeb0U
	 m/s2Uc5IixemnT74cK+UJYJOksaJW/VtepGP9Ls2lY3bMcECRDPjJp0ccD3D2dVkScpBN
	 iFUYcTKI07oIk6J/7zp8TxoytDJQeVeBWs+9J4vt0e83NzGxVG/oilKup8qNsPvWPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fHybQqHVY3kIZUNLI2A8Ru68s3TmVma/6al/H7grVcc=;
	b=Pq2bLvbrHoswA9npR6ckSxvf8OIYJyRx+x5G6gTweJTdkvV4OQkKwitKEm3OcMORNVCy
	 oJMrzCM0U6Gqn8n1+JKlCAMUflxVZXtLTFefDXRMnFQL2Ouq/R1wZBMB5Yddd3T71U0WI
	 DNRDGHgGlfwtj5Wdxxn1Z+gzHMKq7I3qrmprSSzrrycQ5dH3XZF/gZUP54+2rjdfjbkD3
	 ACY64eHvcqvooERRFlcx5u00D+/qEiokfma+XUvTbCD5FE26x+ap6LG569QcjA2zyubDs
	 wf7eM87LLvKhL5NregFex4agrMmj43+1FTK11zK4vUNX0RCdCms9FEHVQOmTZWhpWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpAWO2k+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719E0606A321;
	Thu, 17 Dec 2026 02:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpAWO2k+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E071F01566;
	Thu, 17 Dec 2026 02:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472860;
	bh=fHybQqHVY3kIZUNLI2A8Ru68s3TmVma/6al/H7grVcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QpAWO2k+/6FPAwOjP7tQUSS/cfUIJLSDxUJ8Av8f6Cfy1TbKkDI2GUShNAfPMh2I/
	 /ihNubL8bMt074Gq2g4p/lHZVgvR/9QbC6/wj069EnDBgCJGwhxdGSCWKQagLsKUYT
	 imey1L4RLpqk+mldszzx3vOT21ch3It2nI+tl27ERlNnae7I50r9pVh4jDnj0cF2af
	 RBBHwjo0WJyoPqzyK+ufdnfS0Ns5gJzegaFL2tpD3ajXgJivrpHpwjst8ZxRnnL42v
	 ASGoBa/V1GIkitnpgCebHbXO0O7eY4Ob/KrpHgvdmPe2iMuUl5Y06ZREJwp2xcMBUI
	 z4hr+aHP31nfA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/6] tracing: Publish trace_buffered_event with release barrier
Date: Thu, 17 Dec 2026 11:00:57 +0900
Message-ID: <20261217011654.75655-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261217011654.75655-1-mhiramat@kernel.org>
References: <20261217011654.75655-1-mhiramat@kernel.org>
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
with READ_ONCE(*raw_cpu_ptr(&trace_buffered_event)) in
trace_event_buffer_lock_reserve() (preemption is already disabled there,
and the comparison-only commit, discard, and timestamp paths do not
dereference the pointer).

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v5:
 - Keep this_cpu_read(trace_buffered_event) on the comparison-only
   commit, discard, and timestamp paths, and use raw_cpu_ptr() in
   trace_event_buffer_lock_reserve().
Changes in v4:
 - Allocate trace_buffered_event pages with __GFP_ZERO and drop the
   redundant memset().
 - Reorganize and tighten the commit description.
Changes in v3:
 - Newly added prerequisite patch publishing trace_buffered_event
   with smp_store_release() and pairing with READ_ONCE() / WRITE_ONCE()
   for weakly-ordered SMP architectures.

 kernel/trace/trace.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bfe405f1fbe9..1d1d59d73197 100644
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
+		entry = READ_ONCE(*raw_cpu_ptr(&trace_buffered_event));
+		if (entry) {
 			int max_len = PAGE_SIZE - struct_size(entry, array, 1);
 
 			val = this_cpu_inc_return(trace_buffered_event_cnt);
-- 
2.43.0

