Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790590;
	b=YCWmlVp4bn1QArAOwCo814gYK1/N1RLwdQLt1DOS8+l/hRLePBGbPrH/2geI5ibToJOY
	 jS5Lyh0J8A2nIMlZTgjNW03A+nQQwRWn2LV75a3wG21QxQC0iO7Ln1kVBEJuiNS9/Dlc/
	 CRW6OlNmhjaqwnG+TE/jkNN9cXv8Vn2kmJJFP3+w/4neOkZG78iRO9OiX6lIUVllTN61G
	 MJTnu5kzdTEqLF7xjD2UUmP9EsdI5cI9uLubqDS0TmNBoD7ou3lwfDaRQYwoKK9QA8JCF
	 BoSnRPtPHwf7jvwyFEuNPq0TF/vYZpffKrM3+vY1RgR/uhQk2sKYShnlABgDERsPLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
	b=pV/IThUvdtWWuaTgqLRVTp7LHosRGSyNR4mh9gU8p1YOnEGv9zy1jaYL5I+7OzxSxWRb
	 YvevdUfspcW5japWQQ05v5QtRN1Xjq0MJSnFk7Ejs5Rs5p5F+A+hNpkirvD7IpTirx43L
	 GfAyr9QMpsJ4aN5GFDpfCg9dspC4lhtFlyTsmkk9Yypv/4YwfJ55uZCG6BAIl0rE7SIhn
	 MjyLVviNVEfJUmLwbb2yxYJFxsHSS5bgl7/XJTJjHcNPypQi6ItoXvwdupan4szmsV+NJ
	 ONuZ+ebhA1f/8vD2gr9vDrt8IshoUd/lKkGfKSIvlHctNjPGvhwgQ4f8H0THIQpJqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1eOLbRT;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F37606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1eOLbRT
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7255d0d41ccso1890992eaf.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790589; x=1798395389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=N1eOLbRTjpexFRjZQOERY/aXOKRayCj0BvUKq/mCeLCAT5BNnauwsE1Of3X6anum2y
         1xbByxskV6ndIZM7mb0PeusTiu++yM92rRUYJU0IMZGkFqDkS62MVRZ55OvpcwEf74Gg
         iqNV425YhKBZL0Kark1PiGwQUFQCw4fBCYCxcm2blnl8Z8vAhOJP7lWitDEftr+NoEaB
         MStWKHCX2SPA9YerWaekZymY0zsjVMzdVD9PR9Ejm67TEr6tmvQKNck5wVN7whDOU1Sk
         I/Zt88Z/kDRiNM8SoDBB36/EBge+8aPusgYm18BEJGLt/qI746mA2smGwvtoTTCI5y/9
         825A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790589; x=1798395389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=izUnobOBDIb0IzGZilOUb3qMuaUhj1OjRB1RiXbuhIJyayzfEf8kqBN+opRLK7abJ9
         ilb5V/081MRYGA3JmsieoCetxo0fQmb23svBPdT5UxgZOAnv96bC9xYLbOzH8/S1q41G
         j3w/hcTrVOydcq2jV03jgBOuPppxHiLxJthYgpUCm99RnRtC+sEgwU5RwD2yp2luK8I2
         PX2e4roPTnxKR5ELoUPEAKLFOkzXmQh8HxfGTKrJ9Gx+XfpRDGW012l/svVUsU0F0rVE
         ggI0kOBdEis8V+pNxwY1f1OrfrIiZreV97ExC7pBovJf3cPydUCh5jHNfrP7DxVHsE4F
         X67g==
X-Forwarded-Encrypted: i=1; AL+hErG+ev4+X0DmX+I3fto7t2CtFNG7AasGqpRr9yDaS5w7iDlNnkyjTO3mJ6BKp5cInTEIQ7JFV8/jN7As0GkCyyRGpHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcQwvoC/cJexHCkXyPNZ7vCF93EunkIOWILEm1B+JTpOGJyoYZ
	P6YM1d157kHHG1wZNkqsxqRUpjeOjm2EAL3c34hKfXOmK821lwp1agEk
X-Gm-Gg: AZFdTZf66ORpN0JksWZbduV+gcc7tUT6L/xbPrlZSxCqvN9930H+CaxoB66+9KGgig8
	xjguyd1n7wkIGqysue/XUfDlhm2qv6edaNtvzV7eZtqDuZ51b78pxp9hPPHbAIK+4s+HWCR5AqQ
	yZ0VQm3SmRHKpfF6zFgS9MGPuawN3HqBEzLHGc0j3oxN9Kov7vdMJeM7IxijeJmE0mpoPWdrw/2
	+eXYo5/zSZFXC+mtzyM9oUFq0lxuRu+Nz0fhH+qORNJZtHAJLcYDe5jyYIG3kEOawuOu9USkRfw
	1JsH8v3Vua5IrJlVGRM0uee5dH7XuMtyvXrZDgL9jrmU+8Aep6wh+OGkYxsFoQVQPltk4oKQmsQ
	b0sOaenDN7TJ3WLpjzom4NLcQI+0699b2J0GjGR5ciJ06ChrwUd/eLz+LyKLqgQAeWuSJY2FELz
	RSMvjqChxMvikPYMvvCKqJ6pheDDDf7+v8OeOVzkMl+7awVr6FZk/eo9Qpf8Grk7ERkNpIhmLy/
	fkc0VFfwIPQY+jNzBQpqTFSoHtY5uAO1k9yyVSORYN7As6DVPcDAiIjNi0PGFdocHXIs5Kkkvaw
	d63Ty3XuikWK0YGIXKqTamVyCPrTvQtDIk5PAqA3orWfaOUqjAbPDP1ECxaQIybuDQTBQ9EZYYP
	Qx3P+miAG+Lr5VEv+qEDgZAQ=
X-Received: by 2002:a05:6820:f027:b0:70e:1dd8:6695 with SMTP id 006d021491bc7-72ec79b0ce3mr3698560eaf.37.1797790588946;
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm2761934a34.9.2026.12.20.10.16.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: David Laight <david.laight.linux@gmail.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Sun, 20 Dec 2026 19:16:21 +0100
Message-ID: <20261220181623.52440-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
References: <20261214203940.36943-1-od.bjerke@gmail.com> <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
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

Hi Masami,

On Fri, 18 Dec 2026 10:36:54 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Thanks for reporting! However, I think there is a limitation to check this
> LDXR/STXR in the kernel. I'd rather like just documenting this limitation
> and improving the user space tool.

I see, thanks for looking into it. Without function boundaries, a check
in the kernel could only guess where a sequence starts and ends, so
documenting the limitation makes sense.

Odin
