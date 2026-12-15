Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348123;
	b=tpzLfO6iG0pLo71gRpwznU6MnTnkiVkzpxc53uYAzssqe45AsxjNmpVkVdeYzJkuu8LZ
	 cu/Cv7Kiooaa/QCbEj6V7EsP4UeFjF2F07WgSZ4OK5mbKDUv3e4LgfTsEksnkFrKkzfyX
	 KqE4dEhITkvbZXj5pGX7UrpbREu3RLWxLZ73UbE88mOVjAPb2a5wBx61oeJvq9vVE1vjL
	 FEytHgQBLEgJJ8UJLHHnrR1oq6a/NPzw9QoIl0FNeOCaomojJiYaiixAB6txylYBe37mf
	 WrpvKnagS8I2t32PYGkCFmW+dI01Gh1FOEzNc2ID/JChrYsVu01bTx2Df0HHCnvdRsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348123;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ5F9A5A4yGdN/bsUXfKDDrdy2SBmA6Ys/gY+ipKtP4=;
	b=rSaZQY/L1MT12cIVFQNl51gbCzfPYlQbHTerXbScK4n9l/efLKCTLhJli/R6aqImg/Ll
	 5q3In2pm4J9bcIH9YPzx4fKwlsml5ilHYfpAOg7eEgvs95eSc6EhyZ+CcgNAvJdNxqc1C
	 zzDqzOMsL00wo0lnHGBcnXESyCI0dq35rmfk8QKGV6V+hWbObPNDoIfrBrB2kA/Sv6wgs
	 NbppLtC7GgkeYxdtjBUNtLjjHnbske7+LCr86XohiscjGR+jVxDFLrIU2NnrXePXzShcs
	 jJj0Fo+nQAK8SuzXSKIKggZUjFPLMhneuyyZIpzDwIu8Mvc82FCbvVLk7AhyOzTHpgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOJ9S9jy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D335B606A337;
	Tue, 15 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOJ9S9jy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797348123;
	b=h7tVpknU9orHIIMGS08RZPjWUchU9Oe+SNZoaR6nRQCKck7zZY/w9VVEglSocRbj/iDi
	 i3HQ07SYPCYKKoq9k0OX46s+iupsRxE+VOd7J0WNMFM7XZ7HGyhCJ3PArih92xqc+scrz
	 UQdjWwpQABtzXYgG8M+OVSabVeu74T8RM9B2wrn3OuroThLkjHriZKv+qsc4I91qlV5rT
	 um+vAHo9B4kHOxeFEE9DH5h0CekcbY2owx66SctnnAB8qQe4ih6/blzFyG25oZImc5uM6
	 gitO4I0waakv/Rg6oka5wtH5Kq79cd80y1VFoGP3DllQn0UmFfC1cIp6iC5WkYYEayA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348123;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ5F9A5A4yGdN/bsUXfKDDrdy2SBmA6Ys/gY+ipKtP4=;
	b=HknbJeRD+EkhESluf/49ua7b3N+nEHqiFfWsiBtFt2TT/cjpUCEFkumoCIouaQA7FDsi
	 3eYfAUq5N48qib1a092IS4bLGst5QfF+49GM59P8qWQILubcE7s8QHfdqIDESG/ljpCpN
	 aJ6We/Xh+bcwgxk17Bx5saqiRP4eOMdYQptvNnEpM7J17C7vKrJ0IKTef1OYbhVMfs8PD
	 0C7whunUwmwp6Pfc0A9O4s6Ps8Y2n1Ef7V9Be0L3DgtY349sz6JHeIeVh1084qp3bLnft
	 QV5RqXGDpqelg38WnhWpEd11Hv3/gjCt2dpQxGRXU8Iy2rl6zhaE8YXUPQusWmDoxHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ACA11F01566;
	Tue, 15 Dec 2026 15:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348123;
	bh=pZ5F9A5A4yGdN/bsUXfKDDrdy2SBmA6Ys/gY+ipKtP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GOJ9S9jyKQS5AUKivjG1qN8M0BwTbbR/0z3mE4lYybOWGLPerya20sbxCB4sZ1P7a
	 iJsezG9mOsPxTHxfO6eXIsmA5z5drEfmbKYL7bwsYgqzeIVI9Z+veZ5q/eNFOn1pJg
	 G5V0xwUcPWjOzUZrynvhdlqJFk3GTvIgOH1JNikjwmE9aQ18KAxqJOOr19aoJFFJgB
	 URGp8L95p7Dh8c4NjlJzishBZg1XUkxVk3FLpIEcWRsZyt1Ted7xbm1z/boZdAkIc7
	 6gCFQ4hk4PLFbC2YKLTIgQNn88UCcEVGEasqnVvfkG89N0uuO7hYzJUyNiyISZ45af
	 CGUM+sGKwkM7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBE7F54234;
	Tue, 15 Dec 2026 15:22:01 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 08:21:59 -0700
