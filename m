Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359655;
	b=N4J6yPh1oniDmuSJW2Uk9PdsEIl4g+hBwvOvG4HvJej4CSoA8WIBXTuV9iEVqgHyIar9
	 T2vboQde3Eua3UIF3c06Zzi7eB9xE0Z6uUhODdwa6wncssYkrh7VGHvWZf88+uqoaGFs5
	 UmbsYy+vO60mtjtH9zeKlNRDHbp0rLJAODMZrvfrKEUrUqkEjaWVDL4EGew4G0Uada8jg
	 t3G34L73rk15994Gfb1QfEFvPmyq8Tc0a48JBspmndsGtSCM/jWdhVuREYXXihJYIst62
	 XYUTa8IIp9qibergPvqacgqY/IyopiEbdvYf1UYtuT/e+tScPjqdTnQroyY8X3zwnNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BoG88UQfIZ31ClEbuwK/TBskPNz7jMMrBJ6Lv/TgBvI=;
	b=1H8JirCke6BTRbdxNq4Cm7azB77T5ON5oOGAvbDdPqvn/GLi/kLWnqzhmt4exhiPodM3
	 Jxo073aT5hTo+yU50BwwmIU/+h5KOZ/G4wGHQGsgoI1BLNxN/aCUuRo0PXh2FNK1xEVBZ
	 oqo6IbAXxkGRdAel5jgmWDGWRAhjB+halXnYZIF2K6SO1WXVXmto8U/WhQp6DTCBzJsz+
	 fxkbex+0jcWL1zpbfs5Od89NHysJQ00YyCa1AxL9bfGAphCOkR/GceNUOk4gE6Az2XfmN
	 PjIO83exmyZQA2rysyaBpfmZgiT0yNh8LZ4gfKd0E35HAf0ZJlDPfX6tnnlZyM2VRGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNvNWPcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3E6606A334;
	Tue, 15 Dec 2026 18:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNvNWPcp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797359655;
	b=KXe+dxiWJAgEmyZdEgPCde2svS7EYZfyJI7lP3wF/jkBn4spWVLj3HYvYCnDjIUynt4X
	 dQD58xDaSwWUtE8E5SoiDaeyhSPNN/6YSQoxNgR8j4aTPtOSrGUPfaHtQqTAF6+CdXOQa
	 iWWBmaWophhuoeIBJhd1xnuMx7fOZLkbo6oQQslPBUtXCiBLr0OSishntc6UvqXniNQ/f
	 z7/q6u51J7OvlZV/Az3M2ANZ2AMdgq6GkvQ/gDB3y1X3/N0Y313/89YRdoAvfnSjAbuhK
	 UKdX9fCAbbGIogcqFxQPWo2vUqU2Rs68pPVPRU6hsA292dEqscclu1cGJWECxijECHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BoG88UQfIZ31ClEbuwK/TBskPNz7jMMrBJ6Lv/TgBvI=;
	b=EojNNfk3/H9xzXprnUfB746XFd8tSSi855lctNQVw9056d48h5akxSdyo+3R7Tjfc7Jy
	 MrTPcQJfSEwleb7HQC3SSt/P8GBlgpbi3aCI/ygMGqpoq4pZgAt9XGEWHZCcDbpmq9jyq
	 wi8ECMVLYcr5yROJj6Q02pf/ADugp9mSOs+kxo9ZDB51NV49OluskwAtOfv8ktZB4+2Nq
	 Bmcg1hedJS1DiM3M9r+5U/NCUatUhQ3/BeBWyK+I4P3BUrN/y1v2+tTtUgbRE2GrVUAtl
	 KjprU7Pc+VQ7cfVKdo/9DTqRphvzzZoBtwOdnVZFcFKQHuhd1LemIUK/l5RReQmn7LQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D47B31F01566;
	Tue, 15 Dec 2026 18:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359655;
	bh=BoG88UQfIZ31ClEbuwK/TBskPNz7jMMrBJ6Lv/TgBvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNvNWPcpQL+nimGGVYP607nZIryJC0Hn/ti6y8LVJjJ57jX6UtP7PIpFm4jUNj+0x
	 y9ZWPhsKUCwCBaWGTtLVeU1gdhiN6y0jewsnpboIYxcQKkaRn6N+uHsB9f+j5pOUNd
	 n6VD36FoYSfX+eYKNAyFmKbgNLabJHFUGxbx2dF2+4DcWbNV8+gd3UEJYv0xTZ3/ai
	 20HwPpD5ruLU6OjOJmSk+TTNUy0DpQ2CpiqixpJ9RkeUSenPox7l1rafZGs0b15f3c
	 Lf4H+cDQGZERxqEcxqsOSlas2bSCf1CErwxI2cnco20ivpRSEpQtaBxL9UMthulaiQ
	 aIsHfB6bws02w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64EDA542D4;
	Tue, 15 Dec 2026 18:34:13 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:34:01 -0700
