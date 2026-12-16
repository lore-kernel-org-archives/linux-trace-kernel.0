Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452401;
	b=x3xWD5cZwjRbR92EIzSLKUHdxbxWUt3xTHfcDki+5lY7M6wnTa/IGGRWrtjjvy6J3oaD
	 LUy5A+RyiIfgjWz6/9w7Huqiqg8IVyN47qGk2EpaNDS9lwJYoeH0tzXXTx1RD+YTSSRFJ
	 hZZimMpZdDu2Iuyy34eeG5dDs7Z8Q9U0p97swsfj+z+gO3d0hCvIXr9BwqAuCfDAwQIQY
	 cGYc2Zz6IkUIPUW/Bf6SHw/9DURo8G/IrHDd5cUxWAansRqKkqqmhmqckja5XtE8G1t+K
	 D3UEo0Y5Xsy9sY8R6RDA/isPovNN45BcsF67sTPosY1d+p31XKO/BgCbc5WtGAkdOMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4zhehY4ioXSVxnl1pX1MTHsfeXhKer2pBtzcq7lSz78=;
	b=Y1g0MYtNZoTEFnzVBsbwnSAFVrb29K1gSaA78KlLHfkntlDuQpxryw/Gx+HNMQLvIDIz
	 ei7t9tpesp5jvG9Ea20v2jx3L8ZwLgDWz8W2daTJC4zdVSettFdHzj9WYENZ9FklszEAJ
	 ymhuF3zutTYoyBo4vSleGXgNzIOkMw9Ykl+AkErJWcR3MqP4YqjvV4v+AcCOGa7JUSfiN
	 d/MqO1prHD9VUr1JccVGnYreHl1boACSCywK15zyBJylQjj9lTxT7T83bBKc16S9hSxEG
	 0FdPM6h4WJBlO/fL0tBAKwQHu1Qm2Q45weSpryL/sBq+jFZzcXBPl3DmJ1OLrpXjxjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDHb1Ll6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75340606A6BC;
	Wed, 16 Dec 2026 20:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDHb1Ll6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797452401;
	b=P1ZuhxRjxc7SVBr2Fv2TRBctybsz5BkHgPzccIinIlN3H670ABZim2on/MS9o+dYnFbU
	 g3+cBkwhDUpbY4PCepsVfRexermJlln6zbGDiVP21XLRS+aSU7ZzAxUXqZ5kBgXDVtsCL
	 e1v3r7Na2Bldy7OMo7mgU4DSByJ56XI+ZDOn30fNdNzVesoXlhXxJA8qh3bx2UXhaMOiv
	 1YUF/A06zFUu+DmIw8ZOryd8pcmINYeT+6GOFzEdhBNVNBNGtI9zmjrBqHvaoUUWqwkYn
	 X8e9hQstTen/C5RPBz2xjctCgWf7JOdqs6Yu3qThB4YEfGMw/AMOmG0H5AOCWVSf7rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797452401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4zhehY4ioXSVxnl1pX1MTHsfeXhKer2pBtzcq7lSz78=;
	b=gNN40q9yEkD7dseKrKFrnnGHQUcLLE3L3mkrxqO+aXhaaX7sH8gb/mDgTCH2EuR0t4OQ
	 VEuAgcnwBRy4NI5rwiVm8imihwfKtDN8GPOj6ZNDwajfJaGp9g0S+MxiYU3A9rs1PhB1n
	 M+1WYmC6EsmV7ghdbHd228ROw0DPGH/A6ZEHaqpQTBfOi+8Y7r1UhAQ7QJj7AeN8gNomU
	 +Dht+ZtWJbwQD/dOOfB/TqIEWjCtZCmUV4T87XPh3D1AzDEVw9pr23r9vQOHTEqY2Dgvu
	 UEP/Ga4nGXYkb4tsmNUmhNeK2furOpBCaGk095Gcfe1qsazIzOm4/z0JCr8DmlM+i5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6263A1F01567;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452400;
	bh=4zhehY4ioXSVxnl1pX1MTHsfeXhKer2pBtzcq7lSz78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oDHb1Ll61OrYF2gm6y6IJoULAJmpA5I1KJW9yz50qAt9gdGoWb0l5ZhGOuH6UwIC/
	 ZOJzZ/KbUg6M0BfY6LOTT1XM8aepBdJpRFMrkarMA1+cOShv+DIM5+xEyRkgwyH3d0
	 Z6xtxjoPAzz+c26zlH8oJYYldWvSOFAIas9z08upm1BqZpwWBdMM+2dIe92Z8LIX9k
	 qemLSSb6Gp4n4ueyK2ehCI7VPWl/QEHQ7ecxbt8yeJpkWF4Ukfq0a5xIRfCLTVD8dX
	 4HRG8XpFBpQ6QixyEmgSs/I0hKDj/czdmVLe8s1O1TlKjQlFAOheHw8RAz0mUcVmVM
	 BmHKv1m/nml0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF1F8548CC;
	Wed, 16 Dec 2026 20:19:57 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 13:19:53 -0700