Subject: [PATCH RFC 2/5] static_call: Add static_call_batch API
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
Message-Id: <20261215-tracepoint-batch-v1-2-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348121; l=9345;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=c/yz8qU/pL30SzgmC2i776lS6jAg81rB5LE3fNno0BU=;
 b=NySY9NLMNfavTnkYmN9hE33Y0o9Ibydap8Gu7IEvusmIqSUPLaJ3EW8azld9CQ+I1N3E4EHo5
 4kIGmw0qt/RBO/ZymTx9oU62wofluaaR/UipbHlK8nOClOOuWujtVET
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Updating inline static calls currently flushes each trampoline and
callsite separately, and callers updating many static calls in a loop
(such as mass tracepoint registration) pay cross-CPU text-poke IPIs
on every callsite.

Add static_call_batch_begin/end() and DEFINE_LOCK_GUARD_0(
static_call_batch, ...) mirroring static_key_batch:

1. Track batch_owner and nesting batch_depth under cpus_read_lock()
   and static_call_mutex so nested or multi-key __static_call_update()
   calls coalesce pokes into one arch_static_call_transform_apply()
   at the outermost guard exit.

2. Track queued keys in static_call_queue[] and flush via
   static_call_flush_key() when revisiting an already-queued key in
   the same batch, ensuring live-text validation and memcmp() checks
   observe the settled instruction on A -> B -> A updates.

3. Convert __static_call_update(), static_call_init(), and
   static_call_module_notify() to guard(static_call_batch)(), batching
   multi-site keys and module-load site initialization while skipping
   text_mutex and IPIs when no pokes were queued.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 include/linux/static_call.h |  11 ++++
 kernel/static_call_inline.c | 150 ++++++++++++++++++++++++++++++++++++--------
 2 files changed, 136 insertions(+), 25 deletions(-)

diff --git a/include/linux/static_call.h b/include/linux/static_call.h
index fc140a71c7af..a1201a741377 100644
--- a/include/linux/static_call.h
+++ b/include/linux/static_call.h
@@ -133,6 +133,7 @@
 
 #include <linux/types.h>
 #include <linux/cpu.h>
+#include <linux/cleanup.h>
 #include <linux/static_call_types.h>
 
 #ifdef CONFIG_HAVE_STATIC_CALL
@@ -184,6 +185,8 @@ struct static_call_tramp_key {
 };
 
 extern void __static_call_update(struct static_call_key *key, void *tramp, void *func);
+void static_call_batch_begin(void);
+void static_call_batch_end(void);
 extern int static_call_mod_init(struct module *mod);
 extern int static_call_text_reserved(void *start, void *end);
 
@@ -268,6 +271,9 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 	cpus_read_unlock();
 }
 
+static inline void static_call_batch_begin(void) { }
+static inline void static_call_batch_end(void) { }
+
 static inline int static_call_text_reserved(void *start, void *end)
 {
 	return 0;
@@ -344,6 +350,9 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 	WRITE_ONCE(key->func, func);
 }
 
