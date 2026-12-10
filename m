Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922598;
	b=zpOaLVDvvPr3cBUvzktuNUQhGTOZxpf82I/tRm7ponXzXspMeLsrFxFDsvVvGijmGL1E
	 f/ohJUe2gunHps4mE9JHfMNji4zDkhDfJDgMxDzXCHYR4f8EivFzLHEl2GnuOZnuiVfNe
	 bEMmwZX8v5hig42sp3RsuTPy6+Y4CsguZyYWNObiUD1EVU/WFfdkNMVqU+9Y6FONViCME
	 1TXcEYsb9mFKdzID/Ck3yJpXLp+RjKiqJGWByunYUyMtjPNkX24m2DbYHuuTpd9JuQ3SC
	 vYpIrrUSu8EXH7/BfzQKuwTdEvXLdUdmQP+yQRudwI7Z6N/JajklkPjoKftHl3R+iNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
	b=nl202NZpUl35FbWZfODKputJ98fSxQ0LyzchebIn8QtqtvFnQLaHYeT43Lx/w2WcMEKQ
	 XSHP7udVwvqEJpqsTuu0wagtfIWNh9H92CBYBp1Nu9ph3Kn/Yk0JY4g74Mdc6TkaSJyA8
	 wvixAszK/B0dD++nX53Kgon7xwyhE8lheOaJXV6WQ5rkgJVpALb+EQSxAy0bfTQypw0Ul
	 vmu3dPKUMy069snVgyEVICJhTUMYVYt9OOd5CvuPpe16QrDz4K/+el3UGH/RqTrEO4hVo
	 3S0bTYPQVYOA6WVe+h7V2VQS8gxAUrhHldHIW9fex46rXc50E8rQTTu8z+4OzAJOF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUxb269Z;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D753606A325
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D753606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUxb269Z
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so439649fac.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922597; x=1797527397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
        b=lUxb269ZtKIL65jh8rGtuwvwLzf2ntkWPaO1TXAj4+rNzxbYaWgZYasMMaNQC9kLAf
         Bn13na6MK48XhQR17iRt52rjjnnPXUrR2vUsxx1afT8Dz0OJtkmmVGgTzjK3PXyQWLhq
         ArW5deOwfEtlMMHl0jrq//KgREn/7RbW4d0b3nzo0rdXXglfUfcQfjdOZ4l9yDBc6bAI
         R3OCFXt9CBpJ5txPhQo9Ka8dTtFPm/668/0Od8N3P5BdWfHva2BXIwPXWUePjs8WQ6kT
         MZTM1VBtHsV14wXL4oPZDrRTe+VTIMWj5SfzTXpRsmNU0JZV6a4hBJ45tn+TB4PDSslR
         ZZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922597; x=1797527397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pLKLSO2Mzc2imA8AKUfrRgxdS+TkEcM6CJcQqdG0eM=;
        b=wiKwWrzLYO/ZY7QhhwTKBtM3LEmsUkzZfdn8tbBk+DxeNb2Mbq3IhLkbeXKn0fe+Bb
         ulYPax1V0zLHb8tk1YdA1cpVMKngl8hum4o3af+7nVme7g7pTAhpDm9gZSrbvjGcgs89
         doiunqEY6uYwsxUME9cX/bm4IbGB4/NHI7bBJT7SaesuNfIdPC8yMlbQbFO6ms1HW/aI
         lQvXj5W+5nS1e/cbueUGsWChGTUTPSBPxRLosYHabNo3XiiZBPKv4RGeW1zAVL3+sEBV
         VD6jOan0N1C/T7FAUWGyvABKuwkN/aoAheCJg01rFxY8OaAtemYtSmUMX9IzYzohkZvV
         pQeg==
X-Forwarded-Encrypted: i=1; AL+hErFWylSHuLsbrTe0b3f+k/OI/72Ks3KTDuvLwl5Zsk3/f61NyDS5mAqPLhiqpv2VB+Sqai2RdWlQpjGvOo0QR/ljBJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hOcmmD/uo3wlgIfRg3fDfR5Q2P6Qbim+xAg0Wc8IwFEFXpvrp
	592nBfUQGTHw2bo0EE2ER7x2/Bs7Bhvaj5Ic/QQ8caLnWozheeERznEh
X-Gm-Gg: AZFdTZfwk62iwSRHxFl+W0NkwtrL5V1aWPgIkz/cET5SXtVUfjTvzkIJbD6TBnvB2rE
	KQfPf+dtrS7/yeWNJhu2w4gNfNaIUvF8/3kCiMTJXhX8xq5AhCTt013jhN4w6gdkkwlEeJ32fv9
	XUBGn3GXB+7Tv4rYPUqhnMGwgupa2AL1r466K96MlPOStLeLU0UsfcU5jQroAZkTTsbvu6W1Cud
	sQAQ5rU8/3DXugH5CTmP/dfAtJP9erhDXfbCgfTCmCtdyzh3fz89v3GEExswvxZ9Wn1sRULDONQ
	qyx4kDfp2TEKKNUpmlTgtZgKDmNbr3BiCV3o69ROPh7rOQD/8baOlIU29+vknbiHhfGdTBNGyuC
	1kPzVZlq1fMMeYVz+lnKp3NxXUG88ATvZ2wDqhAEJ8p7eZbSaoi3Oc7BuTQsT59rTcuraLrvZjp
	9eOmxv+BC+iNYcuH4xZ+1kvuDmD0Dkl5J8KsOFO0qAfqeaMxhq2T8Bx/Trb+EZL9jw4zGHmPHcW
	3IDj9umSGDxSZ8cbCFkYhPFuqDm2jnYHd/dCAmASdsPJq1PbFPtTXRdljDg2UK4lI7abc6J6uWc
	Q0kfu9m1Mz4dNhVQquHwo+khNC+9wIyZUdFO849Rg/Xa7dJaIZw+G1jETstpXzF2WIKvzeNNeYM
	ZWYyzyZR4pXjf+MGcfmNQ3JO1lkiPMhDPu73CPCn8t/mK4toGVSbpV9CaV5NC2w==
