Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472882;
	b=2/GLy24hCR0N3i1shH/cOfZFtrB275e/0UQ5+DaWDRMRRTH6iKPBV899RM1WptyA4jEr
	 wOSKP1WL6yriUCLYrwqwjFbEa2Ari8ZNFPcOaSqnNT8P5w4bljk2L5FbSlI8XB5uCxuX/
	 458psQZMhFQiFV0jm+BjlLKBSNgVw9Lw5xuYS7tj1EcMzvGSh8MUK1CuRS9O9OJO+BT3X
	 JDqcw6+pyMqz+i7tpEu/gOI3YtlknWsUprF4Grua2OyMpYjndWeduEhRXC6X2dBNw55KK
	 1It5MtgM2N5uHHxY8UC5q5iG1tuGJWdyV4dGQi6qlalSkrH3giq6uEbufWlGLoX0zPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yKxBivgR4c3arNNOv9o37NJBXnmgaiJkM7H8f69kPTc=;
	b=trmO+loneyEPrJftfWMEzVk4XpcBCEqWMmp/PjRCREtwOkyI9UvNfADeFPLFHBsmHuMT
	 SELmbamnnDQ43rlZz+NOs7cScldr+WTm5PmPXA6WHaEc9Evwfvn6528DLvTN+U91DgSJi
	 xghI5JlMReKofraHPQZfCEpEqxNf2yuADGXJ/zC+6zMJs1rIvQDMK5tP+3RxEQO5En/lK
	 9PocLUmxpd4Z7aaQMdXIUOZqttzcUimAf1F0gSurqZAqqyHX8rnWj2BmHca3ziEYiUZvH
	 Vffpvfba/OUu1Q2ApfhyU4Fw/RUwllL4/yeqJHGoxsWc+jfF/mUulidzMELIv6obyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slp+ESBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E093606A322;
	Thu, 17 Dec 2026 02:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slp+ESBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9701F01572;
	Thu, 17 Dec 2026 02:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472882;
	bh=yKxBivgR4c3arNNOv9o37NJBXnmgaiJkM7H8f69kPTc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Slp+ESBgn7dyl3tNGPpZMZ7jYXqyG1W6qMusyr9mbGPFt62XmBkRHscdkaKu20Gy2
	 vFjviG/53EU7xzvnSz6NOU2m94a1xLntJ8byhWGB1tep2kIw/OmAqVIPkddgb+GnaH
	 /wzP1Q81SKLqDxSt7GWZZKf8Gz08EZIKq0v1YlyB6XqgMupuS04/Oc71/RUPey5qQp
	 mfCdzfdoxxSuI3lX9Lykd2t+hyWhelW85PkGGQXpmTQA99nJhL/aQHswGJOxTVlmgl
	 5RzvLWzcf/6ENMB3kWrLy/Gl4VqIRdyHzNcvQAx6QZAKTfYqQkcTVgob1M/nClseIo
	 mbhW1fHVICTVA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 6/6] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Thu, 17 Dec 2026 11:01:19 +0900
Message-ID: <20261217011654.75655-7-mhiramat@kernel.org>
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

enable_eprobe() links the new eprobe trigger onto the target event's
file->triggers list and ignores the return value of
trace_event_trigger_enable_disable(file, 1). If registering the target
event fails (for example with -ENOMEM, -EBUSY, or -ENOENT), enable_eprobe()
still returns 0 and leaves the eprobe enabled while the target event is not
registered; subsequently disabling the eprobe then calls
trace_event_trigger_enable_disable(file, 0) and underflows tm_ref and
sm_ref.

Reproducer (with CONFIG_FAULT_INJECTION=y, CONFIG_FAILSLAB=y,
CONFIG_FAULT_INJECTION_DEBUG_FS=y, and
CONFIG_FAULT_INJECTION_STACKTRACE_FILTER=y):

  read start end <<EOF
  $(awk '$2 ~ /^[tT]$/' /proc/kallsyms | sort | awk '
    $3 == "trace_event_trigger_enable_disable" { s = $1; next }
    s && $1 != s { print "0x" s, "0x" $1; exit }
  ')
  EOF
  echo $start > /sys/kernel/debug/failslab/require-start
  echo $end   > /sys/kernel/debug/failslab/require-end
  echo N      > /sys/kernel/debug/failslab/ignore-gfp-wait
  cd /sys/kernel/tracing
  echo 'e:eprobes/ep_sched sched.sched_switch' >> dynamic_events
  (echo 1 > /proc/self/fail-nth; echo 1 > events/eprobes/ep_sched/enable)
  echo "rc=$? ep=$(cat events/eprobes/ep_sched/enable) \
    tp=$(cat events/sched/sched_switch/enable)"

Before:
  dmesg logs "event trace: Could not enable event sched_switch",
  yet `echo 1 > events/eprobes/ep_sched/enable` returns 0 and prints:
    rc=0 ep=1 tp=0

Expected:
  `echo 1 > events/eprobes/ep_sched/enable` fails with -ENOMEM, dmesg
  logs "event trace: Could not enable event ep_sched", and it prints:
    rc=1 ep=0 tp=0

Check the return value of trace_event_trigger_enable_disable() in
enable_eprobe(), unlink and free the trigger on error, and factor out the
cleanup shared with disable_eprobe() into free_eprobe_trigger().

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Move after the rollback patches and drop the temporary
   trace_event_trigger_enable_disable(file, 0) call on error.
 - Factor shared trigger cleanup into free_eprobe_trigger().
 - Update the commit description and Before: output for the new order.
Changes in v2:
 - Call trace_event_trigger_enable_disable(file, 0) in enable_eprobe()
   on error so this commit does not leak tm_ref/sm_ref when bisected
   or backported independently.

 kernel/trace/trace_eprobe.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..128a9e8fc6ee 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -575,12 +575,27 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
 	return ERR_PTR(ret);
 }
 
+static void free_eprobe_trigger(struct event_trigger_data *trigger)
+{
+	struct event_filter *filter;
+
+	/* Make sure nothing is using the edata or trigger */
+	tracepoint_synchronize_unregister();
+
+	filter = rcu_access_pointer(trigger->filter);
+	if (filter)
+		free_event_filter(filter);
+	kfree(trigger->private_data);
+	kfree(trigger);
+}
+
 static int enable_eprobe(struct trace_eprobe *ep,
 			 struct trace_event_file *eprobe_file)
 {
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +606,12 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&trigger->list);
+		free_eprobe_trigger(trigger);
+		return ret;
+	}
 	update_cond_flag(file);
 
 	return 0;
@@ -606,7 +626,6 @@ static int disable_eprobe(struct trace_eprobe *ep,
 {
 	struct event_trigger_data *trigger = NULL, *iter;
 	struct trace_event_file *file;
-	struct event_filter *filter;
 	struct eprobe_data *edata;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
@@ -630,15 +649,7 @@ static int disable_eprobe(struct trace_eprobe *ep,
 	trace_event_trigger_enable_disable(file, 0);
 	update_cond_flag(file);
 
-	/* Make sure nothing is using the edata or trigger */
-	tracepoint_synchronize_unregister();
-
-	filter = rcu_access_pointer(trigger->filter);
-
-	if (filter)
-		free_event_filter(filter);
-	kfree(edata);
-	kfree(trigger);
+	free_eprobe_trigger(trigger);
 
 	return 0;
 }
-- 
2.43.0

