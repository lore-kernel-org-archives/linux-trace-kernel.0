Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357307;
	b=f/9SK48afWG7AIurmzMrWUO9zaqW0uzkoEZGfpJZLUR88Dkw9coMN0/LkLIBx/MGUeVd
	 udPpZ2FS4v2EqM2L7fZgV8oWsZGY+NAjC/5kQRZAgAxopyKbMecM+SpI5rKV5WwoTtZWj
	 4NQKZRfqodsG2mhzSLwdlqwOPRjQK/U0+SmB/8S1SLxQSAOK3o1LLg4EuPnzZfv1IY0kn
	 FEp2lIlAes+agEVWnyrgzj2JHWPcLAEgwd2KrMFuN7JRujALJZN4oLIvCXkokBOb/EKZ6
	 E+8nlZms7Yytx/2mnC403EVEACDeNOuyAYzneKfncKqbCXInOcSg2AP5qmpZF10QuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357307;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	b=FM3bZrc5BtQSXsLIiNA5nDPT3DR6X9bcYojnmvtZzHq7f9xST6mFXYgRMwx3CB88Labj
	 i/4J3115rY+Mur6RrlYRxlCyh+QIRHZNOfEPNOMSzK2LfEUqlAbYbf1FEeQxTlyGlBj2W
	 dzeYtYMUCAjoBxMLOsPFiR9qZdXZ/FbnAZWavMTHwXMvoWGkopjPOHq4cnHwV5aP8jHih
	 uTDfA2WEPdtdoWgFdOhWl4h+tVTOl6vdz45Ot6o+oxPzdGDqSYOJtgfPEA1RmrQm/lq1Y
	 +8zHK9XtPwnLX5qxD1xY5el+DHR0bgNSUa/tHDW8U5PmP2+5/Ah8UN8AunnhpGlUshA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE581606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8101F0156B
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357306;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y1fm09wMzitA+6oid3ywoOauO31ioX8G5rLNNDWwxOwcA1Owaz2z9R64k5GVaec9e
	 2U6vv6HUxQ8Lzaef30OmcQxFWoEykQ1xzrvcU1o5Xgqx1ub2UkC1dxLglsFFSFTLVw
	 a5lWF+5zNZxwaY/Z/ZaZgAl7VLIw/h+8ZU/hNic1UTxIFW48WgygEg/kxJDw1YC4rf
	 QGNWZy0lHRfJ1Js11X81BTP67S7HgyQWltKbWcw7mdKLW09tIYylcTwWKAGH06CYxk
	 jtxFuXPmZwaZPM0G19z+pWj+TIc+E21dCp83bHfKt5uafX/5SOwEyNKELh+YlqBmtp
	 NN9xakGM3YWLw==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso110166085a.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:55:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENBpDXKvwNNVKfy/6fPuC7NQ6dOOBC3FSMi9oPhCEXycLL4ezRA8bfW6Ls1rfJ1rAH5H3L9/VvDmy+G75wojkypUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUf8R4B8Vj7T/A3TyZL1Zmal1vTib72NlFrwj6lkI6TLAYQer0
	sYPnscHAilGgoO0Twz5+zZti0pPHXUg6eNtH23rjFQPgZJMSGyeT1mD5spENJDhJ6IYAxsT4+T+
	zAV4tShKSnsjxOGROrZgJBFowiw85FKI=
X-Received: by 2002:a05:620a:1a08:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94b003638b9mr1992318785a.40.1797357306062; Tue, 15 Dec 2026
 09:55:06 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com> <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
In-Reply-To: <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
From: Song Liu <song@kernel.org>
Date: Tue, 15 Dec 2026 09:54:53 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
X-Gm-Features: Aa3M54pz5kgyj4yLAZ1WiEj5iW0W6qJsJEnPTymtdEVm6LWT5E4VBH86_wGMGpQ
Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 15, 2026 at 9:27=E2=80=AFAM Paul E. McKenney <paulmck@kernel.or=
g> wrote:
>
[...]
> >
> > [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@ganda=
lf.local.home/
>
> Just to make sure we are in sync, these two patches are to go via RCU,
> correct?  If not, please point me in the right direction.
>
> https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
> https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/

Yes, these patches should go via RCU.

Thanks!
Song
