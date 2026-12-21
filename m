Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877140;
	b=mT2+kLEXvr8ke7AKXewEXzFgvxhOChwXPx4l7to8bsFUeButSC2onVZg2crsS3/SUPdr
	 qWqUsDiwb2Hl+Qa9bCymKJZWPsCpgCyqR0iIPWWO0Z0dYEUhCNdCyCSx8ihYLAcHgTv6F
	 Ow/GWZ47k02Gnbh9jlMnHHvjQezqW5D0kQpzIzrlxJm+OhN6b/VBhYwPz2ttXhY/uEdob
	 zajLOXNffyE4An3MB84oiBf1AbajH8pcDhJVh11iBBNsDGCKvryGnZ4iZEtVAMaWh+Uzq
	 dWbBVvsZ4/jjZIznr4BkjqezfI8QZnnSWyEvyrOhc5jeTjnk0+oGNH0btZvm5znIC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877140;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=sLpNo2pINvVR35pjwvYW2o4nIvZN63DrF8R7k/53txc=;
	b=zqoxCnUup6yhOQaNV1+SNKDo0kxutKX0MYsOHOz95IMtBbYaQ5/l7ZgWeNgndhA/iqP3
	 CtQOQXm8uWyqqLxvk0QiEd+QYCjStYWwKeHJSJSYdPzFzLS2IB8Fsfi6Uix03UilKDUYE
	 nxmKmKKWZN6dYyaK7vCcv1Y7pLpOJiMUMlFXmvDaPjGqQBD+G+be7KdF5KJFExlMh2YSK
	 WLS+iDEVNxQvgx/tbyOjY/mNuYDAbamBYON0zxZUmpVd63UxvUvp7uvuhC6j2qYzgmr3h
	 kWX/OkJjP5dOfSFQoyo5HYBINUhDrCzZBVC3+6ZsbdIsemjSXbT9nnzf7L2q3oH/acg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HYCGYgms;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D1A606F39F;
	Mon, 21 Dec 2026 18:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D1A606F39F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HYCGYgms
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797877091;
	bh=sLpNo2pINvVR35pjwvYW2o4nIvZN63DrF8R7k/53txc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=HYCGYgmsbewSIhTWSVuU1Gov3I+dh2VS/Yg2XAmc2u2buU6zjhsjphgK4uYIZdNoX
	 hIzZrEmubQ7EAc8wkgfPc02nOyrFwM1ZBJXZf9DbqvDzjyBE4uEDAMyvdscKzygyQ/
	 0e1JMuFJiPbf+ie25W8svSe3zNiEc766eOH8YsQ4=
X-QQ-mid: esmtpsz21t1797877065ta47c4b2c
X-QQ-Originating-IP: 5stE9zvly0qguQTnPf7+e4Iv5Czv3O3k17Bu0wNEkgo=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 02:17:28 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 10820216234485640409
EX-QQ-RecipientCnt: 9
From: Wentao Guan <guanwentao@uniontech.com>
To: tglx@kernel.org
Cc: peterz@infradead.org,
	naveen@kernel.org,
	mhiramat@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhanjun@uniontech.com,
	Wentao Guan <guanwentao@uniontech.com>,
	stable@vger.kernel.org
