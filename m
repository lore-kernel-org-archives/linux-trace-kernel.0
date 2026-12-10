Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=KVXVpszPlOdoJcnBFKoUbSUB8snux39NA+2RYVEUJB6U2y9+LJLYPa5NwHMvsnpRrMg4
	 NeJYX8kIobXJ/oaakVcxauPmJj3/0FJ0syIztqcAM/NJrzopHz9VflSKa/uff0Id913hm
	 OHRU6jI0lOO0iYvVmNUQs8GU2tpEiOhLC5dzXvkPpP46Dz7m4gPZ4dwfWY/PIrGs/OUg3
	 yNL73MCl/+gqE12zaA4J9xXciQJcLC4qZ5cC3AkcbV6/ju2+hasq5L9fu+e9mqYhoq4W8
	 McEaKqHdG8B26ihYo1cprPUJLdfvD14Uv2Za60qqP73yyM9U1Bdr6ArKSkD/xfFnmUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=tAOQldEE1Ksj5TVkIQJU3rSy1TPoXUAgSjp/B+7pviyGlwWlEXsq9XF7mutPFIPczXov
	 NtPC2wo1VTEeZMSnKZOdjx0FMqflacXPJMKA3NZdrk+KmxZGTfgSBiluj3GmJ99Zv/4BE
	 b3AS5AR051ZrwGJPTJYjbGc3L4DMJ6ap8iEpUNG8Ulkg4rWP3oFzSXqy0EhqFe3UCVQn5
	 mlbmww48ZwRwnyHwt85fbvit8/ZxDQw/5EaW/eWrmppKgtQxvzdzj1zJrgqukxwtSrEep
	 oLbzv5DiH8gx8Dux4ml8zpNIQRmxBTJ+HDrd/Su1aCa93DUdnGKnlUz/ARugdXAVkBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A72606A33A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A72606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so329844466b.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=J1uKmKcJyZ5e4JXAbTvWv7uMtNUFhnju0tvd6oeEZaNfVMcUNSR7u/AHNBrpSdF42X
         wuLnK3MnibOknnLggy+VZhW0mAYb7JWM6G6ZWwTt12TBi6wDDRke6AwqvpBBoBW14TtR
         pa6hiKut8n9iLzPGJGouzYOZ2XEYDNJ9ki6lrRXKt28/9AyFhL69sdlI55Wq2NDvkCzx
         PfVEETiWDNz4xyjIJX3NjZ1DFVXBU+l+sMV+MKYj7DUUHScQ0DFvZuvWBA3ZhBAEGWh7
         JmMEC+S/Kzytj6zWAJdYut2q7eiLqm6A25+WBRIVwKxQflUS3XmAuRTQFTEvPhrdWX/W
         d7qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=Yl9SJvULjQl93eQ+izyMGAI6g8YcJD72jD3Qd6JYXrY=;
        b=hjNOd7F8lZC2aT9XHOQq2QECTp/fxWmTE9elpQAm8NnSaBuIXfnzvtivzXfRPr8Q8I
         2/n099dCUWm0f/xZrDNtgUTrlBnbk6DuSnZkkJyxV2qiwGsb2Hg1D8x16YOVIdYyttAy
         I8tMsbA61s6A90zYdOt7SsbjBFgOahVLFeNIHWOAMobwVZResZBKmYzebyXZp9knveEQ
         viWwmx1s7C9F30syhlQgbQWyhNl2aw590BX0ZyPBgQdRH7TnyUvo0+5mRYR/UZjHCYAc
         2hmDz+FyPKOu45mWM65Yt1nusjv5ZtGM5smt5A3gYN/gpBrkg+nXkZ+nRNle34ThD78a
         SMPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=d/AOKgx9TG82ZjPaoqUxAWmg4Z8iOZfWpfEvNnbwDvQeVKs9nJG4azd1zNiUVH673M
         n4olAPRokKdbDbqI3Um33tOcwzmO5GOHgwLXvlubZt9E5AbOzwjZHoFe1AvnqVzetLN8
         FJejGXh4pgVZYfK6G0/DcEuX7TmgmckYdXa6bR+/5Gm4c0thM7kzO0tJcUpwQlEEu+/O
         90ajn4bBp+AJ33Gia20dyrl3O85XD9nmcJjE0/ROEayHQd7/fUravp8SqxOTiVhn/YbY
         35jk1sD1uenqO8hb/PWR9VyWUYhmFoqitFwK7nbJIcqDaH7r8+HyvCx0/WjNqTwU7cpY
         vM2Q==
X-Forwarded-Encrypted: i=1; AL+hErEdKJBJjaEd9hsZTZZM3wIqFMPecYQmv9Mm+mRfZZyL/cy8duJXQ/nMo7bqOmKjVVTSmV5BWRjuRglPqgVwuwbsDYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ1EUV5CyFzZV4FfT6ZZ/Nb8/v19PxrInRWtd0fQXP6A1bC0pL
	4cHHhPYVQ+my81zUaKOkX6W6lO5E3frrsToATGBvATS8+Tfyk8BMt+xzddZOlvK0U5HfpS95iM8
	zt8mtmh5gPkkKB11AFOXJ8DACvu4VlLoHzKZ1JltT
X-Gm-Gg: AZFdTZdlm8hx7aMgt50vnfmvl0d3KPr4ltH84cVQdNW7nQNMBGRlhehQWagIpV97+Qt
	D7pThOK+B8WLchLzyjDP0C/uNoAwmWoemwU02InZwNO8/mK0h2JR4+8dy/Eim3Bn6KQvF7u8vYG
	lvnC47XnHss9YCuZF0hWui9EWxuQXLFEiTT9vzkBXfWSk4ucSPT207yT3v32xr2SaGTve1E/r80
	/XuRb6+t8Ed6kZZD0bdIg0a7sNOmo8kkMbKNZBJT9a9mcOquLPWqfuxLnRL8WZqkghq79eYryzT
	1LdqS9KoTBNZvP9gkfYQNDJZr6QLUo3GoynUDbLDAnH+WRx+sFDUGGPdvuoHEQxzvEJY0/FobaE
	0Wvdzta4fnQW7j/Yq5isG/J0dEmjoqhcEOQH9QOvIyvxx5S26SN8uFYYXj+mx5QfkXnfpxx6OmG
	BXrFrCZwhh6loK6k2Qu3ObqmzBNNIMIe81MiS694mZfojIEkLLa3HDG6PQ7ZKV5yOPY0b5JyHEV
	ndCEUaN4/jnj048SHGt37UPkhxTta0rsNWUIWZ0keNYqsPimHf0kU4=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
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
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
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

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