+static inline void static_call_batch_begin(void) { }
+static inline void static_call_batch_end(void) { }
+
 static inline int static_call_text_reserved(void *start, void *end)
 {
 	return 0;
@@ -354,4 +363,6 @@ static inline int static_call_text_reserved(void *start, void *end)
 
 #endif /* CONFIG_HAVE_STATIC_CALL */
 
+DEFINE_LOCK_GUARD_0(static_call_batch, static_call_batch_begin(), static_call_batch_end())
+
 #endif /* _LINUX_STATIC_CALL_H */
diff --git a/kernel/static_call_inline.c b/kernel/static_call_inline.c
index 2b6a0d99cdbe..7e47d7d3b611 100644
--- a/kernel/static_call_inline.c
+++ b/kernel/static_call_inline.c
@@ -8,6 +8,7 @@
 #include <linux/module.h>
 #include <linux/cpu.h>
 #include <linux/processor.h>
+#include <linux/sched.h>
 #include <asm/sections.h>
 
 extern struct static_call_site __start_static_call_sites[],
@@ -41,6 +42,98 @@ static void static_call_unlock(void)
 	mutex_unlock(&static_call_mutex);
 }
 
+#ifndef HAVE_STATIC_CALL_BATCH
+static void __static_call_finish(void) { }
+static void static_call_flush_key(struct static_call_key *key) { }
+static void static_call_queue_key(struct static_call_key *key) { }
+
+static void static_call_transform_queue(void *site, void *tramp, void *func, bool tail)
+{
+	arch_static_call_transform(site, tramp, func, tail);
+}
+#else
+
+#ifndef STATIC_CALL_BATCH_SIZE
+#define STATIC_CALL_BATCH_SIZE 256
+#endif
+
+static struct static_call_key *static_call_queue[STATIC_CALL_BATCH_SIZE];
+static unsigned int static_call_nr_queued;
+static bool static_call_pokes_queued;
+
+static void __static_call_finish(void)
+{
+	if (static_call_pokes_queued) {
+		arch_static_call_transform_apply();
+		static_call_pokes_queued = false;
+	}
+	static_call_nr_queued = 0;
+}
+
+static void static_call_flush_key(struct static_call_key *key)
+{
+	for (unsigned int i = 0; i < static_call_nr_queued; i++) {
+		if (static_call_queue[i] == key) {
+			__static_call_finish();
+			return;
+		}
+	}
+}
+
+static void static_call_queue_key(struct static_call_key *key)
+{
+	if (static_call_nr_queued >= STATIC_CALL_BATCH_SIZE)
+		__static_call_finish();
+	static_call_queue[static_call_nr_queued++] = key;
+}
+
+static void static_call_transform_queue(void *site, void *tramp, void *func, bool tail)
+{
+	if (!arch_static_call_transform_queue(site, tramp, func, tail)) {
+		/*
+		 * Queue is full: Apply the current queue and try again.
+		 */
+		static_call_pokes_queued = true;
+		__static_call_finish();
+		WARN_ON_ONCE(!arch_static_call_transform_queue(site, tramp, func, tail));
+	}
+	static_call_pokes_queued = true;
+}
+#endif
+
+static struct task_struct *batch_owner;
+static unsigned int batch_depth;
+
+void static_call_batch_begin(void)
+{
+	if (READ_ONCE(batch_owner) == current) {
+		lockdep_assert_cpus_held();
+		lockdep_assert_held(&static_call_mutex);
+		batch_depth++;
+		return;
+	}
+
+	cpus_read_lock();
+	static_call_lock();
+	batch_depth = 1;
+	WRITE_ONCE(batch_owner, current);
+}
+
+void static_call_batch_end(void)
+{
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&static_call_mutex);
+	if (WARN_ON_ONCE(READ_ONCE(batch_owner) != current))
+		return;
+	if (--batch_depth)
+		return;
+
+	__static_call_finish();
+	WRITE_ONCE(batch_owner, NULL);
+	static_call_unlock();
+	cpus_read_unlock();
+}
+
 static inline void *static_call_addr(struct static_call_site *site)
 {
 	return (void *)((long)site->addr + (long)&site->addr);
@@ -136,22 +229,24 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 	struct static_call_site *site, *stop;
 	struct static_call_mod *site_mod, first;
 
-	cpus_read_lock();
-	static_call_lock();
+	guard(static_call_batch)();
 
 	if (key->func == func)
-		goto done;
+		return;
+
+	static_call_flush_key(key);
+	static_call_queue_key(key);
 
 	key->func = func;
 
-	arch_static_call_transform(NULL, tramp, func, false);
+	static_call_transform_queue(NULL, tramp, func, false);
 
 	/*
 	 * If uninitialized, we'll not update the callsites, but they still
 	 * point to the trampoline and we just patched that.
 	 */
 	if (WARN_ON_ONCE(!static_call_initialized))
-		goto done;
+		return;
 
 	first = (struct static_call_mod){
 		.next = static_call_key_next(key),
@@ -206,14 +301,10 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 				continue;
 			}
 
-			arch_static_call_transform(site_addr, tramp, func,
-						   static_call_is_tail(site));
+			static_call_transform_queue(site_addr, tramp, func,
+						    static_call_is_tail(site));
 		}
 	}
