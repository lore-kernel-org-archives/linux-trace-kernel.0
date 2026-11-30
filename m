Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052319;
	b=3ZjSwhxLi8msFH6Kf7zrDxhLov0zuzEirMyOh8ZxgTFztcRxvZ0OnB1NBdLy+uko8HjQ
	 bfwjYGh34AVawyhPhGDTLRUYK/GVQSyE6Nhk4LlzPt5RQdQVGsuyzyKuhOsm4UaxFak0E
	 z3ZPCpc6Ve5JH88Oi3nRtzE9l8yf+Ful5xfNrdQ2Av2HKvepNZj21Pxvf24XGDwBRVXL8
	 d3NuML5E7Le3Oua8t7ltLEzKbebLn5lF+5YV387pteLxjmnzcYRkXXLjshFKly+dZqSyA
	 inDJvsTTTBE0WT1wEXRAyI1e5BWrPSXzJBz1OpU1CBucMmnIvb3fTxIY7kjSQs15EQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
	b=zJ0HfPAZ7Oe0juF/GNZp1+Bh/vWbQjkloNi35PLObiJaymOq3jAS5qE05Wn8wZyjQTYZ
	 0z0MFrJaY+Xb3bKs9hhVSTTTlxNBoaWQtjPLz43Apn0lLL2+rGrGrx9EtPb2MndwBJmjb
	 en7alA2mHr00SiIYM4aNRgJnQXWjCFjIOt6lIQEnlBAPAXkUmVNPpxRZ8/jC06OayPCkf
	 7Ha7ksodmeiUbVOHUl9GtTthVbKEPvU36kRB8ZJqSa9VsLIT/vXdrEP2oopgAsr52EWuG
	 TmjEP+2YQ1C5JaUBOToA6gQ0ApWnJnTpuuMVfNrZiwiB/itW+/qpNPHCkQSG6g+tnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJ1xDjmA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0B1606A325
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJ1xDjmA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6245580f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052318; x=1796657118; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
        b=nJ1xDjmAu3CqNpdHC6Gr03dzOuWqDqYq8r1Zl+1PKx0W1p0S6JLrIUXAJHEJWU0hRF
         Q0hwcTHqgjW4PdQLa7421J97cPNXvfKLSqu3vpsfMn0ov3sgvhEtdV9HgSpm9vNm/xEZ
         GRzfbxjPpxBBhCbk7jKAUN7jY++qnJ5/ejKaBOtXCAjVBJ//aT2+edSaiLyxnguODRGA
         5CeJa3KqsopDrwpxVtk7NwzpJCofplB7S0U4Y/3mzSr5Cs1YiToOi4FgXkdDZDhpeQ1W
         K3yB8fjmUB5a9m3RWsK3TmIKXQ7AetXQ5qptx72rF4LCspNTL28MpNMWBPjYimFwmAm/
         dpeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052318; x=1796657118;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
        b=TTa9pmJuGDKlQx4DG6gSJQiMcFJ5gC7yIItb+W52O5ntI/ZoX1XhvVeh0KsRuuvsHr
         GL25oWJT5q1dSBqbQKs46tZpMN9zr4ifmTcgl1Gh+4esgQbNaYrxGgLsPsDzQ2zWo1ND
         jPln4OUJTAUGAtCIYU5qcRRwEbyobNWEAEjjVncI4eP9wNxj7o7b7ImcxLEgQgo7F5XA
         W1X7q5wviQG7viy9GP7Em0ykmlF2F4B8t9r1Wdvajf7TXzbfObLboKTnEGYRpirwKIbO
         oJHsj0dhpfKYgVPtq55km8Ww2D5ZyQ9mm25o0M8LnJqjraljvS3qqveFTBWWXAGAAFHh
         zPRA==
X-Forwarded-Encrypted: i=1; AL+hErF+SwZKnWluZKxarRU32bcMXmsitDuhL8GolWGYrCX0InvE87qiVHxua+ObQ5pK1Sodrjd7xgIIQholuYvT1F5t2TE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dpkdpyyKxgwgPEz3x/p04mCVfRQ4kK1hEXPR3MacPi7UxwUNV
	QsXiA0oWXjr1QeXYPoE+icwSWL/Q4Pv99zdu5HSDMq9tSXmNZnrDhbW1GjtqTnmM4Q==
