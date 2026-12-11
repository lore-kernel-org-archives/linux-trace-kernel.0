Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=G9wuw3WiH5/qtRjhoUTYAJ/B+EnDpCKCLAwqlJbbE43PPNSjwOeu4UFvjTD3IfQ3HDj9
	 yVm3m1c8iTrXCwaTZR5nd5Jgy1dGdkhHzPP9Eat+jdE8AtPZ+jukWHPzHWCl8WN0SXpe0
	 Xh0rE9psq5C+EcxelDyayH1hSog6Jc3rg+LSozpw9msdrnObsQMV9+6L28I6sDG3m2DNi
	 WxMC4sOlsE0MtYU70Uuto/1a0Wkt/WYXIYfj7oekYIwiBMmV5ZGwXXgJh+EOG0z2+D5hb
	 oKolaTAmyrPUyDAqrOY7m9l2KiaTELzufa4ELhiGIXxSeePHFrwKEwZX2Lu1Wfvs5UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=3gPgekLKjXZVSI5WYSf/885BX5rr2+aefXX8Ef47X5VOEAHOaRyyiDKbppxYIpTvDJ0U
	 7FKaswaavcXCEnvD1X5GEX7r19w+wtXL9E7xqfnpSCw20Szom49+TQfVsPM8azOwu8bDJ
	 ptRB49M6hDeTNn4qbwdAxroijOWU71UlVWVB/FPeAXtNmMB3LWkru/VXraukeLcUieo42
	 MWcKXZoThBdQs3JvvaszkuVSOlgqII20jvDOlNOPl5CKMcu63V9tLBecJNlT6gvrKjuHy
	 Hbc8i1zCepghIj7T/XnqTXFj+sGmJ8uh386Pt04ujAxI7IEOz9Xa2DWR+sKrPIO0I3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3382606A327
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3382606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1530673a12.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=aZ9lNrw9YXFrHuedc376XIuMQ0h1pxZLgmUgyIiiDneaAKDabWOKhRwHfBoTFCF+T+
         dbe6vIcvoDwHXI8/rc2Nmnuxzr87N2HwshtgBkZaGCC4MYk92/t9tZ/c/Vp3D6J5eTWQ
         kREQtY8q5mGrDzQrQ3jZPJB+CjqJVThD3y+bIOWDHyo58dAYV7mXhd38yIb5mUAPkeFp
         X+uY70WHr/jMW8triyeAzyN+nGPIP8FvB58HlMS//Hc1ELk8/8x7oYb983Q1algoU/JQ
         EUSWm/lzJQ2Dfvm0sOtos7/Th7+u0v8z7NHUL6FPHrPGQpnqXsk/NgmY7eSmJ6I8SwRh
         ujCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=rvU0UR+huIytu2ekeC0epFRDXW1gyD+L899E7enJ1WE=;
        b=ZmC9O5gHu49tzwQ7DEImGN5msvQRhmRpW5iFk8On/anOQiWFYNyyUe091uCjFOYRly
         XWoBxZYhZod13P7lY4v1lZutqNcNfO7l+RW4b0xI9iO2v6RxAyZSN/ZwCyRJMd5kZVyr
         h8cUiZb3Vk6a6dZPtieoFBSVXA5wkulf2xDqXguy67BeVbeTnm70YmP8JCFB1XV4041u
         zImtnEU8+lPUNzo2rOLYFqx6fsEsX+5ls5e1yQkZ3YmoSZ5axW8tOpGqBeNoGkWNUtQv
         anMkY3eJ2ysLrcLHWEe1XWUIzVd3ZWe0Rha4RxA6fe5+uIVfSQT5+Di4AklTC7u0o91W
         +aUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=gEZu3Xsyj3T0nL+pAFRRZOmSy5f3fBIHF1HiZD7UoxO6hKDqz2sS94J348YxXp6+Zw
         RpjTjOYAnLT3fzT55TA/zLFJ6UWjkKI9P+1xe3Xq7Guz44BVn9JTfqpHWEaHhDGh2P9w
         pxp54T7hE6+MUqPctcD1109miMe1eF5h4DiGNFtNqVJsIIU9j7KjanteUmMjY8/rlRFc
         f9CGBHlJpd4pfleshgJCowESE/YCaHfuD4Jswlum8F8fIc4uXh4OHkF/beka9tsNVNso
         pGILAyBz/ofCPfx4nFp35LVv0GeCmh2IWKiEn7H6qPsgoOt+QoHfZ243Zc/n7ERaiAbE
         Dgsg==
X-Forwarded-Encrypted: i=1; AL+hErFeQw2zEv+twZCebtll6XTH5eO7zHR4TnU+MQO+9GIydV+Mu2L3AhwLVK4hXzZu4YCR/iqpj3kAY76fjxBmRvMA1VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFceHuYav4T17S1gjeRxGCttHNhJ8npqhsCvjqduOpfqrbchShb
	1038NW1+Gjs2Z0PmyfFdB2NdbN94YErgefPPZZEW0hIZZ8suFTcGmEDHnJEuWnUnlLjW4lwKVHc
	tPOpg/IpNN0rJ16Gz08xBj4t3SZuohjQZgZQWx0U1
X-Gm-Gg: AZFdTZdTdR16YnbRdjUhfOJNganxjrSjLdx2UNdvjU77ZkN42AY6GPJowVAAQYGFAPA
	M23BBUD2cyHB/o6qSibPSz5ViB8eIpCiqPuh2n1d0lKvFqOJQJwjJDGIKZIIWonIi0d0QDgSvvS
	enOPiqAqMYMo7zDKj9Lw4tpS0Qw/K07wGkygGMFxfNHYxxEaLHfePJYe2JZ093ErR+2/XHd8Y+b
	77rL68kNIZBsCjcxgYAzfJJfFXSfSLkVH9muBitkOYM9/jZiPTkC9jpWLWgYZbIFETFW5lfRUvE
	tBs/gLWxxRJVJIUPILgWRExdn+sgs/gYWJynHa1WBA8i/iQHNtsnB6Uj6nOPb0quEtLzwbgWVZV
	5O0dnKAcnAZgDJETZBmWo6qpL9CWaTvwybqA/6hoAC4rqOqemJOr/T+/ZoFh6IKW2FgUc3U7XAv
	3+bB//7HJLpSoOH3OColLonlpuCehoiHb9vI5XfJtLw0Xm8LBPrPgGDkuPzJR8dGpVRF2UuZi3s
	jUSUS+ziQS/6W4YETZYT0eRFFpkqPmEKA==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