Subject: [PATCH] kprobes: Preserve active probe state during task cleanup
Date: Tue, 22 Dec 2026 02:16:49 +0800
Message-ID: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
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
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: M7X7yVfbYH5WgcazE8jXWy1I4l4HodBp3AqxnWRZWjP2+IFr49B97+57
	KMxO/HFZ4fx/+sW02eOMBZBj4RhmEdLmketDjKKTt4ok2AvJk+1rM4A+kki9HA3U+gDNvP6
	ycr90TTcoNrw5PKn0PRhPGgZ6V8I+0df2lx1p5jZDQeBiP80ezSgWL9MBXUG46SJK8dutY2
	e9UX/at6kNRBirgcYEOwf4h258jQJ8jaX+4z7nnetCVYrWGCkt0bs/QpLpkFCDdTmvvFrtf
	5YN6ti/ArcrT/71Mctr+f0rGR3VOZhX7NhMBvueq5SjJX8BCGaU75p9tCfz4q4BiuqtRjFv
	qo7HgiMGwNzbxCEHx6XfTPUOjmKnIyTpn81TTe6UzMy/f7fytFWYCfmVe2tPLP1ez0mUrE6
	TIigWN8Fl6ndX03A9e0Eia0Pl2wE7wSqTNq/TnerWeCGQWWAk9tLluoAt2LCLBmypwcsgjs
	CSrwsPypmtusbRZ7LiILSkTPQrgUzkW1eedlqHxW212/hxNU5hSj5xcbSWlVyoKSBighzXv
	YFL9GzW0VK8H+5ng1fK9SPfE/NDqW3iB6Tnz3BCA39DcVa43L9mOSIp6tLAeoBF5lWtHZSx
	sChy1ooLkUUZ4H8OgrxVHq2KW4fMcN6vskqqCJ7ZvKMIhA9u+Kvepy0gyVhIPy53SseTkf7
	TEJnmR/QEjHkQAWej1tokfkQrWga53WT5jri9tusfFkZk0Z6SVk7JcHYz+xD8Zvbn1ykIEI
	vw9fEtXKIBHqF0OPrQ/LSOGeisnPqPNxds9m4OPXsMGqLdnmbv4QirOEo1ZgKkhER1ATBCT
	aobW2HOhk5rBf/r7exhAgC2liKq2+oXKtN8QiXYV+0Ge/dfSV6AuuwdSvETiMRB16NDOEF+
	8aCXYak1otGP2oIA/4Xn4BAlp0JKX9cn0MRLQ+UKsnJa3nHj278rNS4bZdIRg62ub6R873G
	AHLpMJk8A+jMVN/TBHijRuBGiW4v5g8+HeinVzvAIJCQ2slX3k+mJ9fyZwLoZVuMbYhlkfL
	roy3GSMOESBCVQe6ts9BEC49JenLgiudMBQav7zMwbiL024ekc
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

With CONFIG_KRETPROBE_ON_RETHOOK disabled, kprobe_flush_task() can run
from delayed_put_task_struct() in an RCU callback.  A probe handler which
enables bottom halves can thus let task cleanup interrupt an active probe.

kprobe_busy_begin() replaces current_kprobe with kprobe_busy and changes
kprobe_status, and kprobe_busy_end() clears current_kprobe.  Without saving
the interrupted state, the probe can no longer finish correctly.  On arm64,
the single-step completion breakpoint loses its context and falls into
DBG_HOOK_ERROR, resulting in:

  Unexpected kernel BRK exception at EL1
  Internal error: BRK handler: 00000000f2000006

The relevant call chain is:

  _raw_spin_unlock_bh
    do_softirq
      rcu_core_si
        delayed_put_task_struct
          kprobe_flush_task
            kprobe_busy_begin

Save current_kprobe and kprobe_status before switching to kprobe_busy.
After recycling the task's instances, restore them before preempt_enable(),
matching the preemption disable in kprobe_busy_begin().

Tested on arm64 with the out-of-tree vfs_monitor kretprobes.  An unpatched
kernel repeatedly produces the BRK error during UnixBench shell8.  With
this change, three consecutive complete 60-second runs pass, with no
unexpected kernel BRK exception and no rejected single-step completion.

Fixes: 670721c7bd2a ("sched: Move kprobes cleanup out of finish_task_switch()")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 kernel/kprobes.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index e5867faeac6f3..291d2cdc324f8 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2408,13 +2408,21 @@ NOKPROBE_SYMBOL(recycle_rp_inst);
  */
 void kprobe_flush_task(struct task_struct *tk)
 {
+	struct kprobe_ctlblk *kcb;
 	struct kretprobe_instance *ri;
+	struct kprobe *saved_kp;
 	struct llist_node *node;
+	unsigned int saved_status;
 
 	/* Early boot, not yet initialized. */
 	if (unlikely(!kprobes_initialized))
 		return;
 
+	/* RCU callbacks can interrupt an active probe. */
+	saved_kp = kprobe_running();
+	kcb = get_kprobe_ctlblk();
+	saved_status = kcb->kprobe_status;
+
 	kprobe_busy_begin();
 
 	node = __llist_del_all(&tk->kretprobe_instances);
@@ -2425,7 +2433,9 @@ void kprobe_flush_task(struct task_struct *tk)
 		recycle_rp_inst(ri);
 	}
 
-	kprobe_busy_end();
+	__this_cpu_write(current_kprobe, saved_kp);
+	kcb->kprobe_status = saved_status;
+	preempt_enable();
 }
 NOKPROBE_SYMBOL(kprobe_flush_task);
 
-- 
2.47.3

