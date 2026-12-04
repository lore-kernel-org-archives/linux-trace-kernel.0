Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398510;
	b=TGQx65Yy7DygHd9T0wepyW147eQtAVqNJ/B+wXK0o5wPxx8sWN1eOr95uvI+J4eY+C/+
	 gRvoZasl8Naz2GM0T86t2NVIIcN789xNonMc5J7vKzg7mVreybZW7v4nEHIPA4seTBGHh
	 swiKs0gQGf0QqovkHOBXiccJ3m9tD+HlkfDKA1P1S3bKbajG7MFjxrSdvnky74vA9h7BQ
	 AJkCaZGKSC5PGareh53D2IMIqwx8mExEHMigdPbappFlvesbGTGL+063Y1r9wJntzqJSG
	 tLXT5ZbtpX6zL9guyx1kqkSeeKvi3k/NJ8LFu8I8cK/RTInLGg5T7E7eD/WxHSWJLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
	b=F0+l0i/ijlHbPxpVPKwSxjGLvfHN2dk0dPQ/zh45psekDgkAZ55gKsdORAHX4D8dJOQY
	 MtCCApHp3GUknSiyVCog0oMzUYgkbI1TgwelL2hpjtSAiHKyUPvVWRTmtLmbP1sWZ8LVb
	 AbH2fAn2+YADu3NcKNyO0HTyQM7iolShBlJq/ZN5CXOr0pskYKlkH8K5hG6Mwm+h6hOUS
	 RQus/PuxnqmazMnaTgy/v/zJw1V17R1898ckqDTiPKSoyCrifuTtmnX29/KY3x9GCEy9j
	 HuBHde324p++FWsOZpimJ6RUJov0XAOBF3mUSa9bJ5UfsjiQl85bMrqRC2WdsleBtKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxzbjP2Y;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F555606A686
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F555606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxzbjP2Y
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso408404f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398509; x=1797003309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
        b=bxzbjP2Y+WL+Gn5OJKAfrQoCNRIdNnz/zDV+dW3obdXHJPIauqWianULobY1vWXowl
         Rb06MQQPfl2KOUv78WzHNZ6VQj/azpmk0l2FpnVxGQvFEs5tdQ3l4C5wSwzSwBszRw/n
         CBQ/v8FyyDesq49dZ0FDRlYRBrT59L+hUnOyOXN5VBIf+L8ncndAzfEtQxVwPA8F2w9Z
         bqV4xHbBM0eMf2DFZbBO+pqYxnsxaPT2iJL7DD031NcqkT78lU8D9EtFywaIr8jA4S2w
         9wMdu52mR3TtSObsyBOW18dK1TOOYp9g51JhgFB2onaPTxTbl0y1UKExFc9m7Qyp2LWz
         hvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398509; x=1797003309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
        b=ldhuIWdmky/VuFkxxLmkVT8zBvbabHVxT3aNHxXKC6p8zu2sjx4T9Kjobgq0IMyFv6
         tQ1mYcz1EZNUEcI4GY3lidm0fQ0sA873V0cByWQgA0TQ3g1hbyaoJs0X27v/2vnORvjs
         JQBr2FbWSj0XA8JjjVmF5DkNnrWsRHmAv+gTVLJ8xbCb6IzkULIqDDygs6dyNGkKqHnJ
         rB4vw2PHUkO/+ZVSvuLdBlKKFBp9O2KXVdYOit4zU+Jh1mKjjBALYGdstKquRIVubAFY
         6vq6moWmQ7pxrtzc7Hiz+mMkBmuZ/qM3AchQueJ9wExXDwkMIUb8gzBd+z+jr8zP5JT2
         UOWg==
X-Forwarded-Encrypted: i=1; AL+hErG4nzIjRh/SATOAP30ITAi5/jopB1eKBHG/84wOB7IQzCO6jiIV3MbJ5YtnCT3c6nbIYvTQzS+Hms+YmTqB5IjaWc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6sRXNjj5snM274QMs0y0dBTzPMCSDEbqwO9zBd4xVLVfXHLEu
	OKEPApjg/25x7WmepGshmc9IzXtN6vwFdfbOW1wmf6fkS8HqYKSAbokb
