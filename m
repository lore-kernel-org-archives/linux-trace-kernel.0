Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751667;
	b=3P+XPzxChkNa1UiM4jsi9UUEFTrU0gLkmC4vn8nQowh8Fwfv3TofUb7NFkY2VRb6IeCK
	 calk8XMIKXVUN9zVzOF2Rc9l1El/XFUtjsFIjl9qHeZugppr9TRVb19RK5LweyE6qS324
	 xIr3B9VA8Fxt/kAxxwhv5c0fHw9RWZEdATpoYGngljkW2c7eKsi/o9Dtz8gR08xAsb9L/
	 mJuwaEWE9EOEHrPiwppoUELZrMADN4i/5N1rCOj2SkL2uHnpoXVvumI0CGmyuofCQyLF7
	 aJ4NNqepSFc9UzEnbShYy0SrMSu/kc93k4FSgbZi81aFq9ccAaJi9W7H8I6opVIe+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
	b=xxVhrfl9gzAkFWSdpIhvUPXcuCnK69LVInf9flJVT90vPb9J3iVGDorb3/FkwdE2GrEE
	 zlYH3x2FmOIP2xw9NSBK7K1bMw+Em8mugiqeo1oorNvNt/WV9gdt4+9/cr2yhoy0ipgDh
	 MTbuwNh5itiQQBxRucGCDkZ4efE2gepwvgGOPCkQ9357bzWcJrCUviyJy/Z2BwPGM1irL
	 TkwphdK/0KXtan7HbXmEz7h6Tl1K8isTyx/KVSlRZNIXM7VxvP4JzX3wX+/KDdtTpXmRr
	 s5fHH4sYAdmpk6WQggNGqhmPnFN16zmaEcIQhescQBqfkHdwKrJeyugE7Ot7wqdgTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5zVDQg7;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2652B606A33E
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2652B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5zVDQg7
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57eec0f63e8so4469973b6e.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751666; x=1797356466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
        b=X5zVDQg7t/q5MO2T5VVx1DxMbjPvs4mXtb1KyGWG5SvlnI/ih4ZdbpzDpK+7hlCH+T
         Rpzpidvl0J5WnfftLTBdI/CHqr+PRxCUclWsQnHBaL2Y2HACwJmO7vmVznS5XA4LjoFn
         vpB2ITi7FQaUkYT4I0FzKd7Z4k81YyR1pgjy/pFf8RMicXA9ZhdV7jjdla/7OGp0fqqQ
         zm5CF0H9P9z0kA9OhTM6UWyl6+OrHsHNFFS/0AegIIXQRxiqbulr8f9aRHwcMtJ/CltH
         W5i4EMJNC0ugOJ5vmn/TMqUmZ/vtBU8gS2PDZUzVZxkMISfvpw53YlwbxKeNroswNOuz
         bi1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751666; x=1797356466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
        b=oOVZnsGbBVSAA5OrYvuQJf/53Cr5NIUnfd+RozrsQXjcfocj3zAkp6MbUIHVQ2O0GH
         u5xAkZ46ycm0DXSC6jgV1vz2vM4O/UzSBTsvd18b3CpW3FaR1pKyFEr7oQIH5jyzXVzB
         uNobu3hw3Mwc/hA6o4NQfhQNtFFTPJt1iWouQPTOLKhqbiZ6NF6SZesb+h3iY/vzCtlh
         1vqAJipzNmtPsDOQ2mjMzhHjjoqyFqHgvzp1wXLyyxWKSghDUfFZe2DdQ+SFzM8rfZ7e
         6TlI9kmaHogW01Q87++BN4RRKPoeatwxees1/Nh+OToCiRDyLN87yfv77wDQmVp1a1eD
         3wrw==
X-Forwarded-Encrypted: i=1; AL+hErHYRu6MhCSsk6muiWHYin0e2tNUEeQnJs231wlLU265LFEMDe04aTTSrZaIDFYx3ENpoHXN7gA6MFLUkoTq+pKrkwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NP7pKnYYnG7LunTDB4porNM04eXfnToNrunzlUVhL5Y/1pGNP
	UU5yxyXD6YJkndukkibP+Uy8TFGo7DP06qUMidAE82M83ndumje81x7y7YaXy8NOd/kCmmIEWLA
	8f//HitY1PdCNCefGwN3WWQE8OJl+oA==
X-Received: from ilbek26-n1.prod.google.com ([2002:a05:6e02:4f1a:10b0:54e:9371:e0d7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c168:b0:564:5fe0:dd80 with SMTP id 5614622812f47-57f93e66d78mr77720b6e.49.1796751665836;
 Tue, 08 Dec 2026 09:41:05 -0800 (PST)
Date: Tue,  8 Dec 2026 17:41:04 +0000
In-Reply-To: <20261205132441.3471472-1-zhenwenliang@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205132441.3471472-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174104.1625329-1-zhenwenliang@google.com>
Subject: Re: [PATCH] tracing: Order var_set against the variable value in tracing_map
From: Zhenwen Liang <zhenwenliang@google.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This reproduces on real hardware. On Linux 7.0.0-1018-gcp (Google Axion,
Neoverse-V2, 4 CPUs), a userspace test using histogram triggers saw a
reader find var_set true but read the old variable value 38,870 times in
1,920,000 races. A second mode with a single hot key showed 0 in
1,000,000. Not tested with the fix applied (the test machine cannot boot
a patched kernel).
