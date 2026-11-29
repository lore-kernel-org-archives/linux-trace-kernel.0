Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950572;
	b=E1pErd7bpGaB/Np0dOEMW7O+8BuO/G0Iu6gwUuytsWdh7I+UrKHd+cPwgZq0h3ybnjc6
	 o+PfcVx/TMDlfKoZeei6RlcwOgcNp/xf8/ciFBeNVSa2nvRxZXer5/SIfx6C1pntrQMOP
	 e67Ium/cHRNI9ySbzCzGWZaK9fgVwPNT7YiTWNpyswNRwWs4lHH2WGCj2ntoQTwjzNO56
	 Tslszfy1G3Vlp0ey7E1JVdMoX1eZUuLVek4ixCAAl2Rp7wMFmHGU8rasvIeYgjjYU9GZi
	 LD7DCQUJ3EI0WN63KfYkS6wHZmlERMjLzBGn8uAx1i9De4+3ZBT4RtFCJrK947M7Jgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=lXcLvcZh82Oa9oy+vfvyQaefh0x7VRVjV9vHRGXSjsU=;
	b=FITZzbiBr9i2DVqlsnHLNmRo8/6Hj7FXNziM1rr/diITKnc3aJuBz9hjXwEVtxPPgYY4
	 sv6APbOI0RbtIK11A5HlXrmewo8gT0ixBiHXjEjlVVcqCtEEgeOt4kMgrlBe4AB+RTjN+
	 Tu7+qRptDlYqn+0iiY9LIigdQ/BShAp2oJZQ1yDTZKIwdrJxYfRIRH3r8kOzpwfb6OldX
	 BSh2bNbLXYkgKXcGwZhcdR9OPrFQTxReyaWNhF0pNvFf+c4t2WzycGlFoGMHw5RGDF2kY
	 n7a43eyavW2GJsOyQuJhJEeD5E1HMXAjWlUj0Pw/ocG2mt0STIZX4xQvNICDZkb5r0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.171
Received: from esa4.hc555-34.eu.iphmx.com (esa4.hc555-34.eu.iphmx.com [207.54.77.171])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EA53606A31C;
	Sun, 29 Nov 2026 11:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1795950569; x=1827486569;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=AMHpZgJXU9tsJQKxRzcY36RdLYjKUaoyhFbMXI6w/9c=;
  b=BHk83mC1MDzCDWR/lv9g8HbEd06EfSzVzAOR+9eD37jzQc1JXUnS5Of1
   ksMZb4dN9+igye0FB8O5UXi3uQ3eg/t70GBK/w/LjwSPhmL0I915PLnm1
   Xtz85FHHi8sRb22xU8Fx/UPtUbZAzoUxUifMOaRnFIghi0Pr8lvVj1BIH
   cknIg+HeTfL01tng2tGzkLSMYa+oYdv2MZIxPgfaicbxQ32hkEx+2dxCP
   k/6FaAMcoAmB4zemf3SM5VH5QPYtIcn5IAxfz0vHi9FLUI1d4QxYj9zi3
   pr712BkswJs+IRuO3iFu08hQ+7wcCx60LP/CKRqlLBoYjpAYB9ZWx4cuj
   w==;
X-CSE-ConnectionGUID: rziKRHgcRsutRRU+tDmn2A==
X-CSE-MsgGUID: qTSNEVMaSoed2uIezn3I6Q==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces01_data.me-corp.lan) ([146.255.191.134])
  by esa4.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:09:22 +0200
X-CSE-ConnectionGUID: 63x3JaLbTIu5E+HlaTT/MQ==
X-CSE-MsgGUID: Pi1ZPbt1SD6DTSfuDxYbZQ==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.2])
  by ces01_data.me-corp.lan with SMTP; 29 Nov 2026 13:17:54 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Sun, 29 Nov 2026 13:09:20 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Subject: [PATCH v6 0/3] riscv: probes: check for LR/SC sequence
Date: Sun, 29 Nov 2026 13:09:14 +0200
Message-Id: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANoHDGsC/33Ny27CMBAF0F9BXtcoHj+wWfEfqAs/xsUVxMimU
 RHKv9eBTdSknd2V7j3zIBVLwkr2mwcpOKSact+CetsQf7L9B9IUWibQgWLt6LVkh5Wmnp5L9VR
 4H1B5FwVXpI2uBWP6foLH91euX+4T/W1SpsYp1Vsu9+fHgU29P/GBUUZFNCYEtDIqfbhkl854x
 63PFzL5A/wvAO2oAwnS7ZChxhWBzwVYCLwJ1shOGy3Bst2KIOaCXAiiCUI74zquXGBhRZAzAZa
 CbALXlgNKHr2HX8I4jj/SEyTtyQEAAA==
X-Change-ID: 20261111-probes-in-lrsc-4ccde6cbf436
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
 Sashiko <sashiko-bot@kernel.org>, 
 Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
X-Mailer: b4 0.16.0

Patch 1 fixes page fault reported by sashiko-bot@kernel.org that
existed before this patch series

