Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265290;
	b=HEKBqRuxshTC5yBcCk2pFfa5ScKwV1D/NpT7K+n3oeMSWTahewMLtpHS0pKaE9Nk3gLI
	 VE+Ps0h1Ye0ZNtVNhe+nF+o4m3nNcaF+sgxDNMgJquUZMYTq5DZaXVRIZTEa2yfqj1nWl
	 keVknCxwEGFIGnPHt5c37H0RIneyiPqhwEDbBHh6AOStpmY+F7WSg5hjHgC7uUQfKlcxa
	 N+WwsKHAT9CdncdMd7IaARSDUdsLKnhVWKtl8Aez2wAit8DjsdE+hcdEPZJOmFC8mFyBW
	 ERao0k8Lu9yuDI9oBA9RK/M6xYZwYm7q7ju7k6Ic5JwMuSXi+hPYuZihRaZ8rqjCsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265290;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=ir5BARmpEIGzIjE4YXWGlds9FaBsN4zoSV+XFB2uy5k=;
	b=gwiTqkbGOmF8iNZpr9eQfBYz0hRu3Zw3oxd6zVRfCCvmRkeyMB9FdqKDHyjRfNeZISpk
	 TDGfrhKoOWgp6mdIrUA+mH9Z19CL3ORN2/x8WXzHH5fAFv6YeSGZRFY4ywQzlZ0ymG5Rs
	 59nLmdBYreVG8x9lpmRReNg+ORhKB/dYWKN3a2vapJlP0GmiUUG5sC49i7wR9s7Xk0vWX
	 ceYsInXduspAdz3679Ny4Td0hk8ajfbWhof9QerDTDFNy3JuAflcyvzJligH6qm+Im5/H
	 8d2cSMX3Y3vK10q75KWhAmMiSlPUj+Jqzm656KmL+f65wQ1gzbJoH/aLFtPAA96hJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LpzagiFC;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA90606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LpzagiFC
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BVr5/N34q/PkOyfEhkttWM6QaIwKodbB0+bdXSNZR2s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265288; v=1; x=1797870088;
 b=LpzagiFCTqFHYzagckrhoTIJifLO78AmqVhPj/pIMx2Bd60578bxYaGi5BnKy5o29gMaY1cK
 lfiB3D6hAqBnJ7stoJmntMlp2L2exIGfDwecaayG2TmYpTW+B664UcMhfP688rqHbchqcjUKlow
 OBmmKToyFwVAdQTHnxbv6p18=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fc18d605e3519c72;
	Mon, 14 Dec 2026 16:21:28 +0000
X-Mizu-Trace-ID: fc18d605e3519c72
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 11:20:36 -0500
Subject: [PATCH bpf-next v2 2/3] tracing/perf: Wait for a normal RCU grace
 period on kprobe unregister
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
Message-Id: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
In-Reply-To: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
To: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jann Horn <jannh@google.com>, Oleg Nesterov <oleg@redhat.com>, 
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

perf_trace_event_unreg() calls tracepoint_synchronize_unregister()
before it frees the per-CPU perf_events lists of an event, so that no
callback still walks them. That waits for a tasks-trace RCU grace
period, which faultable tracepoints need, and for tracepoint_srcu.

Kprobe perf callbacks run from the kprobe handler with preemption
disabled and need neither, yet every kprobe perf event released waits
for both, about 20 ms per event.

Wait for a normal RCU grace period for kprobe events, which covers the
preemption-disabled handlers, and keep tracepoint_synchronize_unregister()
for the other events. Update the comment in disable_trace_kprobe() that
refers to it.

Exit time of bpftrace after SIGINT with N kprobes attached through perf
links on a 32 vCPU VM, kernels with the previous patch and with this
one among four kernels rotating over 3 rounds of 3 runs each, median of
the per-round medians, range of the per-round medians in parentheses:

  kprobes      before (ms)        after (ms)   change
        1    179 (179-189)     160 (160-169)     -11%
       20    790 (789-800)     579 (579-579)     -27%
       60  2099 (2050-2120)  1439 (1439-1450)    -31%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace_event_perf.c | 8 ++++++--
 kernel/trace/trace_kprobe.c     | 5 ++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/trace_event_perf.c b/kernel/trace/trace_event_perf.c
index a549897ee408f..51eed24fd58b4 100644
--- a/kernel/trace/trace_event_perf.c
+++ b/kernel/trace/trace_event_perf.c
@@ -163,9 +163,13 @@ static void perf_trace_event_unreg(struct perf_event *p_event)
 
 	/*
 	 * Ensure our callback won't be called anymore. The buffers
-	 * will be freed after that.
+	 * will be freed after that. Kprobe handlers run with preemption
+	 * disabled, so a normal RCU grace period is enough for them.
 	 */
-	tracepoint_synchronize_unregister();
+	if (tp_event->flags & TRACE_EVENT_FL_KPROBE)
+		synchronize_rcu();
+	else
+		tracepoint_synchronize_unregister();
 
 	free_percpu(tp_event->perf_events);
 	tp_event->perf_events = NULL;
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 1dd6a6942eb7d..1d08b72551b56 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -438,9 +438,8 @@ static int disable_trace_kprobe(struct trace_event_call *call,
 	if (file)
 		/*
 		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * file == NULL and perf_trace_event_unreg() waits for an RCU
+		 * grace period. We don't need to care about it.
 		 */
 		trace_probe_remove_file(tp, file);
 

-- 
2.43.0

