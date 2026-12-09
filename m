Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836015;
	b=a1T+YjFWQ0tdXC5HrUw8gCWHq6J0s48pTBXDdbxlW+24XcoGa/o332vDOgwcaQ6JtLNE
	 MfjhusZDqmJxbCxhnMT+lqSk0MtNVMNwyHDYRI3F2RxFSB/wlcOhavTOyrxplE0+ogSP1
	 kmLtJVkLTHy3IythPWxbk0w0fcN5HytQrucw4he4RdziAQtD4EQnK5RqaR7N9iYN4NpJy
	 Bnb+R9z9U1igSmSxzwOmN2uPwKbrE2PAwoyPyXW44QQYgK/Le9AKxOYNgHRaHKtRhry04
	 t7J7nlkylcX9cdeI1UYlM531nMOfWhG+YYgKZbcXZVpk1GcVuehkyln4L1WAkZIwDzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836015;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	b=OlpL23q6t0lOv5+bTA08m5/cDKw8Py4c+95qCff8EpPlnUD/gBbZutcajcAS6bfQDRmO
	 agaDZl3AJ4TF6pURoJv0cpdpEnFJz1oiu0lArvENkvLMZJGOFn+VlOTZy+EZRvAbs31+3
	 Rq+uQPApr3e1Y8bTk1pahfQeHxEqDMSxnrNxmA1g3Eb/TUAD72FQNn7+xZwm+yz7rO5TX
	 CmFIoNYi0cGT3j5A/bGOucGMJVcyGUK5NwzOS7qt4GeVgSh6l3DjUgGmN6ikcaSNZw/ua
	 kH3r2l34LpzDklKRyyl4OQxts83thh0nwnnlUb7b+Wtj5dY1CUVhAUQUFlXX3B5CN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0039C606A339
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A53841F00A07
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836014;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etqh72drTLBfEx9LEzXfnJZnjdIUpOhBWydrpj+ck9Gi4hAR6ojO1kNIwoXdBtNxn
	 axzVrN3Pe888LN55TmuShZD2gX5jUL0fT9Db9LkUhLHnIEgtaVVROoBGQuvQhY2bgb
	 v/6yNmkJKIKqNe1OUPw/IhLDJdSmfGEtq/5NsG9f5zDFjL485Y9RL0uKi3S8QIj8ep
	 0Rd8PIYkMyZNAIoGkwXm0kHXxTRuyeNEyViRa3LNG+zuiLOR1E+FDt0tN9Zt7L24dW
	 gyChAjovOIsmqAC8yD9Gui47QvUFmn2IInez/CVsxkRP5cpVHE1l7u3fpkTH00nmkj
	 ObpNl1RVhuGlQ==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-945e6d9ceeaso121021985a.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:06:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFa4m9y8tVVqmaV4GSIHPpQLNffCW/N1lG0BEQnOyI1cGukCowwnGq69sqVDHMDi+nvavrAANFuDFJj7ZnFHI8HBEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fRi9AAjjFC9QJFoZIiwbyH0uzlFrjSHJM1qlKwPbnz9+Benxt
	dylmX46b3a/kXyYN3ACiBmSZJwOf3Kcgp1qq+RGJRZGiRL2tkoVNw0EgpuBXX3fsvBa9RugO9PF
	EzptPZF0qpc8Earcg5DFEHUQys4cyfAM=
X-Received: by 2002:a05:620a:284b:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94ac2f9586amr605144385a.70.1796836013929; Wed, 09 Dec 2026
 09:06:53 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-12-song@kernel.org>
 <20261209112810.023c2c0c@gandalf.local.home>
In-Reply-To: <20261209112810.023c2c0c@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Wed, 9 Dec 2026 09:06:42 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
X-Gm-Features: Aa3M54q4OFxjuNsQ_W1fANhtDq7hLp7xsd2kErPIO4MoGYuoeUNAQRHo_YEXuaU
Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
Subject: Re: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:28=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
[...]
> >
> >  #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)        =
       \
> >       __DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(=
data_proto)) \
> > -     static inline void __do_trace_##name(proto)                     \
> > +     static inline void notrace __do_trace_##name(proto)             \
>
> I actually do not think this is needed.
>
> There's really nothing wrong if this gets function traced. If the user
> doesn't want it, they can simply add it to the set_ftrace_notrace filter.

We can drop this patch in the next revision, or when we apply this version.

Thanks,
Song