X-Gm-Gg: AZFdTZeoIpla/PxiViwT5QjOB32PZJaRliUsDL8ZrxSTUAoLlyuYzWwpFsHJGaxcl/F
	X2NiU9vPpTfITZZTOhgMDm7IKg8zL95Br9liz3QREUCPUCwh9jN4iyvnNk5QRYTRO11AGhDsSX1
	tIQmi0HU/wZAx5IBPpSk/+Oni2fKOnkpqE6gCIRvdxwa113Jv6hqdLhD3Dh0fbUKDCvkKi9av7N
	QOG2DdAykDWOmdj3xYqOugbr4GfhgYCmWgzCZj9L2L0CnU9pdBCbBj/plEvoejcc4GHE+JSb4l7
	n/Rpv0SN33HkUCf6sMvB7sQCdZeMJFQ/muf+8gTgoy2POdJtD9KuKXe3HqLeZowxYjDwfXj54DJ
	sdTmmrBifq+223JOi97msEvSZ2elFJBg5qjSj+1hZG/ZAhS+PY760YDvv9ODLJQ9UwK3jkadftR
	t/gafwQXhU6mnx/VNCcoxxlzsR/nT41ykT7ezqeXmzst51PZfqC4903Zq+0EcVA09la/44YwLXS
	Ry7FWTcICCOoWo/vGNG2lBOvrpeQ4Hubi6EHaUU60zpFPuI/jIAxX+PhNgGwg7zlWTYrQE42jpw
	6GJbY2qOJXGx2RCzGXPhrKDJO1JZPFdtSAIsfNfy9cfxtgFlnpgMf8TA4q0sVh7Ly1tTwAVzDlL
	2
X-Received: by 2002:adf:e014:0:20b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4d1e8dbcf78mr3675369f8f.20.1796398508661;
        Fri, 04 Dec 2026 07:35:08 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm5874897f8f.39.2026.12.04.07.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:08 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] tracepoint: Drop static call switching for faultable tracepoints
Date: Fri,  4 Dec 2026 16:34:51 +0100
Message-ID: <20261204153452.17096-3-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204153452.17096-1-parri.andrea@gmail.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com>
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

The static call of a faultable tracepoint now always targets
__traceiter_*().  When its number of probes changes between zero, one
and two, tracepoint_update_call() still sets it to the iterator again,
which rewrites the trampoline on architectures with out-of-line static
calls, such as arm64 with CONFIG_CFI.

Before switching a static call to a single probe, tp_rcu_cond_sync()
waits for the RCU and tracepoint_srcu grace periods snapshotted by
tp_rcu_get_state(), under tracepoints_mutex.  Faultable tracepoints no
longer make that switch, so they need neither the snapshots nor the
waits.

Return early from tracepoint_update_call(), tp_rcu_get_state() and
tp_rcu_cond_sync() for faultable tracepoints.  The snapshots are
shared by all tracepoints, but each tracepoint that switches its static
call waits for them itself, so the other tracepoints are still
covered.  They also no longer wait for snapshots taken for sys_enter
or sys_exit.

Readers are unaffected: faultable tracepoints keep calling
__traceiter_*(), and the other tracepoints keep their static call
updates and grace periods.

The patch and the changelog were written with the help of an LLM.

Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
 kernel/tracepoint.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index 11401df67e7b2..ce2d0403b92cf 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -44,20 +44,26 @@ EXPORT_SYMBOL_GPL(tracepoint_srcu);
 /* Protected by tracepoints_mutex */
 static struct tp_transition_snapshot tp_transition_snapshot[_NR_TP_TRANSITION_SYNC];
 
-static void tp_rcu_get_state(enum tp_transition_sync sync)
+static void tp_rcu_get_state(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints never switch their static call. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	/* Keep the latest get_state snapshot. */
 	snapshot->rcu = get_state_synchronize_rcu();
 	snapshot->srcu_gp = start_poll_synchronize_srcu(&tracepoint_srcu);
 	snapshot->ongoing = true;
 }
 
-static void tp_rcu_cond_sync(enum tp_transition_sync sync)
+static void tp_rcu_cond_sync(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints never switch their static call. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	if (!snapshot->ongoing)
 		return;
 	cond_synchronize_rcu(snapshot->rcu);
@@ -277,12 +283,13 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
 		return;
 	/*
 	 * Faultable tracepoint readers can be preempted between loading
-	 * funcs[0].data and the static call, and tp_rcu_cond_sync() does not
-	 * wait for them. Keep the iterator, which loads each probe together
-	 * with its data.
+	 * funcs[0].data and the static call, and the grace periods waited for
+	 * by tp_rcu_cond_sync() do not cover them. Their static call stays on
+	 * the iterator, which loads each probe together with its data.
 	 */
-	if (nr_func_state(tp_funcs) == TP_FUNC_1 &&
-	    !tracepoint_is_faultable(tp))
+	if (tracepoint_is_faultable(tp))
+		return;
+	if (nr_func_state(tp_funcs) == TP_FUNC_1)
 		func = tp_funcs[0].func;
 	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
 }
@@ -325,7 +332,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_1_0_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		/* Both iterator and static call handle NULL tp->funcs */
@@ -348,7 +355,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>1) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
@@ -394,7 +401,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_get_state(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_get_state(tp, TP_TRANSITION_SYNC_1_0_1);
 		break;
 	case TP_FUNC_1:		/* 2->1 */
 		rcu_assign_pointer(tp->funcs, tp_funcs);
@@ -406,8 +413,8 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * from calling the new function.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_N_2_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		break;
@@ -420,7 +427,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>2) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
-- 
2.53.0

