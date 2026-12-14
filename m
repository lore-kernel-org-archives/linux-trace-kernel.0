Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265887;
	b=rFi4etr2BdEGoA5G6JyHgJDQA9/QhzUcnrdNY3KAYmRjqdSMcB69vMM33CCXjkyz4bFD
	 ljOEawjct6T0X+0fANBgPd8mcOJgIAhK0+pfNla0Z+UZZWT/tXpZbzdrAA9KlYNeivI7a
	 1jvR7zpG1PRB1wrHJVV5vNEU7K4/0sQd+iqrJCUtZCBbjtbn1p8v1/HA+R9AVhM7q1Gae
	 b9etXfB5mywN1lmJINklBS6TxI27HhVdejArIVTgTFN6a1hRo2h7BZPXvEuG3NhVlrbUU
	 YTLBHAcBHFKDLUpZyZlmIcvOOFvnyiVOCbtl6ryMICFVj2AtWGewNYbTXzisNFYRqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sEh0W1QU4eyFT/I5I24PXK0MKaugH0FVit3IHpJDE0M=;
	b=s32gubLeEqw9brZlMcgl4cb4AzDq0J0qcobHkLOpcqxH9oSlTrlBco03VX3l6QV4C6HN
	 UXUXL7YxNsRP0FoCNpgb8rfIjU+XKHYRU/xkUBjeBR7j6EarTNlWUKna7Tb0oWJ9eiHvb
	 Wlt9Gh7XwayZ4wByrTT4vTWbQ1u6nliPM95xuoETjd0dzXubR/+tQHWPkY92R7eubf7Rw
	 RCgt8XRnYGkskG2UoTZhIsqQSLqcQrWETR+lcjhTTBDzgkldV+85rNaomswnNR8VwM3ZZ
	 D6VaHuaJn5voYS/j8K5GBIqJg3Po43Z4uA8edLv5WfQ2gQLetZ7vFu0A3L98MahSLkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fNhm+pp5;
	arc=none smtp.remote-ip=95.215.58.56
Received: from mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692E0606A327
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fNhm+pp5
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Mv4RHYrbrRw9JtAtqYvMAxijfs/elF2Fb0XoZ0NkfuE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265884; v=1; x=1797870684;
 b=fNhm+pp5IL2udGy02YEjd+JaO6OQvKXcYrKpQtOAaMtGXJAA4jDbBfFAopcw2ndCAzmcu3Gv
 BA/xgO3uKdzzdAligwjN6N1rTZRF5+QzmHqlssFDQIuMV7v96iDEg3K9KpFl++din1as3mz7bLq
 jBLS+9A7xdRutg+uihces3bU=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 0c3b5d4b8b3d9f29;
	Mon, 14 Dec 2026 16:31:24 +0000
X-Mizu-Trace-ID: 0c3b5d4b8b3d9f29
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 06/15] rv: Add KUnit tests for the storage free path
Date: Tue, 15 Dec 2026 00:30:02 +0800
Message-Id: <c6b197fd83a15ea83a521639066515d14c12b479.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

A per-object HA monitor whose timer is armed through a pointer resolved
before da_destroy_storage() outlives the storage unless the free path
disarms it.

rv_test_rvtest_arm_after_destroy() arms after the destroy, as a
handler that raced the unlink would; a missing disarm only shows on
debug kernels.

rv_test_rvtest_stale_after_reset() arms after a reset, then destroys
the storage under an RCU read section and asserts the timer is no
longer active.  It fails with the hooks keyed on da_monitoring().

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 kernel/trace/rv/rv_ha_kunit.c | 119 +++++++++++++++++++++++++++++++++-
 1 file changed, 117 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/rv/rv_ha_kunit.c b/kernel/trace/rv/rv_ha_kunit.c
index a7f9f36206ff..31e98562a2cb 100644
--- a/kernel/trace/rv/rv_ha_kunit.c
+++ b/kernel/trace/rv/rv_ha_kunit.c
@@ -3,10 +3,14 @@
  * KUnit tests for RV hybrid automata (HA) framework
  */
 #include <kunit/test.h>
+#include <linux/atomic.h>
+#include <linux/delay.h>
 #include <linux/rv.h>
 
 #include <rv_trace.h>
 
+static atomic_t rvtest_expired;
+
 /* rvtest: a minimal per-object HA monitor driven directly by the tests. */
 #define MONITOR_NAME rvtest
 #define RV_MON_TYPE RV_MON_PER_OBJ
@@ -17,7 +21,7 @@ typedef void *monitor_target;
 #define trace_rv_retries_error(...)	do { } while (0)
 #define trace_event_rvtest(...)		do { } while (0)
 #define trace_error_rvtest(...)		do { } while (0)
