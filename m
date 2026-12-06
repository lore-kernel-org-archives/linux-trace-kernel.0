Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596198;
	b=1GYCtYAi5vxu2Nm/7stHiP2AHiRRT63LM20PYBSrexEgam4UVsUqG8H+Z/IPUqstBy2x
	 AQLxTFvQWcx4CRNP9b4ojlh38ekA0kqtACYKseEgw5pgOR+c7erosPWcV7LwgRvpSljoV
	 YoB7GUuJe7hHYo9zeq0XXpJBkW/1KamI2rZqx1zKFe9gsE6W1U37VFpC/HxoOZ2batVo4
	 JjOwDpyarLUvfajyX0lJgD7RBDVdpYyddHLrhSmlxQt0ktYN+S1R1LIV1nDneOgmR+ZCb
	 5zBDeWGG1mnILADY1Nzs6aGMqz8pr+94Gvbs+29vQMru6nS5J8cUb4KFRacTzr4Pt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eMruSbL+7gAlww3w6ZMbDUS3v3QTOm6Ne4UoQIjbOs8=;
	b=hFzyzEYjEKRd82/FZSw1YsrRlxkv/GucWh74GyYqg8oZVM6qn7Qlnb48TFmMQylMGlBT
	 afe/IEngvjumyqDWIavMjzHJEljTQiIlkejcJeVnUx/g8j1FJ3ZYf03feJc8mcnbwm2dM
	 ihlNKPRcvVEtf2W/n163GBuOe22BhHMB4957+oSC6Hh0cf5PjAPXE8clJqMllsEcYvbRf
	 0XPQARUjw8+FyYWKCHDkOwYzZYMSkNGpw8ZAHMl1vFx+WHk/bfdYkAkpWYgABMMpIqQNg
	 hcoMZmS+KxWyZkBdnU3+OC202+T6HTql8gA+N1lywQGqc4Zz8Tilyn6Ezrvl0va/SpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axLXnkTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392BB606A326;
	Sun,  6 Dec 2026 22:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axLXnkTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8499F1F00A11;
	Sun,  6 Dec 2026 22:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596197;
	bh=eMruSbL+7gAlww3w6ZMbDUS3v3QTOm6Ne4UoQIjbOs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=axLXnkTKDrhljD9HQdCbWX2QzVMGAfLviabbYzNwyH80oY81cvx3qg5mqoBVVHg2d
	 8MNUO4lGO2Mr0HGTyFjzToYB73F3NB3QEZg45PR03LAsGc6+8mR/2TasMjfwhqJS6L
	 KRVAcgGgSdmSPkILEZfJdggd79HPueRAMEHZ/rcYY09xeQzjk7ZnIASZTz/rONpupm
	 y2xXQJwOH2WFt2TDGV2Bmpy9HBZXOvUS+TorfUwvp6zNWN28HtzvSvjARBQEsLRA0D
	 lNMeM2ImT5Rp5jYkq15F4giPCaHn8uD1SvhtcXWv55fMHGnRvZQ3Ld6AyZ4HQrYTes
	 wNfa3D7FcDodA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/4] tracing: Publish trace_buffered_event with release barrier
Date: Mon, 07 Dec 2026 07:29:55 +0900
Message-ID: <20261206215935.55714-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206215935.55714-1-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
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
zeroes the ring_buffer_event header with memset(), and assigns the pointer
to per_cpu(trace_buffered_event, cpu) without a release barrier. Remote
CPUs running already-enabled events (for example when adding a filter or
entering soft mode) read trace_buffered_event with a plain per-CPU load
and immediately dereference event->type_len in trace_event_setup() ->
rb_event_data().

On weakly-ordered architectures such as arm64, a remote CPU can observe
the newly published pointer before the header zeroing is visible, reading
stale event->type_len bits that can trigger WARN_ON_ONCE, corrupt the
event header, or invoke skip_time_extend() and write past the buffer near
max_len. This ordering guarantee is also required before deferring
trace_buffered_event_enable() until after event registration succeeds.

Publish per_cpu(trace_buffered_event, cpu) with smp_store_release() in
trace_buffered_event_enable(), clear it with WRITE_ONCE() before freeing
in trace_buffered_event_disable(), and read it via
READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) on remote-CPU fast paths.

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Newly added prerequisite patch publishing trace_buffered_event
   with smp_store_release() and pairing with READ_ONCE() / WRITE_ONCE()
   for weakly-ordered SMP architectures.

 kernel/trace/trace.c | 17 ++++++++++++-----
 kernel/trace/trace.h |  4 ++--
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bfe405f1fbe9..b378e519e263 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1804,7 +1804,11 @@ void trace_buffered_event_enable(void)
 		event = page_address(page);
 		memset(event, 0, sizeof(*event));
 
-		per_cpu(trace_buffered_event, cpu) = event;
+		/*
+		 * Order header zeroing before publishing the buffer pointer
+		 * to remote CPUs.
+		 */
+		smp_store_release(&per_cpu(trace_buffered_event, cpu), event);
 
 		scoped_guard(preempt) {
 			if (cpu == smp_processor_id() &&
@@ -1853,8 +1857,10 @@ void trace_buffered_event_disable(void)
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
@@ -1906,7 +1912,8 @@ trace_event_buffer_lock_reserve(struct trace_buffer **current_rb,
 		 * is still quicker than no copy on match, but having
 		 * to discard out of the ring buffer on a failed match.
 		 */
-		if ((entry = __this_cpu_read(trace_buffered_event))) {
+		entry = READ_ONCE(*this_cpu_ptr(&trace_buffered_event));
+		if (entry) {
 			int max_len = PAGE_SIZE - struct_size(entry, array, 1);
 
 			val = this_cpu_inc_return(trace_buffered_event_cnt);
@@ -6613,7 +6620,7 @@ static int tracing_time_stamp_mode_open(struct inode *inode, struct file *file)
 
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