X-Gm-Gg: AZFdTZdFTzM3Gcab0ISvkeONesqhApiZC1kE7bwlurShMtOfvy8IKAbKszCAbamV+/j
	Kv7wj3IaylbKIxcax3uJMpf5elkSaAG5HSv2R4kSyGNFow/+gwNtH64FNDNsu8QI3DHNs7CmCM/
	Eyw6yP33LuqhX5PGJEyRlbzQrXhy2AVoCJQxEaxsaWtqafqqRX7Vtqk4dm/cHvRhvecsbN1W/r8
	yYBrqjxC+rXKsVf8+AW7mVjCCq1haMnGmibqeCQizCbki6QnmYyKKm7XSU/meDQrQq2PQOvfLVN
	VilirDdhAcrS1FCBIjSw0jKWvhLrAOQworNHihhxeyIuWwBm6iWCUZ58twTtiLkuV/XLLTeyTqk
	mePmp/D7TzCJFlWuSDsrsCQv2GunAwTRkHAjtH3vAdPOIn9xSThj3pMtOP9KgNOE4n6KGxbYPsp
	m1am6PQAnFKSgNyD1RHrxQafMoXFU/caz1MK0VAamhiPazhPnQuILzyYWBL0G8s/8/w4ClwP1Bj
	CboIUlu4WhFJwt+RkN5znlGgHaN9Z5prfneKnEbd2yBaBOGOl3AKjBc2z0LHMNvobuSWl9BDtXU
	LSkXzGpIcgnRSb04tT3u7ROHevDMVJLiV7kBB+OocowSPE8LdzAwFXYvqUH3WZQHVWRnV1Mf3aq
	JLAy+B3UO9Usalz9oEVO6kg==
X-Received: by 2002:a05:6000:47d4:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4abb4b849fbmr46450385f8f.40.1796052317135;
        Mon, 30 Nov 2026 07:25:17 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm62328777f8f.22.2026.11.30.07.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:16 -0800 (PST)
Date: Mon, 30 Nov 2026 15:25:12 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
	mathieu.desnoyers@efficios.com, kernel-team@android.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 00/21] tracing/remotes: Add printk, dump_on_panic and
 boot parameters
Message-ID: <aw2VWByW1hJel7MC@google.com>
References: <20261124152845.2233401-1-vdonnefort@google.com>
 <20261125160106.01c468e2@gandalf.local.home>
 <awiSEPZdfQog3o-k@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awiSEPZdfQog3o-k@google.com>

On Thu, Nov 26, 2026 at 08:09:52PM +0000, Vincent Donnefort wrote:
> On Wed, Nov 25, 2026 at 04:01:06PM -0500, Steven Rostedt wrote:
> > On Tue, 24 Nov 2026 15:28:24 +0000
> > Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > > Vincent Donnefort (21):
> > >   tracing/remotes: Gate tracefs files opening on trace remote
> > >     registration
> > >   tracing/remotes: Release tracefs,eventfs on registration failure
> > >   tracing/remotes: Use kstrtobool for boolean tracefs files
> > >   tracing/remotes: Initialise pos in trace_start()
> > >   tracing/remotes: Annotate remote shared fields with
> > >     READ_ONCE/WRITE_ONCE
> > >   tracing/remotes: Use a single per-remote polling work
> > >   tracing/simple_ring_buffer: Add support for compressed length
> > >   tracing/remotes: Add dmesg tracefs file
> > >   tracing/remotes: selftests: Add a test for the dmesg tracefs file
> > >   tracing/remotes: selftests: Prefix hypervisor folder
> > 
> > 
> > >   ring-buffer: Use irqsave for the reader lock in
> > >     ring_buffer_poll_remote
> > >   ring-buffer: Avoid reader_lock deadlock during panic
> > >   ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
> > >   ring-buffer: Add kerneldoc for ring_buffer_poll_remote
> > 
> > Do the ring-buffer specific changes need to be part of this remote patch series?
> > 
> > They probably should be separate.
> > 
> > -- Steve
> 
> I could separate
> 
>    ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
>    ring-buffer: Avoid reader_lock deadlock during panic
>    ring-buffer: Add kerneldoc for ring_buffer_poll_remote
> 
> They are into this series because those issues came out while working on this
> series and I thought they weren't important enough to be on their own, but I can
> surely send them separately.
> 
>    ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
> 
> This one however is only useful with that series.
> 
> -- 
> Vincent

I have sent the fixes separately [1]

[1] lore.kernel.org/all/20261130152335.2304881-1-vdonnefort@google.com/

-- 
Vincent

> 
> > 
> > 
> > >   tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
> > >   tracing/remotes: Add dump_on_panic tracefs file
> > >   tracing/remotes: selftests: Add a test for the dump_on_panic tracefs
> > >     file
> > >   tracing/remotes: Add poll_ms tracefs file
> > >   tracing/remotes: Add trace_remote cmdline options
> > >   Documentation: tracing/remotes: Add detailed tracefs layout
> > >   Documentation/kernel-parameters: Add trace_remote
> > 
