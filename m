Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576096;
	b=Vpm64gXbGDwXPMOlnvtgIKjmk03dSOUFc+nyXqNjTyqO02mAyQm2nqyCey9EwJ43UjJR
	 bFPpkXVs7CnvMGtWddYvwN2KOVsoKobM1VVd7uM5A13J76yqq2yiriaNbr7xDSiebhQmU
	 AlKNaJSW5xetYGjdWH6UEldPXJUu3OG8RCGjE+Qko67JNmO4iS+eWZIWMRg8ukwrOiFnd
	 x2EfOjnu7UYNj7g4osQc/Lh1DmAjFAyW2krhJtqNlz9F+P76n2k+17SAsqbZIXMOquAqz
	 8P0oPco8mWN/S2Ww4jXl7d4Es2v4QUgaN5lilufh7HQxH8jWU9IrUuf0FHvcDpXqM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
	b=B69MqX+Zy2eb4eq0oTG+oT3gEhO/SaNyiXMAov1uDwpk52CxIiW+ZYf46W9mJe3HptWl
	 aTTxoqRbtEz469yO1w1brcSsj4aVseQEuTjsdHepqGrKvLOGlAUHe7X/5ddUteWJIQe4y
	 Iv1qgf8J3Qk0Qi6MoHmJgvoHiowRLEooCtIfP2MGk+/pJdBATRSaOAZ3N2LGU+m6Zju85
	 z8I84vFOVt9dufmcddM/YLGu0ZqhyedbO8Yt12EgjR29vgCf4pDumoJaY08EKqPQT+B4t
	 yzbMEacfhOMgH4xwoMEHLuyP1hWE85ibIk5uQv8MPpbLmhQXyYMXzgojhP5Z3o9shxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mp9snQw5;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8389606A33B
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8389606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mp9snQw5
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so6468347b3.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576095; x=1798180895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=mp9snQw5bKU3XsAWwZcgrMByb8dFgazVKWzO3cONNPUQAkdi2c07aXys2hTQ/9pxER
         JEYQQCP/qEYXyVsuyNdO7yUxczPUedn/wJJLtb0bFog6UJnbrK8ErCzuv4wTS0IMl8Rn
         r3BqMJFV7L849h5IO1vbJg9eDWajfCDkh43rKUteM+qR9ewj4SG57CDG/jO55xON7raH
         MquvJaov/GnwqDEI+u3HBHlvNXjuW9xKVxaIjcaGkiqilZ675CMCBSEvJunlSdYy2oiq
         8LE+vVh/Vp/h0u5ojHDYixSN3gPegQLYvRoGCe3cf3HwSSrYfPvQzodb08aEQ83zmN9V
         nP6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576095; x=1798180895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=D1fWHWMM0MyEvThTj7CTBIqpMDh5w4MOpxJ3VGVug/DyH/laxtBbV1dueJUTQpLWAO
         oZ5TCix45uX2FxfE7lH4v2KETlQU31V35Q65k6Gmh0AA/vlwTunT0LYolVgtWvM01oKP
         9c1ndB7bF1sTiaCn+E8syyKkE23pvGvE3uEDx8JDBiLgfHBEldn4vocBr/LGNVpifU/W
         8iFrd0u7quLaailJGI9UJK9ZTsCFyrYE9MXy2jfMde+9T6SPEoyj03xncqqzgJleb9Uu
         IX/D0VeHFuocr4qR+ekaNN03OX2s7/YGxUWEMIaukRWORtTD9vckwQjlGv1seko/QD22
         vCAg==
X-Forwarded-Encrypted: i=1; AL+hErFoLC5pTML8a+mRx0ywwhlZBAB/h0ZpPJE4r4FU5Rc9LGRDAfQdLsSxTGA9bAznnSbH5oiVIEgsR223RlrleccPVCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7TyyoZ49BS6ANz45ftpFm3OwT2XBfI0AMZDlsGBeicoKSdgmw
	aomZg+UsoFfUMBzUZwQPAkXAulVtpLUtF97B0x2LLTjUF3ZJzdnIoRY=
X-Gm-Gg: AZFdTZcM4IVgRKAoI3nsOlTdY4XUzQf/5D1UUpcdZGJ00aUVZMnmhzW0dYlYQU6rvVT
	uDZOa+S6cyuUDifYnbfW8HFq8LcQk+83WpdIhthf3AGadEF82DFQ+cbwNen7gAaQkCgMToZhwZ9
	lamHXZJKFSUgsFNmobQLuSnwlk7xJsuB3OiqGkwVWU3ShlFPZO2Tdon1io3xT/m8ck2KjbcjKcQ
	wsZTQNzAI2DjF740fK/B2CLoDMzczN0Vc2DvvHn6HoFR84I2GFP8SvoLdXjdxSdqzBZVMI/ZOPf
	x6zS2uQwcwpUPuAJc8p6XwAWB+xahQ+4vNR1FsEFIi9vsX2lwEuuKzRnQL9ix1napFOXDbSl0Tk
	g5Yg3u3rJUbGJD5AB06NFKvelr8h3EPCsRrtRrdJ45XbY40dYLRDZxaHGANN0MBxYnPIvY4ygu3
	NDCJF2pmexe0rBYfrG638Pwqf/oSSm834T9kzP1zlNR15fskZWRMjE1X9je0XYIQUohw6tDHPLY
	Sn6e6oPbARusOK7Gwn5yOwnr/qTup4hJxWkkqdRlsA97wWVRaz0H65n8TRM4Po+cFPvl8t9mOQb
	Edhxsl93icbFF+4i/FcqCPErZQZb/wsps0KuLoMmMv5P0Iz5LySJDY41twy3xiV0z1lAaNzXD7/
	pDvj0dHC+6ekDtTrQN+o=
X-Received: by 2002:a05:690c:c3a6:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b7d89dc641mr13264037b3.29.1797576094912;
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7cc5acdf2sm28142697b3.32.2026.12.17.22.41.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	sj@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 22:41:32 -0800
Message-ID: <20261218064132.52633-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217160343.4e3ffc35@gandalf.local.home>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261217160343.4e3ffc35@gandalf.local.home>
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

I will use trace_call__damos_quota_goal() in v3 to avoid the second
static_branch, and also format metric symbolically with
TRACE_DEFINE_ENUM() and __print_symbolic() as suggested by sashiko.

Thanks,
Ravi
