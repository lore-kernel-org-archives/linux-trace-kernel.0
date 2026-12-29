Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511218;
	b=ZRth7r6QHo1ZDOM2SgbWCbO86CWuakmHoo9FrzjC8E7PpkDVC0X5jv8gAQ2pvMyDMA0E
	 4ckAK45hig0KXG6ReNouR80NeQ+QAhniuCyJCUtJPXIWjyUjPlV0kJHN5RZDSNm0Rdp7L
	 kXqG0F/F8rE8MP3zIW1WdrZ74+H6QPMpvX4IGz6bL5s9BCIEze8RwX52WmOPdu7Do6wvq
	 bQpn49bPdIO6DAOKMdzZZZUmaRh6/p12cVEZxupECSACkT10CNgJhnCmZ7v8X1Oq32PpB
	 UJiH9Wa9VgLXslVoQhkwP+5Trny5lopqqfUQOaV5TYUnePHWTFgZwEnHJ9ZuGzTGxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RLSUyfBHeSfE9ow7XcvcxRScigz1AFKiMBtrp+AJWkY=;
	b=mNODROpHoGNxVwXoGao+OWkrnuD6TXXEyPpwiPGeNOn2/5t0S1WJ6n74LtjGFR/ASiUD
	 pQc5xINMH4ue7EqTradYhnCzko036sUltbcDOAhsiwqVclSQkYzKY8KnSJSgLugL93oUr
	 iYxIun8tNW/BFPBovZ1bhIjgqjA0RoshgOvd++DAt3sFi+wwtTpxk69vqFe89B2zqekkN
	 zakAApQqXtr5izY0y6ylvqJRPt6HEB2StzlmdjzTwgOfCD/AIROVk6m3xb5hgclt4AMap
	 3k9lknB366VD0HXAfA5ZwvKWypcD/qiRJldpSFA/OuVqfrzy7Vv0BzGBPKy2rokjtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke7fXQa2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EF5606A683;
	Tue, 29 Dec 2026 02:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke7fXQa2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F581F000D9;
	Tue, 29 Dec 2026 02:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511218;
	bh=RLSUyfBHeSfE9ow7XcvcxRScigz1AFKiMBtrp+AJWkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ke7fXQa29zXw4A6vxD29uzgA3Pfu/OdEPqEBEF01CCOz40zOliItO+8KP9HdQ5QeS
	 +f3j9o7KtCrV593oWQP+RL6h7sH7w+z8PbLIFiDyV1gwI5ap7t31e46qGxHaRh6/GG
	 cCDz8CNmKXGQLgaWQV5jm4MOhOOS60F7JyDAhvdZXdvo/XNoAKupgQIBwAC7i1707c
	 wjXWgG7jrEDL0TfWggS6LOGz25OM+2w2mz1AnM/g403B15YEIl0gWaw2boJkzxXnrU
	 tNLKS080vK4dGtlngWkcTtk0ukNhGih9UM8lg/tiIxqZFz6Wlf4a577TqfNuWxWRAf
	 h5mUNwZfzs5JA==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] ftrace: Free only the new functions when ->init() of a probe fails
Date: Mon, 28 Dec 2026 21:26:51 -0500
Message-ID: <20261229022653.1252141-3-sashal@kernel.org>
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

When ->init() fails for a function of a new function probe,
register_ftrace_function_probe() calls ->free() with an ip of zero,
which frees the data of every function of that probe_ops, and clears
probe->data. If ->init() fails for the first new function, it only
clears probe->data, and the data leaks. The functions that earlier
commands gave to the probe are still traced, but have lost their data.

A traceon or traceoff probe with a count then crashes the task that
calls its function. With failslab failing the allocation in
ftrace_func_mapper_add_ip() for a second traceoff command:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:ftrace_traceoff_count+0x2f/0x80
  Call Trace:
   function_trace_probe_call+0xb6/0xe0
   __x64_sys_personality+0x9/0xb0
   do_syscall_64+0x15d/0x480

The other probes with a count lose it. An enable_event or disable_event
probe no longer does anything and is no longer listed, and its event
stays in soft mode for good.

Call ->free() for the functions that were initialized instead, as is
done when the update of the hash fails, and leave probe->data alone.
release_probe() frees the data when the probe has no function left.
Do it with ftrace_lock held, as reading set_ftrace_filter looks at the
data with only that lock.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 6e4443199e53 ("tracing/ftrace: Add a better way to pass data via the probe functions")
Cc: stable@vger.kernel.org # 6.1.x: db29e94eb113: tracing: Fix double free of event probe data on registration failure
Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e7019..9655423bfa245 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5587,11 +5587,8 @@ register_ftrace_function_probe(char *glob, struct trace_array *tr,
 						      entry->ip, data,
 						      &probe->data);
 				if (ret < 0) {
-					if (probe_ops->free && count)
-						probe_ops->free(probe_ops, tr,
-								0, probe->data);
-					probe->data = NULL;
-					goto out;
+					mutex_lock(&ftrace_lock);
+					goto err_unlock;
 				}
 			}
 			count++;
@@ -5634,12 +5631,17 @@ register_ftrace_function_probe(char *glob, struct trace_array *tr,
 	if (!probe_ops->free || !count)
 		goto out_unlock;
 
-	/* Failed to do the move, need to call the free functions */
+	/*
+	 * Call the free functions for the @count new functions that were
+	 * initialized. The other functions of the probe still use its data.
+	 */
 	for (i = 0; i < size; i++) {
 		hlist_for_each_entry(entry, &hash->buckets[i], hlist) {
 			if (ftrace_lookup_ip(old_hash, entry->ip))
 				continue;
 			probe_ops->free(probe_ops, tr, entry->ip, probe->data);
+			if (!--count)
+				goto out_unlock;
 		}
 	}
 	goto out_unlock;
-- 
2.53.0

