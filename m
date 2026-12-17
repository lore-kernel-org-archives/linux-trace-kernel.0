Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505161;
	b=qY7cfRdpSgfpz8GC6oYh/m3FUsk/M6kxD3B3ml3iWKxMHsmu03NbY1Z265tq5nsn1qT3
	 UgWP+JokYA+GArdRhuduaLiX6AE3pE+sszu8Tfvo8Icmf3/p5zeTmgRZ13p+X6k7GFJI2
	 6HFmZOo5e2Pt5yTuyiokT40RBoGZ5wXDW2NMKhM/h+dkiB5HKV+6UwzzkzyCFGw+r4U91
	 AmQMpyIj21PZSYwurNYsSFRxCpxBiRHpzhodjeGihHRTdwCQ7732EfslFhhgu8/xpcZEM
	 qcPXu3T0tRlO9CIE6asLn4pcVC9fOMMzYIHLnSmIYbIjD7ZY3C/VROx+Qx/W6aUxmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
	b=UYMXTywtxU80W8km1LQeNIjpHtDxcNa1BQF9ntOnnvwzZOw7hi5sdxSODruQfryhUI7V
	 fQz6LlLMd02eztWRz8IAH8oV13Y11zytdZJ/iGxGj7UBSxXk9Qoe2ysPbKPuYHZlz25t6
	 8srX1AMF4LIE4uUMN+D7QXE2AlgNSuTdWtG6f9WNKlBZbzmi3oHinBGnCOe+VsORvmdaS
	 VCzCf16X2TAhw8zQxUJhKEOqkSuTdw/Z6WhV6j/uWP8ezuQWlw2QEoiAhVAUmJt7zMmN6
	 qvQuifCaX7chfoJJIBHigYELoMz+397UJV9LEvP1kl2J+a2OaR8tj/2fO4o1csY4GZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd95EchK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B96606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B96606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd95EchK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so434945f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797505159; x=1798109959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
        b=Rd95EchKSxNVY6QBTAJHLa51VUPh2v6lRDDQOYuUGuG54DHpIfdJZqy1xeY+DV/QpI
         JuSLL/LIFQxS5WX+PMXTqMYp58upgCl8ZgMlopfpSsVr3hgBcIfOuNS3LaYYqtcUTsbm
         qCHkSddzKXXYWfvE2kOYWE/dkAXxfTKvv/RIrmM6so1p4lbI6rieA9KsDurGmpSYrbEO
         VYV9FhpfKYgtZ4jgqKtZV1FgKMrBFr/d6StDlkPibvjV7Aq0L1wsR2tm9cY484+cGUiD
         s4MEec4Ws0ilmjoeX4wCpjN07pBa8W3mP7vyqVhNO2Jaxi12oEc3O+oS7/jBcm5Sh15E
         9nDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505159; x=1798109959;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
        b=kld/wnX+TDVayt2cHMBAum/Vc7A5MtrGXMOqENi6YdU6DPGTrlab05p6gJiMXzEsID
         MUiSsH/iQiDEulbDBvuRjH2MneqEaiXJJ11y7uDaRtr4afls3Ood3jZ0ad92fA1uc849
         XDBuNCJy63bLMv6bfcq73GLv/o8lHOgJtGEJrzA5Ws4PxxWJZsiiBZYKzek1SS8LME0o
         pdam6+YyeXNdqSixodUuGNBjoqybdkrWtY3SsGSFdkkvhIJGOtzQFAbwVk18x6TnGyYS
         LNPGRcRilOyrRwXQMeD65t8sBxaail84eLyTqE4WpSoQiS2mcdGCTJZQg9zs3p+wGBmz
         gEdg==
X-Forwarded-Encrypted: i=1; AL+hErF9aeiENo1CefXd4ultHhN/dTpBjTV0K36cYCSSIzfptfkOAZ7m3pHEEcT0+kAs3JQ9Fjqgxz1ZwJSNExU0fEQ4gFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuJzbqopC+dRxbAMUIGciyZlcq4J+16ZbVjf72q50/gxwUFshX
	YCE0FEiYzd1UodJ3JWEaT0XcnqivW9wo4/8VNCs35RtXGy+DvkL1doh4
X-Gm-Gg: AZFdTZeJH8FMCfoWov0PROcz/l7tCGWwIsMziEKJ6HsDv+/SH0z5NcZlT1wCa1f4i43
	2kCNE5zqoZ+y30lnNQ6v+5GreBoKy8V/cm1Sup5zmH2uBypRYm3ew/29HMLVIO4JAr8tMKxatIT
	GY2iNBMVGPKdBJvMBJ1OfvogZfFj74i/hd7w6udMtdt3nv+o9USkshzfUCjMS450XKi3liADta/
	GSYeab3T6VhZmqtMH5Wv8k/F/rikQO9E3rqSCKptIIaQmGLS2bsSELPYsug9+EyjCDlEZGVwUhM
	et/QIe7JQ9jj5ng6KH/I5mUccflmPtgabnM8hiwqkuYa0pMJOalLxHY5uU6OIYTd/pw8j9RHhF6
	reYGpIpsDWKoY7v0/l54jUAGyDcn5dbDMvUD8MJKnwJYJb2JKUl+Fk/VrgqVYJBOuasFbvMCrRX
	hLlRlFLGNx8JaWzf2jJVbzFCnG+iEjcnPsBLlvKwm1KxYfgvXcfKo1bngVAN8t1xXbF0hCbEfM+
	RHdpw8x+lBSx9orW3FM77iWfHvVCDJ58W+Z//EqVZttoxkLXNtmJc5R7iPLyDd+qYI0fEGxqdzH
	jFb5bJaBwap4NzGk2zNwGRE5QEXWJTAL8bAOvRDzYkc751fHbfuErNHQXhdUUXnGK6+b1pmRwde
	aw4ly2lb4yc9KBsXvSaZo/kYL0wIsV5VN
X-Received: by 2002:a05:6000:22c6:b0:4a8:663b:63e3 with SMTP id ffacd0b85a97d-4ec1b12515bmr2384400f8f.4.1797505159387;
        Thu, 17 Dec 2026 02:59:19 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11962233f8f.9.2026.12.17.02.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:59:19 -0800 (PST)
Date: Thu, 17 Dec 2026 10:59:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261217105918.08bd82eb@pumpkin>
In-Reply-To: <20261216073122.72937-1-dragonliu2018@gmail.com>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 15:31:22 +0800
Liu Zhenlong <dragonliu2018@gmail.com> wrote:

> Pointer string filters (char * fields and .ustring) copy the string into
> a per-CPU buffer with strncpy_from_kernel_nofault() or
> strncpy_from_user_nofault(), and then call strlen() on the copy to get
> the length for the regex matcher.

The comment above the call to filter_pred_fn_call() says the code is
protected by either SRCU() or preempt_disable.

I don't think the former isn't enough to let you use a per-cpu buffer.

David
