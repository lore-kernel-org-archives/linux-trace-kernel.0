Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993359;
	b=IgKjE2Z53igF/CZx3H0VyioUOFrQccbcturBoU0Y1D/IYOnp8wGS2zeEBUEBkiF7mI4u
	 kjtrdLVHZYwpxmaucy83rOHEeNxJSdS2o/jiPwootLTE4kqihRoynttwJEnOd4eQOgJWx
	 i3ZJkgt4jO644C80eqTbxy+MJtsLPokKJj1NZFziUuLhqsssKeuK8SjW8OEn714FXudz6
	 4Yytx55vVeysgVIOIawaHp1XtFj08fVBS35Dt9bq5S+utG1Y4SYqhRpffVqIWFdaOV4hk
	 Bq5ZyraaWX9TIX37KypcXrGe3DhaXXoVS6HPhMxUQIhAvGl0TjDnpvIAfBcnuswvnPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993359;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=vEpOHgDxLW9M1Am1ezrWZ1pvBkAI/YNdwv1BCHmfLxQ=;
	b=qEytdZXoEPU/Xm+zz/sgoMjZIh3dhcCSQykrH0v684xJszzTlaBEC7uwpeSuvrq0+azH
	 kyCnkcAjiYjj4MJkuQX/BRpuQ0Kw931rG26r8shOhINeuxZMhUX6TLqsZeIZCap59Wyts
	 +XUuMB6BYakfCnJni7GDO0qjzZitNIWnGLHbu/3y4lAJ8uhiprPDQrSJKAtAS/aPsOkMe
	 u2zcj8ni+rOTzedAZCYx4Tli5ATrlzEmndz95h6+fMqSy5RLN+qCLPlUNaSjLHK0pNrIX
	 aXnj0ltqdmv4nIFRviT57AxGCrzuvQaywsmb4II6FFvK0VsgGIUBgqwti9SeelgtfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Urhyruwi;
	arc=none smtp.remote-ip=95.215.58.174
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D9B606A33B
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D9B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Urhyruwi
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=e3dTwctP3ZxYohbQt82eAZqHVly2Bv0KefDA5CdfhIg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797993356; v=1; x=1798598156;
 b=UrhyruwiQPOl4Wq/s1OC+f7beL0pnt2MdYCiqMMRZRJ/NwF5b1lVAFs8gBrrcgSIAqbitjry
 TG+vVzOT57DBYksZiPDSnSAS/8wNRY/ArX04XzEcB9Ul5t1HNpZJdwC71YAswglaqOGUt2wJ3hE
 1IZRVKNws+EzU2tixtzs8SyE=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce0ae55c11fa07f2;
	Wed, 23 Dec 2026 02:35:56 +0000
X-Mizu-Trace-ID: ce0ae55c11fa07f2
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 22 Dec 2026 21:35:44 -0500
Subject: [PATCH v3 1/2] ring-buffer: Look up per-CPU buffers after the
 reset grace period
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-feat-trace-reset-gp-v3-1-c9d213a6d8af@linux.dev>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
In-Reply-To: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

The ring buffer reset helpers disable recording on each per-CPU buffer,
wait for a grace period so that in-flight commits finish, and reset the
buffers. ring_buffer_swap_cpu() exchanges buffer->buffers[cpu] between
two buffers with interrupts disabled and without buffer->mutex. It only
backs off if it finds recording disabled when it starts.

The helpers look up buffer->buffers[cpu] before the grace period. A swap
that has already passed its checks can still replace the pointer
afterwards. ring_buffer_reset_cpu() then resets a buffer that now belongs
to the other trace_buffer. ring_buffer_reset_online_cpus() finds a buffer
without RESET_BIT in the second loop and skips it, and leaves recording
and resizing disabled on the one that was swapped out. Only the
synchronize_rcu() that the callers in trace.c issue beforehand prevents
this. Without it, and with a 200 us delay added before the swap, running
per-CPU snapshots against resets for 20 seconds left 3 of 8 CPUs unable
to swap and made writes to buffer_size_kb fail with -EBUSY.

Disable recording on the whole trace_buffer, which stops both writers and
new swaps, and look up the per-CPU buffers after the grace period. The
per-CPU disable counts and RESET_BIT are then not needed: recording stays
disabled for CPUs that come online in the meantime, and resizing is
excluded by buffer->mutex.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/ring_buffer.c | 104 ++++++++++++++-------------------------------
 1 file changed, 32 insertions(+), 72 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index cbf507b457d76..67adce1d37e2b 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6786,7 +6786,7 @@ rb_reset_cpu(struct ring_buffer_per_cpu *cpu_buffer)
 	}
 }
 
-/* Must have disabled the cpu buffer then done a synchronize_rcu */
+/* Call between rb_reset_begin() and rb_reset_end() */
 static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
 {
 	guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
@@ -6801,6 +6801,26 @@ static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
 	arch_spin_unlock(&cpu_buffer->lock);
 }
 
