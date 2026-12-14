Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280786;
	b=lCEfgZTYYSdZluXOtEYBL8m1vyTfLruFyBBYmob5YSyKi+VNF41tIXl2GBAdglfD7o+K
	 OzSw00QRLJGryDlAArMREY4Oje7XdrkpF7mgcHYIcBsD8Qs8lc4MR5SUbTxXoOL2Pa5Gn
	 fHxEQWQeI6F+RYsWgAAAg6xITsbBZVsirLB6s7u/VGgS5/IBfG1+xeKFYYfGqbWOaqC1q
	 aoO3qumVc0NBbYTetCBILKV2GHDkVvjg9J7l5zS9QcA+WW5GEPXNCOneIACJkq6N8WlBc
	 xi5E3BS3cl8ikH2Sauw8qwINvg8fNxRbprVnuo5CYh+9kYhBP7DBEDkG4nhLrwfFxSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=;
	b=T9pvOqlNbzI/YhaJU2f/2Ayeb/E/2YfQCJXLZisZHtlof16yp1zf5wy4H/YHcYo+zOnu
	 pzU989/8gLwA3SkAdb7x+osqGwidBwnyaAOPwMk7QKivMguvsK4vKlT6yBBJMeyx6AXgm
	 wNWltHMmlR6F7LBEehmCWqwDPq3gnxb40A2P3wRanfhsogTiyWEMiS01tVQ6C4bFFq4CB
	 zu3VQuN9/rlQ4zQHVGTrANwbNRFn6b1PLF2hov9vY+HFSVsOIRRNr11evBEt2r3/7Otnd
	 3tZNUg/9iyBQoSX+E4ee/hTRCSv1VcErtbNRmQm5Te6FC+f5+Q5mdrZPITyu4MiDsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUFIU1T9;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED5606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5ED5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUFIU1T9
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2903292e87.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280784; x=1797885584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=;
        b=WUFIU1T9Ia1dg4Vhq5BrUHQ27UuyhUesdDhrHsp85mldGsXme31fj0buEsOAWI18WS
         TMwxHp9vf5jNF2TPOKnksJd7XSbQCa6ikFTL5wCoAbkq0++6qinrpSj2/FGZMxRLyfH1
         0+Ehjfc7BgXQLo/pH9Ec2NFmsAd/RHmNU05JufH6mHh3cruNH0Wa1SS9lMQOh+fgO1YK
         ziabcu9ec8QeWXLQ/c+FauntJyl37p/36vphZbq91apugpEcNo7PyIqdCUOei6KfP9wM
         xSkDDmTWmTBDH6cEiaHEvLoOquDxOK94zyhKdJMUU9saYZ0BPzbfwia/R2zxwC49rA5e
         zjLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280784; x=1797885584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=;
        b=NkZMkWnXdDKjCiF3GtCXBvmimChUvFGU+mHKCkWiLvtnMSzIjm11ptGlS2EFKMlSNA
         gXo6pbXqttlG/NKQcIgQiPvAcxufCfD7MWTcPK6PlEm95R2Ctg/QRejDnZOQCj1e0PYB
         XhrfSmFNmUWI6rkInTtuVcxBdQKvpttiGCnGe6wjt8tjQ62SGTqg1tHyiOT9Bb/CRZvS
         C+AG00cOE695ArjJSGYW7O7WQeXwFwyECuoieEUkrChIYkOHDfduAd0QcXgKDjAtWmKx
         eed194yUhn2sPi+KnvC4kbreIcZnn2MosAi8iH/qDU8//oMPYXmKNhp845HyxN/jNo6h
         JbmA==
X-Forwarded-Encrypted: i=1; AL+hErHdBoMPP3xfMBnmLc/A7sZCsnH0fX04fPXeqc8MNrPsMEB9RBcrmEJvteSKwiMXwoa7QgOzRi+0V6Bgp9bmobW+GuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEna9BPSKn8iWSVA8atzBuEtHj4SVgUfHD7rXbq1EdgaP/ok77U
	N924n0JPrX1fvlNZp2Qw2t4myWHFVbVfCEmmViGJVIeYCzmAmnAt2HP5
