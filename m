Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629897;
	b=PfdbyqiVf73nOhjuFi4qFIUZyS+um8Qsq8dQdcTtFxzt7KNfZ+kBi3BtxHg4xbMcy1GW
	 SQ/e1Zv4wsHSxxgBruR+Byv3OyiMONWQ4sHPwiA726FH3N0G7FaRs/rftS5CPiwPhKrso
	 /UIYfW0aBBOzDBAhAOzhJxeUFlMadOXfZvddpihuUt0KbJvvtbbZEr+P/tdHGw17PP/oM
	 V+mJMFt7r9+/ragTJ7/McztVYuhMSmvbh/YYw08f/2BvNyhMYn/VQu8+kLI3rALtjWJiE
	 6ZOHNGabWSzFqPTaZsvk1sGmYKmmDW4VVvYpQ2iGRqNdeyC/q6Zv5akD/Pa7HQZn2xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629897;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=E9K6czjNn8sZOlY2YoSxZpAfibx7MTF0WWZ03FuxYgA=;
	b=RV3a9+fwZ9v3yRj7Iwi22WDb5n6UTyF2RGiWba5v+T5Gif53Nl3+QgA70H0Wl0/jphWz
	 wKa1ig6QM1S9fLSyHPK2CwZW7bI53AjfLqA5yuofGixcJhgvgpkdvasoXHzkZ6dy001KH
	 uzs/AqEKQa8aoa5RtKzASD/M28xhybYEA7x292BKPFiR1UnXNcog0JJ3TXo34LoktM/3J
	 T7kxm0iKOgZTWjQa/ZKgdYyL3mNQHmboMe0d1MT23JrQABZXcICWbnO1Xglp8aCQy7s2w
	 nrK7dUscjI8CelHqYiMdLIaRy4cWop9EyqK4vK+Iuj53ee48EstS3JAv03v1UP6jjlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpgfSYhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30A606A32F;
	Mon,  7 Dec 2026 07:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpgfSYhT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629897;
	b=aFj85Y4PjoGMzkyTw94ggaIkRBTAqCwTLrIZjl3u0WzE6ds+52uuWUNmePykPXWSyTFx
	 TqbHgTze5MdeWan/uVpy8H4V5tlw3W//RU2bUriW/jf6z/93g5q1Gw9lTJkKdWDBoHLRn
	 mEEc/qyP/Qen3ZAPVhG7Yqxttia0wKxYqJn1eMg/mex3eLfzKPUmv0xZPZGHzVoF1qPyj
	 Mi/ihIYi0HA1uTM8VEjP4B9NihlqNqs3aTy28+bpWL4YgMh/JI6kQXwts97RvKiQNV+Tj
	 QJ9qGTlRrTPAmjQDIMX/5VPVNBABn6U8q65LjzPSFFaXiUn71MC0zYMP04bE2X3vjow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629897;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=E9K6czjNn8sZOlY2YoSxZpAfibx7MTF0WWZ03FuxYgA=;
	b=QrW5H5Gt8lVTWVekcdtDisZzs63KWKBPyYaw00MaQ9jhnsES9gsVgVsJqgcc+V+8ULLO
	 8zpBVrLS2gxdrmhWvocqAIH/XWlI2rlVNY1CwQixdw2csGRADRAPrJa0FscFaKZncB4+R
	 E/ie2Aa3FwbB9nSqrsTCiTpChul+e3LifdmOJp04bWeIoIWN3DpBzekOV6ez2SUOXSxfS
	 zuUDvXlbo5Lv8RHnV336h/qLOgaGmN9d+jCKtrBg39GOtfMYv0PMZLdiA/TNjbNpYGpha
	 PXrNDmJ36i8dwOYNoCjJJlC0BPAy0JZPVHwCnJ+mzrUorJ1HVZubX9KGN24NjwQfLEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B82841F0093B;
	Mon,  7 Dec 2026 07:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629897;
	bh=E9K6czjNn8sZOlY2YoSxZpAfibx7MTF0WWZ03FuxYgA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UpgfSYhTUKvtkkiAheDBrfF1U5AZTuRWxDIZEkdKQbJ/T1oOohfWeusSmDw1ZsDh/
	 cce+WQpFz6BvpjAUWnC89rUD679ZhS/Ft5l0i1dvoa/5dUbYNHOoTF+780bmXwnyZw
	 WY7t2E0C4ii+cuSScbZKiZ5E0DpOtFYdXl0s4gEDCOYiTmfWrvXMSViFKxM+c8shpS
	 iXuDR4KxRlD5Spg4XSk7+IGHndE6meBsOdgcLD17w8veoI32j4OMX91LSjWIfi6eOY
	 LELtNLis9By7z5VSvERz736V6YaqnwL1yfRPGV9JenjowcqITyDUy6u/tlotDHH9mq
	 WBgtHwmSjhQ0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AAAF50B8F;
	Mon,  7 Dec 2026 07:51:36 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] kprobes, module/kallsyms: speed up large-module
 symbol lookups
