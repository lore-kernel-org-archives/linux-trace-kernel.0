Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511219;
	b=MjiIZpT96PCjFsfF5bVEJ8AmYZvY6lNisfr2tR0Iqsh2ZKXMgHnADH1QxXgFmt+EADPs
	 91dyGEgct5OePLP8Zc6edlOn0k+9UsKhiuJnNUa+OMhz8/tb+eRv0km2Yz5vzWsBlLzKL
	 ZYL3pPQZWHcw98os684od0kRqtiWo9tf2JK6f2pn5YNA+diDgKzlj13gJq9HwRficDXeM
	 X7EqFGM/cBg7/6PrYDPpurrOMY9czX1bDVDT2Z6IN5KP5ZmbDnNthzEa/b1ROb4RalaVG
	 tz1Q664uaOESuo5NL/lNOPskzkX1I0uuwYvhvtqlcaYmplzCiHip0jqiL/5G8Loh1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QL1vzE0X2Yu0z8Hxl27CUyo0Z9G6MjfgiFpgY6WMa0Q=;
	b=O0uV6nYzOlT0CMWUsYa864t3IgCiobXnbmauH8mRcJ+ASP5wXXKkVaxNjJC7q0AZfpFI
	 5uajz4qYPcsXvZV62ioyTBU2scaSaoVxBeUuzGHJ4CestjpuuwIlS+PzgxoxEn5OEFR7k
	 4NXzTNs6UHjqpgOvM7r+bURim8BVT4+3zcLpYXPIaSuWlfWn4s0vXDq3jZ9k1fNtskmwU
	 J9jawD6wzeIW9BYMjpvIGKcmCEV+c70QlbNnt/OWCc9pQhLDxDsIDiF7v0xdD1YHF6ehm
	 wW99/m/Dc91Ep5YKFpLpiR4Hr3XCmvIQYuh5EJnaS/ZcP2Zrf58IVOlS19LUOi4otDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnOHk5x6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5153B606A69E;
	Tue, 29 Dec 2026 02:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnOHk5x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393A91F000E4;
	Tue, 29 Dec 2026 02:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511219;
	bh=QL1vzE0X2Yu0z8Hxl27CUyo0Z9G6MjfgiFpgY6WMa0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SnOHk5x6y641BT5MOIHwaZsYAYA+V6aKzD6NLkjHLJIEUfqHIxuZGnZatlKUh0SiH
	 aWifvDGhLi5cwEFiV2QaJyO9goSD9cHI0+b9P1usbPvIzxTRgOwXcup+ElDxaOpm1M
	 f7b8sDIKZb2M3yTsjNfdELW0XE5CCCmDsJ7FET/F9uYjfetH27PLZcHq5eZzOuIl4I
	 RbbGx8Te9HZz0elINL42YxV2VY6ZYLwK0rrlPRl1KST0uJi6ax9XZw2Hqdfs2n3Hl2
	 b2gZCUVq5qcQ4z/5ZpT8t1HNOMYp6JM4bt7nTKtfR48Pg2IeseRMhEqvtWA0OqwxPW
	 /hRCcBslAKKoQ==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] ftrace: Remove nothing from a function probe if the hash update fails
Date: Mon, 28 Dec 2026 21:26:52 -0500
Message-ID: <20261229022653.1252141-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229022653.1252141-1-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

unregister_ftrace_function_probe_func() ignores a failure of
ftrace_hash_move_and_update_ops(), which allocates memory unless all
functions of the probe go. The functions then stay in the hash of the
probe and are still traced, but their references on the probe are
dropped and their data is freed. When the remaining functions are
removed, the probe is freed while it is still registered. With failslab
failing the allocation in __ftrace_hash_move() for the second command:

  # echo '__x64_sys_set*name:traceoff:5' >> set_ftrace_filter
  # echo '!__x64_sys_sethostname:traceoff:5' >> set_ftrace_filter
  # echo '!__x64_sys_setdomainname:traceoff:5' >> set_ftrace_filter

  BUG: KASAN: slab-use-after-free in is_ftrace_trampoline+0x4b/0x110
  Read of size 8 at addr ff11000110588d68 by task python3/422
  Call Trace:
   is_ftrace_trampoline+0x4b/0x110
   kernel_text_address+0xad/0x110
   __kernel_text_address+0x12/0x40
   unwind_get_return_address+0x52/0x90
   arch_stack_walk+0x116/0x170
   stack_trace_save+0x4a/0x70
   kasan_save_track+0x3f/0x90
   kasan_save_free_info+0x40/0x50
   __kasan_slab_free+0x4e/0x70
   kfree+0x195/0x500
   release_probe+0x1bb/0x220
   unregister_ftrace_function_probe_func+0x954/0xa20
   ftrace_trace_onoff_callback+0xb6/0x180

  Allocated by task 395:
   register_ftrace_function_probe+0xf8/0xdc0
   ftrace_trace_onoff_callback+0x114/0x180

Return the error before the references are dropped and ->free() is
called. The entries that were taken out of the copy of the hash are
freed as before.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: eee8ded131f1 ("ftrace: Have the function probes call their own function")
Fixes: 7b60f3d87615 ("ftrace: Dynamically create the probe ftrace_ops for the trace_array")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 9655423bfa245..f2cc36186182a 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5741,15 +5741,24 @@ unregister_ftrace_function_probe_func(char *glob, struct trace_array *tr,
 
 	mutex_lock(&ftrace_lock);
 
-	WARN_ON(probe->ref < count);
-
-	probe->ref -= count;
-
 	if (ftrace_hash_empty(hash))
 		ftrace_shutdown(&probe->ops, 0);
 
 	ret = ftrace_hash_move_and_update_ops(&probe->ops, orig_hash,
 					      hash, 1);
+	if (ret < 0) {
+		/* The functions are still traced and keep their data */
+		hlist_for_each_entry_safe(entry, tmp, &hhd, hlist) {
+			hlist_del(&entry->hlist);
+			kfree(entry);
+		}
+		mutex_unlock(&ftrace_lock);
+		goto out_unlock;
+	}
+
+	WARN_ON(probe->ref < count);
+
+	probe->ref -= count;
 
 	/* still need to update the function call sites */
 	if (ftrace_enabled && !ftrace_hash_empty(hash))
-- 
2.53.0

