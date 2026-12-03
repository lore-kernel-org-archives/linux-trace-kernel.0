Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262794;
	b=y3uf/of2BsgfVV9nyGT0NBPKOvlh/+PJSEqYYerPItUmTR7m2ZIFi/WIuqYDqdXLZjWU
	 Lie5Kcxd8SfpQ/+UX6u2Jyd2O1r+8DiBl1Lfu3UA6ESKdlcMwvjifMYnvK2u6YzG94/L5
	 KYEGairxz307S05uvyRjf6LzU3zCRy2bdjPtLCwrd6nPb6/TB1EH1r8W5JfMoN+YEGwMt
	 RIc89pzCNjiReWQfSMo6FRWye4zUQ/ybgcP8fsPBtDiJgnrbZYRvT5c9++C955dC8r7Ik
	 piSPBHRDHwUWBB6slo6eXhuoqOKeproPUbo7HHjnjL7Vd7HQyoYEWrsmktOG6xynDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
	b=xTP6sN1CNdeTtTsZzvg6gm3TJedls0QDu/6+xhm2CBsGfJ42OnF2L1YexSQF5FdPr6Du
	 uEAtRtvo6Jct9w7RzjV1T/QBUrsa65zBsD/SaE1dlJy326FDRPXP0oNcd3guq5DFPa1i3
	 S/QnpkIAWTMQk6LvopOymU4ur3wH7BUd6hKF/4ZK2jDXCL74q82A7++SVyErueSdOgNSf
	 ceaXdhUmVKYlsQMkchZqqDdsMsMqRq4vh3El472NAjh5meN+Y8L1qwhYdFM0+opiB/zkk
	 D96M+kv8H0mAib4giIWojSVbpz4HwERVIMq1MBtVUkOiyY84NSBu6bdT7TYj78729Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46C0606A683
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02ee04378so106873805ad.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262793; x=1796867593; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=vmlQY4aEREssYHDiWwOsJrlMzEC2YJKZ0uGKLBTvRQwpso0FSSDLbw1wj2K3lN5YM9
         UIUyK+PvuC3wvBfhO7NC8VoB33XtVqHwcW79+hlEK9zI/Uowws68sC+RduQLxebj6g9J
         zJ+GiGJ97Laa5b/H5B5llVczdfueXiPf0qXFCc9bQmHEkmUsyMo5ZSvwQmh9Z49j2j0v
         iDycVhEdbHNZ9lJ+27h38bDmmR+GN4pnc9/fcDlPPOqthGhbxaY49/PDNJDPG+ou7+Bg
         Wpv3/3Pkyl8Un8IQtBjpaTpmRqxrJLPBSsUUtCR7H5RY+PI5q43tky6DNTXXQQ+Bn8kR
         bLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262793; x=1796867593;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=LkfhuFhBQ8j+KYGa++JyIc6aBNdes5SBkWjzJDVa/motFyZNYTjs46mfRKYeDqioIt
         HJs1Hzdc32Z8Kt93nEh5sY2dRF7Gijx6q905KzZvRH/gAPZ4laA5dlTB1U/YQ3dq6qnb
         q+GiXM9gLLJFrrRn+MSpwxV02GULlmcSsSuC3YBAZEsbCbfZ0K+7Ms602zTtJ/28v/OH
         oJeW5MIbH3BOqRpWbGh9ajKBkpRrcxWxmQ4vKL/RMNLQJtqO+hw/vTnDuDzBPIWcvB7f
         G9YjCJaMjpHUIJEXOwXPz+i/PbRgQY7y79A66dEzI+MFkYMPb1aVmfeBgfJrow0aH9og
         DW1g==
X-Forwarded-Encrypted: i=1; AL+hErFeHuY7wNVjFkDIzMVWuqF4pHY5e8o+qBGKavh7m1Oodo8gXsZMFkdBlYlXF7rd4rZoz2Isd+g2a0HHkX2xcc4fyzk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tob59I9RC/HI1XgZweh48OAKhTJ5HweJgtwFMsL3tjdGelz2S
	RvIcOlB3MknuIodJQZOEhc0eJAyvgY3Nalg6A0gB2oT7Xei80Quh272H
X-Gm-Gg: AZFdTZfHD/Z/z/EGTMPcBhPIR3WIuW3a6JdzgnMBXR++a0Wm7QK+8R69azX9Yfx0AAk
	fwP/Oz0zzJ30hfNWrj5ReDWYPf1GvCsKn5bJwwveKaALkRq+ZSln54OdIowtJkeOaWUjB/IRF6y
	E8FXCG6PZi+xKf7kEeuWGol/Y9pCoqI94qLN6zJHXO565lZbeZx5HVh/Up/GU5O4nnppsg96HyI
	GhR1tUcjywfVIFz3Ctc7wKHFJCGYpo1vjQIXF480Nd6BCJKVTOxc7780ukE39e/8IKJkDYqtjP+
	Fbo6uxyMwVgBGF+w6/wzZiHyeetsgaVGXFgjF8qypFwjZaoqbceiOEluq8HDUSkY/KIjnu3+i8K
	rQ+CzMLS7U0V2kK8fcVP0wp8UwjhkOWU7tLUACxtu9byJk9zH/fGY0ZTM7wgd9yia3E0lBARQ0z
	XNnOPLU0kqrdcXbf3ID2JzR6SM+W3fmp4hEDK2gPJ6thA6d4gwpjSUz3tCAnt92P1Bu9oRX+rgQ
	202KVCkrwfxL/rSF9jLbC7ETs45UKpht+mFT3dvGNGPyC9n1Oh3PGT6URqVBa1n4VGbiXMfpOr1
	xOsD3LWc3JAe5W1rmutjnkJZlEbsFeeHdGojgROeS4JTCVEplOgEQH9xhBbJ6/C98XjXKQv5J/H
	YWdFv+n7XHOVveTffbwODNplKSCqlp0EY7A==
X-Received: by 2002:a17:90b:5348:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b41c94ce8dmr46952360a91.37.1796262792785;
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm29617817a91.4.2026.12.02.17.53.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:53:11 +0000
Message-Id: <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 15/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi functions
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-16-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-16-jolsa@kernel.org>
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
> +	cnt = kprobe_multi_entry_args_cnt(run_ctx);
> +	if (cnt < 0)
> +		return cnt;
> +	if (n >= cnt)
> +		return -EINVAL;
> +	*value = ftrace_regs_get_argument(run_ctx->fregs, n);

cnt is the number of args, but n selects a register.
They differ when a struct takes two registers. sockptr_t has 16 bytes:

  sk_setsockopt(sk,  level, optname, sockptr_t optval, optlen)
                rdi  rsi    rdx      rcx:r8            r9

  n  fentry       entry, this patch  inlined, patch 16
  -  -----------  -----------------  -----------------
  3  optval, rcx  optval, rcx        -EOPNOTSUPP
  4  optval, r8   optval, r8         optlen
  5  optlen       -EINVAL            -EINVAL

optlen can't be read at the entry.
The same prog gets a different arg for n == 4 at an inlined instance.
Should n mean the same as in fentry?