Date: Mon, 07 Dec 2026 01:51:34 -0600
Message-Id: <20261207-kprobes-mod-kallsyms-poc-v1-0-0964708222f3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBAAf6Xs2YUmgqFeBT/Aa/GQbje69pGQV
 VFK/92oxxmYWUA5CyvsqwUyP0UlzgXMpgK6+vnCKH1hsLXdGVs7HFKOHStOscfBj6O+J8UUCbf
 OeTIhNJ4aKHnKHOT1W7dwOh7g/Jf66G5M9+8U1vUDyue+8IEAAAA=
X-Change-ID: 20261207-kprobes-mod-kallsyms-poc-377ac1ff9ac9
To: Naveen N Rao <naveen@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629894; l=3338;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=k3cURplXSNgeoU9vCyCISELBq8RGXrAK44O8FEkuisU=;
 b=SDAAiGNfXY2QYesilitsd0Be37dJFKpJmrzpepi0MIEpKM8aukhy8M3rg+N3uzv6g6Pb3FWpv
 RbagLBqAxR1CrGFvKMMaDlbmxtcNmRDOWysWucf07jLkFWiIXK3xOwe
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com

Registering kprobes against large modules such as amdgpu (69,780
symbols on a Ryzen 3 3200U system running Linux 7.3.6) spends most of
its time linearly scanning mod->kallsyms->symtab. On that machine,
writing 500 probes to kprobe_events took 3.92 s (7.85 ms/probe) with
the module prefix and 200 probes took 2.64 s (13.22 ms/probe) without
it. Each registration can hit module kallsyms through
trace_kprobe_address(), __within_notrace_func(), _kprobe_addr(),
within_kprobe_blacklist(), and is_cfi_preamble_symbol().

Patch 1 returns early from within_kprobe_blacklist() when the target
address falls in a module that has no blacklist entries. Patch 2 adds a
lazy RCU index (address and name arrays of u32 symtab indices) to
core_kallsyms, populated on a workqueue on the first lookup of a live
module with more than 64 symbols, so module load adds no sorting or
allocation overhead when symbols are never queried.

On v7.4-rc6 in virtme-ng (4 CPUs, non-LOCKDEP config) with a 32,768
function module (65,550 kallsyms entries):

  kallsyms microbenchmark (2,000 lookups, warm):
    kallsyms_lookup_name("bigmod:<sym>"): 318,899 -> 14,292 ns/op (22.3x)
    kallsyms_lookup_name("<sym>"):        317,457 ->  4,359 ns/op (72.8x)
    lookup_symbol_name(addr):              64,093 ->    159 ns/op (403.1x)
    (2,000/2,000 address/name round-trip checks matched)

  kprobe_events registration:
    cold mod  n=100 :  334.93 ms (3.35 ms/probe) ->  197.22 ms (1.97 ms/probe)
    warm mod  n=500 : 1488.82 ms (2.98 ms/probe) ->  832.81 ms (1.67 ms/probe)
    warm mod  n=2000: 6169.39 ms (3.08 ms/probe) -> 3395.00 ms (1.70 ms/probe)
    warm bare n=500 : 1654.80 ms (3.31 ms/probe) ->  887.35 ms (1.77 ms/probe)
    rmmod bigmod    : 17.05 to 24.24 ms -> 15.71 to 23.33 ms

Tested with LOCKDEP and PROVE_RCU enabled: ftracetest test.d/kprobe/
passed 27/27, and 8 insmod/kprobe/rmmod cycles (including immediate rmmod
after triggering lazy indexing) finished with zero kernel warnings. W=1
builds cleanly on modified files with MODULES=n and with KALLSYMS=n.

Feedback I would appreciate on this RFC:
1. Embedding kallsyms_idx_work and kallsyms_idx_state in struct module
   adds ~40 bytes per loaded module. Would allocating a temporary work
   wrapper on demand be preferred even though it adds a small GFP_ATOMIC
   path or falls back when OOM?
2. Keeping index construction on a work item lets any RCU reader trigger
   it without sleeping, while a batch sees a brief window of linear
   lookups until the worker finishes. Is that tradeoff reasonable, or
   would a synchronous helper for process-context callers make sense?

Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
Lawrence Lin (2):
      kprobes: skip suffix blacklist lookup when module has no blacklist
      module/kallsyms: lazily index core_kallsyms by address and name

 include/linux/module.h   |   6 ++
 kernel/kprobes.c         |  14 +++
 kernel/module/internal.h |   2 +
 kernel/module/kallsyms.c | 247 ++++++++++++++++++++++++++++++++++++++++++++++-
 kernel/module/main.c     |   2 +
 5 files changed, 270 insertions(+), 1 deletion(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-kprobes-mod-kallsyms-poc-377ac1ff9ac9

Best regards,
--  
Lawrence Lin <deduce@gmail.com>