Subject: [PATCH RFC v3 3/6] tracepoint: Add tracepoint_batch API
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
Message-Id: <20261216-tracepoint-batch-v3-3-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
In-Reply-To: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797452396; l=13549;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3RCzI/o8HYP3HY/TPWcpqGXoz8bMDzv1vPfWIH5009E=;
 b=IQ9jk4WOtOwystUtEoK/JvI/KY3t+K12KAgE6F44AaIbmf95icP5YikfEfs+4Lm55oB1gQSPB
 Rfu9ragOjUwCQ0NQUPbsutFYUILZ0Vexghx0qHpDd6E/KmbJbC1sAH2
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Enabling or disabling many tracepoints at once -- such as writing to
/sys/kernel/tracing/events/enable -- currently performs a separate
static_call update and static_branch update for every tracepoint,
sending multiple sets of cross-CPU text-poke IPIs per tracepoint.

Because static_call and jump_label require opposite ordering between
enable (patch static_call before enabling static_key) and disable
(disable static_key before resetting static_call and clearing tp->funcs),
batching must stage transitions at the tracepoint layer and flush each
text-patching layer in turn.

Add tracepoint_batch_begin/end() and DEFINE_LOCK_GUARD_0(
tracepoint_batch, ...):

1. Track tp_batch_owner under tracepoints_mutex (batches do not nest)
   with tracepoints_batch_lock/unlock() so tracepoint_probe_{register,
   unregister}() calls inside the guard stage TP_FUNC_{0,1,2}
   transitions in tp_batch_queue[256] while returning regfunc and
   allocation errors immediately.

2. Flush early on direction change (add vs remove), duplicate
   tracepoint revisit, or queue full so each flush has one clean
   enable or disable phase ordering without nesting static_call_mutex
   and jump_label_mutex.

3. On enable flush, run tp_rcu_cond_sync() once, batch all
   tracepoint_update_call() updates inside static_call_batch, publish
   tp->funcs, batch all static_branch_enable() updates inside
   static_key_batch, and release old probes. On disable flush, batch
   static_branch_disable() first, sync if needed for 2 -> 1
   transitions, batch tracepoint_update_call(), clear tp->funcs and
   record the RCU snapshot, and release old probes.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 include/linux/tracepoint.h |   8 ++
 kernel/tracepoint.c        | 267 ++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 258 insertions(+), 17 deletions(-)

diff --git a/include/linux/tracepoint.h b/include/linux/tracepoint.h
index e0d838c9ce93..4afdeab333d2 100644
--- a/include/linux/tracepoint.h
+++ b/include/linux/tracepoint.h
@@ -20,6 +20,7 @@
 #include <linux/rcupdate_trace.h>
 #include <linux/tracepoint-defs.h>
 #include <linux/static_call.h>
+#include <linux/cleanup.h>
 #include <linux/cfi.h>
 
 struct module;