-#define trace_error_env_rvtest(...)	do { } while (0)
+#define trace_error_env_rvtest(...)	atomic_inc(&rvtest_expired)
 
 enum states_rvtest {
 	idle_rvtest,
@@ -63,7 +67,8 @@ static const struct automaton_rvtest automaton_rvtest = {
 
 #include <rv/ha_monitor.h>
 
-#define RVTEST_BUDGET_NS (300ULL * NSEC_PER_MSEC)
+#define RVTEST_BUDGET_MS 300ULL
+#define RVTEST_BUDGET_NS (RVTEST_BUDGET_MS * NSEC_PER_MSEC)
 
 static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_rvtest env,
 		      u64 time_ns)
@@ -132,8 +137,118 @@ static void rv_test_rvtest_underflow(struct kunit *test)
 				       ktime_get() + NSEC_PER_SEC));
 }
 
+static void rv_test_rvtest_arm_after_destroy(struct kunit *test)
+{
+	const int id = 4242;
+	struct da_monitor *stale;
+
+	atomic_set(&rvtest_expired, 0);
+	da_monitor_init();
+	rv_this.enabled = 1;
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, rvtest_kunit_teardown, NULL));
+
+	da_handle_start_run_event(id, NULL, start_rvtest);
+
+	scoped_guard(rcu) {
+		stale = da_get_monitor(id, NULL);
+		KUNIT_ASSERT_NOT_NULL(test, stale);
+
+		da_destroy_storage(id);
+		ha_start_timer_ns(to_ha_monitor(stale), clk_rvtest,
+				  RVTEST_BUDGET_NS, ha_get_ns());
+	}
+
+	rcu_barrier();
+
+	/* Wait for potential delayed expiry; expect no errors reported. */
+	msleep(2 * RVTEST_BUDGET_MS);
+	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 0);
+}
+
+static void rv_test_rvtest_stale_after_reset(struct kunit *test)
+{
+	const int id = 4242;
+	struct ha_monitor *ha_mon;
+	struct da_monitor *da_mon;
+
+	atomic_set(&rvtest_expired, 0);
+	da_monitor_init();
+	rv_this.enabled = 1;
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, rvtest_kunit_teardown, NULL));
+
+	da_handle_start_run_event(id, NULL, start_rvtest);
+
+	scoped_guard(rcu)
+		da_mon = da_get_monitor(id, NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_mon);
+	ha_mon = to_ha_monitor(da_mon);
+
+	/*
+	 * A reset clears monitoring; a handler that passed the check just
+	 * before it can still arm the timer afterwards.  Reproduce that
+	 * state and tear the storage down.
+	 */
+	da_monitor_reset(da_mon);
+	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
+	KUNIT_ASSERT_TRUE(test, hrtimer_active(&ha_mon->hrtimer));
+
+	/* The RCU section keeps the storage alive while it is inspected. */
+	scoped_guard(rcu) {
+		da_destroy_storage(id);
+		KUNIT_EXPECT_FALSE(test, hrtimer_active(&ha_mon->hrtimer));
+		ha_cancel_timer_sync(ha_mon);
+	}
+
+	rcu_barrier();
+
+	/* Wait for potential delayed expiry; expect no errors reported. */
+	msleep(2 * RVTEST_BUDGET_MS);
+	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 0);
+}
+
+static void rv_test_rvtest_stale_timer(struct kunit *test)
+{
+	const int id = 4242;
+	struct ha_monitor *ha_mon;
+	struct da_monitor *da_mon;
+
+	atomic_set(&rvtest_expired, 0);
+	da_monitor_init();
+	rv_this.enabled = 1;
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, rvtest_kunit_teardown, NULL));
+
+	da_handle_start_run_event(id, NULL, start_rvtest);
+
+	scoped_guard(rcu)
+		da_mon = da_get_monitor(id, NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_mon);
+	ha_mon = to_ha_monitor(da_mon);
+
+	/*
+	 * Arm a timer, then reset the clock anchor as a new session would.
+	 * The timer fires inside the new session where no invariant is
+	 * violated yet; it must not report.
+	 */
+	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
+	msleep(RVTEST_BUDGET_MS / 6);
+	ha_reset_clk_ns(ha_mon, clk_rvtest, ha_get_ns());
+	msleep(RVTEST_BUDGET_MS);
+	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 0);
+
+	/* A timer armed for the current anchor must still expire. */
+	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
+	msleep(2 * RVTEST_BUDGET_MS);
+	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 1);
+}
+
 static struct kunit_case rv_ha_kunit_cases[] = {
 	KUNIT_CASE(rv_test_rvtest_underflow),
+	KUNIT_CASE(rv_test_rvtest_arm_after_destroy),
+	KUNIT_CASE(rv_test_rvtest_stale_after_reset),
+	KUNIT_CASE(rv_test_rvtest_stale_timer),
 	{}
 };
 
-- 
2.25.1

