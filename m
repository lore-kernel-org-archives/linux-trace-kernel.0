Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007102;
	b=aeO5EJpsyDl798Jpy/XrPIUZiJZYihhNOuYLgMcgFWlhNJNPNgfGqQAM5FrxmIK5oPlX
	 Sa3rwpWpd8vb475HNkCJI7KGMntoCcQWVXM3L7820gjvSjxKFZmkmqfzc4+XqfE5+6SXB
	 SoDsGYViUGA1HpA3NPvpejlzExK6e6uy2oDnSQE0lreasxFgeRGSNhLQt9Ft5mVTKpPfp
	 YYhqj6icacO6eP9pdIGnhDybjAMPNMdIPKJsRLgMn0HKXoGG07FXTh1M0Y+y+FgnLLV3B
	 Gc0vBV6Dc8mENjt/nuI0uZD/BriGX2Ogaz/7FvyERJGYbC8gLomoiCh8+hu19jTSjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
	b=Ijh1hdWAwoQxZof9z1xBMyHeGGfP6OVNiL8guP9Q6OBLgVqEYqJQ526PyINCmZyWiDAc
	 6q5202EaoYIG51ihiRXblUiHTzoWCxP+hUGF+VzyL7cecKw7FXjVz72KOEJdL00CpQNYa
	 TQuCRFl+TPIibXZBh9ThkYcoqonXSSprsR3GoqNz36sERcgOSmvp3KNjDz6wi+0Bo/5jn
	 +TH1qyAwE8Il6BgliZerHlq713d8ScUegHxqpl9sqVxlFD9PoVysErzTBsn2cDGZsfMP6
	 92o52KF9lUjGlgMHDOBDrkv9s6YgbnqSSTsjzHmqq+Cd0beYH67icbWDM0z7lrvKdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100B3606A33C
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100B3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso11936705e9.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007100; x=1797611900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=oD86HquEdjsyvWfR/ZhqfV8Xwv3D/vuZHuLD4aOVkyrvAwI6rU4KQ1hxTGdVNSsbGU
         pV0QToe6KD2spgNxRvdxwjsvQjS8OciOus2VB9m/wShTTnazhXXyDPvM3Rfi5HGfF56s
         0ybROR84jZM7F1w+xKf/WTcjWZ9TYll5Nj7Nb52xfPR6H/DY3FcHcequzD7KjFIQFJWm
         EWXlmUJ/c7kPFCWsbMc13Lj5snrTbuo0eeUD6fg7dXMVHJfDXH3Rz0kd/pH5yI6B7dj3
         m80RoJugnk9luYhqLDbEx5gOraoAwGBL/qET5q/YPx0udIAADq+9LBINsjEndYG/x8jZ
         EWfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007100; x=1797611900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=hp4AC4zisHJn/414k2Xkr6G9H61q8YUoPZRCVfBUHyKoK+p8R+noxhkuccXuCKtU7p
         4EOp5ixMcNT0KVhGlOjV2KyTBdwqDtakG8qNaALiYvJiBiHMDNKc+Jw4g4bbS9OkMQwB
         Fmsp1pyIZeuqgFmaKdBDIgLjuKva1qpRFQBvz1Pc9TrBwqNKHpc9wPZlVeGOHoDsOktv
         XBtcqEqQ+aAMkBAlfQIpxhm2LrJ4SEwR4j3IaHnWkVOxsN8iELeagXDIYDZhf5vsJwXI
         pDltoS4RZJfwh32MkcplabZBncQB+OKUblcevxboNRAWLZ0Xf34l8y/AaWSGqpgfOFS+
         WPdA==
X-Forwarded-Encrypted: i=1; AL+hErF+dbkLsMgrCfK7Mbh/ZETBKlcu31e/QeIdarzC/EAb1xculYCpyaQ8Cj8dwM1DtoNnoOoPsegtV9aMNWoneX+hPPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z83X4bASOLOs3B2ksIzi3vhkPHH0mPj5chTXM8/VLTnYjZfnUW3
	bUe9pLAKcYsmcACiI0DWhjZfOth1qFtiiI2pjFftabTgL8GA1nCeaG9T
