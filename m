Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273658;
	b=zNlmPPBJncihtNXuMqVSrGCBcXon9HdNJwCJK6dz0tYFGzEVwtYRqfe63LWCdqBA+HNg
	 4rfmFbYjDPuZn0IS8R+LPJSfv0OuErGbhrUAqKE4kTJDIQ88YrjY2z2HVhdFH1XIOCgp5
	 eZFU93BWL04/bekm+b8EQ+UNuIsNG5QFZGilbegGZUIi9OviRd8tNOrtMhjznbo2hNDeP
	 T/lXobpKoDXF3+BeUezJgYqkZRywWRksVbQZ5Z1ySF3FNQZNzaSo8MayWvtE7p1W59wT+
	 ikB9hJirYVXyEllJfBPXXitYSo6pJfZxZ4ur+UAuD2sjDUF0FExlhPBn5TcmcdgyrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=;
	b=jiBoFSJ9phjNpVRCmo1FfAVrz5i+A/hta+41cqbf9FINh+pUotTLP2eqgkstAS9JZ3nl
	 a3IC5C86MoTm9MEisshOCwWKeI3UHaJM1PnOhhaMs+x/ho0MH3i1HMXI4zB14DUeqmPx2
	 eiepFir0bKQ7CRRr7DfMhJYcfwxCLbxxZ186mYjoo7nuLGLcR7JU22VEL1MXpgifZ8RMi
	 3a/iM2pdTk/YbFJ3CUjGmuWVmgs1AoAcULfKKOfcgCojF/BKA8BDt1hxh4qdfwlxR/41l
	 ThI2+x+kpQupOuwFb/z0qjlfKpui8PGlHPIyJzWBWNs6qxCHt5Wpe3B6/gNURpSazLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqH0J3T5;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5330606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5330606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqH0J3T5
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b532103594so16867281fa.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273656; x=1797878456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=;
        b=RqH0J3T5uCFpQV7vs9GJ5jKyTXhRyRmhYX22t2rdpxEGRGQwptXfkn5kWroO68VYZU
         zEJneNw6avp7lwNBFK1Q6IhZWpYML8ciq/z/cEZtcNlrLnA85kUDJUKJXrNhFy9iZ6gP
         koumpKstGfu9WLqUZ+HBuhj0MWV0lzKFDCd87nmwU1dtoFJgXYoLzf17ZNpMxZ+HHNwT
         PSt/O17jGSZPWmleCXvkkZ/VIczFEBZq8yx700bA8TjRuHeEu6IfBDCkCsDp/fgPYBVF
         DqonVIXKtHS42+mQukDCkReUh33F7eggSCqb0FBPpLoWkFXqDmIUJ1J/0eYGA7Q7rmPM
         x5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273656; x=1797878456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=;
        b=p0cuW4Hbb4LHz5epL/KfkbAlSaMOtqIpJwF30PUns1B7sCWbZK9QD+txkMpi4eWomp
         SpnTmTHDC018LyU6yLbcTI9DIaa2ATCqHF4noMa2TLMtqr8bPcI6wevOxk6Tb7Vl8w4J
         dYM/l7Ndcz3TWjde0HrDhItU9sf2CmIb5kIj7NVxf69Eu9vBrj6nX9tpTJJMg33L11qE
         hyx5XV/h/NfqfAoRydJkIyaQLErNiXc4e6PEkepZDqdRQgkqx+ZXu9avvonNm1PFX+X9
         aFM5sLN9CHK7BZEKDOZaofKz75M3Yp7VOpcIY6XaRwdQWNxjOl/1I+IjViTur8by8bHG
         xvLQ==
X-Forwarded-Encrypted: i=1; AL+hErGabAkViMcDoWX4caX7SbBxjkY6GHykz+xJMjAxdV2SBKcEO8FD85NXYFL2PVLGw4mQTqeK13wzJU2m4DlnEl7rGf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcJnNgRcsXu0d0rG6RqJQFf98pjKZGlxjmzy7h+dzjUILYcpfm
	GuGUHqVqQvSgrxcmwfTZZ5rdsvwu6yLCjCNFR+njs5jziLTCnGQWyr+4