-
-done:
-	static_call_unlock();
-	cpus_read_unlock();
 }
 EXPORT_SYMBOL_GPL(__static_call_update);
 
@@ -283,8 +374,8 @@ static int __static_call_init(struct module *mod,
 		}
 
 do_transform:
-		arch_static_call_transform(site_addr, NULL, key->func,
-				static_call_is_tail(site));
+		static_call_transform_queue(site_addr, NULL, key->func,
+					    static_call_is_tail(site));
 	}
 
 	return 0;
@@ -445,8 +536,7 @@ static int static_call_module_notify(struct notifier_block *nb,
 	struct module *mod = data;
 	int ret = 0;
 
-	cpus_read_lock();
-	static_call_lock();
+	guard(static_call_batch)();
 
 	switch (val) {
 	case MODULE_STATE_COMING:
@@ -461,9 +551,6 @@ static int static_call_module_notify(struct notifier_block *nb,
 		break;
 	}
 
-	static_call_unlock();
-	cpus_read_unlock();
-
 	return notifier_from_errno(ret);
 }
 
@@ -500,12 +587,10 @@ int __init static_call_init(void)
 	if (static_call_initialized == 1)
 		return 0;
 
-	cpus_read_lock();
-	static_call_lock();
-	ret = __static_call_init(NULL, __start_static_call_sites,
-				 __stop_static_call_sites);
-	static_call_unlock();
-	cpus_read_unlock();
+	scoped_guard(static_call_batch) {
+		ret = __static_call_init(NULL, __start_static_call_sites,
+					 __stop_static_call_sites);
+	}
 
 	if (ret) {
 		pr_err("Failed to allocate memory for static_call!\n");
@@ -559,7 +644,22 @@ static int __init test_static_call_init(void)
               WARN_ON(static_call(sc_selftest)(scd->val) != scd->expect);
       }
 
-      return 0;
+	scoped_guard(static_call_batch) {
+		static_call_update(sc_selftest, func_b);
+		static_call_update(sc_selftest, func_a);
+		WARN_ON(static_call_query(sc_selftest) != func_a);
+	}
+	WARN_ON(static_call(sc_selftest)(2) != 3);
+
+	scoped_guard(static_call_batch)
+		static_call_update(sc_selftest, func_b);
+	WARN_ON(static_call(sc_selftest)(2) != 4);
+
+	scoped_guard(static_call_batch)
+		static_call_update(sc_selftest, func_a);
+	WARN_ON(static_call(sc_selftest)(2) != 3);
+
+	return 0;
 }
 early_initcall(test_static_call_init);
 

-- 
2.56.1