Subject: [PATCH RFC v2 2/6] static_call: Add static_call_batch API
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
Message-Id: <20261215-tracepoint-batch-v2-2-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797359651; l=12342;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=CStBGD9FUOsGO0dghrEVjJTDYSYYHIiGiuaPTAwTLRc=;
 b=azg8DVPDquXA4NkFRK/6UeGaYpClfn8ZigsChmiFDX9zad3//r7jnGDbKRt9JIpaM6KJdzsKO
 6qxEXlZ2wLvA72o1+yPxb6NiSB7dKWFnj36hl/o4yPCtxVFmllxcsDt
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

1. Track batch_owner under cpus_read_lock() and static_call_mutex
   (batches do not nest), and add internal static_call_batch_lock() /
   unlock() helpers so __static_call_update() reuses the held batch lock
   and defers arch_static_call_transform_apply() until
   static_call_batch_end().

2. Track queued keys in static_call_queue[] after all
   static_call_transform_queue() calls (including !static_call_initialized)
   so mid-key overflows do not evict the key, and flush via
   static_call_flush_key() when revisiting an already-queued key in the
   same batch.

3. Convert static_call_init() and static_call_module_notify() to
   static_call_batch, skipping text_mutex and IPIs when no pokes were
   queued, and add test_static_call_batch_late() under
   CONFIG_STATIC_CALL_SELFTEST to exercise live batching and mid-key
   overflow+revert.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 include/linux/static_call.h |  11 ++
 kernel/static_call_inline.c | 240 +++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 227 insertions(+), 24 deletions(-)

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
index 2b6a0d99cdbe..c3c67cef546c 100644
--- a/kernel/static_call_inline.c
+++ b/kernel/static_call_inline.c
@@ -8,6 +8,7 @@
 #include <linux/module.h>
 #include <linux/cpu.h>
 #include <linux/processor.h>
+#include <linux/sched.h>
 #include <asm/sections.h>
 
 extern struct static_call_site __start_static_call_sites[],
@@ -41,6 +42,116 @@ static void static_call_unlock(void)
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
+
+void static_call_batch_begin(void)
+{
+	cpus_read_lock();
+	static_call_lock();
+	WRITE_ONCE(batch_owner, current);
+}
+
+void static_call_batch_end(void)
+{
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&static_call_mutex);
+	if (WARN_ON_ONCE(READ_ONCE(batch_owner) != current))
+		return;
+
+	__static_call_finish();
+	WRITE_ONCE(batch_owner, NULL);
+	static_call_unlock();
+	cpus_read_unlock();
+}
+
+static void static_call_batch_lock(void)
+{
+	if (READ_ONCE(batch_owner) == current) {
+		lockdep_assert_cpus_held();
+		lockdep_assert_held(&static_call_mutex);
+		return;
+	}
+
+	cpus_read_lock();
+	static_call_lock();
+}
+
+static void static_call_batch_unlock(void)
+{
+	if (READ_ONCE(batch_owner) == current) {
+		lockdep_assert_cpus_held();
+		lockdep_assert_held(&static_call_mutex);
+		return;
+	}
+
+	__static_call_finish();
+	static_call_unlock();
+	cpus_read_unlock();
+}
+
+DEFINE_LOCK_GUARD_0(static_call_batch_lock,
+		    static_call_batch_lock(),
+		    static_call_batch_unlock())
+
 static inline void *static_call_addr(struct static_call_site *site)
 {
 	return (void *)((long)site->addr + (long)&site->addr);
@@ -136,22 +247,23 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 	struct static_call_site *site, *stop;
 	struct static_call_mod *site_mod, first;
 
-	cpus_read_lock();
-	static_call_lock();
+	guard(static_call_batch_lock)();
 
 	if (key->func == func)
-		goto done;
+		return;
+
+	static_call_flush_key(key);
 
 	key->func = func;
 
-	arch_static_call_transform(NULL, tramp, func, false);
+	static_call_transform_queue(NULL, tramp, func, false);
 
 	/*
 	 * If uninitialized, we'll not update the callsites, but they still
 	 * point to the trampoline and we just patched that.
 	 */
 	if (WARN_ON_ONCE(!static_call_initialized))
-		goto done;
+		goto queue_key;
 
 	first = (struct static_call_mod){
 		.next = static_call_key_next(key),
@@ -206,14 +318,14 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 				continue;
 			}
 
-			arch_static_call_transform(site_addr, tramp, func,
-						   static_call_is_tail(site));
+			static_call_transform_queue(site_addr, tramp, func,
+						    static_call_is_tail(site));
 		}
 	}
 
