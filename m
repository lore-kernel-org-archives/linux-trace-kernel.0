Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730372;
	b=NPP1ufAbCG+oAZWBjSiUR8XaAnOuioNfbFc4mVm850MHZDinFFjhsH2jRyu8QO47rv43
	 UFLXcj/MYbrtWIbeqIn9Z2O+rI30YxjT6GNNGYwVRSCxHuHgxSHUrLk2hgq3QXvuOWqGb
	 Si9MXZh5nESMTwK9tsa97KAT6ZySDBzMWgRsLvGjmMbfIf0506GroS1bLfL2DG97DtGxh
	 OS93x3dutOqEbPcYxtpUDAhlwws5w5aP/ZN+Z465SiyFGtcb4ShyD8RviJI0urlMQBXh8
	 EWeVnG59ru/qy6nQ4WkEDRMXX0wG+FfPrWbFU7s1ivcrUZ56ogvXNVXWgN+q291w74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
	b=EKBv/byfR3irmEesRfmXb2ytx67hEgcEdhl+LZXb09aDB1lWh48LQ7bdYpVemepcFXv5
	 qJEeUFPTUdJShzC/y6qH2GxpGoIeonWSxQvpePdM78zUkRXSe5VZxRI+vGrAsPJCYp6nD
	 2rZ13oVCP9XZ0TKbojmcQSgCRKNF/3zw/EiazbxMnIe4R9woieD7HwBHg5sqS6LRxH8RB
	 tq5F0dT8FYs6vBB7fYSJUPjruAn7KVAHFLwWm9tMaAABGfV0qjn4lEHeFrNY8cZd+NzO7
	 +MW5kN1QIqplGe0NXUSBrE2TcWFz+fUPzUIgdLa0rK61fqtjSEF41DAZTCSDxNaX0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0963606A333
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0963606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso444007b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730371; x=1797335171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=yaP86hHrxew8CMBwH0wH6f80/O5+CuudkmThoY8LI5JwihfHQUueGuKc0bHxCElxqX
         13HXz5eiAQOiWYaDVedtbtXf7suqUAvjt5OXIEVvMjye2Tq+PYz4fUxWFzTA2aLFMI09
         Nh8/CbbjiQnQ1vaLXhJxGj0RkGyLq+SkLjX7mJvaIpjQb2Spcfo3rshsIwyBM1WYdimN
         m7B/D8Wlhf6dzpWDRB9jOnQCeVeDhLWjLZgHJBTFBAlOUFY8hFme7YTUr0BoZqHZglah
         YkookxsakY469kZb3yhgNgby6rQkHEF4CU3r2eZ5TtenmR6SpLmhFKxhEBkcjYFpq8lx
         Fzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730371; x=1797335171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=gWA6uABiIJhrEH+vYSjHqtAyWG655Hyz6b8Dkh7QJHTfn/ZPYFNFeq7hAIQaA/Hgv6
         UAqBwqoVwPFQ2m0kwDFYKZtdJh42y+caC2nE2J+fycZtGmDZSpRH9/XsR5lZv9sfpUnB
         3kT6MC2VyEB4cRWSb4moWcY3kdlSBH15wlvPDokTmH4sq6InmzLSchgir+Yuw4B/5cZi
         RY+E50SP5GMe/PdvY6HUytkWYo0SxSZz/GrNlwFnu/ytdqiSjUdbenShVO587rvvh8G3
         7efCgrmmHlz2AVsBAGMod78/sGCXYYWPKZTpDHWYUa8qlrx1uyw+f4wlueBIvw5kWBTu
         vQhA==
X-Forwarded-Encrypted: i=1; AL+hErGbWFZZIYW7rgJxVxeSdoucJgRHy6W6/TXApeKumsgyON1hPrUFjO9bRZSTVqV06LcZMo/2jc+kCAq3reMoKdUzLw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELpm9FgkdM5l+QsR4NIxP4aRJGW1Mke4gNM2RMjjbrLpJ5SY3A
	h7PbQzTJAWGPsN7bOTO25JM2mjIdSpqMJn2TwEY3i+QJjXSxBnlaSnj8
X-Gm-Gg: AZFdTZde916RmELMF3iypJV4r8ZeonBuXBy51chT/77Q70UcShgzUu8q7LvsMMI/n3r
	djgjWIrIY48XqIR9glH/1GDNxpLsJTnnojGfXZVGMzOztjf5FX+C3M8ai7E2kzsiHv4q2xjWSk0
	WwUSAJHD1TOY8hsVc8fcowd2lYKSJ4rEZT+JW09NohTEytasTztomFHqmjHCA2fHMSCYOmFZOiu
	dakpdxEORVmFRjpVBWq3omw6PhocIQ4+Kh54AQfkhDye750C8eHjF6jC4bkQ48uHt63N6a2s2MM
	Iz2zUpBXhP3AyBw3UisgEdTvFBq5TNO/4WuwuHSZdkVz9Xa9eENHfnzbxPnbcpKdhVCFZPl2Zb0
	Inaaz8dE0Z2jlpETzAsl8+VIkadEw36JYeppLfPKwlEUGYC3R7fM9jfZ6HDuAt0Hy32ub4KVe6i
	r3CqDaRPfd984M5UDfYAT3kGV0VBGX/QONQFL8RNRFLcFmESxPy0RDTczDM64PMHCm8hYlLdrSv
	23R+u/yyW4E0qehOwbNMGxso8LhylbO72ZSYKKb1S3uK9uLGfIY/Kn7EUaVQPvvLydY1nL6tfeR
	YMpOPu3Qpc1gPV23KrShypEAhnAnO1hsPZEm86ycMFr1Ell6+8IcxSFa7ThSu625UUNAehI=
X-Received: by 2002:a17:90b:5868:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b84bd6c293mr1531941a91.33.1796730371209;
        Tue, 08 Dec 2026 03:46:11 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:10 -0800 (PST)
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
Subject: Re: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic functionality test
Date: Tue,  8 Dec 2026 19:45:21 +0800
Message-Id: <20261208114521.1085474-3-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255806@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-6-lipengfei28@xiaomi.com> <sashiko-outbox-255806@kernel.org>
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

On Tue, 08 Dec 2026 05:33:48 +0000, sashiko-bot@kernel.org wrote:
> Can the state D poll catch free_pid inside synchronize_rcu() rather than
> wait_event_killable(), allowing a silent false pass?

Right, I'll check the state again after records() reads 0, before
closing the reader.

The other points are right too, and I'll fix them in the next version:
add CONFIG_FTRACE_STACKMAP=y to the config fragment, close fd 3 without
redirecting stderr in cleanup(), guard the awk on /proc/$free_pid/status,
replace the fractional sleeps, and reap the worker before the final
equality checks.

-- Pengfei
