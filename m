Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090037;
	b=1ExfrLq5ZGs576X3QrKeVo6b1KWcingXQNQERf71+WibqBGJGuNCyTbI81LRgyUeg+JK
	 V80HS+Vc8ohqphcZFIKcnTMfkbB4bVRG7bEPIfotOj/VbrMA3mxZcBRvY3tlB6GXmAI4J
	 vkBDzNheNiDwfAe5mWhn8PPGXCO3KHD42oXAB4KQ0TjyC3SgJsBrhwGoAK4lCLVea/2mt
	 igufXZkfWaAPfI0Jv2p2jTGslQZZfJndI52zRWsdZojr7Zt5LjdLibrj9ScyrBPenVEvZ
	 OBLHOzzE38IXayBdu4RV0hzG4fft4xncQf4XdeFlC8jB4HeX93ra6idI5WBB2kYPgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
	b=dYxQL7a0pYwYo6rIWwxelCOmy4lGIRQq5dn+qLFG8Qu08PNm1ecBbRWAmhQTiviS7NwM
	 aFeIcw3ckSb2kkS4eQQyuYKviluwdtMNvGiHqGD0zjLIifvYLrAX0r9+d9pBDmGA2mfOG
	 AqR2ecL3vqDpEW0f606Osq0ZC+78B4RSnBG2G5r6CiFH5lGj14zLdSFxnmv/lBs5pV8WY
	 kbPkNVGvZnoga9Xp0CZxPXjKZ+4qhzErzIKVvA8vTlVZF8hh+UZ+Dk4vVVhXwtJkzr4bN
	 5qnhWXJT86kXC+8EJrP2FYeJ5fMGziUdHioV8qAMGrLA3jPnPJ3WO2ElcBO+T/4ZcSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve0Ip6c6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D417606A331
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D417606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve0Ip6c6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118108595e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090035; x=1796694835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=ve0Ip6c6PuXmLXAgnm5kOT7IL6ePfhNpyzEJX7lDYHywUTBGFUi1Y/IQhbuFdxyEQC
         Y66NzSqnJ477zD6cbPfIcnEQCVrr5+XjzPvZSePYoS1dXTzQQk/+S6awYNF8PrPuFNSu
         aS7BuuAZfMezG7hjRM6gNWwPbZrMasd7Li5wWT4G/1CXrEFHriy4CWXUlcoMXgNByaBW
         5MyxcYUtw/KfVgBiBLw5lkZqXyxvtdj9WxCOC3ZajcRGVegRcudCEHwp2mDMrgT71PSn
         rqHiIt3DAOyK/E9xIlS85dA3RP+ifBaYX0n26GxI8naym4XyezDUe6I+61aazg3nNbMK
         3dGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090035; x=1796694835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=o4oOVbPs5166Y2yp/YFctY7O4B8xV5NSF4V3EX/LBC7M7tZlnkTK76JSzDfmdQCrQk
         MxyCpVTh9oMmpa1aHvDhSJ+Lx5wWYFL9kZjJzVHQ04zHLVWd4jrtSZt3QmvVOJ9pCaNR
         bs+MNfrtbrJ+SNLa7Z8Tfw8rs3fUxqQ8IR7li69Br8fxcQmQwnSC91jGeY6/EUQ5PnAI
         4I90AMi557P71r9QFirteC69hWZY0IBYO11ukswMQ8XQkuLLk+Om9rAZdHHhv34+rFfV
         9HXckDTF3tprWSFZOKyW+QHyPB0YHhd/LifDRyPswmhwBjRilCA18913La/vUC9Aflzk
         c88w==
X-Forwarded-Encrypted: i=1; AL+hErFGMFJA+Oka7yart/pWeAoKL88qE6YxU13H1UenxhAW/rN21J/dlKlN9s+HpOFWJ7e8YldN4G89SmDeexu/nUMfEFQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MN7IJPA08UNECOhfJfl7BuakLyAypx17EiXF49owBz67zMDIP
	208cHIc4dJnK+o1yrVwN6XBEHM5nAxHUFu4itOAc3faYJ4pld1LF5+kc