X-Gm-Gg: AZFdTZdS/+mETKcFoyBQCnUs9IQd2Fj1GtzP4j6cZYJqt23hEYK7Qy9gW3Nh5px1SnB
	z2k2NtWwwIxJZpsFfd6SjjQs8Pv26cwc5tIQzBUyYsa5gTU1AufvR+Arp3ZFX+AYrL4c0e1dxTM
	5xp5e8nfGTKOvOX83U5U6NO48Zh1/wJTi6y95TlpjCGWuUmRsn1+NvlO9q3pS2baYks+0vvlUXx
	Ysky+R2svq7GOFzPE6AlSJvB0ndQ9YaiVVct/+/o7MkHpwg5VPcjr84rV9hBQ0TiA/zWXkt2/OF
	G3182yyLXvV/qEuxhf1kuecjpBuR87KuGiOpY2EPxBGQPpg1OTLs2WddcYGcf1LQIVPWq91DOaa
	Tpc7JjH7GFaLA5bfOWeqEgU1Tz4ClZ0O9epEnbcfwjXltRV1QlD80P6OqPZHGgTE+GJBrbPXNHa
	tanIGkdsNaP37g53ccpX6CzWjjYuHe7s8roSet0yZbXNfJ+KAsyqD6AM+9TIt2qqDObfyzeNIad
	pYmjiRGrpZ9dAbLs+nTdvV539ohSUtlyT6oPyWjmWyK3BdDaw6MPEBYUqqj1akgVUtSh5yE5iIh
	ql4zTeI5F463BGuVPaGNghCqzE57GOZZjdq20RcPkHaTojHew4FBhdxaM1gTsqWlJ87BXrW+K5n
	K
X-Received: by 2002:a05:6512:3991:b0:5bf:f2ec:452a with SMTP id 2adb3069b0e04-5c518921e7dmr1788847e87.33.1797280783830;
        Mon, 14 Dec 2026 12:39:43 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bff4c6d7sm14305611fa.40.2026.12.14.12.39.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 12:39:42 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Mon, 14 Dec 2026 21:39:37 +0100
Message-ID: <20261214203940.36943-1-od.bjerke@gmail.com>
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

On arm64, a uprobe on an instruction between a load-exclusive and its
store-exclusive makes the store-exclusive fail every time the probe is
hit. A retry loop around the sequence, as compilers emit for atomics
when targeting Armv8.0, never completes while the probe is set, and a
single attempt, as in a weak compare-and-swap or a trylock, always
fails. This has been the case since uprobe support for arm64, in v4.10,
and reproduces on v7.4-rc7.

aarch64_insn_is_steppable() rejects the exclusives themselves, for
kprobes and uprobes alike:

    Instructions doing an exclusive load/store are not going to
    complete successfully when single-step exception handling happens
    in the middle of the sequence.

