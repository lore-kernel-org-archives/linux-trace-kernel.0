Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981768;
	b=kG0EAu1w61w0IBwlarGNDlzqq9VosWTpab4TithbYh2szHWyyLmqi4gavW674BBhp3mP
	 +O8SW1RPgaPpw4uYzEIvx8f0qITDTrJPgVMwV0RWn9x9QrZ9LdDS5jbLf1ThPQBNuxU3L
	 Sy9cqjb6ueqNUKfyrGbEFKpZNFvMTaKMyRalw/+jvFayKC+hIqlsTY/SwpTO2mObiDrGt
	 U8cl0fQm+rVGS+SV9ooXAKymhaWEVqpkoSeg+8VEjLN/6S1hNDnswCULOHuJLUoFow17o
	 dX064kzKnTxRiz/erGpz6h1DbXuuw4anvdVGcxYo3nnb23EwuClLqDWTozyE0kiLuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
	b=h61gm2WTSKuSApfIk9D82dkjVHmXZvE+KxsYzWkMgxZiNhzlcLMS/gCcnbb500tqtxPi
	 xtrnEbO7mpwsJ2eGBwUlxhPSqdWkhVjYvuY8mW25lJDCWNiK+cpoEpyjRWOyNhgmXwkPw
	 977+hXLNmpOBaPrrX/78oofhcgT/aLzD187o9diAszxwGUHwvAyxgrlgvhDLqWw/Brlq7
	 PTNt1Ld+RPZ55Npg0rjqeCbpVi00XYh2p94ANooC/CHDzlTP1EAPyLJOoog2+3dagX9FN
	 u2Xd4yahAaFfkw+Vw+o71QNU05SuHArILOmhqRtdLg8PXswNajfWbfHEpnjecDAhGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450A5606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e09aa5264so336441f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981767; x=1797586567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=TAykcTHZbE2FcvDtHNa4HATaO9ltifO83/4wUvN3AGsBXA96DN9GIGJfL4C1z2sYr5
         MdI7kLu5cRUbPbSrPL6tcjI2IqWpHOJTZwrfqJAfFOffEdVyBs3owbqiXMvpI13UscZM
         AIdl8JtQGFhYmoe6L4/xvLqIXDKMNRrObKqHiaedBvcRS6jMDlddwOIMy0KGVkYTSIoH
         krm7zEFW9kDUpX2MUNyXyViNoTJbAWImnFbkJ9qnxsRiFCaykj76XvW4S8nSa/4+sO6h
         jfb4m4WGHrojxIKR6UxKc/c8aOzy577jov5sfgUhgK3h46k75eUrIs1zG+JWziCeUR8D
         le+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981767; x=1797586567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=DjOg1FVb63PztTn1Vnv1yfg4opEuXO09alAgpDPe2GJxMVySMDLlaO7IwiXJ4tSV1f
         pmjNkniBJYTQGCYbi8u9vJptYn0kB3uei1FyK+gGUxgE85WtIGfo1N2mri9/IFAE6+6t
         5vmPEOGoEDQ0n7sXH5WHf9taaaBfNlUTUEbn5Rxua7lEJ/49XcPq1CO/R1hxfkoB2zM3
         ZVfFmDuZLSgZ7a33FOwcekzhaoNy+KRfc94UoruA8REFrZbN6aG5E3+B5n8wCqgdDDqQ
         S4TRgOyT5IOcRWW3pn8Cxt5gZHmf15RpuavONI8aml0jzHC07oa/7JuNNouALJhr6pt/
         E4Pw==
X-Forwarded-Encrypted: i=1; AL+hErHDJj9HAQp9kW0gueNN6thzeJPe1R3Wraa0fTEU9FqU37Ukj5U9kBuExkvDpFoLBYkviZShpW1/ySbjL3KoaSxIcPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WVs1ufMCGqz5+waZ8NNHoWl9qACAJfAzcnJp/PX4zkRSDN7lz
	uKcvs2mvOxTj6wmoSYppi7LxYMfXTCUy6Ia2BkJ6kq4tNo5Tiw+NgAxQ
X-Gm-Gg: AZFdTZdC2ShH3zzKJ/sCDQpVf8J20ynBEQPDp8EiA3VUlGBWZc5AV38DyQ0Qqwx8GMv
	r0jTHotexCG7R1PXQt3U7qLmFEAWwaJTC/mjjm8UzgRVTtattBJqSapD0u7ezQqhjzB0AGyAc+b
	TCYcYCgP3X1u0OyUk6sWcenU+MGAvmx9JY3XkkRg3nc6kIi5kbzrHZAMFsZMsgHq1x/yj0QOMpq
	cIUMKX7QV/MTxanhxw/Cwx+2mNRdSGGhnlYotWOsuj48zknXl8Z1KAs2rXRrI0BEqW1ix8k+aSQ
	qtCbWABabhF4lU6o94gkugEjAxzAEJJv0/ggR1dbqVYH7P+xzEKSDpt74EKi6lIrbs5V95KZmyO
	aj6J+ocgHW/FHSZoeCRMvENC6ekSVE/4r+xmm7027H/rPSuiz3jX41EkUAkV5H+WQn2EHe2aNyY
	7NQeurEtBZp7u0BanUdJ1gP+mMaRCM/QAj+FWjs+5B/YeioxNr1jLDx9h0XHL7uL7txqiHrjWmZ
	uNum2RNtVXY3bAONUbNxAQMmpgLV4SjIjsACfVBl/npxqZrHfw627bd2PU38F9+97ja29EWlVQX
	jf+g6ifN0PnLm81vzdNBusvr5YDKof+rwVPALTPta7wRjSRPcLFGd9yeKXsQp+Omnq0=
X-Received: by 2002:a05:600c:1daa:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc27be245amr36369075e9.31.1796981766462;
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm32030355e9.9.2026.12.11.01.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Date: Fri, 11 Dec 2026 09:36:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Lawrence Lin <deduce@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261211093604.7a207671@pumpkin>
In-Reply-To: <20261210170918.983659-1-deduce@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 11:08:45 -0600
Lawrence Lin <deduce@gmail.com> wrote:

> They differ on a module whose local symbols were stripped. After
> "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> ftrace locations:
> 
> - for-next disables those 8234 records and lists them as
>   __ftrace_invalid_address___.
> - v3 zeroes them along with the weak ones, leaving 7723 records. This
>   is what the sashiko review of v3 pointed out.
> - The build-time kernel keeps all 15957 records, as the weak ones were
>   decided before the strip (kvm.ko still loses exactly its 18). But
>   with the check gone the 8234 are no longer disabled, and reading
>   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> 
> So deciding at build time is the only one of the three that tells a
> weak function from a stripped static one, but ftrace_module_enable()
> then still needs some answer for records without a symbol. If it keeps
> the check for them, it is back to what for-next costs at enable time,
> and the build step only removes the placeholders.

Just zapping the reloc type a build time doesn't work.
The full list of relocated mcount_loc addresses is needed to patch out
the calls to mcount.
For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
(both are 5 bytes) in the .ko file at build time.
But that won't work for calls that aren't in .text or for architectures
that have absolute addresses in call instructions (nios2 at least).

I wonder if some of the work could be done by the module loader?
It has access to the entire .ko file.
(I've not looked at the module loader code.)

David