X-Gm-Gg: AZFdTZdnQENjCp6moLtjEK6jym4731uQVao2wxaY3WaBDbaozmf9toFHBXhTZPC2Qxg
	0EQaf5iMv7vZkrUpwEV1irZiPRduaaxWeiHnM+xhavJdN/uulIRnxGQCOKSIufWmb7oFxfbLNOI
	Iei4OCYWr392hV4IXMoOoee4crsA+LbR/45RXg5SdxATUOr3OeywpjL4odVNMza+ynTRXNoeQw3
	jAJPCAh8s0vmHD1S2XqVyxN1Y18NOnuC9HQ7BcB36IHGT4uHeVPwVzVDkFgBa501zlVbOoYjE2w
	Qdh2O1b8jzLLx8F4sz25R7skvkwSU/J3Zro8aU34mcWRpOxsPLCntU9EVm3Icvn4hRsF/Lz3Dd7
	3n6JASf8BNN61M3O+QZgeC2Dhi3P2HcRsQJXJpWF/2XTyzNXyg5IL045AmZs4KgxMupoDyYbpYB
	Xe3wiyGY2g2jX49XTvPaeg1fiqvN7HP4W2devtCCpPu+cKW7Ru7pBe1m7wTdHKy4jr3lkthGYhz
	1ObSUo5Cmg70n08d1hcfaY4eAOi7YpYS5Ft2VQ3VuJ2ML8lVfJhADYDYM2XRn4jQZN7cBNBVgr3
	U6XMYYYH+Fv72vrO8HkCOKIvcPZjDbuqQ5MfyTcZP5D8HYmnNRTLaiTh5+fAKaiDwpDSPuXdU7+
	R
X-Received: by 2002:a05:6512:3d8e:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c518175d78mr1770716e87.0.1797273655781;
        Mon, 14 Dec 2026 10:40:55 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5be4sm13610331fa.27.2026.12.14.10.40.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 10:40:55 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Odin Bjerke <od.bjerke@gmail.com>
Subject: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Mon, 14 Dec 2026 19:40:47 +0100
Message-ID: <20261214184053.7427-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Hi,

On arm64 with BTI, a uprobe on an instruction that the kernel
simulates, rather than steps out of line, can make the probed task die
with SIGILL. The simulation updates the PC, but leaves PSTATE.BTYPE as
it was when the probed instruction was reached. If that was by an
indirect branch, and the simulated instruction passes control into a
guarded page at an instruction that isn't a valid landing pad for that
BTYPE, the task takes a Branch Target exception.

A probed empty callback is enough: an atexit() handler in a program
built without BTI, on a distribution whose libc is built with BTI, such
as Debian 13, gets SIGILL in exit(). It was first noticed with BPF
programs attached to uprobes, and reproduces with a trace event alone.
This has been possible since BTI support for userspace, in v5.8, and
reproduces on v7.4-rc7.