X-Received: by 2002:a05:6870:511b:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-4f513cb0ccfmr5113104fac.25.1796922596609;
        Thu, 10 Dec 2026 09:09:56 -0800 (PST)
Received: from starship.unifi.local (107-216-42-6.lightspeed.austtx.sbcglobal.net. [107.216.42.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm4621568fac.8.2026.12.10.09.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:09:50 -0800 (PST)
From: Lawrence Lin <deduce@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	David Laight <david.laight.linux@gmail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules when loading them
Date: Thu, 10 Dec 2026 11:08:45 -0600
Message-ID: <20261210170918.983659-1-deduce@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207133246.566a3ae9@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com> <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com> <axbZLf14HnDcko0K@wp.pl> <20261207181941.3384cac2@pumpkin> <20261207133246.566a3ae9@gandalf.local.home>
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

On Mon, 7 Dec 2026 13:32:46 -0500, Steven Rostedt wrote:
> Now, I forgot what's the issues to doing sorttable and removing weak
> functions to module code at build time. That would remove the need for this
> patch set.

Petr suggested the same on the v2 thread [1], so I prototyped it to have
numbers next to v3 before sending anything else.

The prototype is a small host tool that Makefile.modfinal runs on each
.ko right after "ld -r". For every relocation of __mcount_loc it checks
whether the target lies inside a function symbol of the same section,
which is the rule sorttable applies to vmlinux, and if not it turns the
relocation into R_X86_64_NONE, so the entry is still zero after the
module is loaded and ftrace_process_locs() skips it. On the kernel side
it only removes the per-record check from ftrace_module_enable(), that
is, the deletions of patch 2/2 without its additions. It is a separate
tool rather than a sorttable mode only to keep the experiment small, it
handles x86_64 only, and it was written with an AI assistant; it is not
meant for merging as it is.

Three kernels on ftrace/for-next (976c208caaf2) with the same config,
under virtme-ng on a Ryzen 7 8745HS. Time spent in ftrace_module_init()
plus ftrace_module_enable(), taken with ktime_get_ns() around the two
calls in kernel/module/main.c, median of 10 loads of each module:

                 for-next        v3    build time
  amdgpu          16.3 ms    8.1 ms       5.7 ms
  xfs              6.1 ms    2.3 ms       1.5 ms
  i915             5.6 ms    2.9 ms       2.1 ms
  xe               5.1 ms    2.5 ms       1.7 ms
  nouveau          3.9 ms    1.9 ms       1.4 ms
  btrfs            2.1 ms    0.9 ms       0.6 ms
  radeon           1.8 ms    0.8 ms       0.6 ms
  kvm              1.8 ms    0.7 ms       0.4 ms
  mac80211         1.5 ms    0.6 ms       0.4 ms
  total           44.4 ms   20.8 ms      14.4 ms

For amdgpu that splits into:

                 for-next        v3    build time
  module_init      5.7 ms    8.1 ms       5.7 ms
  module_enable   10.6 ms   0.07 ms      0.05 ms

So both get rid of what the enable-time check costs, and doing it at
build time also saves what v3 spends on zeroing at load, 2.4 ms for
amdgpu. The tool takes 4.4 ms on amdgpu.ko, whose "ld -r" takes 1.3 s,
and 39 ms for all 52 modules of this config.

With the modules as built, available_filter_functions is the same for
v3 and the build-time kernel, apart from the function v3 itself adds:
the 18 placeholders of kvm are gone and nothing else changes.

They differ on a module whose local symbols were stripped. After
"strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
ftrace locations:

- for-next disables those 8234 records and lists them as
  __ftrace_invalid_address___.
- v3 zeroes them along with the weak ones, leaving 7723 records. This
  is what the sashiko review of v3 pointed out.
- The build-time kernel keeps all 15957 records, as the weak ones were
  decided before the strip (kvm.ko still loses exactly its 18). But
  with the check gone the 8234 are no longer disabled, and reading
  available_filter_functions hits the WARN_ON_ONCE() in t_show().

So deciding at build time is the only one of the three that tells a
weak function from a stripped static one, but ftrace_module_enable()
then still needs some answer for records without a symbol. If it keeps
the check for them, it is back to what for-next costs at enable time,
and the build step only removes the placeholders.

Before I write a v4, which would you prefer?

1. Build time: I would redo the prototype as part of sorttable, for
   the architectures that zero weak functions in vmlinux today. Should
   ftrace_module_enable() then keep its check for symbol-less records,
   or is there a cheaper way you would accept to keep them disabled?

2. Load time: v3 with the review comments addressed, including not
   zeroing locations in modules that were stripped.

[1] https://lore.kernel.org/all/48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com/

Thanks,
Lawrence
