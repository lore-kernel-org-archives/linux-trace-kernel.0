Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698418;
	b=CHdbBpqi8ggql2/rZ/1M5urQemqizorIgahiz4CMvLAbEx/m0GyodrVs+QXfJdFrwCGn
	 Bl9oYXO7s3Glx3yC1ny1iafsCzDEnyGI7bvS9QMJr0mlasSL+EQYIsPckX8wFSZ3T6wXN
	 IZTLQUlOf/InyRvH+3H3cGCe3ILnt4J6UOnydIW9bTZPfGDjZDvkHmJ52yF/MOaqjSrAA
	 bEs+8Iek5QMcKGu4Fo3ywLRcmCqYPbHwW/zFJlVOv+GEcN9Y++PA3V5MvD/aznLRZOfmx
	 IXH24X+JIX/4XPpcOUyoYvBOh/0r4BIW/NhvpBlNTfMetNhrlw6Aujf9xGxOxlVjzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
	b=PrYt6Tg0fQ3l6sqgq90MaAb3+fNxYzJEahGR4ZQdfMpUpu4pHrTxgmUG7V5ascru2VUP
	 4yhIAPwl6i1XhvfOEw1e/PVkEvcbC+d2jkKdwoMNonynS7v9ykBewxUhA7CYtlBXfqhOi
	 N4Mu5MYE+axQ8oOk2HIycK8Yx8cksN9qWZBnJk1yPv4KlqoL+l7lt4oQg1ufe8IypTAjk
	 PJ+d0V97x8lkuH5VYEThqWJSPFtyoXHuRvKmKOEXhEWfk5TJ5tBpJMQ3nLuNuvnbAF3WZ
	 OemXt/ja/TSgnCjkVcfOT1bMALBUmBNmUucmyiV3vzP+IZ0ZoWnElAHNLjx/fXZBKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AD4606A333
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AD4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1859324a91.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698418; x=1798303218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=Z11yvTdZWSZH7y/ZeW8ZFyXrybSeVwcaYatfJ2WwA2AwKTlnbZaJSBdMRjRK7ZF6Xi
         pPQXLHKNL2owNuE/E7HohsYsLCOfxyFnn2c/dlqq8Ms9ePatK4gjs0dGuaN136u38LQe
         /GVEDHL756QUpEP6qvtdDwOoznS2Hj5wqdut0BfO+8WOVJHT8fvKp/+Rko47yz+XVblz
         el9fQh4NQfk2zwGeQ9IhwlIpX5HU0/j73DEZUifuZP9xRiS7gULvzn9Xqmk2rMIaOeu+
         gs3XX0EHZdFk8RP0HNoPZ8x6/4fPjIMEtCUzCwJswO0NonAFVc6W9wOu7z7kiu44FggY
         qymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698418; x=1798303218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=Hkl7aMV8ZTe6yqY2QTR2Ucf2+wMPcdyvlBJ4ITstGCSSUq+PDnYOwB5qqloCVStata
         G6JujOPscVsgOMP14sCibkhIM627qGFGVLNM0+D+05Sx1seGvy+IDDt6PpDRJ7enWxsf
         LR+vunoLK+LFNOwk64CQgZqOyF4ag098v2WZuZDAe7euiT6p3xG2YtpnleUXL7aObsE+
         /h0kSRz6zBf/nF6ACId0Nj9LlrfuajFxa23K2S6aWVN+RxIhZzWoIlzaoqOAmV2E9tz7
         /MFoKg8tDTG5IR8JCq/8b+5SbbQ5zverb/6Vc6SHPr1G3wPRPWfj8HrICz9OFJS5l5ht
         /FAA==
X-Forwarded-Encrypted: i=1; AL+hErEfqVkpKWc+ymp9pG9KirZoWvmp/pjdB/jPse7iGkO51BJvAtbLc2xiuYbtXQYL/69I8f4qEBhbUHluGg5gW260U7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjTL7qZZHwQ7m+ysN1ujrrvbPb8bEJblFpLQH0IIxUgLViJej8
	W+ysSYn3n0L0xH2DnOwl2FGrDiTZkq0EF1GlfTMojQdPzGtEiO70Merr
X-Gm-Gg: AZFdTZdFrx3jrm+xTwyZYS86xMK5oHaiRF4+YKLrqdmnDbPoEmUSHi5u8FlU6P7wDsT
	hA70Y2iU6hthrJ+VQa89fJhPD0qwXEhQRCqgRCdUwOoTPYvqntpsRMKu2rvZeGSc5fp8oqiVmS5
	xbTMn/unO2BSJyCKDYYDLTy8Ps6rZmxTsQZUaQMV4e4cI8Wn8eEMszUBexppu5btBcd5mAjJK4A
	o6zGuSB9eKNZ8ulYYpkySmYUJHuOAaGpWsVIpSKKcPP61O4oOSENjTwNF2V5duQtJw06Eq8onIM
	XyNxRo0mMaM+JLP5ftwXZVJEVgrgnTMjo8Mu5qK5z37lYZfnaIYhpF2+z6d0L2OwaMJiNroz6Qx
	Sgl5TpQD8tcLlgfkcHERDY4010VjnsYIF0vZVktjE2OWr8kA7GsWfm3frDtKqzu0Rh7ZwIB8Dyj
	A6ohUgSQFO0qlXVk/6iJT4PwOGZd6632ypiPhp1SD/eoZo81NTkoXvdN7lJ20TTriplpTMjFi7B
	uyCvoY55ogjZNK2VqpAFZA/2TH9C9nsz9bRykOaITZ35UNjZJwn0yP2Gzcvj4GBJSf3Mj6tMPT6
	czreQa+dhxxPRti9c4KLu1yl6hh0Z5ueO6S7b0VumUwiXTU+gLTl21UhUB92K4XLEgwXfzMEPqo
	=
X-Received: by 2002:a17:90b:55cf:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b9b4247180mr1655473a91.40.1797698417642;
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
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
Subject: [PATCH 0/2] afs: fix rotation counter wrap and unchecked retry sleep
Date: Sun, 20 Dec 2026 00:40:10 +0800
Message-ID: <cover.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes two bugs in fs/afs/rotate.c, based on afs-fixes
(d748d741920f):

  1. Avoid a 16-bit wrap of op->nr_iterations back to 0 after 65,536
     retries (which skips restart_from_beginning: and hits BUG() at
     start:) by testing !op->server_list for the initial call and
     widening nr_iterations to unsigned int.
  2. Check the return value of afs_sleep_and_retry() at the two
     remaining call sites in afs_select_fileserver() so an interrupted
     retry sleep exits via failed: instead of starting another
     iteration.

Both issues were reproduced on v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y); patch 2 was runtime-tested against the
reproducer and both patches were compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Zong Cao (2):
  afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
  afs: check afs_sleep_and_retry() return value in
    afs_select_fileserver()

 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 8 +++++---
 include/trace/events/afs.h | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)


base-commit: d748d741920fe3c6946aab70277cdab78736cf70
-- 
2.49.0