+static void rb_reset_begin(struct trace_buffer *buffer)
+{
+	/* prevent another thread from changing buffer sizes */
+	mutex_lock(&buffer->mutex);
+
+	atomic_inc(&buffer->record_disabled);
+
+	/*
+	 * Make sure all commits have finished, and that no
+	 * ring_buffer_swap_cpu() can change buffer->buffers[] anymore.
+	 */
+	synchronize_rcu();
+}
+
+static void rb_reset_end(struct trace_buffer *buffer)
+{
+	atomic_dec(&buffer->record_disabled);
+	mutex_unlock(&buffer->mutex);
+}
+
 /**
  * ring_buffer_reset_cpu - reset a ring buffer per CPU buffer
  * @buffer: The ring buffer to reset a per cpu buffer of
@@ -6808,71 +6828,29 @@ static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
  */
 void ring_buffer_reset_cpu(struct trace_buffer *buffer, int cpu)
 {
-	struct ring_buffer_per_cpu *cpu_buffer = buffer->buffers[cpu];
-
 	if (!cpumask_test_cpu(cpu, buffer->cpumask))
 		return;
 
-	/* prevent another thread from changing buffer sizes */
-	mutex_lock(&buffer->mutex);
-
-	atomic_inc(&cpu_buffer->resize_disabled);
-	atomic_inc(&cpu_buffer->record_disabled);
-
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
-	reset_disabled_cpu_buffer(cpu_buffer);
-
-	atomic_dec(&cpu_buffer->record_disabled);
-	atomic_dec(&cpu_buffer->resize_disabled);
-
-	mutex_unlock(&buffer->mutex);
+	rb_reset_begin(buffer);
+	reset_disabled_cpu_buffer(buffer->buffers[cpu]);
+	rb_reset_end(buffer);
 }
 EXPORT_SYMBOL_GPL(ring_buffer_reset_cpu);
 
-/* Flag to ensure proper resetting of atomic variables */
-#define RESET_BIT	(1 << 30)
-
 /**
  * ring_buffer_reset_online_cpus - reset a ring buffer per CPU buffer
  * @buffer: The ring buffer to reset a per cpu buffer of
  */
 void ring_buffer_reset_online_cpus(struct trace_buffer *buffer)
 {
-	struct ring_buffer_per_cpu *cpu_buffer;
 	int cpu;
 
-	/* prevent another thread from changing buffer sizes */
-	mutex_lock(&buffer->mutex);
+	rb_reset_begin(buffer);
 
-	for_each_online_buffer_cpu(buffer, cpu) {
-		cpu_buffer = buffer->buffers[cpu];
+	for_each_online_buffer_cpu(buffer, cpu)
+		reset_disabled_cpu_buffer(buffer->buffers[cpu]);
 
-		atomic_add(RESET_BIT, &cpu_buffer->resize_disabled);
-		atomic_inc(&cpu_buffer->record_disabled);
-	}
-
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
-	for_each_buffer_cpu(buffer, cpu) {
-		cpu_buffer = buffer->buffers[cpu];
-
-		/*
-		 * If a CPU came online during the synchronize_rcu(), then
-		 * ignore it.
-		 */
-		if (!(atomic_read(&cpu_buffer->resize_disabled) & RESET_BIT))
-			continue;
-
-		reset_disabled_cpu_buffer(cpu_buffer);
-
-		atomic_dec(&cpu_buffer->record_disabled);
-		atomic_sub(RESET_BIT, &cpu_buffer->resize_disabled);
-	}
-
-	mutex_unlock(&buffer->mutex);
+	rb_reset_end(buffer);
 }
 
 /**
@@ -6881,32 +6859,14 @@ void ring_buffer_reset_online_cpus(struct trace_buffer *buffer)
  */
 void ring_buffer_reset(struct trace_buffer *buffer)
 {
-	struct ring_buffer_per_cpu *cpu_buffer;
 	int cpu;
 
-	/* prevent another thread from changing buffer sizes */
-	mutex_lock(&buffer->mutex);
+	rb_reset_begin(buffer);
 
-	for_each_buffer_cpu(buffer, cpu) {
-		cpu_buffer = buffer->buffers[cpu];
-
-		atomic_inc(&cpu_buffer->resize_disabled);
-		atomic_inc(&cpu_buffer->record_disabled);
-	}
-
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
-	for_each_buffer_cpu(buffer, cpu) {
-		cpu_buffer = buffer->buffers[cpu];
-
-		reset_disabled_cpu_buffer(cpu_buffer);
-
-		atomic_dec(&cpu_buffer->record_disabled);
-		atomic_dec(&cpu_buffer->resize_disabled);
-	}
+	for_each_buffer_cpu(buffer, cpu)
+		reset_disabled_cpu_buffer(buffer->buffers[cpu]);
 
-	mutex_unlock(&buffer->mutex);
+	rb_reset_end(buffer);
 }
 EXPORT_SYMBOL_GPL(ring_buffer_reset);
 

-- 
2.43.0

