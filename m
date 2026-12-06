Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596193;
	b=h0pnkv1TeV1KUzJ8mI0cWoFI8zy7Nla3B5pfRTJocItXZhgMeRkbwXUlwRrJKYx5he5C
	 BJ8TsvpuzmItdVKAt+u1UxFwtlsXTZBfr33rZyv3rDMagIDSFw6xVy4c5vf9vOsbsFOvZ
	 IHQTM1HpXNE9GMwx9mYDhb7mXFvuaKWgHRG1YDhnczyD/0PFFn4UJ7P9Hmyl3YacxgdCk
	 CtUn/wJRmszapiawumcIF1rIsIod0km6DdsrqRYKKeKRSUgtDc3yjr0nv6H6FK8R2PzJ/
	 aTAZxdE6cao/laobltGJ92WUi07//888qmxPcTP7mNxkQRA2oAJ2CZJIS8VXo/Msl6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eLQJAHj5XC6vfAtAr/ph00yh2B48kiYqF15AzePqb+8=;
	b=SeQKyXqNoDHk17Jcq2vcrSHJ63bkWZaX+KrILYU+s9WoSAi8HG2MlVnACZj72NOEiXAc
	 LGyHMTZbTjSOapmpfiJB27OHb1jlYLyrlKOdxwmcLguewzt7Yj0kQHFpx86nKS1ltM/Q3
	 zo8iESmtx/Z8yvLtt8HanyIrV0ziY5lw/eG0kxwFdbYJhBqBF7Dqmexe31mtWZXoRJQbg
	 6IX0ecX4pnPnXmae6KnJjkQ45oLi2fwbWLOn2mqnUu8ASTxUMIAxGvCldzdCOcEtPM+pL
	 u7Z1I79LE0v4ZomG0wu79QPNdfYoyK2g+H6YaQOorEuKTGA6MKNlg2AFyl6m56AVLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ+7CSMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23899606A321;
	Sun,  6 Dec 2026 22:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ+7CSMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4491F00A10;
	Sun,  6 Dec 2026 22:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596192;
	bh=eLQJAHj5XC6vfAtAr/ph00yh2B48kiYqF15AzePqb+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NQ+7CSMGDFMNRYypRSd6jAF7Js0XoVDiW5Ob0xn95mvZfA+8ImE2/d30ybv3H/KRH
	 iBXE5yGSLoqY5NyEgtZ3qzTLiKqmlXcfCGShETHVQUmrtT4xYOdHKD072QpA7S/p7C
	 fdwYBIWmwC9igfbwn/HBiHVL99ahBbHJC/YMzV1M+PxOpFKBPi3tf76vfGbSA1Gvi6
	 m346AkPyX689Ve0J4DY3YcQ0UcbOeEzZbxo6g8sKc3MHYJtF8hViyap0/1p5qK4aoW
	 a0qRkTq9fLtsHVSPY8uMkIQoADuMbHO5zIIoj7J1PTXvmqRrjRvr4JOgdCYWIka+pL
	 Y0RfIXDvFknAw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Mon, 07 Dec 2026 07:29:49 +0900
Message-ID: <20261206215935.55714-3-mhiramat@kernel.org>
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

enable_eprobe() links the new eprobe trigger onto the target event's
file->triggers list and ignores the return value of
trace_event_trigger_enable_disable(file, 1). If registering the target
event fails (for example with -ENOMEM, -EBUSY, or -ENOENT), enable_eprobe()
still returns 0 and leaves the eprobe enabled while the target event is not
registered.

Because trace_event_trigger_enable_disable(file, 1) leaves tm_ref, sm_ref,
and trace_buffered_event_ref incremented on failure, unlinking the trigger
without calling trace_event_trigger_enable_disable(file, 0) would leak
those references and leave a stale sm_ref that causes a use-after-free on
instance teardown.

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
  echo 'e:eprobes/ep_open syscalls.sys_enter_openat' >> dynamic_events
  (echo 1 > /proc/self/fail-nth; echo 1 > events/eprobes/ep_open/enable)
  echo "rc=$? ep=$(cat events/eprobes/ep_open/enable) \
    tp=$(cat events/syscalls/sys_enter_openat/enable)"

Before:
  dmesg logs "event trace: Could not enable event sys_enter_openat",
  yet `echo 1 > events/eprobes/ep_open/enable` returns 0 and prints:
    rc=0 ep=1 tp=0*

Expected:
  `echo 1 > events/eprobes/ep_open/enable` fails with -ENOMEM, dmesg
  logs "event trace: Could not enable event ep_open", and it prints:
    rc=1 ep=0 tp=0

Check the return value of trace_event_trigger_enable_disable() in
enable_eprobe(), and on error unlink the trigger, call
trace_event_trigger_enable_disable(file, 0), and free the trigger so
enable_trace_eprobe() rolls back cleanly.

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_eprobe.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..61733cefc4d6 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -581,6 +581,7 @@ static int enable_eprobe(struct trace_eprobe *ep,
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +592,19 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		struct event_filter *filter = rcu_access_pointer(trigger->filter);
+
+		list_del_rcu(&trigger->list);
+		trace_event_trigger_enable_disable(file, 0);
+		tracepoint_synchronize_unregister();
+		if (filter)
+			free_event_filter(filter);
+		kfree(trigger->private_data);
+		kfree(trigger);
+		return ret;
+	}
 	update_cond_flag(file);
 
 	return 0;
-- 
2.43.0

