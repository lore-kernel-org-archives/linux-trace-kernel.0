Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698421;
	b=Q0itnvH7Fe59XSfdaFLLg6HsNwi7nrmZlLzKRKUwO5AHiGIRhqb1ehPsHVMxDABnoEXX
	 ZsKXBbGQKPMKbwRuWvJXf8tyAWJxTmp1wBeT+pugF4e2svO8WVSToUX6T1lygx+aq0aye
	 +UA27Sp0UYSVGMX3kTLkwxuMdvPRde01xgu2Fbac9FlJCIEdAb3WGcpUkLAxYY0/HpGeM
	 gOJEvlBdk+f51svq6fy3Vu+ivtDo9m0M3yCj/S2adFEbKCWjMZ+TmVh9BHPxbJCzWgGeR
	 e3L6m2L56CZ5WM4jEU+OSlRyaPGX91EpLnKwjvdj+8itxTJcesoLqBiaFgxfQeh46KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
	b=G4PxEW2vcPNpPyokOopECgz4s4UN1GEqwvp2g0Mapqzmi8wpfaidhgA2mAeEGkwE0gmP
	 DrbUxi38MN1gGZSv383vnJnzABNop3IbwjK1Kycrnt7pi9VRXM5xYmDw7QpK9LCeMHFua
	 1vRKmUDDq+XyXAmdFgvPWyp2GgXPwQ3acssCGb2Wq19cH4Rj7r0wnke6jn5sTw8hsVTXq
	 g9v1MVQaNFGxkwgixpw1uZMKxf01pjsciKINQKLr0TIxnVnFz9avPLQuoKrxNoA751Eco
	 yUt0BkO4jlXQ94BJEdCCLjFwODv5c7k654TInJS/DZvFguEdT9RCgi/maFi9tzOFhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27FA606A68A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27FA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1707244a12.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698420; x=1798303220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=HenkkhvRAWb6S/GsogKRHnPsxCrkWNGTb1KyfG1Yxxp6Gmhh6D8rHL8+iAY20i/41P
         1gZrJ4xeFo+hQE1AkLTE96jIvHHXhcVo02wkEMHpYR+sUSRKf+wc+kBHsyrvZgBFrKb9
         3SOsmyFQJAtrzvYzqe6sfmrslBZ1EnxaLTZazsh/kAFIQzPf8WjXXh7W+yoiGOgkVKAe
         7kOLA+SWzPFFM8uZztkUr8cAPJUE3R0IQ9fdqfAuOmdNcH0VshLMAo1yrDlAiv8zqDUq
         nKXGnkUGX5GBVnqKZRTeCn7OQfFwNssR8VJlDN74unhox6ppqhwt6hLCCn2je2xarDB4
         Xpww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698420; x=1798303220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=2UFzxz/9oUy3u/kK1ldAggoWCwsfj9VJBkfJ2xr3R62PXhwzsUZCLCZHk3J287btib
         fyVLTRLKCrqmfcviDsYtNJr5GuesEHo0pvWWPe3pEuqDy+qfjC5j7vcwFroAnwkYs/5a
         dRFqCmKYWZ59YPR0oiYsNTAlBa+wwsOlecMoyqMjx5NYmDbADfwdJgLIZzigRxlDLoRO
         5yBfSS39eABAG1yV9g1My1N/p6F1iNWJ3THscAG50Z0U/fCKqdextwnaayedv17qPhoc
         peMNbCLmVz8O/5MAqc/hRzQ1dolf7KzkUagkfjzL2Bf7zczSG/Uyb3ciICPzPK08xXJp
         kAcw==
X-Forwarded-Encrypted: i=1; AL+hErFj9EpeyeP9F+VDwMm6oZ14KYz+9ODwfze/XSCDLERWALdT4ebQTJa4caV2q4/+9veeD/1/oo7zL+QHzmsg67uaUuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGOUh0P9Vdc9nWRVDLsHMbKjJXF6M1zdL56iPdFClTIHzkoZxI
	TcMexn9cSyI4shqPLOhESrxSprqpG/yq23y9r+8HbRb3bowDoE1lWWvg
