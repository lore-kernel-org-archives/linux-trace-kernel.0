Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265303;
	b=s9dKEjDy/OXo8ydZaec/Ov9pP2NDBpkw0oYovj27T1XnLIEN7QNnat1Hwbci/SC0e5/L
	 m19sxNkOF4XZK3pFMV1Cl23HPqMLKoIcphkS4uF2HbO1R5WkRAvpKr78A/u7HUXSJj4Il
	 M/SGoRefpNiYhfXhG/7TeFUZfkdgjhlAkzGBX5QZSuvQAhqJepOCF6Vix9kom7kgddpAo
	 SMqt2DeAuHh92DjF2vUg6HcdxEEghKkH4F+gO2DYTuO53a1FZVU7HvAQq13IdvRZODCqQ
	 7sIkJNapJJvblGOwmYdrgJ8w3mG1tyuqSmAMTXTrY2BHs8um7AEENvBWJXlNZMeXjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=I+5kZHtGhuu4MpQ8y6X3tqe93ZV+UsbKVGgEuahH8Hs=;
	b=yxgyaW47lv11n78LqA3HHInMJl36Od6tBITHLU6logDAcljo6+THpRFyVf4oZu8oSuuk
	 0A9/yjh7JA+eQC+kyozT29u2et8ZgMjEqP8N5xBBVlXda0vVcNmtp2YzghlT+qrpWHPmJ
	 gUtYpPysR5pJ5tsXIH2iwEKRbsjQ4WuoMe4TZDbG4dfD3+M8LQvx51TfL/mJNnDOrCwPM
	 69p3mKbaya4moQ8xASwGf1pAe+Z1NPNvyX+BdhUv8qVryEOHo3urJo8IxqZ6kLd8cPzpB
	 +MtixpelwfQSCiwJUnKtTOIeoOv5xF0yUezSinP79zvbTxLD6pr82fTXntT2V0f1RAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yh07TJ9u;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C866606A32C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C866606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yh07TJ9u
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LIuYBMu1Nmi6AN+E91pDFB7x6QfqfrUMEEYP14hp634=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265300; v=1; x=1797870100;
 b=Yh07TJ9u0EZqQfEgvGZ1QVq1V094CPO4zlK2U423Z1GcrK8DLwlse5lvPjY/A2d0zqf+WSlJ
 qdLeJCXgkg+JXrRPpCgeYxPdLdHu1C2zC54hp0+TOyunqrnA8bQofjY+KRR7b44t2OmNiOv597f
 m3zIEV6atgMZHTfeNHLz/CjM=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 93937b096f44bdc8;
	Mon, 14 Dec 2026 16:21:39 +0000
X-Mizu-Trace-ID: 93937b096f44bdc8
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 11:20:37 -0500
Subject: [PATCH bpf-next v2 3/3] tracing/perf: Skip the tracepoint
 unregister wait for uprobe events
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
Message-Id: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-3-b14fc1b976d5@linux.dev>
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

perf_trace_event_unreg() unregisters an event and then calls
tracepoint_synchronize_unregister() before it frees the per-CPU
perf_events lists, so that no callback still walks them.

For a uprobe event, the unregister already ends in
uprobe_unregister_sync(), which waits for a tasks-trace RCU grace
period and for uretprobes_srcu, the contexts the uprobe and uretprobe
callbacks run in. The second wait for a tasks-trace grace period costs
about 20 ms per uprobe event released.

Skip tracepoint_synchronize_unregister() for uprobe events.

Exit time of bpftrace after SIGINT with N uprobes attached through perf
links on a 32 vCPU VM, kernels with the previous patch and with this
one among four kernels rotating over 3 rounds of 3 runs each, median of
the per-round medians, range of the per-round medians in parentheses:

  uprobes       before (ms)      after (ms)   change
        1     170 (170-170)   159 (159-159)      -6%
       20  1069 (1060-1070)   780 (780-780)     -27%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace_event_perf.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_event_perf.c b/kernel/trace/trace_event_perf.c
index 51eed24fd58b4..e11d353432e95 100644
--- a/kernel/trace/trace_event_perf.c
+++ b/kernel/trace/trace_event_perf.c
@@ -165,10 +165,12 @@ static void perf_trace_event_unreg(struct perf_event *p_event)
 	 * Ensure our callback won't be called anymore. The buffers
 	 * will be freed after that. Kprobe handlers run with preemption
 	 * disabled, so a normal RCU grace period is enough for them.
+	 * Unregistering a uprobe already waited for its handlers in
+	 * uprobe_unregister_sync().
 	 */
 	if (tp_event->flags & TRACE_EVENT_FL_KPROBE)
 		synchronize_rcu();
-	else
+	else if (!(tp_event->flags & TRACE_EVENT_FL_UPROBE))
 		tracepoint_synchronize_unregister();
 
 	free_percpu(tp_event->perf_events);

-- 
2.43.0

