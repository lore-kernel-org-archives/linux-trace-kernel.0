Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946089;
	b=t9RuKSh2qA/ILVom/ym520hmU2Jl/TKsrMLvC9gkZ550kReZux0Y5FuPFgP5yK9ZeLFD
	 Cg2gbRUT9hbDEPdB9Kn/EURAP9uK2Q0iWqZldGi7BbG579ZAgqXKT0kq6441W+1SZB6ZO
	 1zrIojH/8zwjrMKr0bLQZR5wMsCA4bq/EFX4IlvPT1C80jSrVGjX643vdxWLzQO7sg1sG
	 +0xcpnwb09LjABrzodYBisn1JRcMJFTYBKfGx7V5TxMQFyXXWmqSL85/0WvGsHxHm2BLw
	 q1gLkX3mWoC1mUDca77Gfhw40oRE2Cv2yBkr6+xbNIaet+9oj0SEDeP3rdACg+za9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
	b=YcPkmigB5U6H30l7EjqWZEpx1ozJERodsG34+nTEnR+EX3REXgmJN4kvQhircESfY1X6
	 snBf+eItTwrvXV5Lf2LkfnE7fAD7TnYpjhAcpic9+jCxbGuB6PNXwGNiM3thAP4e3KpxF
	 KhBw2Ri3F4JBprA/DP5nZ64vQmX3/ZTl/LfEvBRu7nrFaB2a4nhnzXu3GBOFH9jZfqrVW
	 bPXMFkuftPbUre5YFlSD1pcqsAekbTp7PFVuyh82sKhD4ZboM+bNKaRW6H9s87LeKmI2W
	 WGIWv0R+iFuzB4VT4kYnjFSpFKXvlsyEC/3PFW1Yx9QtddoSTSHqql0iLlPymSwgFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIt4tk83;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DC8606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIt4tk83
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-387609bc451so92731eec.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946087; x=1797550887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
        b=mIt4tk838z2pY+vQ7hd2eE8wcU3Ksk5z8eUb5C4ylsuFHXGjOU/goKn5o9KZdnC/4h
         PIVe4+MbHECYt2FbQlm9P80q2AIG+VBquPkFNZJTDvxh1x4g6/O6LIHpQ6pqdgtw4uMT
         4KyhP1xkBgOKP0DKU1PYcBY1q6VtQgwb1NA5t24TCWNz0XnLYpASRc1JpwPu9Sk7gZ2G
         QObVA/Y5gbQJ9tEtEOkykqqQSikxFCKp7LFKaJtWOQ8t70uUWQnfwU814AaygGWbLugm
         DgK2L011PSgtIcIT4y76VsY0N1PTze19H2ha4aFbkDm2EO9oOHjcmFYEniNU3uwG1+yE
         a6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946087; x=1797550887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
        b=dsbFejW0Rm4JFLkhAbl7/tnlfleXSk2rTnOsv37JMMRehysQ5o8kKRU27RjH6Ney9d
         k280TUYN10vd/mLpCbefSyBiAdOURAwPyWaPMhmPupY1OOIoeH9WL9++41G9lE3vh1DQ
         dl/K5F1cdlacsjmryD3m0Z3aKejnSkAd/pCwAbMdm1Jw0ybtsDFnhbb7pxVZ/YCXb0Wy
         qC2HV7+Xxl7fitXWcEt0k7FzmDEelnQQ1uxOB/mQbTZCEadBLuJSrubMzR5kh/UPHgSH
         hRKnx5w/5nIIlAaAL4rxmsgiTQc+6mTDy0bzXwYwd8QurQ2m+gBJS0VwfjV7NNsWkgGn
         ZDNA==
X-Forwarded-Encrypted: i=1; AL+hErEU6Z3dhwCW7lWX6sbGqyq41Aqh0+JRI/8WwPGXtA4zpyxO3GOfsWceaPk7qM4HN0UKjttA+UKgnxkYl2cQ+lijpd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfAO1XjtfGdJY0CtuUU87dNfnNjKJvLaOJztWEexZsgz/DfNyR
	rBvaPdi6CRQQ8V3ZRRLxKvZ7m6vDo7jBma1bwKzuixpjEiLfr3TOlndH
X-Gm-Gg: AZFdTZe/R3wzY0kDd0WaShE37kcTYsRKufn6fkeiZmYbFjOcN4InmD67AbxpmWxdIwb
	vlDffe3jm72/ts205ol6Rsv9fgH7H3iUAWXcr5lquVaxC1AfgPUDg+Gy6sFnZN48eUqnyTXFGdb
	ZWoExwCMn3+wrWrfmJVzI2nmVhpzWjkOGoXW7uMYYBNPw053JLx70ej6EJwUYLCzXnVaf+JLQf3
	GUUqvJFr/6ZOmGIqklQwrFLPQA/MX5pX+8dk0kM/6k1z30s8DGClcsK8hyGddzmroIdR0gGMnL1
	aVZwiKIJ6nQqY/SYhRupscEsk4fz96yhxi8e0M1Aam6vzYYRAiWfq+2PHDlC6xvSwcZ/rJJtK4m
	KPsbYpRn8wFlD+mSEDjJFTm/e++UUa/NLyEGOIpX0zGO73eSqhBkiA+rpPGZFT+cuGkPqoJ0qYH
	vDtegt19r++0wwR6fej9EhsE7yItKvhHUni44toNproEBlWmwe6S2l5zE83blmJUN8sbQz6Vl1z
	FQqqBYyTlDnEKQI5RBHDJzbWcp5FT79q8Fz8Kgp3w0pz0T2r8Tu4pxFQnMx7dMCPFlxeh68q2Pn
	/tLwd2EByBpXXHX7yu75vMg+Gya4kunx0KzYi+PSNmE9swLar0AsxHiO00m1oSqJnayzHIaUaGe
	WHfFiRCqYBS+8gfC2+pE2Jrs7j/8x3XcXS+RiSaA0qQ==
X-Received: by 2002:a05:693c:2213:20b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-389e38d6794mr555838eec.1.1796946086944;
        Thu, 10 Dec 2026 15:41:26 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:26 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 0/2] filelock: don't hand out a delegation that was just recalled
Date: Thu, 10 Dec 2026 23:41:06 +0000
Message-ID: <20261210234108.29596-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it.

Patch 1 gives F_SETDELEG a lease manager of its own that refuses a new
delegation on an inode for a while after a recall, the way nfsd does
for its own delegations. Patch 2 adds a tracepoint for the refusals.

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

Jeff asked whether the inode hash is unique enough, for example with
btrfs subvolumes, and suggested lifting nfsd's bloom filters into common
code for both, keyed by file handle. Inodes that collide only get a
false positive, so I kept the inode hash for now. Sharing the filters
changes nfsd and how it hashes, so I would rather do that, with file
handles, as a follow-up on top of this fix, which is meant for stable as
well.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file.

Hungyu Lin (2):
  filelock: don't hand out a delegation that was just recalled
  filelock: add a tracepoint for refused delegations

 fs/locks.c                      | 138 ++++++++++++++++++++++++++++++++
 include/trace/events/filelock.h |  22 +++++
 2 files changed, 160 insertions(+)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