kprobes also rejects the instructions in between, with
is_probed_address_atomic(), since commit 2dd0e8d2d2a1 ("arm64: Kprobes
with single stepping support"). arch_uprobe_analyze_insn(), since
commit 9842ceae9fa8 ("arm64: Add uprobe support"), has no such check.
It has only the probed instruction's bytes, so it would need to read
the ones before it as well. Without kallsyms to bound the scan, it
could only err towards refusing too much. I can test a patch.

The reproducer probes the ADD in

    ldxr    x1, [x0]
    add     x1, x1, #1      // probed
    stxr    w2, x1, [x0]

in a single attempt, try_inc(), and in a retry loop, inc(), and for
comparison, the instruction after each STXR. It needs root,
CONFIG_UPROBE_EVENTS, a C compiler and objdump.

$ cat llsc.c
/*
 *   ./llsc try N   N attempts with try_inc(): prints how many failed
 *   ./llsc loop N  N increments with inc(): prints the counter
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

uint32_t try_inc(uint64_t *p);
void inc(uint64_t *p);

__asm__(
	"	.text\n"
	"	.globl	try_inc\n"
	"	.type	try_inc, %function\n"
	"try_inc:\n"
	"	ldxr	x1, [x0]\n"
	"try_inc_in:\n"
	"	add	x1, x1, #1\n"
	"	stxr	w2, x1, [x0]\n"
	"try_inc_out:\n"
	"	mov	w0, w2\n"
	"	ret\n"
	"	.size	try_inc, . - try_inc\n"
	"	.globl	inc\n"
	"	.type	inc, %function\n"
	"inc:\n"
	"	ldxr	x1, [x0]\n"
	"inc_in:\n"
	"	add	x1, x1, #1\n"
	"	stxr	w2, x1, [x0]\n"
	"inc_out:\n"
	"	cbnz	w2, inc\n"
	"	ret\n"
	"	.size	inc, . - inc\n");

static uint64_t counter;

int main(int argc, char **argv)
{
	int n = argc > 2 ? atoi(argv[2]) : 3;
	int failed = 0;

	if (argc > 1 && !strcmp(argv[1], "try")) {
		for (int i = 0; i < n; i++)
			failed += try_inc(&counter) != 0;
		printf("%d of %d store-exclusives failed\n", failed, n);
	} else {
		for (int i = 0; i < n; i++)
			inc(&counter);
		printf("counter: %lu\n", (unsigned long)counter);
	}
	return 0;
}
$ cat repro.sh
#!/bin/sh
# Runs ./llsc without a uprobe, with one after each store-exclusive, then with
# one between each load- and store-exclusive. Run as root.
set -eu
cd "$(dirname "$0")"
cc -O2 -o llsc llsc.c
offset() {
	objdump -dF llsc |
		sed -n "s/^[0-9a-f]* <$1> (File Offset: \(0x[0-9a-f]*\)):\$/\1/p"
}

t=/sys/kernel/tracing
[ -e $t/uprobe_events ] || mount -t tracefs nodev $t

# Runs the command with a uprobe on the label $1, for at most 5 seconds.
probed() {
	label=$1
	shift
	echo "with a probe on $label, at file offset $(offset "$label"):"
	echo "p:llsc_$label $PWD/llsc:$(offset "$label")" >> $t/uprobe_events
	echo 1 > $t/events/uprobes/llsc_$label/enable
	status=0
	timeout 5 "$@" || status=$?
	echo 0 > $t/events/uprobes/llsc_$label/enable
	hits=$(awk -v e="llsc_$label" '$2 == e { print $3 }' $t/uprobe_profile)
	echo "exit status $status, $hits hits"
	echo "-:llsc_$label" >> $t/uprobe_events
}

echo "without a probe:"
./llsc try 1000
./llsc loop 3
probed try_inc_out ./llsc try 1000
probed inc_out ./llsc loop 3
probed try_inc_in ./llsc try 1000
probed inc_in ./llsc loop 3
$ sudo ./repro.sh
without a probe:
0 of 1000 store-exclusives failed
counter: 3
with a probe on try_inc_out, at file offset 0x86c:
0 of 1000 store-exclusives failed
exit status 0, 1000 hits
with a probe on inc_out, at file offset 0x880:
counter: 3
exit status 0, 3 hits
with a probe on try_inc_in, at file offset 0x864:
1000 of 1000 store-exclusives failed
exit status 0, 1000 hits
with a probe on inc_in, at file offset 0x878:
Terminated
exit status 143, 7447176 hits

With the probe on its ADD, inc() hit it about 1.5 million times a
second without completing, until timeout killed it. The kernel logs
nothing.

The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
on an Apple M3 Pro, which has LSE:

    $ cat /proc/version
    Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
    $ uname -mi
    aarch64 unknown

It also reproduces on the same machine, in Docker Desktop's VM
(7.0.14-linuxkit).

Thanks
