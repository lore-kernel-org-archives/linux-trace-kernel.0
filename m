Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791007;
	b=NuBYOMIapa5v3gXYxP/O7O8mTTRBCt5plxs6Z6rTuS2CII3GNG1UcmpIPc2NT/N20N4V
	 +V5nd53aJ/CJO5UQCvMhIHlIgC4q9T28xjpwp3lvkLb502qP0HJ2twNuzrAKZQUsMtYxX
	 pd7vL5oqD5S096JzmoYhDAR/edtV+oM99RDaKmbx7Mb2QthlryJ+Hf0BR9rul/SqKYJd4
	 SFEQpDJKMd2nF90RVrJvgyW9581eC4B6buBf6yJFtTM5XtrrBxajPKy5DcuLnsLL9w4yi
	 GvgprymEceHhEjUHrLGf5wRlnqCmppnZPQz6Gyk5iEtoQBIR94in8eh4JYHiIuJ0m6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791007;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:Subject;
	bh=Hxhsv0p3HbAjHFPuCassRFTj3gDOgUlZvN6niDqqmZ4=;
	b=ND/SYKynDU1EF6hcpmjVeGzmbNY8e6N1BSYxTdh/EdyE6QY7wT7e5Ze13b1IZy31dqiY
	 +ogxOD0HjahtMPTa7xhuOZiy+I5E5G2qrzMN7qKUynWJZwP/RmWPiFGVEjFwrfefiY7OK
	 9NS9rsei6HZBuLD6qPzYccykn0miWvstk48MBkVt5qiE8EYVg9nL9jflUDCDXzSfqDmI0
	 PXQ5ELB+GY3PxDLcZVoHYiJ65Y3+mpj6QGTDqxRWovS8ldVWMQhskOuT8uZnpSeB/VJEF
	 v07xyrJy+vYuxwiSx446jhll/OoafaMsUqAfxRSB5ec8TqxC1uldHu0YrMW/lGPnjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JPm5tLr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046DC606A31D;
	Wed,  9 Dec 2026 04:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JPm5tLr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F29E1F00936;
	Wed,  9 Dec 2026 04:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796791006;
	bh=Hxhsv0p3HbAjHFPuCassRFTj3gDOgUlZvN6niDqqmZ4=;
	h=Date:To:Cc:From:Subject;
	b=JPm5tLr2w9iPQ+ZIl4FkOf8tUhhYInEcsVGNBNJ09U9s9+VBIZ1a6H0VCQnJaow12
	 QNULu/l1bWPn3zAPsa8T0iP0NMY4Ai44xyyo4f2ZoQZqZ6dFPr6LWoE2LumfzkA8MU
	 Tm06bAywY0JUsTr2qCa89KtbI6+d0BrY6h22L3tk=
Date: Tue, 08 Dec 2026 20:36:45 -0800
To:
 Masami Hiramatsu <mhiramat@kernel.org>, Matt Wu <wuqiang.matt@bytedance.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Shashank Mohan Jain <jain.sm@gmail.com>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <11c3ffcb95c54bd7a67b19d3f0ae678e.0@linux-foundation.org>
Subject: [PATCH 0/2] objpool: fix nested pushes from NMI context
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

objpool_push() runs with interrupts disabled, but a kretprobe that
returns in NMI context can push to the same per-CPU slot in the middle
of it. With rethook-based kretprobes (and, before v6.14, fprobe) this is
reachable since kretprobes moved to objpool in v6.7. The nested push
publishes slot->last past the unwritten entry of the interrupted push,
so a pop on another CPU can take a NULL or stale pointer, which hands
an object out twice and loses another, and slot->last can move
backwards, after which a pop on the owning CPU spins with interrupts
disabled.

Patch 1 publishes the entries in order with a cmpxchg() on slot->last.
Patch 2 adds a KUnit test in which a pinned hard hrtimer stands in for
the NMI. It fails without patch 1 and passes with it.

The race was found with a TLA+ model of __objpool_try_add_slot() and
__objpool_try_get_slot() on one slot: a task push that an NMI push can
interrupt at every step, pops on another CPU, and recycled objects.
Memory is sequentially consistent, with one level of nesting. TLC finds
the bug in current code, no violation with patch 1 (up to five objects,
four task pushes, three nested pushes, five remote pops), and shows that
a plain-store version of the fix lets last fall behind head. The model
(Objpool.tla and its .cfg files) can be posted if that is useful.

No earlier report of this was found: searches of patchwork (objpool,
rethook, kretprobe, objpool_push) and of the linux-kernel archive on
marc.info (objpool NMI, objpool_push, rethook NMI, kretprobe NMI) turned
up nothing related. lore was not searched.

Testing is described under "---" in each patch. In short: KUnit on UML
x86_64 (4 CPUs, 3 runs before and after, plus 1 CPU and CONFIG_SMP=n),
W=1 builds for x86_64 and i386, checkpatch --strict. Not tested: real
NMIs through a kretprobe on hardware, weakly ordered architectures, and
performance in the kernel.

This series was prepared with Claude Code (Anthropic), model Claude
Opus 5.5 (claude-opus-5-5). The code, the test, the changelogs and this
cover letter were written with the assistant; the TLA+ model checker
TLC found the race.

Shashank Mohan Jain (2):
  objpool: keep objpool_push() correct when a push from NMI nests in it
  lib/tests: add KUnit test for nested objpool pushes

 MAINTAINERS               |   1 +
 include/linux/objpool.h   |  37 ++++-
 lib/Kconfig.debug         |  13 ++
 lib/tests/Makefile        |   1 +
 lib/tests/objpool_kunit.c | 338 +++++++++++++++++++++++++++++++++++++++++
 5 files changed, 382 insertions(+), 8 deletions(-)
