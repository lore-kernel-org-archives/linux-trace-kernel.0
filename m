Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673045;
	b=jo6YIoy9jVnZ8HCcgIxAKGvMidsaIIpt1x59ZysvUi6nj5EFB1GMCuG5MIusEIBAZNQB
	 fsb3ApskPkTmziJ7KYhxs/DwPTLVvWx8F2zwSh8mk1WSUNW4jlIOcsunTXwnF3H2vU5YF
	 LKB6O1f9Oi23F80Sd1ILa/JsvkJDbzwXCb2Y4u8Imh9i5DHPwjI8qHqQg6a2IR8Ic+Xav
	 +LW2MJcsR3TrFH/pNDSisdJKO4zjbnQjv6/oILCvjPXmdUr5O6ulQaZdSkpOmEDDtYnGI
	 wdMDsMdGlpv7+AutxaHxmXFEhHYMn1956tVeXG6cmQq8OAUki6ZbZroUw9XYhC4PntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
	b=iCkznBqo/xCL/jwgB0sugJ98kn8o8BHHXP0LsVDUdt4CXrCY7fbl32Wx3wPhddLwYVi0
	 XmoY8APKLJGgz0H7U7DbwKxkiD2dcnbsokFRXzp655p4NExFsq5fKxFVaXY6dwi581bvl
	 DTtVzq2FnBfrSvui8V4arUlKTH33IdXR5QEOs2x0A03UHJ+jKfHbUnVcUj28AtR8d8KCM
	 UygBJql1g8ju8IKy7sCex3V+GAUp9GllnCiExQwwruYlhzVVrDXZttlS9sDU2sTi/kGAK
	 fGqUMql8tmx75JiNdiHBde1Q9ABYBODShfA++1mfcSSE5PZd8NqyWSUrRcnPdIyR8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6Z+QMTn;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04DC606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6Z+QMTn
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so413180385a.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673044; x=1797277844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=I6Z+QMTnFpN0qrj497qBDa5qfRJS8cP5Wpa4Ghx+sbrXWv5cDDfPZBmARYzzpi12ON
         D1pusOZConLXQVNc76pfNrbs6gO0/p9zNJDNwWuPt4Sj9d89rS5vpYtTr/E2Z2hzgEL9
         VERUVeLqM6HHmsoHq4Tp5RRthhQDjsAMwgCJuNAPto5MV8fjkiowOx8OlfJGDgWquQYF
         /Zfrx9bE8YhWdS4RJM0oiruf/B+lO222slLSX5pKiF2teVQITG0WJUmVm/uhfr8eG6EQ
         fWiiEJsNFiEoKKOSekq92ONTQt2kMRJAxjz5+LGndSGfPMYkruAG3CeRay1O/GFOWTwB
         DEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673044; x=1797277844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=Q6ELVVG8vyGiWKyBST45xUyFZ52Dy79Rl8xgZnKCH1V7Z6dAD7Kt+WJPKRP3fhHT0g
         R9E/xu9h/0go50kBEPZTi4HtbsRKH4mZbQo93+bHdog2m8MpXRaoelXAwtbH91yuFTvH
         W++FsM52ZJFcto/7zboVgLezU42TV4mAnaBNbvnUN6CRG3VulXJOQrbaU3Hmr72tbjmh
         Dz3rsUMJ3XcKHFCvsqPXPZA0M0Q4OjtSW2GCN+Tid0VuGtk6E4gLG4Ys/Iixjeg6UnzE
         JkPiC/OjJnMGHwnbOnC8x4IPwQuw/100yiNlhkW2YL7g6S8pTCHNB/sdyxin6scHQEJ+
         eL9A==
X-Forwarded-Encrypted: i=1; AL+hErHF7lKKMp43qnaEXEb2pTqcKc7TXj89OSJzVxAQuAHnp5ZF06VHWTBvezayprnCoXwHmWatBcAxaYqGclY8sIb9A70=@vger.kernel.org
X-Gm-Message-State: APuU4Z8305NDkdNx1o3VLTZyR1DfQNlVWkGpRjV0Tg5KzoeGsy2raMl2
	KYhVpBP0g8UKOR+MKajRgWN96LsOzayeIL/a5gMzbaxbHW1Q56A8uRgk
X-Gm-Gg: AZFdTZeOyPRSzSBVOnURRb7WHjZHSaR6eCX0vIbnlBYqfilYGRCHOuma0FHMV8VoNtF
	HwlJl9ZkqiXrrLIdKEpFjUJSnjoEa0UTRKtj+RQxhB9logSvY4Tsq/d6CxJ9ryGM3m6Gopq9ViP
	0W0A+DQepN1Pty++V6TpKl9ui+XO+yoaIyXZ7vloJXtNnaiD+rBTAHdiV/hR5f16xTOCCEaSJdF
	vw3w5qAzJH4LNKVaafMCtRLMEPWxs/plG+sMJvyB0W9V51Uy2ySXJFjSs9uBNRrW3qBqzuzOluq
	LFwRO7sibFCR3RBeYvWG6J5F7/AVyoWt342EeALImV+3JnsPHq5AAoZWfCXSLZ4BaNArytcex/Z
	TnPNFbm6/D3cf6D7jgBUDjDqrp0DbZLb4AdJf4r5B8bvkkDMw426EQ1cCduonGmq2AcaffGS72y
	VJKAm5oscSwZch1QSu2g8sROTEvb6q/ufC0pi/3Arez/2I1gkdGqOzBT0NizGvlV6q9NmOCCFs7
	+HZELMFgsO/0l4p/pdP77kjS8sCoSPChlRQ25JUkU6BUUvOPjYPHZKD37G3QPthjcYrSOOpiRNz
	kujdqlXJB1rMJKTe8ekIGbOfD+d/+FVpY+HPEyDkdRQvLyg+uiPLsRPRMuODfpKBoUrrZ+UUHlu
	e2SSZuAIoMm/Q1EnMED5+HBiMGA3GN45u1Cc3sg==
X-Received: by 2002:a05:620a:a209:b0:94a:a844:6481 with SMTP id af79cd13be357-94aa8446542mr493712785a.26.1796673043545;
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm1001366585a.40.2026.12.07.11.50.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 0/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 11:50:35 -0800
Message-Id: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

Version 1 linked the node first, with placeholder values in it.  Masami
Hiramatsu asked for a cleaner order [1]: save the real return address
in the node, link the node with ordered stores, and only then replace
the return address.  This version does that:

  Patch 1 adds __llist_add_ordered() to llist.h.
  Patch 2 moves the store of the trampoline address out of
          arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook.  No change in
          behaviour.
  Patch 3 is the fix: prepare the node, link it, set the return
          address.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 214 of 59777 without the series, 356 of 53630 with
patches 1 and 2, 0 of 54696 with all three.  The kprobes KUnit test
and the kprobe, dynevent and ftrace selftests give the same results
without and with the series.  A KASAN and lockdep kernel with the
series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.
- Patches 1 and 2 are new.

v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (3):
  llist: add __llist_add_ordered()
  rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              |  8 ++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  3 ++-
 8 files changed, 44 insertions(+), 11 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