Patch 2 rejects probes inside the LR/SC sequence. This commit was
initially submitted as patch 1 of the series [1].
Detaching it from that series because it is not depending on other stuff.
Do a Call Flow Graph analysis to correctly detect reachable SC
instructions

Patch 3 adds KUnit test, suggested by
Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com> in [2]

[1] https://patch.msgid.link/20261110-lrsc-only-v6-0-bafc3cc0fcae@mobileye.com
[2] https://lore.kernel.org/linux-riscv/20261019134121.1763-3-yuanxiaofeng@eswincomputing.com/

---
Changes in v6:
- fix logic detecting scan buffer size. if execution continues beyond
  the current symbol, look if there's adjacent symbol and keep looking
  within that symbol. this fixes potential access out of code segment
  following unreachable execution path. Consider

	li a0, 0
	bnez a0, 1f
	ret
1:
[end of mapped segment]

  Location 1: is not reachable due to obvious data constrain but CFG
  tracing v5 was not detecting it. Using symbol size fixes this

- fix detection of the LR/SC loop with arbitrary instructions in path
  that not taken (patch 2) and add test for it (patch 3). Consider

0:
	lr.w a0,(a1)		/* [X] kprobe should be rejected */
	beq a0, a2, 1f		/* [X] kprobe should be rejected */
	lw a0, (a1)		/* kprobe allowed */
	ret			/* kprobe allowed */
1:
	nop			/* kprobe should be rejected */
	sc.w a3, a4, (a1)	/* kprobe should be rejected */
	bnez a3, 0b		/* kprobe allowed */

kprobe at locations marked [X] was mistakenly allowed

- Link to v5: https://patch.msgid.link/20261125-probes-in-lrsc-v5-0-38a32e53fcc2@mobileye.com

Changes in v5:
- add KUnit tests for text literals inside code and exit branches in the
  LR/SC loop, both forward and backward (patch 3)
- Do a Control Flow Graph analysis to correctly detect reachable SC
  (patch 2)
- allow backward branch inside LR/SC sequence, it can be on exit
  path of the valid LR/SC sequence
- fix LR/SC loop maximum size (patches 2 and 3), reported by
  Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
- Link to v4: https://patch.msgid.link/20261115-probes-in-lrsc-v4-0-48b9b036bd1d@mobileye.com

Changes in v4:
- Add KUnit test as suggested by Guo Ren <guoren@kernel.org>, based on
  work by Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
- Scan for SC up to maximum possible sequence length. CPU does not know
  about symbols, it is not correct to stop scanning at the end of
  symbol. Globally visible symbol placed within LR/SC sequence should
  not turn probe within the sequence into acceptable.
- Link to v3: https://patch.msgid.link/20261112-probes-in-lrsc-v3-0-a95089852a17@mobileye.com

Changes in v3:
- Fix lr/sc loop detection logic for lr at probe position
- Add "Fixes" trailers as suggested by sashiko-bot@kernel.org
- Link to v2: https://patch.msgid.link/20261111-probes-in-lrsc-v2-0-b2525b7e1e8e@mobileye.com

Changes in v2:
- Allow kprobe on the LR itself unless it is part of the LR/SC loop.
- Fix error (reported by sashiko-bot@kernel.org) where
  arch_prepare_kprobe() returns -EILSEQ for LR/SC probes.
  Make codes returned by arch_check_kprobe to indicate -EINVAL
  if probe falls within the LR/SC loop, consistent with the case when
  INSN_REJECTED returned by riscv_probe_decode_insn
- add patch fixing out-of-bounds read in riscv_probe_decode_insn()
  reported by sashiko-bot@kernel.org (as patch 1)
- Link to v1: https://patch.msgid.link/20261111-probes-in-lrsc-v1-1-4f99ddea5f68@mobileye.com

To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Masami Hiramatsu <mhiramat@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
To: Guo Ren <guoren@kernel.org>
To: Pekka Enberg <penberg@kernel.org>
To: Patrick Stählin <me@packi.ch>
Cc: linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Cc: Palmer Dabbelt <palmerdabbelt@google.com>
Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

---
Vladimir Kondratiev (3):
      riscv: kprobes: fix out-of-bounds read in riscv_probe_decode_insn
      riscv: probes: reject probes inside an LR/SC sequence
      riscv: kprobes: add KUnit test for LR/SC sequence rejection

 arch/riscv/include/asm/insn.h                      |  29 ++++
 arch/riscv/kernel/probes/decode-insn.c             | 171 +++++++++++++++++++++
 arch/riscv/kernel/probes/decode-insn.h             |   7 +
 arch/riscv/kernel/probes/kprobes.c                 |  55 +++++--
 arch/riscv/kernel/probes/uprobes.c                 |  31 ++++
 arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S | 171 +++++++++++++++++++++
 arch/riscv/kernel/tests/kprobes/test-kprobes.c     |  32 ++++
 arch/riscv/kernel/tests/kprobes/test-kprobes.h     |   6 +
 8 files changed, 490 insertions(+), 12 deletions(-)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261111-probes-in-lrsc-4ccde6cbf436

Best regards,
--  
Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

