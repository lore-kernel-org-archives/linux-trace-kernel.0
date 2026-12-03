Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262700;
	b=ejTpzcCzuQ2p2l5p0RwYpMo94E6JS9WCz5izfI+LSbU4vzPigckax29GwVLEbFHS3vaN
	 lOeCT8wwZngGPodN8B2IgQE3EFkG7wEJfp3nvM0WyI5V/vJeEp6EsklecoMqpCU5mTq9f
	 dIGCh4vXMC00E3Dz5C/ZchICyt1oqrTJJSXTUI1xmo2eCkMek0nbUlytZKByHrqhNXVQf
	 XEvt4DtV9CZoSqcp7INY8lzv36wTBWxlzH5ngiVPMUKqwW/EeB8D9dY2fdKZKuCP9zONQ
	 Lw9CGD4QLz6rDSDp+YhXKqctYL6dhrXDwpW09JmCJrgAoeTv3soOWZEQIcp/R1gS46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
	b=YSuyL95qiaQF6IbeTU7mBjnKjtOc1reOzN4gfPknjPuq8YbMNpsPNmv2zIPfkKaZeG5j
	 5FWkGpVWlwparHPw+eQK85zaCwW+2TGw6F64PV3MfGSvHUN/aocurRRNxXUkXRKpE12ch
	 I4/IshF4yMtI45W1mTZqH7vEqmGULEo3/y/BwJt/enPn4jB3P64Vxftj3daK4vhA6OGf2
	 EUeUte7BIzH0cW0Wta+DrNwaEvZDqFAb7xcBBa6awg+mVbMOvyRr8gZ8z/LqVW/i1Jr9k
	 jFNIZLkHIZztZaFzXzryyAieYqRlb4lxT2ANwM/vWSUurNKbyS979OD3YCJqidgfZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667E8606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f045b921caso79513925ad.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262700; x=1796867500; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=HmFlC5W1hAQ0qYKuQCS/76DjLDIXR1e7SX1kpur3M63/sK+EnFSyyNP/4FErJQkd40
         aIp8/J8wLPIVY9NhU88F0BdMqAGfCKVXnmxTpiY+4KAAp2H7KCiUA9+hIiiTUiptT4xo
         e7gr4mds97n78CkqwEw4m2SjYGIc+GkJ22z/mhO2B6wG+CDXtlGbyrJB/Djj+UHaUWKF
         4m9xoWWfqjwaUeEyA7GHXx+jrI/pJgCxqm/wIKkdfTpJSzFWdJMjPS/gxH6k37Dmavsa
         WHRYxUe0f0a880w9+XF84NK45oM+bp0IOb1y1qg1HhNoFO7ZXLPwYogUAKbidWe6D5C3
         jRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262700; x=1796867500;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=rJE7PEz9jlBr+UEN+jYh7yoWiBh62NJBJXN93GKdMrU2QHlQ9hLD9FuzjC4cO7GI6m
         bIxv/jEZzSwWb467RjREtkqtg2ZuJYz9QM2w24A8C8POYK9IbVN+b7HMJ1z7NEuOQzvh
         CiZSJzUG+iP8HNWJYgE4wRrzRt3GIlx20CRwWgbwe/DSgNmm38CRAnABEIln9M9sA3oJ
         qD8eWjg/+ACmXYpvBINqjTPOMwGi5Sx+3Z8Gp1uM6FTxebnyrOs+Mikj2pP55jTa5LcA
         huCEKn+IO1icj+EvQXRLRCpbEZtZ8B/kT3k4ThUuC6UUKKlOYeFd0Kd67yNgoTQxc2iA
         xDqw==
X-Forwarded-Encrypted: i=1; AL+hErGHAlCTWeJsp3s5KbN4vbUXORgfFSTfQ2E7r3cNJZW2250r7vxPu3U3TmZ3JrPMkvHRsWDQcURyYsONuWT1rsjL7kE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jc3A3FPhx7YPufWk2z3xIczSGB4YOMqj1BLBTvlKDiDLntMp1
	OQ58ok2Gv3rTXN17x2LYO5Ov2E4ajtvE7JMht+zE+h1JzheqBIzv1sw5
X-Gm-Gg: AZFdTZc8jH/nDCYkMW7O8mM7+oV96XxcJealvP9rlGg4QQkMsqZo/6DjjYhR0KuAvr3
	zgVjDn/zhYoJF4BgfTKvU+464q6AY2s3Kd6IoFJ4s4sKHUS852CSHWks0NZvQAbIFdJK0by1cWY
	dD15etPl1D5DZHGHh/qArYYVaJaavhCD73ZFCbRlI3kqkKSJPq01fY8CngfnJTOJSi83N/pofWJ
	SsafRFo8RhGzaVU2xh6MHitgHWDoiPYuoGjZMY5SYCif7LlHAME33cTuMa1aWAxKhbOpGSruOvD
	VtPmqacVUzUupi9v2vZY1li5k2q3zIVoC11/RGHvAVjkzD3TUq+ZTT0cYmo0vLMQ6UE0j8MdrCG
	QSNLY7qaOk9Lykrpb3xS+X5j3FiPzs/3G1QgHwdLk1ZVuDmj/4rgc2fjow1rAKOE5OJF4beKQW7
	KppfNa/3a+t7OE48oIfkhgGSTO6aAiGy3SdsEs836kZNfkYvTlVJ7IMwQ+/ZGXqm4gmtLQ8h1A9
	pelHlIiaGXLeEoy+ZIACwzxlxM3rxLlykgA4fhgLzaTnPffixi/UeirVov4vOMfx/m7YaAInrXO
	/K6b6O47OwBglLgdlwooEBeQZBmDCstMbDbX8WQ+KJjsHEKKCz6morgrOeGmKVMLtpJ3kYw8czP
	qmSWu7BIK0PvuayI/r2Y9nHQVVvirm4OHJN4=
X-Received: by 2002:a17:90b:1a90:b0:3b0:e388:d9da with SMTP id 98e67ed59e1d1-3b41c92ce29mr40434175a91.29.1796262699370;
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm1634574a91.4.2026.12.02.17.51.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:51:38 +0000
Message-Id: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-8-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-8-jolsa@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> +		return false;
> +	addr -= offset;
> +	return ftrace_location_range(addr, addr + size - 1);

gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
An instance in foo.cold is skipped, though foo() is traceable.
With the strict flag from patch 14 it fails the attach.
within_notrace_func() handles this case since
commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
symbol is notrace").
can we reuse it ?

