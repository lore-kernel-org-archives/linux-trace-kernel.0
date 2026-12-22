Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907206;
	b=DdyOQy0gERYDK+P6wxnluJUR46Qj16F6XN527Dje+58Z4zK1sGRW8q6EioQIsE4AYm3w
	 KUGFMeQR3jEeBTJqfqOOWue41YomdMpSWc38A4dbLa0wF83fiHJ9cH6sdHfcLxhn2APoZ
	 z5jEt2xUivB3ibPUax2iAwgZwMI69/z+abbmITCcN98kK34GqAqDXzm640KRs6K8ISpKw
	 FRYq9FBU60QwyBDM7mokD2EBN2u1+T+dMB5FuS0j2jBb+wOKEHhcO9FROGZMIAjtiV0rM
	 5+23XlBvKADF6QQd7md76FmbT4PfU+YQA0sQ0YwK/hcgwmuZArVVigkMUAWKFnxowZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907206;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=RXGSbrAQwaLpbxk9amYJXzrDL5Kq7Wf67mifp0HpQrE=;
	b=0odNmOEUsNZw1E7dr0eBr36OxVWg4TrqfwvJNFAnt1j0w4xncCltj/DRZsPMTwn+dDHM
	 OhCKTCxEq+2RPNNqgyXjiC8cRUlBdtsd0w5cPCOb+GvobLe1KvtokF6VJ+r7nIGSzRTqG
	 Zd+iK4+Z/qZdoAC27xJPMBBC4Btcpj7bpiGJ5TzNdc6axvFqfS0pxV/nJiIB8lgXwIeum
	 mYgdpqY+o5ZWUCc2mjfUlYSvIFnq98a7ool2p3sEvmrN42udAmtoJX8Soa45q3Qszw/eI
	 EIsQfvYjnJ62VN899xkU3CWTzgQOxWHcOcWglCfTh+Z+ureKtH5gjXeBtA7T7KV4svA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=bmq5muut;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CB0606A31A;
	Tue, 22 Dec 2026 02:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=bmq5muut
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797907162;
	bh=RXGSbrAQwaLpbxk9amYJXzrDL5Kq7Wf67mifp0HpQrE=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=bmq5muutdOXRPiKkj1OPRTTpJJVyATGpfnTqNbNgTFZzE4uWPABoDBiHxK09gMbWl
	 cRTx12OyF8DQKPbSg1VDAd/ib/O2JQYTZ6AYYw29KiG0LmWptisPgBGfgUldQQrqso
	 SCjvayY/WRrF4paERNu2ZPpD/EHtGPfegyS2crig=
X-QQ-mid: zesmtpsz4t1797907136t0fb10805
X-QQ-Originating-IP: m9ADYrHWKeVw8DLWmJZ1OM7zJ3JbB53cNmr1/79EP6Q=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 10:38:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 5239757147091568876
EX-QQ-RecipientCnt: 9
From: Wentao Guan <guanwentao@uniontech.com>
To: guanwentao@uniontech.com
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	mhiramat@kernel.org,
	naveen@kernel.org,
	peterz@infradead.org,
	stable@vger.kernel.org,
	tglx@kernel.org,
	zhanjun@uniontech.com