-done:
-	static_call_unlock();
-	cpus_read_unlock();
+queue_key:
+	if (static_call_pokes_queued)
+		static_call_queue_key(key);
 }
 EXPORT_SYMBOL_GPL(__static_call_update);
 
@@ -283,8 +395,8 @@ static int __static_call_init(struct module *mod,
 		}
 
 do_transform:
-		arch_static_call_transform(site_addr, NULL, key->func,
-				static_call_is_tail(site));
+		static_call_transform_queue(site_addr, NULL, key->func,
+					    static_call_is_tail(site));
 	}
 
 	return 0;
@@ -445,8 +557,7 @@ static int static_call_module_notify(struct notifier_block *nb,
 	struct module *mod = data;
 	int ret = 0;
 
-	cpus_read_lock();
-	static_call_lock();
+	guard(static_call_batch)();
 
 	switch (val) {
 	case MODULE_STATE_COMING:
@@ -461,9 +572,6 @@ static int static_call_module_notify(struct notifier_block *nb,
 		break;
 	}
 
-	static_call_unlock();
-	cpus_read_unlock();
-
 	return notifier_from_errno(ret);
 }
 
@@ -500,12 +608,10 @@ int __init static_call_init(void)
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
@@ -559,8 +665,94 @@ static int __init test_static_call_init(void)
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
 
+DEFINE_STATIC_CALL(sc_selftest_fill, func_a);
+DEFINE_STATIC_CALL(sc_selftest_overflow, func_a);
+
+#define SC_CALL_1(key, sum)	((sum) += static_call(key)(2))
+#define SC_CALL_4(key, sum)	\
+	do { SC_CALL_1(key, sum); SC_CALL_1(key, sum); \
+	     SC_CALL_1(key, sum); SC_CALL_1(key, sum); } while (0)
+#define SC_CALL_16(key, sum)	\
+	do { SC_CALL_4(key, sum); SC_CALL_4(key, sum); \
+	     SC_CALL_4(key, sum); SC_CALL_4(key, sum); } while (0)
+#define SC_CALL_64(key, sum)	\
+	do { SC_CALL_16(key, sum); SC_CALL_16(key, sum); \
+	     SC_CALL_16(key, sum); SC_CALL_16(key, sum); } while (0)
+
+static noinline int test_sc_fill_sum(void)
+{
+	int sum = 0;
+
+	/* 232 sites to pre-fill text_poke_array near TEXT_POKE_ARRAY_MAX (256) */
+	SC_CALL_64(sc_selftest_fill, sum);
+	SC_CALL_64(sc_selftest_fill, sum);
+	SC_CALL_64(sc_selftest_fill, sum);
+	SC_CALL_16(sc_selftest_fill, sum);
+	SC_CALL_16(sc_selftest_fill, sum);
+	SC_CALL_4(sc_selftest_fill, sum);
+	SC_CALL_4(sc_selftest_fill, sum);
+	return sum;
+}
+
+static noinline int test_sc_overflow_sum(void)
+{
+	int sum = 0;
+
+	/* 40 sites straddling the 204-entry flush boundary without re-overflowing on revert */
+	SC_CALL_16(sc_selftest_overflow, sum);
+	SC_CALL_16(sc_selftest_overflow, sum);
+	SC_CALL_4(sc_selftest_overflow, sum);
+	SC_CALL_4(sc_selftest_overflow, sum);
+	return sum;
+}
+
+static int __init test_static_call_batch_late(void)
+{
+	/*
+	 * Run after system_state != SYSTEM_BOOTING so batching exercises
+	 * live smp_text_poke_batch_try_add() rather than text_poke_early().
+	 */
+	scoped_guard(static_call_batch) {
+		static_call_update(sc_selftest, func_b);
+		static_call_update(sc_selftest, func_a);
+		WARN_ON(static_call_query(sc_selftest) != func_a);
+	}
+	WARN_ON(static_call(sc_selftest)(2) != 3);
+
+	/*
+	 * Pre-fill text_poke_array with 232 sites, then overflow mid-key on a
+	 * 40-site key and revert it in the same batch to catch key eviction.
+	 */
+	WARN_ON(test_sc_fill_sum() != 232 * 3);
+	WARN_ON(test_sc_overflow_sum() != 40 * 3);
+	scoped_guard(static_call_batch) {
+		static_call_update(sc_selftest_fill, func_b);
+		static_call_update(sc_selftest_overflow, func_b);
+		static_call_update(sc_selftest_overflow, func_a);
+	}
+	WARN_ON(test_sc_overflow_sum() != 40 * 3);
+
+	return 0;
+}
+late_initcall(test_static_call_batch_late);
+
 #endif /* CONFIG_STATIC_CALL_SELFTEST */

-- 
2.56.1


