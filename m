Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265271;
	b=S2PXQ052BeFNMvwHGnoEhRb5lQsyjuDk/Py75f2XTmtgHpPDMHGR9n4HndKJWavBJ4w2
	 Ayn/7ardkK89cJCwaN5W5MtzV8V4qwop6WoMfh5kOvVVqSjSu9PZrYBE/lpx9teU8xkcp
	 4kRaebaN1YOXkfvKHIRfCtAd5HFx5kudVS5zMieitxmJQ2NGt98tGvrkjNgF5o4USy15b
	 svhct9DyM/NOq4j70QxzGK1NaizhvfE0tMtrAohAZis4jircxOWfi+iLjIanfTLUFBuX4
	 rc30+mQykvY9TkyFAd+RI/1dWhnLi5v/2oJSBouj4kr5Ray+QB8cmFkqmTuSyWuzifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265271;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=QqqPJ0NUC5HO/A2bBIDeQP51129Xq4uKIepisaiR+NA=;
	b=vtUqaeyrl8UEL/AKA6ZpIEqL0x0lBwwLmIRrNenYMOdOhVZNYjHBBqMVhSQwTr4y4KWP
	 Txt/TFKY/MmEPz1v20T9aJ4nxovclQ0ZoK6DMlFr9YymF0Ge2+mAUOviWb/ZKujYjquBp
	 HktImTK16aClkrj8Ew6PnfsCd1Y7AQyX9CVimhdaxH06qcsNg95KnzS4LGoNSCFycuGio
	 O8cZp/ua6YW8xlJPQICBdbrGIDSLiiCLyIXnRn0W48QvAqBLgrThuedhY49aJHe78iqM2
	 Jv9pcr0Z/Vil3XlodNbagm+T8vHDivLGaj7mCbtFB6hqWLMOvJ5H+eFLSuDexEzLSCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hYJa+Y+g;
	arc=none smtp.remote-ip=91.218.175.201
Received: from mta0.migadu.com (out-201.mta0.migadu.com [91.218.175.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D24D606A327
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D24D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hYJa+Y+g
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jAVHRfvCAMy+2kP70iOAV+gCGpvOYXc5QPFB9z3S7CU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265268; v=1; x=1797870068;
 b=hYJa+Y+gg5b4Wt5trFTYwqZ1Tdub9SwrUum9+vY8Qjg2FHPbXddoDhE6iiQ9wV6P8dXUxjap
 8u07hRus2bAjP/jyp/Nbvk5OF1sqI2rqomjfQHfWVngEaZAdwvGn/mmAoePzIiwkX23Wz+ME1uq
 Qxs1a6qnLliBikRdfM9mooKg=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 513f4f787b2bd337;
	Mon, 14 Dec 2026 16:20:49 +0000
X-Mizu-Trace-ID: 513f4f787b2bd337
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH bpf-next v2 0/3] Avoid tasks-trace grace periods when
 releasing kprobe and uprobe events
Date: Mon, 14 Dec 2026 11:20:34 -0500
Message-Id: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAFIXIGsC/42NQQ6CMBBFr0Jm7RhasFVX3sOwKHSAiaY0LVYM4
 e5WTuDy/5f//gqRAlOEa7FCoMSRJ5eDPBTQjcYNhGxzBllKJWSp8c0eW9+jpdl0Iz58mFrCIZc
 OddVqqq2S4tRCNvhAPS+7/Q6/kaNlhiaTkeM8hc9+m8TO/3pIAks8G2NsrSp9Ufb2ZPdajpYSN
 Nu2fQFm5D2S0AAAAA==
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

Releasing a kprobe or uprobe perf event that has a BPF program attached
waits for two tasks-trace RCU grace periods: one in
perf_event_detach_bpf_prog() and one in perf_trace_event_unreg(). Each
takes about 20 ms, which adds up when a tool that attached probes one by
one through perf exits.

Patch 1 frees programs attached to uprobes and tracepoints after a
tasks-trace grace period instead of waiting in the detach. Patch 2
waits for a normal RCU grace period in perf_trace_event_unreg() for
kprobes, whose handlers run with preemption disabled, and patch 3 skips
the wait there for uprobes, whose unregister already waited for their
handlers. Patches 2 and 3 touch tracing code and need an ack from the
tracing side.

Exit time of bpftrace after SIGINT with N probes attached through perf
links on a 32 vCPU VM, kernels without and with the series among four
kernels rotating over 3 rounds of 3 runs each, median of the per-round
medians, range of the per-round medians in parentheses:

  probes        before (ms)        after (ms)   change
  1 kprobe     190 (189-190)     160 (160-170)     -16%
  20 kprobes   969 (960-969)     579 (570-579)     -40%
  60 kprobes  2579 (2540-2629)  1430 (1430-1439)   -45%
  1 uprobe     200 (189-200)     159 (159-159)     -20%
  20 uprobes  1500 (1500-1500)   780 (780-780)     -48%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Free programs attached to uprobes and tracepoints after a tasks-trace
  grace period instead of skipping the wait in
  perf_event_detach_bpf_prog() for kprobes only
- Skip the tracepoint unregister wait for uprobe events (new patch 3)
- Rebase on the current bpf-next and remeasure

v1: https://lore.kernel.org/r/20261207-wip-bpf-detach-kprobe-gp-bn-v1-0-8aaad463796d@linux.dev

---
Qiliang Yuan (3):
      bpf: Defer the tasks-trace wait of perf detach to program free
      tracing/perf: Wait for a normal RCU grace period on kprobe unregister
      tracing/perf: Skip the tracepoint unregister wait for uprobe events

 include/linux/bpf.h             |  1 +
 kernel/bpf/syscall.c            |  4 ++--
 kernel/trace/bpf_trace.c        | 17 ++++++++---------
 kernel/trace/trace_event_perf.c | 10 ++++++++--
 kernel/trace/trace_kprobe.c     |  5 ++---
 5 files changed, 21 insertions(+), 16 deletions(-)
---
base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
change-id: 20261207-wip-bpf-detach-kprobe-gp-bn-73b7e4d6215b

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

