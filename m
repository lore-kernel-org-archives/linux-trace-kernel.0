Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135346;
	b=ENzsp6CAZGWbUAjQVlFc9/QjPY9lXsltNArb70ZLXpfgyG6w+hrtpITRamAzOaVfgcW6
	 789Q10/zZLGetS6e3d+O9s1LaTdXridEk+ZcMNfqkL8JiqcrqNBofgzyb2s/JNnjoOfjD
	 29cXI+I1xQn0z25k6XJd6bbQbcqzuch05nd/og04PudoxnZejB/QxROQnm08rNDHuZ0mN
	 o6h9+BsQESRMKxqoRBQGIya2IVQjVtv0NT33bvvO6/gBG0ZpIrlDX8/uT+6klBpNBBrvC
	 Rka5hhfhVz18j9PTplPviF7wwzaxedaqYDHFffI4Wk1TqisKGh/vokmCsjyt1hYno/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135346;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=pqp1SCsMctz2QG29gQDyCyXJfd9GGvWc4mh7279IZ2c=;
	b=cNOKprOUCjwy/viAq+9VMvtFZgZLt+I9P+vEHUJ4q+dOTHhEr+0/LgdDDoQZAAccbtH2
	 xUTecHLryneceCFiKrIO1xf8BrxclbLhzzGDa/3mMDqy37l3wNtlS1dufWqh3u41kExnb
	 dpV/94RwoMlmMeOFBlPw/1mTAGEolW6SHBQsro4LcsmzJSVjMf8SFJ/hqFsOhoYKSV1eT
	 QknIFhd3BosPZXMcBA7D0MXZHEsuJ+JW29xhhCEn4CUPHR2WTW7Kcizcq2vO5K5gE/Vel
	 PjMW9IRROr8tdE+TdmrZPK6u/N1szIXV9Tvlq6B/EpBX2vER/L3Q5A0h1seQvXmMGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=SvvU0dD8;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66C3606A32C;
	Tue,  1 Dec 2026 14:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=SvvU0dD8
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9C404C0ECB;
	Tue,  1 Dec 2026 14:29:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 6469B17;
	Tue,  1 Dec 2026 14:29:01 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:29:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Temitope Obabi <obabitemitope765@gmail.com>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, dhowells@redhat.com,
 brauner@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH] cachefiles: Remove unused cachefiles_prep_read
 tracepoint
Message-ID: <20261201092900.1a9b3707@gandalf.local.home>
In-Reply-To: <CALUk5xaJbyEup2WU00NhK+JNLUOUaDCrymdo_z_75QFha+vNeQ@mail.gmail.com>
References: <20261116154852.7765-1-obabitemitope765@gmail.com>
	<20261130160839.7a07359f@gandalf.local.home>
	<CALUk5xaJbyEup2WU00NhK+JNLUOUaDCrymdo_z_75QFha+vNeQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Stat-Signature: drb8zg43tczf4en8z4rmicuo8mdxfntz
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 6469B17
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+2m/3xum6PDOTz+MITt+MT8mNcb4n+/E8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=pqp1SCsMctz2QG29gQDyCyXJfd9GGvWc4mh7279IZ2c=; b=SvvU0dD8/YnCQDRPk5IgmTs5+LRaKf6fv/A+ImZyrbGbKVSYMedNJh/cTGdflBLOD7LDS5EVlHNubxHWjiiSrWtvZF7zO01jpkG9Ru2kFVaEi7CdRz7U0BeipIY4hx6tRg2wWYhUT5I1bAOV04hXqfas/D4MCRpxSJmVbHKC5zA=
X-HE-Tag: 1796135341-7179
X-HE-Meta: U2FsdGVkX18CIj40hvagbJApxtAspkTS1IDrp5FbUsZHJE15CsDO2i4Raya9n0Pe6W/xwAP9dX48Tnp+W0xszJSpglQKbRXbd7PR/2jNbQ1sbwPJi+ZnrwTw6j09fbOZG6zCsmOXu1X9kYRg+3ROA1KKrJrQRkdTF6F4BKA/KEPxpyDgXsnxFNRasDxOEivFaOdq75GogmPjK4ZMpeU9Yi5XdGkiqXZ6MOrJP3AkKAi+BolnGoUcdb7EvrkS7mMvY2oZNQEodBwu8PB6wnf5ttoQgxSgN8hANF/dyXR9rLF6feysgi2wyZKHbEKTp9fbVuCO9Iw8rtnC6hW8XwEkb5ejpyKPOndezL/LJzJWz1DRMxJyRVplTH/Kyp9Esc8H12wuQtbkAFx/JsLc+wPl7A==

On Mon, 30 Nov 2026 23:55:00 +0200
Temitope Obabi <obabitemitope765@gmail.com> wrote:

> Yes. Commit c990057233d1 removed the call to
> trace_cachefiles_prep_read() from the read path, and git grep shows
> nothing else calls it now. That is why I used that commit in the Fixes
> tag.

For future work, please add that in the change log and do not use the Fixes
tags for assumptions about why things are changed.

>=20
>=20
> On Mon, Nov 30, 2026 at 11:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.=
org> wrote:
> >
> > On Mon, 16 Nov 2026 17:48:52 +0200
> > Temitope obabi <obabitemitope765@gmail.com> wrote:
> > =20
> > > Nothing calls trace_cachefiles_prep_read(), so the tracepoint is
> > > unused. Remove it, along with the cachefiles_prepare_read_trace enum
> > > and its name table, and the entry in the BPF raw tracepoint null-args
> > > table, which exist only for this tracepoint.


That is, the above should have mentioned something like:

     Commit c990057233d1 ("cachefiles: Don't rely on backing fs storage map
     for most use cases") removed all callers to these tracepoints but did
     not remove the tracepoints themselves.

Yes, the fixes tag can be redundant, but that tag is more for knowing what
to backport and not to be part of the human readable portion of the commit
message. That is the text before the tags. Humans (reviewers) are not
required to read the tags except to make sure that the appropriate ones are
there.

-- Steve


> > >
> > > Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage ma=
p for most use cases") =20
> >