X-Gm-Gg: AZFdTZcPLc9ulvZfCuHztgiZJTyYPcyLFnmC96L4mAksA3yR2s8lZQVUrgDR4KIjcme
	OpTMucC7ew6LCnlSLr181PXTguhcePHFl6vMkrYi8P9XrJfkvVxsFiaE8575b1mUgG0WoDfwrHy
	sSF2+bon8Zn3Mpt9SBbgPcy0wRdxa9DZ7upfhf1vgiQCfKvtP0JSb4+6z9hWS8lovDwEdGb0+Jt
	2gY0Xok/93iRjv8AG4UT5TRl78aktp9GlToNKk81IoPyxu/7IjNQo3BwyeUEGpSATnVgHu0JKRX
	Bgrpa4YZefCCDPIazz81G+V3X1gjD3CmpK5LzeDpy0sfjIx/GW4IvEHQklQiQ6VtUb67C0R/I39
	MB4jWv32Ci/JH9vU6hvWE8nbZ5Ql7zY00NrkQKpCOqkOVaghjvPgxt5gdnm3sLrMkzou21ZgpuD
	IONo+cfFnI3rhhmhyMfLWvtHMD1TKh8/QYdehOaYDRXaVJ5l2NYt3TWHE4aVHtdwN+cYarNRbVY
	b2OJaFgCIaJ3xAtdZrKCndExxzZJ/CaASrAx5u4hn9eCZHiPkZJp7BqwfhkUnybGhaz24fgFidX
	DvqSSd03NqlxEpMYJcCsO1Ws+5E8/GYGr6ZNnutEma5gjp6f+EnhX97y1xj+ywkePwV7qdLK1KU
	=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr2126040637.42.1797698420259;
        Sat, 19 Dec 2026 08:40:20 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:19 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:11 +0800
Message-ID: <b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697006.git.zong.carry@gmail.com>
References: <cover.1797697006.git.zong.carry@gmail.com>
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

struct afs_operation stores nr_iterations as a 16-bit short initialized
to -1 and incremented on every call to afs_select_fileserver().  The
function tests (op->nr_iterations == 0) to detect the initial call and
jump directly to start:, which asserts ASSERTCMP(op->estate, ==, NULL).

When fileservers continuously reply VBUSY / VOFFLINE / VRESTARTING /
VSALVAGE, afs_select_fileserver() retries without an upper iteration
limit.  After 65,536 attempts op->nr_iterations wraps back to 0 while
op->estate is still non-NULL, skipping restart_from_beginning: and
hitting BUG() at start:.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y) against a 13-server volume returning VBUSY:

  AFS: Assertion failed
  0xff11000105cb0a80 == 0x0 is false
  kernel BUG at fs/afs/rotate.c:491!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:afs_select_fileserver+0x2eba/0x7050
  Call Trace:
   afs_wait_for_operation+0x131/0xbd0
   afs_fetch_status+0x18a/0x3e0
   afs_validate+0x411/0xff0
   afs_d_revalidate+0x21c/0xea0

Detect the initial call by checking !op->server_list instead of
op->nr_iterations == 0, and widen op->nr_iterations (along with the
afs_rotate tracepoint field) to unsigned int.

Compile-tested on afs-fixes (d748d741920f) with KASAN and -Werror; the
fix itself was not runtime-tested.

Fixes: 075171fd22be ("afs: Use op->nr_iterations=-1 to indicate to begin fileserver iteration")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 2 +-
 include/trace/events/afs.h | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 330654ed16ec..e73607418fcd 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -942,7 +942,7 @@ struct afs_operation {
 	s32			call_abort_code; /* Abort code from single call */
 	short			call_error;	/* Error from single call */
 	short			server_index;	/* Current server */
-	short			nr_iterations;	/* Number of server iterations */
+	unsigned int		nr_iterations;	/* Number of server iterations */
 	signed char		addr_index;	/* Current address */
 	bool			call_responded;	/* T if the current address responded */
 
diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 490b433e4395..32c8fd1568c5 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -173,7 +173,7 @@ bool afs_select_fileserver(struct afs_operation *op)
 		return false;
 	}
 
-	if (op->nr_iterations == 0)
+	if (!op->server_list)
 		goto start;
 
 	WRITE_ONCE(op->estate->addresses->addrs[op->addr_index].last_error, error);
diff --git a/include/trace/events/afs.h b/include/trace/events/afs.h
index 1b3c48b5591d..d01245729612 100644
--- a/include/trace/events/afs.h
+++ b/include/trace/events/afs.h
@@ -1743,7 +1743,7 @@ TRACE_EVENT(afs_rotate,
 		    __field(unsigned int,		op)
 		    __field(unsigned int,		flags)
 		    __field(unsigned int,		extra)
-		    __field(unsigned short,		iteration)
+		    __field(unsigned int,		iteration)
 		    __field(short,			server_index)
 		    __field(short,			addr_index)
 		    __field(enum afs_rotate_trace,	reason)
-- 
2.49.0