X-Gm-Gg: AZFdTZejjKDVhNy+5sLrcIRVr0XhmRJEkjaa+eWwqOFP09Ip2p+otljNgvfoyrJlzRY
	4g2Y+IabEV23gI6QLtnGmzATKh8IaEBcxMMbz65tq4I5pIx0Sj/BL2YH1LDkKeFd3VrnlsQeZAF
	SUrgb/aXcEQRn0St1Nck6Mlro2ogFAZKNdlSXymA4FWAo6Jl1sk2NklP1KDJX6Co3/8GKnimM8R
	7LVQSimpqowmdgoKQcO5ZOwbkrKZUgOZWtZmcxjnUcjymtCOzXfBMtV+tqy6i0a5i1r1TdDipgm
	3Rqqsptb4eoUBrJrgdLtwvbIpNvmtLKZC73/JW4arrO3iLbEzgZs81/RSdsVJzodAzZa0n8LJeX
	8L1uKWLWl3B0j9VT0ozmPuNHmy1W8Cq9gpG0J/5J280KR0RT0U69H/2HH6nI3ssrMZN/yjj6H8e
	J5aMpVqSqUgLunoXAedNW+wFOCtnDSRp7fCCW2GAmrf4v7/h6+h61MenjSZ0+Z3/kALiRVte8P6
	Lu6SptaajMuxwIt7o0wZU/JcT7rUMoMP6s5/7JObQDAwMySoFxblJxYpGgG7NkUQdMr4DM8TUzy
	jg5uOs5EWfrQ4O2nEykyIBjxuY8YwcdjtLyCsQ==
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr709797675e9.15.1796090035518;
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [RFC PATCH v2 42/43] tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page
Date: Tue,  1 Dec 2026 01:52:14 +0000
Message-ID: <20261201015240.1017259-43-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON() or as an array size or
alignment.

In trace_uprobe.c, MAX_UCB_BUFFER_SIZE is PAGE_SIZE, so the build check
against MAX_PROBE_EVENT_SIZE now uses PAGE_SIZE_MIN directly. In
undefsyms_base.c, size and align the static page[] with PAGE_SIZE_MAX;
the memset() keeps using the run-time PAGE_SIZE.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit f68b4569af533a62d3da83ffb3141256868d1c70)
---
 kernel/trace/trace_uprobe.c   | 2 +-
 kernel/trace/undefsyms_base.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
index fb7991543db7..d7ae99294bd0 100644
--- a/kernel/trace/trace_uprobe.c
+++ b/kernel/trace/trace_uprobe.c
@@ -1019,7 +1019,7 @@ static struct uprobe_cpu_buffer *prepare_uprobe_buffer(struct trace_uprobe *tu,
 	ucb = uprobe_buffer_get();
 	ucb->dsize = tu->tp.size + dsize;
 
-	BUILD_BUG_ON(MAX_UCB_BUFFER_SIZE < MAX_PROBE_EVENT_SIZE);
+	BUILD_BUG_ON(PAGE_SIZE_MIN < MAX_PROBE_EVENT_SIZE);
 	if (WARN_ON_ONCE(ucb->dsize > MAX_UCB_BUFFER_SIZE)) {
 		ucb->dsize = MAX_UCB_BUFFER_SIZE;
 		dsize = MAX_UCB_BUFFER_SIZE - tu->tp.size;
diff --git a/kernel/trace/undefsyms_base.c b/kernel/trace/undefsyms_base.c
index 37310baf706b..01b4f1913d61 100644
--- a/kernel/trace/undefsyms_base.c
+++ b/kernel/trace/undefsyms_base.c
@@ -14,13 +14,14 @@
 
 void undefsyms_base(void *p, int n);
 
-static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+static char page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
 
 void undefsyms_base(void *p, int n)
 {
 	char buffer[256] = { 0 };
 	u32 u = 0;
 
+	/* PAGE_SIZE may be a variable, which the hypervisor provides */
 	memset((char * volatile)page, 8, PAGE_SIZE);
 	memset((char * volatile)buffer, 8, sizeof(buffer));
 	memcpy((void * volatile)p, buffer, sizeof(buffer));