For uprobes, arch_uprobe_skip_sstep() simulates NOP, B, BL, B.cond,
CBZ, CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR and RET. Executing any of these
but BR and BLR would have set BTYPE to 0, as stepping them out of line
in an unguarded slot does. Commit 0537c4cd71e3 ("arm64: BTI: Reset
BTYPE when skipping emulated instructions") fixed the same omission for
instructions emulated on a trap, in arm64_skip_faulting_instruction(),
which simulate_nop() uses. The other simulate_*() handlers weren't
changed.

The reproducer, target.c, calls a lone RET, in a page without PROT_BTI,
with BLR from a page that it maps PROT_BTI. It needs root, a CPU with
BTI, CONFIG_ARM64_BTI and CONFIG_UPROBE_EVENTS, a C compiler and
objdump.

$ cat target.c
/*
 * caller() calls callee() with BLR from a PROT_BTI page. callee() is a lone
 * RET in a page without PROT_BTI. Prints "returned" if the call returns.
 *
 * Build without BTI, so that only caller()'s page is guarded:
 *   cc -O2 -mbranch-protection=none -o target target.c
 */
#include <stdio.h>
#include <unistd.h>
#include <sys/mman.h>

#ifndef PROT_BTI
#define PROT_BTI 0x10
#endif

void caller(void (*fn)(void));
void callee(void);

/* 64K apart: each on a page of its own, whatever the page size. */
__asm__(
	"	.text\n"
	"	.balign	65536\n"
	"	.globl	caller\n"
	"	.type	caller, %function\n"
	"caller:\n"
	"	hint	34\n"				/* bti c */
	"	stp	x29, x30, [sp, #-16]!\n"
	"	blr	x0\n"				/* BTYPE = 0b10 */
	"	ldp	x29, x30, [sp], #16\n"		/* callee's RET returns here */
	"	ret\n"
	"	.size	caller, . - caller\n"
	"	.balign	65536\n"
	"	.globl	callee\n"
	"	.type	callee, %function\n"
	"callee:\n"
	"	ret\n"					/* the probed instruction */
	"	.size	callee, . - callee\n");

int main(void)
{
	if (mprotect((void *)caller, getpagesize(),
		     PROT_READ | PROT_EXEC | PROT_BTI)) {
		perror("mprotect(PROT_BTI)");
		return 1;
	}
	caller(callee);
	puts("returned");
	return 0;
}
$ cat repro.sh
#!/bin/sh
# Runs ./target without, then with, a uprobe on callee's RET. Run as root.
set -eu
cd "$(dirname "$0")"
cc -O2 -mbranch-protection=none -o target target.c
off=$(objdump -dF target |
	sed -n 's/^[0-9a-f]* <callee> (File Offset: \(0x[0-9a-f]*\)):$/\1/p')

t=/sys/kernel/tracing
[ -e $t/uprobe_events ] || mount -t tracefs nodev $t

echo "without a probe:"
./target

echo "with a probe on callee's RET, at file offset $off:"
echo "p:bti_repro $PWD/target:$off" >> $t/uprobe_events
e=$t/events/uprobes/bti_repro
trap 'echo 0 > $e/enable; echo "-:bti_repro" >> $t/uprobe_events' EXIT
echo 1 > $e/enable
status=0
./target || status=$?
echo "exit status $status"
grep bti_repro $t/uprobe_profile
$ sudo ./repro.sh
without a probe:
returned
with a probe on callee's RET, at file offset 0x30000:
Illegal instruction
exit status 132
  /arm64-uprobes-btype/target bti_repro                                                  1

With debug.exception-trace=1, the kernel logs:

    target[138]: unhandled exception: undefined instruction in target[2000c,420000+1000]
    CPU: 0 UID: 0 PID: 138 Comm: target Not tainted 7.4.0-rc7 #1 PREEMPT(full)
    Hardware name: linux,dummy-virt (DT)
    pstate: 00001800 (nzcv daif -PAN -UAO -TCO -DIT +SSBS BTYPE=-c)
    pc : 000000000042000c

The PC is the LDP after the BLR in the guarded caller, where the
simulated RET returned with BTYPE still 0b10 from the BLR.

Two related points, which the fix below doesn't address:

- simulate_br_blr() doesn't set BTYPE as BR or BLR would, so a probed
  indirect branch's target is checked against the stale BTYPE, and
  with the fix, not at all. BR's value would depend on the register and
  on whether the BR's page is guarded.

- kprobes shares the handlers, through arch_simulate_insn(), but with
  CONFIG_ARM64_BTI_KERNEL every indirect branch target is a BTI or
  PACIxSP, which kprobes steps, so I know of no trigger there. Clearing
  BTYPE in the handlers, rather than in arch_uprobe_skip_sstep(), would
  cover both.

The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
on an Apple M3 Pro, which has BTI:

    $ cat /proc/version
    Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
    $ uname -mi
    aarch64 unknown

With the fix, the probed target prints "returned". The atexit() case
was found on the same machine, in Docker Desktop's VM (7.0.14-linuxkit)
with Debian 13 userspace.

Thanks

-- >8 --
Subject: [PATCH] arm64: uprobes: Reset BTYPE when simulating an instruction

A uprobe on an instruction the kernel simulates (B, BL, B.cond, CBZ,
CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR, RET) leaves PSTATE.BTYPE as it
was when the probed instruction was reached. Executing the
instruction would have changed it, to 0 for all but BR and BLR. If
the probed instruction was reached by an indirect branch, and passes
control into a guarded page at an instruction that isn't a
compatible landing pad, the task takes a Branch Target exception and
gets SIGILL. A uprobe on a RET in a non-BTI callback that returns to
a BTI-enabled caller is enough.

Reset BTYPE before simulating the instruction, as
commit 0537c4cd71e3 ("arm64: BTI: Reset BTYPE when skipping emulated
instructions") does for instructions emulated on a trap.

Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
Cc: stable@vger.kernel.org
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 arch/arm64/kernel/probes/uprobes.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kernel/probes/uprobes.c b/arch/arm64/kernel/probes/uprobes.c
index 1e6ac47..3175b9d 100644
--- a/arch/arm64/kernel/probes/uprobes.c
+++ b/arch/arm64/kernel/probes/uprobes.c
@@ -117,6 +117,13 @@ bool arch_uprobe_skip_sstep(struct arch_uprobe *auprobe, struct pt_regs *regs)
 	insn = le32_to_cpu(auprobe->insn);
 	addr = instruction_pointer(regs);
 
+	/*
+	 * The probed instruction is not executed, so PSTATE.BTYPE still holds
+	 * the value it was reached with. Clear it, as executing the instruction
+	 * would have done (BR and BLR would have set it, which is not emulated).
+	 */
+	regs->pstate &= ~PSR_BTYPE_MASK;
+
 	if (auprobe->api.handler)
 		auprobe->api.handler(insn, addr, regs);
 