X-Gm-Gg: AZFdTZcU81SeW+QN20wmxrxJ55FFVt8mMunycf4VCJAoNORphSVAPri6bFt0U/WS8RM
	yt8dkcuOTCdksofifRZ6LAYQG9tX++u8LpWJ3PQyUoN/uSOCHcBYFZQujZVm74zH9HCV8Tb6D5W
	BSVhMOa4R8MuYtfQXZV4515ng6hwj2XjhYOtE9KP6a7xtJWCiTM7xiKgy8dufVOszVDKii6gOXr
	A/2vS+gFJKI9hcNlUfnBeb4iAUtP2Nba3nmo1ZOXKpmZTdtQ+Pvob5IUWb2i3bJVNNDVDkIc5Lq
	/9SELF97WvqDYy4XU0zQluSd8Hb1LepdOPlHbGknoSL+IoUX1iC9JbOyza0jbOSk4G5Go8dfu+T
	cqruGAxeee+p+Ofv0blf9Ekh83RUoz9UX7lxbsMGedNCRqj3npstsqA4m/PazYH6i63F0rvF/Lw
	0LMg0f0zu7iUwi1kP+aypEXegF711JH6aty8sD0e7dDbuwFMJW9gc7Cj8GmfQuCH/I3ptIHSQDA
	rZWpe5D1Jv8hNourv6Rw5xe/XZukkiblIFTWVTMk5vjFu63v40/tdDmQoyfy5bTI+1fZ3as/D8w
	3Z+cs7FRUEDtObR18SokF6qNZrobW6I4YNCpgbopiafVZDwTxk0dlEku8JJch4iVCw==
X-Received: by 2002:a05:600c:3f18:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc279a1a21mr56619805e9.1.1797007100279;
        Fri, 11 Dec 2026 08:38:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm49102275e9.11.2026.12.11.08.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:19 -0800 (PST)
Date: Fri, 11 Dec 2026 16:38:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, Christophe
 Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)"
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung
 Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261211163818.108a6263@pumpkin>
In-Reply-To: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
	<20261210100636.08ecfdc4@pumpkin>
	<CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
	<a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
	<CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 10:32:26 -0500
James Houghton <jthoughton@google.com> wrote:

> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wro=
te:
> >
> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
> > >
> > > If we could make "runnable without an mm" compile-time enforceable,
> > > then I could get behind the static analysis argument. might_sleep() is
> > > a useful preexisting analogue. If might_sleep() could be made
> > > compile-time-enforceable, then we could make the current->mm check
> > > compile-time-enforceable too. =20
> >
> > I think I'd also prefer a compile time option here, but perhaps
> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > turned off in distros and mostly used for debugging, while
> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > and by kernel/configs/hardening.config, though the default is off.
> >
> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > itself, as both the current->mm check and the object size check
> > deal with runtime detection of usercopy bugs that can lead
> > to data corruption. =20
>=20
> Putting the new check behind a Kconfig (that generally =3Dy) makes sense.
>=20
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>=20
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.

Hiding it behind EXPERT doesn't seem right.
Isn't that usually used for options that are likely to break things.
Can't you just make options like HARDENED_USERCOPY enable it.

David

>=20
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)
>=20
> > =20
> > > +static __always_inline bool uaccess_should_fail(void)
> > > +{
> > > +     return uaccess_without_mm() || should_fail_usercopy();
> > > +} =20
> >
> > I'm not a huge fan of mixing these two concepts here and think
> > keeping that in the caller is more readable:
> >
> > @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from,=
 unsigned long n)
> >
> >         might_fault();
> >         instrument_copy_from_user_before(to, from, n);
> > -       if (should_fail_usercopy())
> > +       if (uaccess_without_mm() || should_fail_usercopy())
> >                 return n;
> >         check_object_size(to, n, false);
> >         res =3D raw_copy_from_user(to, from, n); =20
>=20
> I agree. I'll fix this.
>=20
> Thanks, Arnd!
>=20
> James