Subject: [PATCH v2] kprobes: Preserve active probe state during task cleanup
Date: Tue, 22 Dec 2026 10:38:39 +0800
Message-ID: <81BA6D33A2450B58+20261222023839.105074-1-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
References: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: M9ATNeoOM1wWDdwJ6/E70ueTSZIJyUV468Tu8yffgLnbdu2ASFw+ssLZ
	hjMDybLrzwkgeaICjWfvtTDkAaKUfWwFJefAh7qHIuEMfqvThNwR1K7d/D7Stljv4+uAfRi
	PmtQ/fgRwC1idvI/NN3XCeyiV6nChQfocvX1+03AcPcScvKAvOqUu+CiE7pNIEpyO2XXUxw
	SHPj1/SKqhaM6g89BRTzODT9bJdN6cfhGRs2Ijp5Kh30QKV/3S1s/MQU5x/efqgoxV8aW1c
	Bp29noLi4W096OxScjJlxepo0E9kVqEFQr3mZY+JW9YzVoyzGRwNXbob2Dgs956bQqVdLHl
	5YAzZ7AWdflMEXDjaCaUWqGr4IRZkberN+FW1gskwTC9Rd7Lw5B97mbxyIuQ3/vPqiLPi1I
	oxOqPk8OKAuuXDQMS2S1HOWR7xqlROpNy48cjcy/+Joo5neYQIGFCJsq3rRcYGgXzFUOpPl
	U62g8YQoW3Z4XNfZOo8inG4RX11wp+srSrqSJGPSNbXhRg0G88cT6cDBM81X6Bpg7JLbmvh
	y/dVehhYyPs0f7K8AOztuLB94ZyNhldk+FmdeKPAmp0AAE/5NV+OHmJ7Al8U/PCQChrpNWT
	9tFIJUzPT3XF5uNHWvSRfVVC3XZg1Phh+EidWd9oxbTn/y27BUKn96oPCkxa9dfGjI3Jv8h
	GApCHdG3QwL/rQQVDIc/i2duKc1YEJvv0uorM8smv5bS1FpatoKWi8OHD1+0HEwlhqKsHzw
	D0WtR4voDwFv7Br9rzz2Pyo0DcS3EkxCqFX1VSRGmLGWPgXzKDt3c8lGqIozVSnTxZgwiFA
	3gg48gLgpNBudODQzAUUnJ7MbeZpZHVSMoIb69r6GiEixj0m9+mJKwHqTPZAHWu73vGJLtg
	6cfKLLmROd6rlA7QsjleeNsdA5BgaLgIjs+OqdPeIaWORu6cI4dW0Ayiqmw/AJL0SBj1fvm
	LFO1pivfzFu2yqMlgtG+2GwXkgoErryOtCR7PYqkcYQgX+e/ZKzb+KuiJwr8H6LLhN4XiU+
	mZcUPwhnv+g97O8Ih4ZRmYrqpe8WgIHoSBQ1ERi0z6Tu+htXu+cM5RRHP+IEpvLH0o03WZC
	Q7CDeYuhux7X4HbwN/M+P0=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

With CONFIG_KRETPROBE_ON_RETHOOK disabled, kprobe_flush_task() can run
from delayed_put_task_struct() in an RCU callback.  A probe handler which
enables bottom halves can thus let task cleanup interrupt an active probe.

kprobe_busy_begin() replaces current_kprobe with kprobe_busy and changes
kprobe_status, and kprobe_busy_end() clears current_kprobe.  Destroying
the interrupted state can prevent the probe from finishing correctly.
On arm64, the single-step completion breakpoint loses its context and
falls into DBG_HOOK_ERROR, resulting in:

  Unexpected kernel BRK exception at EL1
  Internal error: BRK handler: 00000000f2000006

The relevant call chain is:

  _raw_spin_unlock_bh
    do_softirq
      rcu_core_si
        delayed_put_task_struct
          kprobe_flush_task
            kprobe_busy_begin

An active probe already provides recursion protection, so the temporary
kprobe_busy guard is only needed when kprobe_running() returns NULL.
Call kprobe_busy_begin()/end() only in that case and preserve the active
probe state without manually restoring the helpers' internal state.
Recycle the task's kretprobe instances on both paths.

Tested on arm64 KVM using minimal out-of-tree kprobe, kretprobe, and
shared-fprobe reproducers which enable bottom halves in handlers while
short-lived tasks generate task cleanup RCU callbacks.  The kprobe and
kretprobe tests each run for 60 seconds with over 1.5 million handler
hits and no BRK errors.  The shared-fprobe test completes with zero
illegal nested handler calls while the inner probe continues to reject
recursive calls, confirming that the kprobe_busy guard stays intact.

Fixes: 670721c7bd2a ("sched: Move kprobes cleanup out of finish_task_switch()")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

v2: Skip kprobe_busy_begin()/end() when a probe is already active, rather
than saving and restoring current_kprobe and kprobe_status manually.

v1:
Link: https://lore.kernel.org/all/19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com/

 kernel/kprobes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index e5867faeac6f3..960927b1974b6 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2409,13 +2409,16 @@ NOKPROBE_SYMBOL(recycle_rp_inst);
 void kprobe_flush_task(struct task_struct *tk)
 {
 	struct kretprobe_instance *ri;
+	bool need_busy;
 	struct llist_node *node;
 
 	/* Early boot, not yet initialized. */
 	if (unlikely(!kprobes_initialized))
 		return;
 
-	kprobe_busy_begin();
+	need_busy = !kprobe_running();
+	if (need_busy)
+		kprobe_busy_begin();
 
 	node = __llist_del_all(&tk->kretprobe_instances);
 	while (node) {
@@ -2425,7 +2428,8 @@ void kprobe_flush_task(struct task_struct *tk)
 		recycle_rp_inst(ri);
 	}
 
-	kprobe_busy_end();
+	if (need_busy)
+		kprobe_busy_end();
 }
 NOKPROBE_SYMBOL(kprobe_flush_task);
 
-- 
2.47.3

