Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730354;
	b=NdlmeHbt8YG7ze/msy/s3PgaKdpkrCajQO11Hkp2CT4RCmg5sVk6s7Vg2vCyvX55MdQb
	 dXEGzN/KX5gTSuEaFBl3j8NpKlvVHtlX0n/Pyes7QwI8rpaxDY5XeQFvcEBKfZzVjbOTn
	 jRPWHlUdrhqPXMfU61WHG0TFcOq2xJrkYEDH6Bg/KoAUyqNzfteGaBbJM0Hpx4HdeO430
	 kBZ3RiBrIkEuPP0TRq3xcKO09tNCFQAemKSZAO02FEMqqq2mGHnJpNU740AbfoaK3frpA
	 US3vKemQUNsKCxx48QZOEYW9zXzo72lT3Kr44JbNNVONkUbXeOBzuWsE5jljeYRfesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
	b=mpPTJGQBkk0MEaEJ4A0LdII8F0ZPLacMe359zL9yzLo2JyhCcCm2l7ad7iZ0ew/kF8ho
	 ACLIlg2sPp5tM8awdB2N9dzGMxLCqbULo12kHzTWdbRr2+GV2ESYukxPJP+RoHpi8jDGu
	 JwTj5bQTkEaRXKsors7FI+PrVVFb2M3QV+wD9Cu7XynvHpJYViA8rYfBqWoajP2yIlO1t
	 U1t1pVf268E9SagWjhDTpxOiL9Xa0PgpPp1WXFLLzZKe9FdVC+NkLnhNTjg5A2GLm9vvI
	 bqoiOP1Zc4AIrkDJ745SHZPV+4phzi3WXBYvpojDBg/eldXKUkt00sprcNobP5MuImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01917606A6A6
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01917606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f402a5e13bso3776205ad.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730353; x=1797335153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=o31c1DzSmH3Y/F/hV3Yl2umpZnA8S37Q+jra0B264MQbxzGbBHtYyn938ejzYox7aU
         fMijixm+U9aaqqDLhss89hg6HQK9Tumm+cYToBxKqQboI9ouB1fMj9mHgXyVeYMaBuqa
         W9/QSlIbwPh7+KRXiKNOdw3bvdU66TZpcIQzVf/DHvzPykL1e5fWnYSIIcMsEIo0J4qj
         fhojhoirYMznfocaJQXGVNr6twCIZ8s9G2T+0rhsP+Mcu/jlPhbuTxqNFtpGxu2WTSZ+
         SvxrsbO75Itq9oaWfnZDLhesniskZERQVj30v/wRv35DB+6P37aWXHoF+Oi5vLe4pN6R
         nC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730353; x=1797335153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=L4NgxwmTvardemRFeQp+7tk64tAmoHfvBAxsh65HY1RFSJpa92PmSqODsdFiS90aFD
         R+NL4Uql4jjxXTPavrKic5iemXcFtF5q08nsUHBIzZOlrO4U/MwX5qYRGK8M4JehlxJs
         gw54CtRcMhXzjgLod8PMQwDu4aDA/cidd03+8n3lijXXPN/Ivl+05PF/ls6vU04tUoD1
         XsjILeZyf8AliQXep6AjNqxdpRW5Wmach2B/5apktuTDprBwoR0QD1fqO/rhB3ehEseS
         AvFNmf9knC48JzWX6J/+suajCH0p15Yaoy7MIRo4CxUeAh1SzZDfKpQhdyYYrSj6zPN/
         FNDg==
X-Forwarded-Encrypted: i=1; AL+hErF7AVucFKYJzT551y1Ed+XXUigs4pmMaxYt7HssHqeoZY1aYv/en6Q42my36TrqihzzXdORhM1kOQDNHGFC1oIhMQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDuCxPYOpQaoRXNUDwdOeC/jEMzHsGHg2M0osJ2OGO6ZR1anVa
	VL+qbYwGEu4GC+f4uZD0cZ61vjQ58Zqcpps1zZEnImib+oqVUm9hGt5L
X-Gm-Gg: AZFdTZfF8+exa5NdUcuyQn1j6FpqU5yF72hq8c6/mgZztgJED1D2ZQZJWo6Ef0LKSLN
	cyTOhVAaRWZzaL4ER1lk/CskHWIXW10TRzqgQoBAdAUAc7CjBy2qMaUwxhvd0akBLQBOMyAYE+X
	83M9d0Wr7I7g1r1xUwCtqdY5nkWU1rDWob3RK1y64J7Te56/g52T4CGkC0PtN14ZQ4H7yZcgF//
	p+YNk0ex6cXFNUdJcR6kMDqprvCSlY9Yq5LmW2Z6cPIDDqiSgM4mTyl3qSRdR3B7DgaMHrfUa3y
	WzysTTKtqFYJWPo3o3gc1L4uoiOYBDPRdqe/CHXPhEBSJtolbdBboyYBOPUapnQbgByE3yL3xFF
	U7yW7XLdY6alIUK8R1NlzeqpvfekgSAiyexb4tmIy50ByZUfaOf0SvxrhrSb/IlTVcbm4jmkK50
	Pq+S9EpJ3sQmW/jeQlMnt9VNT2xWVgOium1mWoNdCmv/Stz9Oeylc294TryOBzovp6vKiTdjcxB
	13WIf2MtO6NRVAn2FzTsyEh5WYQNGZf7oC5ZgOsjd64M3XF47qj3MN3DH3kcchHpRra01LaU4mf
	7ztzIwpGnfVElpLWxwhlHSNm/2u/XLAfMo1yWwElbymNn6L2NIDgT049iA06l6Am1+F4WVI=
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7203312a91.37.1796730353339;
        Tue, 08 Dec 2026 03:45:53 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:45:52 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 1/5] tracing: Add lock-free stackmap for stack trace deduplication
Date: Tue,  8 Dec 2026 19:45:19 +0800
Message-Id: <20261208114521.1085474-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255723@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-2-lipengfei28@xiaomi.com> <sashiko-outbox-255723@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 04:21:24 +0000, sashiko-bot@kernel.org wrote:
> Can updating val->ref_count on every lookup hit cause cacheline bouncing
> and atomic contention on hot stacks?

Yes, a hit on a stack shared by several CPUs writes the same cacheline.
The cost is only there with options/stackmap set, and ref is the exact
count shown in stack_map.

-- Pengfei
