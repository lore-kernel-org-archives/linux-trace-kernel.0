Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.90.104.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950572;
	b=Gjrc+vwSoUXgHsBq+d+kps4dAVyXxasxJNIgycfI7k/hSN1G9WcCeQ0U/2J7DPVXDJ2/
	 M1V89mv76Mwt+z+w00xDyXOvqbxPNMtnP7LUw373ZvcqLhEKh+crP8uCUrkA2d3WjjlVA
	 jk/qaT3ujc3KMZHjYk6e/zKOoBL3Leu6CMb8i6YB4VVWDg4Im+x1HAykvrEmLVebIeVt0
	 a0Q4v2tdzYx+F2VolUfiyMJKUWBnAanxIhLiXLMzehD6xevYAHzMKclJHS/rdCEWoij7Y
	 8OI7iX4XrT+ufnbOCf0xZFSTQSvaJqhtRaa/hcbpD+8BeHK9dARxl5NjfHuVcfoByng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Pk46cj7nVppPyv1SdgYuZqus5oI9EjsT7BSpkL/ALFw=;
	b=0v7juD5Jd/3B3vQfrIt7ioeQ505RtuUdAwt52PSkrNB+H1BqF5qCiQfj49EfTSft0dU2
	 p8/cFau+ba5Krg8jXqyPyq0bL5qQ8Ftng94lmXG2rHPfRF3VD67BvPNnLVi7DmG3JXmCn
	 6zWKk46RD732p+l3ITJGp/PJYT2YlcDvvt9Z8MbV2DfFYhjSxDBv3X2/gmoLqoqQt2hFk
	 zXANksfrHzUkJawY34GHW+tbvc2Yxteo/Ukjd7lApHbFqD6KogpXeaZvNC+gDhTFl4J0c
	 CTo4JDSzl9Z9x5aVqKNrldgr8NCkAQ0ql157zH/Kv32KzUT5sPBysX8g4u/QNegvknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=23.90.104.144
Received: from esa1.hc555-34.eu.iphmx.com (esa1.hc555-34.eu.iphmx.com [23.90.104.144])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0530606A323;
	Sun, 29 Nov 2026 11:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0530606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1795950572; x=1827486572;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=hBFiaxNAO8+/OHuQPaW+LpZx9mtSCVvvtreXstWnX98=;
  b=gYVm4f7SsqgkqJcZ3F48M4+gh+OlThbyXiV2Q6KVMeGH9ZhLtyaZ0zQm
   c0x92JhPK8slaNYW80QzLQLZ0GcSjscKJvrm50sGmVmpQI0r+VXPpVp1+
   pKpb00t1OrnDJoKJgHKLjXq5CwnXwj6XKtP3NEnRyy8qSJD+199/Wq86V
   eq+kFhg8QfNu+cn9YpiWgi6xYgi+TVQ1N1fs4zmj/6PVinUFq9joxc8y+
   tw5Hp0W7fOGrtcNGuJLhvrKMF/Uzabm+5hr4lp/7VWsWR/x7YkC+T8NRk
   oEy+jAu5iBSKRFRH9rwDGkDAmR3M2RTjz5a4NY6RLvr/oJm6DsTnQofQs
   Q==;
X-CSE-ConnectionGUID: TknJdLAwS8aG/uEDnM39lA==
X-CSE-MsgGUID: 4l8pkEq5TuW0WsxCxHUdUg==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces03_data.me-corp.lan) ([146.255.191.134])
  by esa1.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:09:23 +0200
X-CSE-ConnectionGUID: 6G2y9u/1QQG2xoIx3ZLm+A==
X-CSE-MsgGUID: CSjrsil0Tm+/G5eH0G4LSw==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces03_data.me-corp.lan with SMTP; 29 Nov 2026 13:17:40 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Sun, 29 Nov 2026 13:09:21 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Sun, 29 Nov 2026 13:09:15 +0200
Subject: [PATCH v6 1/3] riscv: kprobes: fix out-of-bounds read in
 riscv_probe_decode_insn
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-probes-in-lrsc-v6-1-f97e90cf07cf@mobileye.com>
References: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
In-Reply-To: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Guo Ren <guoren@kernel.org>, 
 Pekka Enberg <penberg@kernel.org>, 
 =?utf-8?q?Patrick_St=C3=A4hlin?= <me@packi.ch>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, 
 Palmer Dabbelt <palmerdabbelt@google.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

riscv_probe_decode_insn() can trigger an out-of-bounds page fault
when probing a 16-bit compressed instruction at the end of a page.

arch_prepare_kprobe() safely reads 16-bit parcels into p->opcode, but then
passes p->addr to riscv_probe_decode_insn(), which unconditionally
dereferences *addr as a 32-bit probe_opcode_t

If a 16-bit instruction sits in the last two bytes of a mapped page next
to an unmapped page, the 32-bit read of *addr crosses the page boundary
and faults.

Passing &p->opcode instead of p->addr to riscv_probe_decode_insn()
(as arch_uprobe_analyze_insn() already does) avoid reading past the
instruction.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-812af091-20d1-4915-97a6-741f51e07022
Fixes: c22b0bcb1dd0 ("riscv: Add kprobes supported")
Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 arch/riscv/kernel/probes/kprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..63ee5066def5 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -85,7 +85,7 @@ int __kprobes arch_prepare_kprobe(struct kprobe *p)
 		p->opcode |= (kprobe_opcode_t)(*insn) << 16;
 
 	/* decode instruction */
-	switch (riscv_probe_decode_insn(p->addr, &p->ainsn.api)) {
+	switch (riscv_probe_decode_insn(&p->opcode, &p->ainsn.api)) {
 	case INSN_REJECTED:	/* insn not supported */
 		return -EINVAL;
 

-- 
2.43.0

