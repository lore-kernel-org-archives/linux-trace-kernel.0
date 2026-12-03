Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324428;
	b=d0gCs7CkFFwimpxHR9NAajOdM1dh5L/+MkAgvqnUZgRgmttlc23nmMtZuUrPSZyH9S7S
	 hv8ZHmxlgnVZkCU1m1aOcq4pDSsdPtINwScUl3xbe0kJ+ucAjIm/hZBMUHMR1QYOlgFs9
	 r53jifKZNDDuefXibiJRgBi3zz31FomJ68lsrhhyHlaQwW8VuTfXOqrI3YUU4o52fn1kg
	 Nj/cCp3uVmEPGiBd1PElaUTjwKC4oj7tR1VTSWigKswXy6h1hujyVYindOujpG61udJs+
	 vaPoaWCBuAu6WyUl6a6mf9TyQBiTJEXM+FxB/bAM0vM4ncRAUTFiOb4p7iyaa8MRFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
	b=TJd2jHM0QA1p7iPXE355ktU/ITdfVnfaCmru1B4Kh/66EXhsIZTjBun51L4DTgfiIdRo
	 E6q3rKPycNVD8VlGQdoHnQK39ImTDgjW15lttqZLWlDekmx6CRw+Ugvu8Py05RjhaOzIA
	 TRfl56JQQtmX2sQ2moo1QUahh4ZX+numHmE0qsGy/ksDP1YylqRlII3RXJxlmu++bTuca
	 84piED8w6VpK4JVtNeS3EJONH8ICes+WZOMuSumgEAp8XiVFjdAXrrdwwOXt3nkKoAfr8
	 tQP2LC+pf8ct+G0dH4HF1j5aCPSFhqOdGT5XGr8KszvpOfc/WpE09tWWrjclOmLqIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diCqtvA4;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D26D60A3801
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D26D60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diCqtvA4
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so121923f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324426; x=1796929226; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
        b=diCqtvA4qqdfyWSOXqOoBWAGYvz36LvAyUZhA8rF0DCxQ4SWvd1gMmgs5/BG4G2/IA
         0dz493kwpYIzDVzmvZsWv4ZxOu8JKhRmjChe0eg7Q/Sz9Do2SBRTe046X+Z9Eu63xNrt
         N+5SZFvEIvQ5hOclFL5Grq55XTBwz94raY4Q2qYBojj7xDNdeCU1EnPjhYkPmolRrYrc
         iEmC1q9+LqT+vdv7hVM84mCWH/VuChaCXhndkJCCwPBEeAocL6qEHKPjQH3iz1wrGPju
         9tuq019QqM0ZtSel76ELtx65KZQZEqcAi2dV++V0mjyyDpKuOnWZc9M5NCAAz8F0UZ1E
         KxTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324426; x=1796929226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
        b=pHgkA2z3rMxgJkM3Vkmi9Gj2YSAV/pRKA+5x4qu66M+PrPLpSCBIfWHWuLjyxwV0bK
         eoJS7o5hlPeFttFJqnjVTMr9iWFrvVpOFr+j0etHFqR5ILeI0Bb+XWYsi8sKZUu5pw7i
         js1UsgVC8sM472lH2UlsvXZdgBoY8HNnhYY/1gLG58fwZrBk2Ehpk6K7VYgq7BtagqPu
         +PAMPtbtpkxt5p0e0jgtdYw5gY8mkypGfG3Y6dxhDD8a5PAiJa29BQeeLZ++UAa/C8L3
         IsBkD4KRukkjF6JTT9EDqhF+VRbLPVmevif+9S4ADODJKSioZv3LarSs09d8jEYiF0SG
         BGHw==
X-Forwarded-Encrypted: i=1; AL+hErFhBg30ETVZyYRbuFw5nRq5G68yT6egxVptvp16hVdjXRXNowQyHCgXJ8bUrDUm53VjKtZyWjNArACYZO9oL+7sd40=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5ibxIjjNNe1LAPAXs8t/UjXdhp8T8XLc1jEx+PxB/6nG1FBH1
	HgZIH1cWgKAGne/AA6QKx3rBXh+L4GH7o6FClpbTSYlG1ZUf9QQg2zzlinZTJWW84+IOeNXbk6G
	oBCjGdNAhpKP+qWH4LnTNsw==
X-Received: from wmgi21.prod.google.com ([2002:a05:600c:2d95:b0:4bb:7ad9:3047])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bb88820741mr949615185e9.30.1796324426058;
 Thu, 03 Dec 2026 11:00:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:58 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-11-vdonnefort@google.com>
Subject: [PATCH v10 10/19] tracing/remotes: selftests: Prefix hypervisor folder
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Rename the hypervisor tests directory to "00hypervisor" to ensure they
run first. This prevents the hypervisor tests from being interleaved
with other remote tests which is confusing.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc    | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/dmesg.tc   | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc   | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc   | 0
 .../test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc     | 0
 .../test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc      | 0
 7 files changed, 0 insertions(+), 0 deletions(-)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/dmesg.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc (100%)

diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/buffer_size.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/buffer_size.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/buffer_size.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/buffer_size.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/dmesg.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/dmesg.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/hotplug.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/hotplug.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/hotplug.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/hotplug.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/reset.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/reset.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/reset.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/reset.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace_pipe.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace_pipe.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace_pipe.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace_pipe.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/unloading.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/unloading.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/unloading.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/unloading.tc
-- 
2.56.1.915.g69d5ec7298-goog

