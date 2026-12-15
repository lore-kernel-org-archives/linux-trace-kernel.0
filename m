Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329924;
	b=SP+LTK3L+ssbmMzlg5c09IpsogD5KpPYwI50v96I4ZEQBXFvT2siTSJnwS6EzYLczVYN
	 dHlB4at+RgHIFKV5BvxvNiQ11JhAsnJ6q3O+QC5yTGQFBtPWYfzZI81PBOCp+NxomYLuw
	 NQLVgRv3u2Y86g9oYqeWzrQcDtvB7s7p9Wl6UbaT7obdjGLz+ANSBMaPfEtWsdeJ2e9hV
	 Egx5tyiyvne4/Zyklg7FqFZjG5WTKhLDiF9huYFBLBg7+fmjsQhEtSAbIeqIOH+/KQ0Bi
	 EHKZQBr97I/WiUwVZqGmZR6EPahG3WUSHba4rhN7rUrA4wyj64l8Dny2qZfTHLUTYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
	b=Sw1UUUAm1QqO2GfQ71ldAMTKfE3ZNwBp8YYAtQJ4p+ayu6CrqJ6T8hAud9nTxAUWk+A2
	 OQXE8whZB8t6sEWmwNylgB7znDcfAS9290KLfQj9F0jqxpZijeuOAm6Aw+zdDL0ZBkMVM
	 l4PpHfSxQqWfweX5rpdzUfURL1SUcLKBjdocATBwqFkuoNGl8eIBEnAq3VexvvtMWNpIc
	 +QJkRQ3tr+P8d5pP4Spq+dMqsYhnHZIcapBOaiN/3nZF04N30qlQeOTu3qXFh8AxvzQ7D
	 r4k+QotkgNEIBT0l9b7yozxAi1C+oUg7OHXnKPAmNbUFru7nd88y5KzN4tSok5N5GEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPhCG4OM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFA8606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPhCG4OM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so321149f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329923; x=1797934723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=qPhCG4OMJWYWwakOCYv4K8nS+nv9Wa3aPcu0x+0pdcETdVLxt+6RGZnL7zS29lJIdq
         svVMeU6SJHnsa9VbceFXfbciFu6Ru75aDbnUAXy4aqY6tjYhW0MpSKdUNfYaXGmcpi0f
         lzOHquG7lUZ72jTZWw5AOdd7pd/bno9iVBKu2ckPe72Qc9HkQu/UsII/KaP3kr/EyCd+
         JU5pGkpmej0I+tvaYOIf/YP4T4DZkoF+JWHgAAi0SKhUsnVpjRBU1yt3pg59iHsWf/bj
         M4+a/eHKnqJoAA2X79csRhe4rQTgQkbjKt1Sv356d/DP48fFBtQo7z/5ClUV1rJUzKkJ
         ITDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329923; x=1797934723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=gbxmcxGbIT9RAA8Bc4E3P/6lBqs7tci6ThPOFzUmYRrTdYRF/7RRA02cq5bv2c4k66
         g57ZI1KJEuS8z10158gsWuiopewTjABUeTHvLZbTr1WHup8NsDLKDD8a8wv/KbZuQIa+
         hNC3suKqadG67mV6ZSYBM+Dvi0XjtxySKzo8+XAjuPrAX0L/+GRYwT7R8WCrWWqKKzyt
         OLJ7uTvzlUcr+BF7EG5cgxKTcM4ANSm03gm3GMsx7ZCuM0JXl5b5NGDloTrge/clTgxG
         kzHDHFS5WPCEH+i0CSf98BUs2SEct0OqA/Dp3LNiHgHpE1fRjP+xAW4jjuACVhdOrjpF
         O5cA==
X-Forwarded-Encrypted: i=1; AL+hErEmhF1kbqlphzIvmW/nTr72h1aSZ7sgt7Q/Ht/pTYvRhkqlSHelPWVAbn2aNbaAKtgv7UdwcUKA0yMDf0FGsT7yHok=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/RvIOp/l2PEYJGNOz0Xp/5rlMEQz9GIbi+ihj0McwHmYeLx6F
	SY5cGC8ux3cXg8Xrnkt6t6Bf/6zuFKRWUZCbAo7H4Go8GuWMBy05fN8Y
X-Gm-Gg: AZFdTZe0o7H/tYzBFF6f/X0tI/q+vy5dmspgYTTbshAvA3xvcWKDDHNlHh6ulXBgUQB
	Zhe83p/vSi3X5ScwkcaJc/ytXwz6ieCm1GQLf1b3ybAp6KArPDt0FVuaiy/VydUfZgaYV5bTwIA
	2xE/8g6ZEUrRRLDPPlLJFP2ZzKAiwH6aaaDwjWO0kZddBv5StbeSxnyFZtO9/wY74Mq+lugwhwo
	W8LPXrXKBTX+go3aOxxus0j6sirxai9RjS4QZ72GEoTuCXVw6zIL+Mn6qLghCyaHwhM2gt7Iqrz
	Ac05UySf0T4pTNeRMnzlRISUel2YG+UTWndoRao/tXwdsxj/iUWUYxxVKgnKvztx21F0VGCjrnf
	NFZlNC7JlsAnX1E9tbSOACP73EmVR8J7LaJ/zClKA4JGLoeU72gtG60+C4PVnOxHnMZfajtc2L6
	3taqp/LgHLOHNIDRttkBv/MM4sN+Gk7JAoHHVwN2RwY6UJ6P6xOe28Np2asK6uvns7dAO4NE5rf
	/nU2h5Qpz6pFPuX7uFiGiU3lgy98ZZmVj8A0q2YS93/NAfNEu0LYr0RL+CpdT78He4vefxzEGDk
	d+JKjDPmqApcB9pZEt13R4PqoJv4AahAjeVlrPB7fjMk+xd/mZr7osyZPNX+CT/YmA==
X-Received: by 2002:a05:6000:40ce:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e9241bd7bdmr2971570f8f.37.1797329922640;
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm3609035f8f.52.2026.12.15.02.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:18:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov
 <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland
 <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the
 STXR fail
Message-ID: <20261215101841.4d600bf3@pumpkin>
In-Reply-To: <20261214203940.36943-1-od.bjerke@gmail.com>
References: <20261214203940.36943-1-od.bjerke@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 21:39:37 +0100
Odin Bjerke <od.bjerke@gmail.com> wrote:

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

I'd suggest reading the following instructions looking for the stx.
But it can only check a few instructions (in either direction) so
the error case will be to miss code between ldx and stx.

Note that ldx/stx doesn't scale well, another cpu executing the ldx
breaks the stx, so the more cpu in the system, the more instructions
between the ldx and stx the less likely it is for a contended ldx/stx
to make progress on any cpu.

David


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

