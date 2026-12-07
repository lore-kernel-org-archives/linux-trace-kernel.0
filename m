Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677575;
	b=MTSWAk0SQe+QclbXZyTKAB8QFKUgaXLdYLnpIxytrUZAM0xJWJf2ZuxONnKNovrzua5g
	 szxVha9C77HZ4sn3r+nFhSEZvfUSegtnRRfZTjijUDb1Nh8S35btHOehiOn2Vk5jvoDm8
	 nbdcxCnyEE57DDg3uUZijrGtxd+jQR7O0dZB9tTppVuCU8joskmAYRYJXHjBZ6xUMj0H1
	 BvKlyag8u7pLuRoT/E9MQkYQKBYYJV+yDyk/4H2jxlTMLmZWgCnMo8MwUBXc8vfZyewbG
	 XryELY5hx6FJO4Yi2Py3S4kJWhMfpxIecZl/BQmGQ2T2+f2I1tFUv98OsToIS8bPJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
	b=muNisqJfpc1V+lATmrgWSah99xkloJ3LXhfgN9pCA/tDuQMkm7Pj7zKseFo7dC8QZ+O+
	 vkiQGOClwKf5bm3KK+PUm0E6NvOeT+U2apPS6JXyxflgrFl0qWaWioJqatQPfV4x1lt4W
	 kj6W+vVjSc9xc4wwOym96otv1OXKN76S3ua7+OdzNxVQr6rnomamgWzJMUEtAhK47Oi1T
	 L2Apg0Q/bePoSEpuFyJXWgDUjtrIL996JLbgOGxAX6BSh1qAG7bPUHRtyUrKmAT0Wr3eb
	 t431N98SQOEkpBioz6mTZ++CQ9wp1DMou8Ze3ktn6xKKD2ISqnfutZYaCA6C4FHWoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEEB606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55b8cd4e2abso37314031cf.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=EjUd6c4K5w/1C6nW1Js6DZslhgyCC+JNv6R3zszbYLzOAKfQDP5332FvsqWCOm7ppD
         bLHYSb3a2cwy9kXK84B8OeRblF1ffRhCS0/6jd29UL3vqR3Soi+h5agpL8mjaqyccq4a
         G8AswH3CDrajH6CF7jUjB8T5phXk0FipOlxyymf1RN69Mn+ykfUuYUxx81KS09MwirNg
         RKYRlclPmaeSxGAtUo54EB+No6ZwCbmgbNFDUylLkYtZPlcDirWwaiagvuJbdTMxykM2
         hOj2dvBkvH8jYOOs2kXhXzLWalvljUztwzIvvG8oxYP/+XtbnKg1sAZYIFlwlkKCTtjw
         Xbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=anghEgD+NvrPolGUzK6dw0TNV9hHIPyadwZ1Q9qcqgN/XX047ZVa0baDeHGL5wwye2
         CIk8dQzxQ4ChgK/13HkwfZ+yzM8IBtT5V7Lep+sdudRbjqxdHHuQ8M9nOmgYhauAr8de
         w9SOhnv2nrZYavZInHZNyhmNWHcd0yZLcNkOMbmgD31td7Y8ovuX3hQu6NI2QTNrP4um
         koap5Mqh0SGW+/A/yjg4qfzAaUrayCAOvCKTOpwg9MBPT1AGCEErbzhT2xD8nKVBYDdy
         cJZy5juvdu+O1aT0YliAy//fVlRzRAeIfc3bTZru3pMLri6uvP5mJoJjK0eiy/J8ft7h
         8a/Q==
X-Forwarded-Encrypted: i=1; AL+hErGwNPnIBffNo2EdMqDLCirvd5LT0Lnmn+V1EnFH/WoaTsBVwJkJF4azEg7k/uUiRrNbKAffP5YVQSW06fwvA4pds3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jxVaP9fuZUJkySwAFznz65ZSoe1yDIKUxKbpSU3V+8ZlBJnEc
	PzPYYOccozWqSo51ZqjqPEmSytiBem6hBB/7EJx1Aj84J3HMJ8kgIMZA
X-Gm-Gg: AZFdTZf+h9suSZsdIk0d4TcObknvVzcxGrVsxIPcttDLRvgLyJg4GO9CCaIJhEZkXRx
	eqnE75hwfJ9Qsm5p+YYQjfZ5Fpk98RUFbuEGF/xsOjArlcnh4CdHPi7ALKgsS3Yu/GmIGfZnZUN
	uF0WQ41KszycjNnp4smouhYDbovMglRnzTtTH6LK3hPqStXcJvEipar5IqUJ4NDmkZXrRKXD1/0
	ScXrDdyFEd5buMtBp+yo8rLV6cGKsWej1nghT5fU6KbvJqA0+R7ciNGU3ZDzhE5btayas2NU2oV
	HLumkzzdnRKDDZKT9ZUUH83IhBobIkGVWUUrLfs4mBtKI7yX+KnmxRlIE5sBg0G5NAMfO9Lp8oe
	ziN6AmE8rhi1RC8DfZ34H3x7dtXD+d9t1Hohqv7fAkckOlTwaz1J6pcy860bybXPjKK5NazJdW8
	LYeTa6Ibiv0KIJ2oO1ScXzQFokAWNoI5Y1o6rtHenErm2MpTVUCQOTewob/zDuTemKY/zrknbtq
	u5iTiPVwvAeaI3VXEuolCIc8FaW7RDxDDtVr0o8bRCMXpaLqOrQxf/vQiiieEICKrm0YPLdCGJY
	hjmmtuQmzijhzj2jzpkdrAuWKo7egbXkZQtiOtes02vl1LYb7a/3N89LEGwMd2C4PP8lI+YsTbF
	edf+fsmSj8qSrlnrs9TQraj+smL8Rkpzr5Z1YBX6Jk4TEpHkT16pqbba0RVzT
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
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
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)

