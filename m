Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291585;
	b=tveo4ndP7aV/K1KX2/MD7PyTJl67ANDJ+XnOZB28Le58ZOHScOc9ZcZI9vXgy+zObBuQ
	 UGfBqbgh2Qeg7m7Ma7Nnjq93f+5QjFCiGMam0Rf166+x2MjTOJWMZamYEiTC1YepwshbJ
	 j9ROna7IubbaRtlm0xPWIAc0T2R9kKCyovuTdEB5qALvhjfNFrwoOlcz3E1JwYkotiQT8
	 e1f4QxcIxnnlTSRKSlrfX7kpoV9BKbfERnKLTFm1uOBDPF5oNzC45IN+Tu/hZ7HBo2yTs
	 Es6S8zMGfEBFzcIHkZC5tJrvbqQSbeOoWj/lPonCWpzw+FrjN5LXWbS3ywGMF3GK1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=y9x+kAUr3zdQf9kUDM06lMT25lXEPrgHddjFKSlin3WqUnt8zIi/Zz9/CSsMPa+rx0E3
	 iEifXEQPY/0MXvt0mhCC7bsQma5IDQTVwmbeggpEUhNfuPo9F3pVcpBD2qVnT24VCSAi+
	 2U6U0tTXGwys8BivRp1PbxLl47HDoGg0CMeH85lCiaHAZo888dhcPn+hYQwcD4jfzmvT2
	 /JTpkx6WAeNoKldj151kIFQCVEW77/F1TUv23D7Y/Ks2CUzB5kkBsGuWom0vlb9J4aJyo
	 T0MKXCFDaffcbyWpU7ZHKs3h+9bo1mb2eSRndkrigECwRoJsu7wKaGMclYiTb8IxMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3mtKRrr;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B65606A686
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B65606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3mtKRrr
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso117187eec.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291584; x=1797896384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=Z3mtKRrr4r5C9+HK701t8x/grw6XdbzyY8/vOZbEqBA57uxjbwvHOClbY/gTRUq2Iv
         OxI3EDMFXKYroWpf/XAv3zqWoM9viGpanRj0rEsG9ZAG8wzYCWOSv6J/Fa5RlsAHzeIb
         kNEelJl6YX90K8xzvarWdZKJuox1/1DUUQmHVcfdDOK/wuZ96mYyHZiO6JlBlBYLIiQr
         EuaPQwOjAxCb5447GV9X6pZ//1UEUie8g49NgCeNerwLPQQaWihw2VkiIxSeQLj61Fvd
         5qB79iW3qcNYKn4dB0Dsf9CaCZvxm7Rt0VCIpmFWZRcmnT2v2caAUyeLumeQ650fOCR9
         3JUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291584; x=1797896384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=abPilG+p2Iz+cO8SeRBRl5lhJ9Oe3gl+yickhG5+IEnMQY0/BTcFuygLwuZH2p/458
         JLmWK8pUgrImvX0+GrQWxUycXItOx4e8KFazJFirBFlNu3ypWWcJa7rexn4BsKcfr2rR
         gRGlQyOb6xGIrlsV0dCA50tMJ9FeQd7EfVd64uboaMToqKXUVygIzMea0QDjwyGPCF9m
         mMgC0b9W6KThxjipeIXe4kPAw5ox83WtmK6adZr49wrbeQs0UY8RJAMRf9Ma6d/fw61B
         0u+5auGfHVlDdUmSq+9Vs0U8u5qrEmiZm1kU0xmeJBxyf+hVh5kusA2nu5uqc0nVvbv8
         civA==
X-Forwarded-Encrypted: i=1; AL+hErGOe7Wb10EWytFNA8bYRaSO/hvCfI9ohqKY+5rO5zs2PaoUfj9arZiaTBAmTxCcN7jYDsDHb4r3qzlQNXSUOY+P0fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bQA3Z318Y1HAEZxY2LoCqqMsTy8lla7QHdQX0SzJcp93PvXW6
	P9Cq79id4L0gi2TWJEQ/4hJy0py8zti0LMcPj04fLaDS7U3Qo6hErBjlrdWuDNe7g2ydtekDje5
	ohJoJFIYFsg==
X-Received: from dybfx29.prod.google.com ([2002:a05:7300:c39d:b0:387:1741:8d69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1803:b0:386:b494:864e
 with SMTP id 5a478bee46e88-38a40b346demr416202eec.15.1797291583840; Mon, 14
 Dec 2026 15:39:43 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:22 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-5-irogers@google.com>
Subject: [RFC PATCH v2 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

