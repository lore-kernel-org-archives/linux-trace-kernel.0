Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557818;
	b=i1I4R0KdyqpeTpsMBKOusT8/FPMvsiGPw5GAx5Zp/omneHjlDl3vQy7CJ4VDRbQUzvxa
	 dfxwYOufyLnkpsiRCurCXgUBTh3foHCPGEuzxISCsf/74E1TlY5VG7+O+VG296tOxAKPO
	 KjwfebJ45GaZ7PMW5EKOsQnTEnhTXYN02PiSjcAALY4Pl28UHA9x+qkXmqGJ9Gs7KM5D2
	 9LJ8SJeXsf51HXdSlbOsgA9zst+5qxLXUWRanXnb+3vwmozHnDuvAc4fNb9SBJgDKsdto
	 2w8TedLRYXwdLGMkstTE0oPsar8KhaMn33Y545mXAxGwGfNb9Jg/iPk0rVAN4ESLhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uhpr6Y3Iq9RQAE/TZVvAb2g8VeR6hdwxOdPwTbVR10k=;
	b=dRkFhV/JLLK5hdPursbTUpRxWey6xShwtRdXKUCwlk9XN/G8/KpVMAbu7aaletRZz39s
	 yH8QN1jU26IW8ja9ybPwYKLr6+kaDtr6PugKzLWHllRrQE2Lh/1fxDd7HtL1ApOtd6Vtk
	 QTvDbl9chHy86/tAezZ9tYlbJ5Rboz2CCZOB6ZejhFhtLgb0TI/9Hy12NlhGEw6/X4vbG
	 n3u+DyswlZamy8tZ7TvCFs/pT1jMYrg0FprndSflrVKy7qenFQDuLprUDnWTdtslvqE61
	 Q6ezVg3/HYv3Ku4TL06E8R92VaB1rpSuu4yLONyxz6ppqsYNLQnPlAR+K/svPDu1/Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6iu+hew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03220606A31D;
	Fri, 18 Dec 2026 01:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6iu+hew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38A11F000D9;
	Fri, 18 Dec 2026 01:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557817;
	bh=Uhpr6Y3Iq9RQAE/TZVvAb2g8VeR6hdwxOdPwTbVR10k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6iu+hewNxA1R3hDvhp95ddLZfVKiS+sSzPUbBEV3g4mwKlLVmXzOS+TGuKNZ5wUx
	 a7U1eteifvNafFV8Y9mUrZhB7rtuN/SgQh83x8qyRoamTt07UxUn8p5ochwtaALn1L
	 WBQMQ4TSBHEjup9+uJgXd4+71ubJjpMGxmbGIb+dzXwm2FasxCF3zUna5VNztIV+ez
	 ECg3OfQV6ZSKcawrofW1vBd6AnlEyF58jndZFvfeoiJWGxGy2QnpwsMkbXKNEuEjUb
	 +uijWVi5kleQ+nYvO6148703E9Jg1TvXkFrtLk6AAlOuQN5zoBKVpyZjzs718XIC0T
	 kacemBR7jcL2g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Fri, 18 Dec 2026 10:36:54 +0900
