Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514814;
	b=erw33YFjoMP+XUvHWRk1BiCDXoI7S/DLa/E2kZmODw+9lhJGnR1SeaioA9vhVV+z73xP
	 E0jzw3Q7Dd+ys3SgljKW0PBlNGpSe98kjUq688/CYS+QfoZGffFTZtsMACSB1FuW+EGTJ
	 O8MhXKUXBK8dy6woFUAiM7dxDk1jvkOFTcWsOrUAvzmo5dYmZOIYuG+wMq/sCeSgXzy3H
	 LJXRx9BqPSlUEk8RWQ//7bwD53pcJGm27yNyEpTzHt4v/Pgjx6Qj+rnn6I2IvtZ7dafwZ
	 QTopdE4iScmosSP2HTsYwEwY/NNP1k9t1xSbg4Vxa/eEdwHT3MwgSPSvkE1gdpsBgIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
	b=J2+QQ4O9hFBHzIXowP9/WP/jqWG91DN/Sk819Gp3icyOGpRnAYaTKWwdOjfP/ztM23cR
	 DTrR1zfOiZO98+/2ANXXgnFcxST1fc5RaL/LKKk7RL+XB3Ni4Bl5zIvCUPAe4+4cgu4qj
	 wOWLYrNAEdvEtG39jAaXGuJOJU1bCVvtkoUNzuxT5FFbRyAqyYYOPHpvvJ6H8+dGi06Az
	 LUUaxHgATd5uo1jk2pXt1Q1yGChumDmXOqZAV05xbtvta3UlaenhPbKMSnO5cNAwMwXNr
	 nmvDJBJv5n1/Z8h/F2r7fpJXn82uvCCeecsoewb8+6Fgeu2avLk0zMv2mmuaWlg0N4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D492606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D492606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so313871cf.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=MFlykUNSjEZm2pRNjnFR7AaEFa9Luvoi/aZidkO5xH4qvnhxDI8Ml+ICOBRs4nPFDK
         CPZli9xUdeU2KLwP9HN/R5k7m8ncD7acFI7XDlR0u64sWI9R8VoxRfvERq0dZxIHK17p
         vpEEnknPKTYlDgHxiJH7tUjHZZCYKTKA/3hGcKSb9FTwA8HHbAo9QNe/i9tNNkJ3Pmdz
         wl5v84l4YCikmuomb14EP3AacOqWa76seBw97IrI/6LBRQ39bF5wLFGPTInA5CDEs0Sk
         sHMLw63Mgj48jaHTtVfg6fqYNNmVxD67fFgCuxGL0y5mCBOKp05vo2N3NhnkupOEILHK
         iwAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=jkNLse50txlVlgUX071TLX1jB/bgRMrqVGlSaX7UQM4=;
        b=qW+UZA1rRME6x/SwyLRssZranniOzqp6L4XKdRHrcGHhI0Ir8wg0+wKnWMhPETo/kh
         HSMaCYhd5AtnliFSz1zx6nRqac8RPF33cfy/fpT2u/gIO087ujJBgGkEk1fzViTSZd+x
         6Ivv+xnhvXClgBrE2jaUwx94g96jW8+C1aFFF6MCUqCJ0oz60mqdNBE7mW9ip3kfc2Jk
         nm+Y/zgYF0Y8sL1+tMGjpwEC/so+30ej7R3NfxYUGD2k4A3M/GbI129izAlwRNubdrJP
         wADmGHjh2xqflEAJ+VPV5iA6iPHP9qYwwXiwui3wGWuoA1A/GmzpgHfQXy+0/vzYGGU7
         nLKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=PzDw0G0KUYS2ZoqUaSFBpIOgtuc03dO79PYcs/nLtvIGuRwvL0Ov3hLUcJVLarxve6
         mbX1icl+OPuqt3OjfRxj2d/Z8hEYuaCtPZ+O98Xaq7cdEC72wsEcca8grDyz028/LLpg
         3K5Uz67WW6Nuk4eT+2oE+L7QBboHecSWvP/iDCFAQnHNRPjPYrhhU19dfFHXZR/osaNL
         tSUp9gF22M/u2dguZoNPmfiL7WpBrYo+VQVxI7vWcBZHc+Uaa1K1CrRa5JDMncTJsgIc
         up5UaZqvXEFCtUfuxa6pMFyUXH9urjxGZsnvCWudL0/U+2yR7uNJbS5yYzblLXSg045V
         sGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=ZRb0MYbzSWUgqYI2N+f8lzRYoH3h2i9vKVfyO5aADcGp6l9jeqne3wu4f3h7AiomjR
         5xgJYTCC58OG92eIwGHqInTg/DGaqbpepETmXHyBRE2iKNwYyNakAjd03hzFWV79lS/t
         pYq6s2UKb9YarmDQsLnpnAKXGAirDtEhOG76fsjptVFLWpiPebSjWrgkSoTI12CDYX+V
         2Yg5kMCDWO7iZqCBFno768BUN1xy0jGP5ojJ7J5jJKQY5cNm4eocwESDl+SaACV9b9T4
         6+uRrA6sgI1SfSCTGgsfav3o6BmM4UpOoNqJ2PaEoXti8OVASD43GX21lpl4UhkGqeRS
         Sehg==
X-Forwarded-Encrypted: i=1; AL+hErHv+QY5SdaUaVM2zGQ2lvf29lnVMXvNhFBf2MGqUE9rnHFn6hiwsp9eWysx+k2g597LbC/rJVT2ig4Nx/KkAnrrbn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEshXgLel4kh0ydvv868M6bQiwalYccUHqYh8DVaXVJTfSjKZb
	O7YwBY8rwHWZNtH2YfvpKkcTYFtcU1xmDY5qEcPEoliY3tqkH6jltPk9QDF3t4GxnU/S9nNB2zt
	jRFf1s+Cgn3EmUkAqHCpibgURYXykW9KNal2yya33
X-Gm-Gg: AZFdTZd5127VCYgHQKa8FapVXNmrtQB988yF1MaNw0+7tQs5bSESmaH2kMq+7YeY3tC
	CPst0CaIz5iW7ixsFqHv0/wwJ0viwdMrvzzD8k6tPrY8voSL19EbXFL5kfe0RnvP6OTsnC4ZCEy
	4Uryy9XZbGEN+I6M/0SNritLQQmQEUkWiJl/OVC+qNyhCgV8STwqZa3Ec5qjuoIvppwMIaDW2zK
	afGKYRuF8Vfcjdq9n3mEoUvZJvCMhLKwxzRGSZqEQQWEJChzDT1phk8GTBcPhtLesosZqfH2Qyi
	pydP49d6tqdlgjkAoc+eE3k41GZUnYNOdW6z78lZQTliwBTkR7MPwG1RwzylNEQgohRjTijbV/t
	uStsbu6IuNAseXCvoN871ApvsfJY2blYf9f06Z5eNKVPm02wdaQ0VtXXqzA==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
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
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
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

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette
