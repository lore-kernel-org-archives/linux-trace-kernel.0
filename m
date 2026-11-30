Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054658;
	b=Xagezm8Buld/yEOhkHbL7o8yAFbR/YRQ6100dxqg8vAyRRPlYBS23LRctiOlZUiFqA75
	 vtX0LU0uWmHGj9VBMAXsLZzWrd2zQ4xmTm5/3aELbfIG04RjTZgykXnKc4j0wpFTC++2o
	 64wUJUKWJvzfsbooE5yk36HdrCbBi5VuvNmiR/EWBGIpYx/AW5iKm5BokOSF3YwqnXQRx
	 r412o/9iYzC1ud9MEOoDvll8a4M/FguA+lqp4/4JvbGl8xiK8+wdx0uUJhC//CjxD/kf0
	 WfjJf+B91jNliQQi2Uj/xmTjvxrwpyoW+W96CCwe/JgSUbqcrrZGC9JthWoTGI76sNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zCU8Y/sJYqWVfernGlRUTYwS1dKjDQJieQlV+vwZAvo=;
	b=c42RHfgI9bNysWdIziClGr5uI7FhzVpd+mP35cF70Aftkvpv0Oa/zmgSmuVVFYTk/ySb
	 XTOU9IHou/HZTA8cIkBJ/6riNrzO6673viPHa+XcVdLVHbVM+WrcODWNn20riS9a9YZrs
	 A87JvFxgWKvMTu7IeCL+kpAG9E35Ko9ueBAIR2haEW+l1PZRfbI/T7YJQSrWEfBPGCESS
	 xWsHI6TEYSRxX0EINpjFsiZAZR4q2omZbpwp9gU8SDmiDLpEVdz6QDXc47OSg+MNXQrVc
	 6cA2s74fCxTX5BntDDlT/PE5NBq2cGBKN7DgjvIIXpn3Qyo05BFtAMSFSH9Pz138N4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXgcv5bD;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E46606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E46606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXgcv5bD
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso7179233f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054656; x=1796659456; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zCU8Y/sJYqWVfernGlRUTYwS1dKjDQJieQlV+vwZAvo=;
        b=KXgcv5bDRnt+g4O6i+znzdDby39R5lHU158WYTkjB2Uxj3DBp92LWqFnT7yK/z5k6s
         M4laK2d99IFBgWo3rQMbs0MIRew7iELv5ZAAvQbAW3rubo+9vY/kkEy5S0u9sLKadtYM
         5eP2GLjXYeBdeeOW16KRA5ub2hQClqiIWtYmG7lldva8sKRy2Ysrb41fxxPAibEQh7YB
         NIZKR2rPZoyguxTsX7PNquTeKinNkWJ7EneuB8TlXvAgLBPtRsHYYuUlL1V2ng/d7bkE
         RyojcD+ob03ByxU6UQMUETc4AErnAH9iowdQsRiaaC4uwOncGQMN99Lc7gmTIAUVqIi9
         BroQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054656; x=1796659456;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCU8Y/sJYqWVfernGlRUTYwS1dKjDQJieQlV+vwZAvo=;
        b=jn1QrJbPh3TYcGqwk233GJAxKYKysbDp1780BIbDy3L356QXeiwXIAEACOqMClsrRJ
         c7zRdkmXG3SjZM0UJ5qyeISRD2EvwD6bmndeXGK5/QtJRRL6P1Js4eMP96OZ3jsqZufD
         UkIzUbGY0ALjfe7QKOc2jNkiNDHMqhcTyRwqh1ywg4A5mmbVxN0oEkOlQscHPq9vGOvD
         fkBgHDQ1tCz6/CPe9XS0dy7+d6d0jPdANLuv5vf+fxwxHSXcJyDKl92bun0B9lsUvMh3
         G6H9YY5ZUVfrkjYRvt8CZl3ZhzslvzTs0cIbQRiwP2XPbkPEmmm8UqnpU68QvywezNBC
         mgKg==
X-Forwarded-Encrypted: i=1; AL+hErFQHUKXd1BhtlObJMzpZ4TAj/AX+doMVKNiViFDW0F+iW4GgWFEN5bRsYjcOKW2Qjz7GLazvxT3R1lD9HwumRqwXuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uQScPQRTq6sv05psTJFDBwXfihvSCbdblza0XFtAVkwwV8/C7
	ODNMfg+FOk5JB83HfDglrtqK3GlB+5gUQxvqoa2/aqE12dbeFWWVXwmquBff5X1wkt8qieGaCw=
	=
X-Received: from wmbiv17.prod.google.com ([2002:a05:600c:5491:b0:4b6:5d12:e070])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:a11:b0:4a2:e0c:2b0a
 with SMTP id 5b1f17b1804b1-4bb888120famr693307145e9.16.1796054655950; Mon, 30
 Nov 2026 08:04:15 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:15 +0100
In-Reply-To: <20261127084832.0944600f@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126035556.407947-1-dmnk@google.com> <20261127084832.0944600f@gandalf.local.home>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160415.2640255-1-dmnk@google.com>
Subject: Re: [PATCH] tracing/probes: clear dynamic data_loc on stage-2
 dereference fault
From: Dominik Maier <dmnk@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Dominik Maier <dmnk@google.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 08:48:32 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> I get rid of this return and handle failed reads differently, and the fix
> is upstream already:
>
>   23c8af89aac3f ("tracing/probes: Zero out faulted dereferenced fields")

Confirmed on mainline, 23c8af89aac3 ("tracing/probes: Zero out faulted
dereferenced fields") resolves both the string-array and multi-deref
fault cases in our reproducer. Please ignore this patch.

Best
Dominik