Message-ID: <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261214203940.36943-1-od.bjerke@gmail.com>
References: <20261214203940.36943-1-od.bjerke@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 21:39:37 +0100, Odin Bjerke <od.bjerke@gmail.com> wrote:
> Hi,
> 
> On arm64, a uprobe on an instruction between a load-exclusive and its
> store-exclusive makes the store-exclusive fail every time the probe is
> hit. A retry loop around the sequence, as compilers emit for atomics
> when targeting Armv8.0, never completes while the probe is set, and a
> single attempt, as in a weak compare-and-swap or a trylock, always
> fails. This has been the case since uprobe support for arm64, in v4.10,
> and reproduces on v7.4-rc7.
> 
> aarch64_insn_is_steppable() rejects the exclusives themselves, for
> kprobes and uprobes alike:
> 
>     Instructions doing an exclusive load/store are not going to
>     complete successfully when single-step exception handling happens
>     in the middle of the sequence.
> 
> kprobes also rejects the instructions in between, with
> is_probed_address_atomic(), since commit 2dd0e8d2d2a1 ("arm64: Kprobes
> with single stepping support"). arch_uprobe_analyze_insn(), since
> commit 9842ceae9fa8 ("arm64: Add uprobe support"), has no such check.
> It has only the probed instruction's bytes, so it would need to read
> the ones before it as well. Without kallsyms to bound the scan, it
> could only err towards refusing too much. I can test a patch.

Thanks for reporting! However, I think there is a limitation to check this
LDXR/STXR in the kernel. I'd rather like just documenting this limitation
and improving the user space tool.
I confirmed my idea with LLM, and got below reasons:

- Branch instructions do not clear the exclusive monitor (for example,
  a typical CAS uses CMP + B.NE between LDXR and STXR), so accurately
  determining whether an instruction can execute between LDXR and STXR
  would require full control-flow analysis across the program.

- Unlike kprobes, the kernel does not know user-space function boundaries
  (no kallsyms) or reliably separate instructions from literal pools or
  data in arbitrary binaries (stripped, JIT-generated, or hand-written
  assembly). Even kprobes' is_probed_address_atomic() is only a simple
  linear backward scan bounded by MAX_ATOMIC_CONTEXT_SIZE (128 bytes)
  and the symbol start, without tracking branches or CLREX. Adding a
  similar heuristic to uprobes would inevitably produce both false
  positives and false negatives. (Other LL/SC architectures such as arm,
  powerpc, and riscv do not reject instructions between LL and SC in
  uprobes either.)

- At runtime, ARMv8-A does not expose any register to inspect the local
  exclusive monitor state. Furthermore, trapping via BRK may already
  clear it, and returning to EL0 via ERET always clears it, so STXR will
  fail even if the probed instruction is simulated rather than stepped
  out of line.

Thank you,


> 
> The reproducer probes the ADD in
> 
>     ldxr    x1, [x0]
>     add     x1, x1, #1      // probed
>     stxr    w2, x1, [x0]
> 
> in a single attempt, try_inc(), and in a retry loop, inc(), and for
> comparison, the instruction after each STXR. It needs root,
> CONFIG_UPROBE_EVENTS, a C compiler and objdump.
> 
> $ cat llsc.c
> /*
>  *   ./llsc try N   N attempts with try_inc(): prints how many failed
>  *   ./llsc loop N  N increments with inc(): prints the counter
>  */
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> 
> uint32_t try_inc(uint64_t *p);
> void inc(uint64_t *p);
> 
> __asm__(
> 	"	.text\n"
> 	"	.globl	try_inc\n"
> 	"	.type	try_inc, %function\n"
> 	"try_inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"try_inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"try_inc_out:\n"
> 	"	mov	w0, w2\n"
> 	"	ret\n"
> 	"	.size	try_inc, . - try_inc\n"
> 	"	.globl	inc\n"
> 	"	.type	inc, %function\n"
> 	"inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"inc_out:\n"
> 	"	cbnz	w2, inc\n"
> 	"	ret\n"
> 	"	.size	inc, . - inc\n");
> 
> static uint64_t counter;
> 
> int main(int argc, char **argv)
> {
> 	int n = argc > 2 ? atoi(argv[2]) : 3;
> 	int failed = 0;
> 
> 	if (argc > 1 && !strcmp(argv[1], "try")) {
> 		for (int i = 0; i < n; i++)
> 			failed += try_inc(&counter) != 0;
> 		printf("%d of %d store-exclusives failed\n", failed, n);
> 	} else {
> 		for (int i = 0; i < n; i++)
> 			inc(&counter);
> 		printf("counter: %lu\n", (unsigned long)counter);
> 	}
> 	return 0;
> }
> $ cat repro.sh
> #!/bin/sh
> # Runs ./llsc without a uprobe, with one after each store-exclusive, then with
> # one between each load- and store-exclusive. Run as root.
> set -eu
> cd "$(dirname "$0")"
> cc -O2 -o llsc llsc.c
> offset() {
> 	objdump -dF llsc |
> 		sed -n "s/^[0-9a-f]* <$1> (File Offset: \(0x[0-9a-f]*\)):\$/\1/p"
> }
> 
> t=/sys/kernel/tracing
> [ -e $t/uprobe_events ] || mount -t tracefs nodev $t
> 
> # Runs the command with a uprobe on the label $1, for at most 5 seconds.
> probed() {
> 	label=$1
> 	shift
> 	echo "with a probe on $label, at file offset $(offset "$label"):"
> 	echo "p:llsc_$label $PWD/llsc:$(offset "$label")" >> $t/uprobe_events
> 	echo 1 > $t/events/uprobes/llsc_$label/enable
> 	status=0
> 	timeout 5 "$@" || status=$?
> 	echo 0 > $t/events/uprobes/llsc_$label/enable
> 	hits=$(awk -v e="llsc_$label" '$2 == e { print $3 }' $t/uprobe_profile)
> 	echo "exit status $status, $hits hits"
> 	echo "-:llsc_$label" >> $t/uprobe_events
> }
> 
> echo "without a probe:"
> ./llsc try 1000
> ./llsc loop 3
> probed try_inc_out ./llsc try 1000
> probed inc_out ./llsc loop 3
> probed try_inc_in ./llsc try 1000
> probed inc_in ./llsc loop 3
> $ sudo ./repro.sh
> without a probe:
> 0 of 1000 store-exclusives failed
> counter: 3
> with a probe on try_inc_out, at file offset 0x86c:
> 0 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_out, at file offset 0x880:
> counter: 3
> exit status 0, 3 hits
> with a probe on try_inc_in, at file offset 0x864:
> 1000 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_in, at file offset 0x878:
> Terminated
> exit status 143, 7447176 hits
> 
> With the probe on its ADD, inc() hit it about 1.5 million times a
> second without completing, until timeout killed it. The kernel logs
> nothing.
> 
> The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
> and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
> on an Apple M3 Pro, which has LSE:
> 
>     $ cat /proc/version
>     Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
>     $ uname -mi
>     aarch64 unknown
> 
> It also reproduces on the same machine, in Docker Desktop's VM
> (7.0.14-linuxkit).
> 
> Thanks
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