@@ -139,6 +140,9 @@ static inline void call_tracepoint_unregister_syscall(struct rcu_head *rcu, rcu_
 {
 	call_rcu_tasks_trace(rcu, func);
 }
+
+void tracepoint_batch_begin(void);
+void tracepoint_batch_end(void);
 #else
 static inline void tracepoint_synchronize_unregister(void)
 { }
@@ -150,8 +154,12 @@ static inline void call_tracepoint_unregister_atomic(struct rcu_head *rcu, rcu_c
 {  }
 static inline void call_tracepoint_unregister_syscall(struct rcu_head *rcu, rcu_callback_t func)
 {  }
+static inline void tracepoint_batch_begin(void) { }
+static inline void tracepoint_batch_end(void) { }
 #endif
 
+DEFINE_LOCK_GUARD_0(tracepoint_batch, tracepoint_batch_begin(), tracepoint_batch_end())
+
 #ifdef CONFIG_HAVE_SYSCALL_TRACEPOINTS
 extern int syscall_regfunc(void);
 extern void syscall_unregfunc(void);
diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index dffef52a807b..910f969cf25d 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -13,6 +13,7 @@
 #include <linux/slab.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
+#include <linux/cleanup.h>
 #include <linux/static_key.h>
 
 enum tp_func_state {
@@ -280,6 +281,210 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
 	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
 }
 
+#define TP_BATCH_SIZE 256
+
+enum tp_batch_dir {
+	TP_BATCH_NONE,
+	TP_BATCH_ADD,
+	TP_BATCH_REMOVE,
+};
+
+struct tp_batch_entry {
+	struct tracepoint *tp;
+	struct tracepoint_func *old;
+	struct tracepoint_func *new_funcs;
+	enum tp_func_state state;
+};
+
+static struct task_struct *tp_batch_owner;
+static enum tp_batch_dir tp_batch_dir;
+static struct tp_batch_entry tp_batch_queue[TP_BATCH_SIZE];
+static unsigned int tp_batch_nr;
+
+static void __tracepoint_batch_finish(void)
+{
+	bool has_func_0 = false, has_func_1 = false;
+	unsigned int i;
+
+	lockdep_assert_held(&tracepoints_mutex);
+
+	if (!tp_batch_nr) {
+		tp_batch_dir = TP_BATCH_NONE;
+		return;
+	}
+
+	if (tp_batch_dir == TP_BATCH_ADD) {
+		for (i = 0; i < tp_batch_nr; i++) {
+			if (tp_batch_queue[i].state == TP_FUNC_1) {
+				has_func_1 = true;
+				break;
+			}
+		}
+		if (has_func_1)
+			tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
+
+		scoped_guard(static_call_batch) {
+			for (i = 0; i < tp_batch_nr; i++)
+				tracepoint_update_call(tp_batch_queue[i].tp,
+						       tp_batch_queue[i].new_funcs);
+		}
+
+		for (i = 0; i < tp_batch_nr; i++) {
+			struct tp_batch_entry *e = &tp_batch_queue[i];
+
+			rcu_assign_pointer(e->tp->funcs, e->new_funcs);
+			if (e->state == TP_FUNC_2 && e->new_funcs[0].data != e->old[0].data)
+				tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+		}
+
+		if (has_func_1) {
+			scoped_guard(static_key_batch) {
+				for (i = 0; i < tp_batch_nr; i++) {
+					if (tp_batch_queue[i].state == TP_FUNC_1)
+						static_branch_enable(&tp_batch_queue[i].tp->key);
+				}
+			}
+		}
+
+		for (i = 0; i < tp_batch_nr; i++)
+			release_probes(tp_batch_queue[i].tp, tp_batch_queue[i].old);
+	} else if (tp_batch_dir == TP_BATCH_REMOVE) {
+		for (i = 0; i < tp_batch_nr; i++) {
+			if (tp_batch_queue[i].state == TP_FUNC_0)
+				has_func_0 = true;
+			else if (tp_batch_queue[i].state == TP_FUNC_1)
+				has_func_1 = true;
+		}
+
+		if (has_func_0) {
+			scoped_guard(static_key_batch) {
+				for (i = 0; i < tp_batch_nr; i++) {
+					if (tp_batch_queue[i].state == TP_FUNC_0)
+						static_branch_disable(&tp_batch_queue[i].tp->key);
+				}
+			}
+		}
+
+		if (has_func_1)
+			tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
+
+		scoped_guard(static_call_batch) {
+			for (i = 0; i < tp_batch_nr; i++)
+				tracepoint_update_call(tp_batch_queue[i].tp,
+						       tp_batch_queue[i].new_funcs);
+		}
+
+		for (i = 0; i < tp_batch_nr; i++) {
+			if (tp_batch_queue[i].state == TP_FUNC_0)
+				rcu_assign_pointer(tp_batch_queue[i].tp->funcs, NULL);
+		}
+
+		if (has_func_0)
+			tp_rcu_get_state(TP_TRANSITION_SYNC_1_0_1);
+
+		for (i = 0; i < tp_batch_nr; i++)
+			release_probes(tp_batch_queue[i].tp, tp_batch_queue[i].old);
+	}
+
+	tp_batch_nr = 0;
+	tp_batch_dir = TP_BATCH_NONE;
+}
+
+static void tracepoint_batch_prepare(struct tracepoint *tp, enum tp_batch_dir dir)
+{
+	if (!tp_batch_nr)
+		return;
+
+	if (tp_batch_dir != dir || tp_batch_nr >= TP_BATCH_SIZE) {
+		__tracepoint_batch_finish();
+		return;
+	}
+
+	for (unsigned int i = 0; i < tp_batch_nr; i++) {
+		if (tp_batch_queue[i].tp == tp) {
+			__tracepoint_batch_finish();
+			return;
+		}
+	}
+}
+
+static void tracepoint_batch_queue_entry(struct tracepoint *tp,
+					 struct tracepoint_func *old,
+					 struct tracepoint_func *new_funcs,
+					 enum tp_func_state state,
+					 enum tp_batch_dir dir)
+{
+	tp_batch_dir = dir;
+	tp_batch_queue[tp_batch_nr++] = (struct tp_batch_entry){
+		.tp = tp,
+		.old = old,
+		.new_funcs = new_funcs,
+		.state = state,
+	};
+}
+
+/**
+ * tracepoint_batch_begin - Begin a tracepoint registration/unregistration batch
+ *
+ * Acquires @tracepoints_mutex and stages tracepoint_probe_register()/
+ * unregister() transitions until tracepoint_batch_end(). Batches do not nest.
+ *
+ * Locking: holds @tracepoints_mutex until tracepoint_batch_end(). Callers
+ * must not acquire locks ordered outside @tracepoints_mutex (such as
+ * syscall_trace_lock or mmap_lock) or nest inside static_key_batch.
+ *
+ * Visibility & lifetime: staged registrations/removals return 0 before
+ * updating tp->key or tp->funcs, and final probe removal keeps the probe live
+ * until flush or tracepoint_batch_end(); do not rely on static_key_enabled()
+ * or call tracepoint_synchronize_unregister() / free probe data mid-batch.
+ */
+void tracepoint_batch_begin(void)
+{
+	mutex_lock(&tracepoints_mutex);
+	WRITE_ONCE(tp_batch_owner, current);
+}
+
+/**
+ * tracepoint_batch_end - End a tracepoint batch and flush pending updates
+ *
+ * Flushes staged static_key and static_call updates before releasing
+ * @tracepoints_mutex.
+ */
+void tracepoint_batch_end(void)
+{
+	lockdep_assert_held(&tracepoints_mutex);
+	if (WARN_ON_ONCE(READ_ONCE(tp_batch_owner) != current))
+		return;
+
+	__tracepoint_batch_finish();
+	WRITE_ONCE(tp_batch_owner, NULL);
+	mutex_unlock(&tracepoints_mutex);
+}
+
+static void tracepoints_batch_lock(void)
+{
+	if (READ_ONCE(tp_batch_owner) == current) {
+		lockdep_assert_held(&tracepoints_mutex);
+		return;
+	}
+
+	mutex_lock(&tracepoints_mutex);
+}
+
+static void tracepoints_batch_unlock(void)
+{
+	if (READ_ONCE(tp_batch_owner) == current) {
+		lockdep_assert_held(&tracepoints_mutex);
+		return;
+	}
+
+	__tracepoint_batch_finish();
+	mutex_unlock(&tracepoints_mutex);
+}
+
+DEFINE_LOCK_GUARD_0(tracepoints_batch_lock, tracepoints_batch_lock(),
+		    tracepoints_batch_unlock())
+
 /*
  * Add the probe function to a tracepoint.
  */
@@ -288,8 +493,12 @@ static int tracepoint_add_func(struct tracepoint *tp,
 			       bool warn)
 {
 	struct tracepoint_func *old, *tp_funcs;
+	enum tp_func_state state;
 	int ret;
 
+	if (READ_ONCE(tp_batch_owner) == current)
+		tracepoint_batch_prepare(tp, TP_BATCH_ADD);
+
 	if (tp->ext && tp->ext->regfunc && !static_key_enabled(&tp->key)) {
 		ret = tp->ext->regfunc();
 		if (ret < 0)
@@ -306,13 +515,21 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		return PTR_ERR(old);
 	}
 
+	state = nr_func_state(tp_funcs);
+	if (READ_ONCE(tp_batch_owner) == current &&
+	    (state == TP_FUNC_1 || state == TP_FUNC_2)) {
+		tracepoint_batch_queue_entry(tp, old, tp_funcs, state,
+					     TP_BATCH_ADD);
+		return 0;
+	}
+
 	/*
 	 * rcu_assign_pointer has as smp_store_release() which makes sure
 	 * that the new probe callbacks array is consistent before setting
 	 * a pointer to it.  This array is referenced by __DO_TRACE from
 	 * include/linux/tracepoint.h using rcu_dereference_sched().
 	 */
-	switch (nr_func_state(tp_funcs)) {
+	switch (state) {
 	case TP_FUNC_1:		/* 0->1 */
 		/*
 		 * Make sure new static func never uses old data after a
@@ -362,6 +579,10 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		struct tracepoint_func *func)
 {
 	struct tracepoint_func *old, *tp_funcs;
+	enum tp_func_state state;
+
+	if (READ_ONCE(tp_batch_owner) == current)
+		tracepoint_batch_prepare(tp, TP_BATCH_REMOVE);
 
 	tp_funcs = rcu_dereference_protected(tp->funcs,
 			lockdep_is_held(&tracepoints_mutex));
@@ -373,7 +594,28 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		/* Failed allocating new tp_funcs, replaced func with stub */
 		return 0;
 
-	switch (nr_func_state(tp_funcs)) {
+	state = nr_func_state(tp_funcs);
+	if (READ_ONCE(tp_batch_owner) == current) {
+		switch (state) {
+		case TP_FUNC_0:
+			if (tp->ext && tp->ext->unregfunc && static_key_enabled(&tp->key))
+				tp->ext->unregfunc();
+			tracepoint_batch_queue_entry(tp, old, tp_funcs,
+						     TP_FUNC_0, TP_BATCH_REMOVE);
+			return 0;
+		case TP_FUNC_1:
+			rcu_assign_pointer(tp->funcs, tp_funcs);
+			if (tp_funcs[0].data != old[0].data)
+				tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tracepoint_batch_queue_entry(tp, old, tp_funcs,
+						     TP_FUNC_1, TP_BATCH_REMOVE);
+			return 0;
+		default:
+			break;
+		}
+	}
+
+	switch (state) {
 	case TP_FUNC_0:		/* 1->0 */
 		/* Removed last function */
 		if (tp->ext && tp->ext->unregfunc && static_key_enabled(&tp->key))
@@ -437,15 +679,12 @@ int tracepoint_probe_register_prio_may_exist(struct tracepoint *tp, void *probe,
 					     void *data, int prio)
 {
 	struct tracepoint_func tp_func;
-	int ret;
 
-	mutex_lock(&tracepoints_mutex);
+	guard(tracepoints_batch_lock)();
 	tp_func.func = probe;
 	tp_func.data = data;
 	tp_func.prio = prio;
-	ret = tracepoint_add_func(tp, &tp_func, prio, false);
-	mutex_unlock(&tracepoints_mutex);
-	return ret;
+	return tracepoint_add_func(tp, &tp_func, prio, false);
 }
 EXPORT_SYMBOL_GPL(tracepoint_probe_register_prio_may_exist);
 
@@ -466,15 +705,12 @@ int tracepoint_probe_register_prio(struct tracepoint *tp, void *probe,
 				   void *data, int prio)
 {
 	struct tracepoint_func tp_func;
-	int ret;
 
-	mutex_lock(&tracepoints_mutex);
+	guard(tracepoints_batch_lock)();
 	tp_func.func = probe;
 	tp_func.data = data;
 	tp_func.prio = prio;
-	ret = tracepoint_add_func(tp, &tp_func, prio, true);
-	mutex_unlock(&tracepoints_mutex);
-	return ret;
+	return tracepoint_add_func(tp, &tp_func, prio, true);
 }
 EXPORT_SYMBOL_GPL(tracepoint_probe_register_prio);
 
@@ -507,14 +743,11 @@ EXPORT_SYMBOL_GPL(tracepoint_probe_register);
 int tracepoint_probe_unregister(struct tracepoint *tp, void *probe, void *data)
 {
 	struct tracepoint_func tp_func;
-	int ret;
 
-	mutex_lock(&tracepoints_mutex);
+	guard(tracepoints_batch_lock)();
 	tp_func.func = probe;
 	tp_func.data = data;
-	ret = tracepoint_remove_func(tp, &tp_func);
-	mutex_unlock(&tracepoints_mutex);
-	return ret;
+	return tracepoint_remove_func(tp, &tp_func);
 }
 EXPORT_SYMBOL_GPL(tracepoint_probe_unregister);
 

-- 
2.56.1


