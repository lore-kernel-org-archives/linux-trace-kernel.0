Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819299;
	b=z6A97hqOe+UMg/DjlDL3NqE1qKXxNLBwqS40LpbZxHVYu+7J4xWQH14Bvfy3HCVA+yEx
	 moDjS897bYMhLHkhBoALi33+gln00wxs9yQVmr5sbPTi2nAKndU91utgUNPJqLc2vUmpD
	 FRf8Xj+R6iLADqzk5IMmAaweP+ggp0BxJlpUYz9qZlGoE30M5dJ11Q1lKDIV0zsAavTnR
	 afWIUrH7OxIOEFPyvyUVOV5cHHe4LY/XKgO7UcGh+c5urHZK8zllGKIVdedMd/XYwAEl6
	 jC1ogc0OCd/hjHNCsuuOnvgPL4xgMgfLsuHiW0uZaHAPegoXgs4UrfdbmKbnNxUpEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
	b=wfonpPlowlhMjGvwIUwJRfWsJHYaZGAA1KiT5U2DojVCMu3sP3lb8zgQS7yzsH4jOH0n
	 uqCDCd5jgwcz30K8SaivKF7sGh8uHk+Po2oFOH0PcFBaBpFoLiiNVROcJJLjrem9OK5aO
	 gUDqw71GzBh0DyuJd2LQgAiwPnwrEWfrgry+0bHM1+Dr3821aL/EpMOJQB2Qgrv/RPprj
	 g/kez6JwEnqLw8zbqZZAVLG6qkFYmNZEeZRUBfwEqKyqX0xnQ7DRH25T8xPTpOvwp26NP
	 uJ49n4KRGOJPbYJHtdZd1xT9vwliA2NKqpeo6IDVeX8PIXlcL3CA8GmpfrnQpkkjd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998F606A32F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7998F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso2927815ad.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819299; x=1797424099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=QH2eBZkS5MkEckTZsElAehfYcyMkv36KMK+pAq6p70LJ3tX8WxAQXPKZ0haSY0zJ6X
         k0AXkc9saqTAcJpEY+Te7FQWiJc1BzZWbU6FJz4OuM0qH99RmcJw7JQNv4c1ufgfLskf
         RTgjn2AyMR6WkBriYzOWJ0Wq+jZaqF5MtvzHDdBlzQZWAmjuBtXFJMARCQtO2BYo2nw7
         wS/ky7tX+Zq3MrvjC/Y+7wr/Je9SBZlvrdR1Qli35riJefwOpmNChiig9iqddfPqyR9F
         J1L2renRYkjbQbda6VDZljppHU15sXCEc62GXuQIlt7YPKEX+uuHEQuwOma4jWno8Pqm
         MN1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819299; x=1797424099;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=C/K7OlrAeiXqtKb5kOC9oQAu7M27TXE66GpWN/8LmxR0hv8AX3yWYQs8Xe3FnhTv+L
         H41L32tzOqMbKGTp5mdkFes7X8QPkqKBd7+xOxMFIB3i/5gYFwEndFKTgqOj7agPPnS/
         dGZJrRRr2cjqX9Cb9iqtoNum3DF7zT71k/iBJtzwsxWKjnlZcw/1aqsZHglVfb3m3yDm
         Be/wGlE4ZxY16Xt7fSfH3l3++0g4OuREynC6My0kSeyHvis2soPXLSYKif3s3Rloghjb
         2yAMp4JTb0JK9JygyrD8+cQcFiV781FZzojpWe+57+hNRZrJ/QQ6ssjJCRCSXR6xKvli
         OV6A==
X-Forwarded-Encrypted: i=1; AL+hErFQx4z74JXFzljmqv6GSDA7vd4TV3gIsGy5V9N307QGEep0wF/u1rIuquz5TZjAMPZRYsx3tYTR4q9vTNXAqvj5YH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHVQiilbm79YhSPIF+sdH5kSQkq3qRT6w+03eNznfFESC6lv86
	oIauDdyDYmacuWbdZClMjbzu/svPyZq6pCIftuK381zh5oWOPiDAg5WD
X-Gm-Gg: AZFdTZdMDOraFEeuXz/0NLJwlj9Lydg+k5yo7E3dAyYziMqqPPKAIc+ucTqJFYaBrvh
	dTSvEWvN0HoViiZOXwaUBttgraNVwnxfFdf/40Toc3aM+4pLbq5EYwKWJ3tyIkKMQ1kFMLEwrRf
	sPF4a/2GdP1/VdjQy0dSzmk6tVRu4exOFxxpqatBNZPRpg7JxdOhlekgvQVWpz31vR+12xyWOQO
	8g1cqoLf3GTt29lj8vb0hZJ3iV6r9vm/8NdzOsuXLKBBPTkOmZPlQKfd8iVfvxElRwOAfFRxbRn
	/d0urloNfpdxT8NjJkhEDeqhXdBO0ojW/OCdZdtKbybq5ZPw3jAQVOJOaZs4+ndKrdR8q+Rzgfe
	9MdHBb0SAwsTsMihU3wOn6abPodfCbr5wWa/QzXvcptXkTkH8vmkrGQ/mUYP6ua4CZrzXAa8+N7
	y2UQosc57ksWFCEE9YNtMs6APAuzaIb97m7LJRXYSJ46NKrCUF5/MfJQW/ad4ISZMJ+8orT890k
	LralhYANQ7Lz42QfofiKpcvlbpTHirERPax4YmkKPLKtbeS1EKq8snSZNxbS7UC0/qr10VeI0/D
	sJchgjnE9UMH6p/9/AXL6nxfcvVlPN54qGbVh8KjSneEqW9je5jprV2qCQr5AbvJq+1BOSFho61
	ptIuT43US4HymOP+KcwaprjmuX28rWW75wYMBAK4W
X-Received: by 2002:a17:903:4b0c:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f42c421e6emr29146885ad.11.1796819298605;
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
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
Subject: [PATCH v3 0/2] filelock: don't hand out a delegation that was just recalled
Date: Wed,  9 Dec 2026 12:28:04 +0000
Message-ID: <20261209122806.87651-1-dennylin0707@gmail.com>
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

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file.

Hungyu Lin (2):
  filelock: don't hand out a delegation that was just recalled
  filelock: add a tracepoint for refused delegations

 fs/locks.c                      | 112 ++++++++++++++++++++++++++++++++
 include/trace/events/filelock.h |  22 +++++++
 2 files changed, 134 insertions(+)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

