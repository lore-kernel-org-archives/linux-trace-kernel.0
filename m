Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265282;
	b=sgyw9GiwbrzqcXaDRN+/XaiLPPDknkgzpR29mkCiWqfJBQPH9gsdPvsGyl6HbARCSgx2
	 9NOAyjEdDUYMFJNU8s9nmD9P1V4VwzH0Jr4Qr0krHy60NkuwUk6mg+Gx/MRiICgQu7a0R
	 +1kkR7dwHTAJRloxnegIPnWL2TushLUjY/2FgpsXekIvfhTOsByTwfk0OkaOLgxdviPEi
	 iGjRqpnMRZ5BpU2o8uJZXhUX236FQlu7D7scK3v211zFW5+PF5OMyl3HPuurGMclcrux3
	 pdiP3sfGLx7562Nfxmwbc1LpOWz1AunioVq+YJDyKY4oesXkxZ/4BYVP0nKJK+l+MOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=e1Hnbc5oTdt2Qx3TqTHrBy+ewumZ0ZYttTvlcHPOolw=;
	b=G71EkoqSFN1OfPVd6kN1Zs4jzs8BxYPhS1ZqJFO+OsdsCmCViaglMTA4tVdn+HY0CNwh
	 XBFb6IMywuyTaylI0M7xce9uNjkVQMptVxtZ1FQbBfr5EoVSuhOTDubaQ0YQmVq3itHd1
	 Bk1D5A274ByoAzbAspjWHTyxmmE0PsBa40gv1mXW/VVfWkfIiAPVMPa6vKMGb6+SMNCdJ
	 glVk5TgfLWyicBYs/Y8my371J6sKfDvNhdv/o47k23A8rRftc8gWTd4mdEQapiPBdogpF
	 gDQv9s1cleAmhR8BMKLPepQepA+nWrBp3s8Owc3r0kzvlE5ht7sEAKhyf+21QGSYdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rDtbcg8F;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5F1606A32C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rDtbcg8F
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=643fRbariK64R4HOyODacsyOe13fvta7iPNMh5nltvQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265279; v=1; x=1797870079;
 b=rDtbcg8FsQtLAuyhqoELr7biTXTkryqKCAKbDlVkyJd6tqzJaVlECA9TBuBuYfSbbf4pU8Rw
 c47u8HzHweX+mRjohYvMYQ7/aNu1zYN9hE4q4x9LmbcnA664ow8Kz9rLGSxfgzjCRSCD2LHz4jM
 0zO8VsJWcNiYa2cj/6FiG5tc=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 023dfdda6780919f;
	Mon, 14 Dec 2026 16:21:19 +0000
X-Mizu-Trace-ID: 023dfdda6780919f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 11:20:35 -0500
Subject: [PATCH bpf-next v2 1/3] bpf: Defer the tasks-trace wait of perf
 detach to program free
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
Message-Id: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-1-b14fc1b976d5@linux.dev>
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

Since commit ef1b808e3b7c ("bpf: Fix UAF via mismatching
bpf_prog/attachment RCU flavors"), perf_event_detach_bpf_prog() waits
for a tasks-trace RCU grace period before putting the program: uprobes
and faultable tracepoints run programs under tasks-trace RCU, while a
non-sleepable program is freed after a normal RCU grace period only.

The wait is synchronous and happens for every perf event a program is
detached from, kprobes included, whose programs run under normal RCU.
It takes about 20 ms per event, and adds up when a tool that attached
probes one by one through perf exits. perf_trace_event_unreg() waits
for a tasks-trace grace period right after, so this removes only part
of the time; the next two patches deal with that wait.

Mark a program when it is attached to a perf event other than a
kprobe, and free marked programs after a tasks-trace RCU grace period,
as is already done for sleepable programs. The detach then no longer
waits.

Exit time of bpftrace after SIGINT with N probes attached through perf
links on a 32 vCPU VM, four kernels rotating over 3 rounds of 3 runs
each, median of the per-round medians, range of the per-round medians
in parentheses:

  probes        before (ms)        after (ms)   change
  1 kprobe     190 (189-190)     179 (179-189)      -6%
  20 kprobes   969 (960-969)     790 (789-800)     -18%
  60 kprobes  2579 (2540-2629)  2099 (2050-2120)   -19%
  1 uprobe     200 (189-200)     170 (170-180)     -15%
  20 uprobes  1500 (1500-1500)  1070 (1060-1090)   -29%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/bpf.h      |  1 +
 kernel/bpf/syscall.c     |  4 ++--
 kernel/trace/bpf_trace.c | 17 ++++++++---------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df145750..40bcd3087efc9 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1980,6 +1980,7 @@ struct bpf_prog_aux {
 	bool offload_requested; /* Program is bound and offloaded to the netdev. */
 	bool attach_tracing_prog; /* true if tracing another tracing program */
 	bool tramp_linked; /* true if it was ever linked to a trampoline */
+	bool tasks_trace_linked; /* true if attached under tasks-trace RCU */
 	bool func_proto_unreliable;
 	bool xdp_has_frags;
 	bool async_cb;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b5..507a6cc250a49 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2486,7 +2486,7 @@ static void __bpf_prog_put_rcu_tasks(struct rcu_head *rcu)
 {
 	struct bpf_prog *prog = container_of(rcu, struct bpf_prog_aux, rcu)->prog;
 
-	if (bpf_prog_runs_sleepable(prog))
+	if (bpf_prog_runs_sleepable(prog) || prog->aux->tasks_trace_linked)
 		call_rcu_tasks_trace(rcu, __bpf_prog_put_rcu);
 	else
 		call_rcu(rcu, __bpf_prog_put_rcu);
@@ -2505,7 +2505,7 @@ static void __bpf_prog_put_noref(struct bpf_prog *prog, bool deferred)
 	if (deferred) {
 		if (IS_ENABLED(CONFIG_TASKS_RCU) && prog->aux->tramp_linked)
 			call_rcu_tasks(&prog->aux->rcu, __bpf_prog_put_rcu_tasks);
-		else if (bpf_prog_runs_sleepable(prog))
+		else if (bpf_prog_runs_sleepable(prog) || prog->aux->tasks_trace_linked)
 			call_rcu_tasks_trace(&prog->aux->rcu, __bpf_prog_put_rcu);
 		else
 			call_rcu(&prog->aux->rcu, __bpf_prog_put_rcu);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c37273203..021876bea6586 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2000,6 +2000,13 @@ int perf_event_attach_bpf_prog(struct perf_event *event,
 	if (ret < 0)
 		goto unlock;
 
+	/*
+	 * Uprobes and faultable tracepoints run programs under tasks-trace
+	 * RCU, so free the program after a tasks-trace grace period.
+	 */
+	if (!(event->tp_event->flags & TRACE_EVENT_FL_KPROBE))
+		prog->aux->tasks_trace_linked = true;
+
 	/* set the new array to event->tp_event and set event->prog */
 	event->prog = prog;
 	event->bpf_cookie = bpf_cookie;
@@ -2042,16 +2049,8 @@ void perf_event_detach_bpf_prog(struct perf_event *event)
 unlock:
 	mutex_unlock(&bpf_event_mutex);
 
-	if (prog) {
-		/*
-		 * It could be that the bpf_prog is not sleepable (and will be freed
-		 * via normal RCU), but is called from a point that supports sleepable
-		 * programs and uses tasks-trace-RCU.
-		 */
-		synchronize_rcu_tasks_trace();
-
+	if (prog)
 		bpf_prog_put(prog);
-	}
 }
 
 int perf_event_query_prog_array(struct perf_event *event, void __user *info)

-- 
2.43.0

