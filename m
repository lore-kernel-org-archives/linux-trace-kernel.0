Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=YEGiKOG1Oargin3PLjt3TqG6EwzUztnsbWQxd8HhZAyuSSpputHm/4VzkY0HUKXVk/g7
	 qtJtp1tdxB4KxduE9SOdy0vGVnjWXgWiO2DWs3huxs8NMZjleIo0PPbXcNvTNZt+wjjJU
	 /79idHTRdpZASaC1z+nDSzqG3qsPqxCbHzyntq4aSzQmSfVXHkRHy3KDO+dLx1nQXNKNu
	 x1rcrdlr4tg3/adiPazTnAJSCv3adcMaefPLZjHkccrCZLsjuPjIcaI8432p7e5ur/lmF
	 DGzFq9M/ChnSQUdQmqPBgUS7EvY6ag+tDcxa36GrBnwNGpLZMCbwwY6XHmhKSeJycfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=yqPstf1mjCoxhvbL4lmCMlz6VIPyPdQWqnJuS4E8ryBUInkknqeTdynlgC68KtXPGuos
	 Fybg31ZtYbbMDzTjkjukG41tj1UtcIMKzBdQElr59rxD158qf04ix0Xb7up/FVI5/rFzr
	 6pBPj/+aRy9VtdAD7iBmRqWZjIIRAvso6x/0bSZHSUXz2CIAj/38r8VDOJtyaBM1p+RH5
	 1CukiJTbW8ZKomdqooV4DTr5P+KsAYB37cDLwIrlMSkgT3m+FCtbU5CP7XArvbxRrmWrF
	 vS4tF2lYCBEcvNgfpvTA0J/cKOeBBCLdHOVu4L+3gReFm9Qt91jRmM8DKSj3RKqZtmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED00B606A680
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED00B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so61601cf.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=OO+ah1I/AQjkeCN7RiQ1jOwcl/odeTsyQ/89W7Rz/eiOEbIQ0mf0l4MRVJ3sEu2bGT
         ktj/OLBr4EPYMKETwLBgZHRRgfna7EAfUnuhttG2g6ZInU5VybkgefsU3gpepf/WJPUo
         p8zGO6bjsVzuh3nvzBLYHkuQkoBZ3MMG5yLtaPlIqlO0mh0JENKrMZGliuUuXfgXndiF
         knwd218itxS0yBtthBaxf9dh3lpIdA9eb7t82qZ5gwc4YhS1MkHNiC1Ygjv+qFnH2+t4
         ChtRUogBkyF8veAA3869JNKjrqCMByhpJ0U9Ie0fhLxbn14OTrms1I2nISt9DOaWe3UY
         2GpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=sNP/wzfErPnzc5c/vfF4V+ayRZxozy791iQzHSCh9fY=;
        b=riZin2xIVkH05Be3kzWEDBE1GQAFDFw19AZTNE1k7OnfwoWvQ+AVcQYa/meV+gZxyf
         a2s/mXKDeAwJvKBMtJ64nEwhq9IXmaaZObpOJ4euDKwPC3GJIORCXmawV6vzX5hxcodQ
         mqArP46fhHhpUNnaX9WINyZOituY6bCyoCDe+PGQv1fAYnbyHRHU1uNM455OKt/9Hp8c
         nUiBvmIs6sJDIxwkmOThspcyTHnDTLkaRzAZv2KpnOwG4CgPb8FpS65ynLLz2W4nbMUK
         3RKqguh5CUIx0uWX8vg+WrGhDZcXUIikPVGjOlYAXt7jQs/xQpKb1OrMglh9sstZh/Zp
         Xb9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=0JbpC2rsHBNk76EkZVcD58ZUBeoghuIiBYQr5aqZBmhvqioe2gpxmYm4Fu3d92hooj
         u24dLyGpDgv0htU9c8MUQbjv0nORq4gw6KYiunnrujclmUk0B6HmCc2UMToqEx/vTo7T
         zdsViISqiGdSoiE6ZgiDp7M3JLVfi/YVvl7js5q/rHLsEzjSpOBF3opFQtkJCPNy5oE4
         QcQ92orJkIhCfSTE1YrsunWYjR2cBfl1/HpONx2NrJzx4gLMISaWj+69Mq99RXFufYE8
         HljudLv4ysA8LzLn+smkgHxvq1E7ixec4sbYmW1Uqzwj7P6P5VzmIStjxXjqw/EvQziH
         yI/w==
X-Forwarded-Encrypted: i=1; AL+hErGFv9m0RqB2BLSATTqkUd97hXGAncGzSzb1cv1KUVuitItanoRLr5e97BJWq9ZgD9EiJYTvwxP1gmiGD7YJbN2SGlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE44CEiCJFwWYWxvy2oqQLdSXZYTmNrgI0d13FoXY+TpPZU0eDh
	Cl817+1OtJuwJ17UoFWVdl0vdUOgcE9MmGI+jX3NMZeISebFuY2E1FAltldei0rtZEVacGn1ghM
	Bgz77E1tMHsxHj+RoK2iI258ippRKkDfG8X9T2TPg
X-Gm-Gg: AZFdTZeh1DCMrH9Q3B50coIroTcbqz/szy5AKVwG2BHvIXtVfchrILnE6HdtOZMZLpc
	bNXMyxZF9gUGU4u7fkgJrxbsM6b21b9/IhjkkcX7VbgWta02g9m1SO5ORz6w07/QxZcfnHulm/v
	38PhXTYRmw2FOk2A9eBEPj6DGG7LuntJOnlFUk6a5W9UWJRWEmYAN48tkSP95iUdvMV4lWw43Ed
	tKrAnI143P0SUZvaa0G5ZVDTs/kufon/O1NWQX2xwmEYknusHOyl0UCMpzJ70JZXbtwCoTuthsF
	SdBQ1ROPfufNDtC5Z8gib+LX0red4zAFPtlRW3HBJ7vh9Op+bOOsPnup5QB26eyn7SQ+WF/IhnJ
	9IEZG76TTdpZMffogRwNzyjRxoVkzpho/q4mVnRypSB5WH6ybjztYsXc9EjdtqxwE/E9GDpwGdZ
	68WHDvx9/dlnH/
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
