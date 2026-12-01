Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164074;
	b=stUFDU7TWeRMdaIN8mJKo5sacbHymmf02Dr4yz/makcTkn+buI3vIUVcngTYE/K3rHtC
	 K4l9GICqYWS/yCzYdoSlhw51659mDG4oYYKzLEaqy4ztNex+wb1U5AjYidJPWo1TDUDxa
	 3yrQNwi+rGkTsWksWi0Mucf6oWLefNfdYSuumWpcL7d71pgk9VOeAqlQSYRhLwcJGkEdL
	 mFDIYmMn1BsNzXFG+b7gKIf+ffUZhnToiwuKJcc/bMe4aeb/DufCqoBiXRlPnoLE2BlHz
	 TlNWRy18TR3k38SnvyRvaguJDMlEnP9rt5GjlW1aikDd7vPAP4u9cZAXh04ZVHzJaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	b=VrDI11/9ilhgYfq/RGIUM7Oibp/F5F+ltqW75XxMA2wASjOgPHefEKJnX0sJxC3yTrNR
	 gsDdZSQX9KXlVPl/Qv7JTmwqKboj8YTEP5OqKjUTeRrTQpqd0z8kAr3SRsZ9HwFLi74Yy
	 gZV3OobZCaNvzpzRdc6vo/0uRUP/DLACZqhJdu8TmtThSk8C8Ni4+D7FQrGeEp+aU4HUN
	 cW54pA1RHTEbT9z1B1vW1ABPlqXWzYvQoDQAH/fq8imD5yz3ZD1+9V9qMAs/bpRMZwmlb
	 oAzU5ltNqVAMgn2GdSv6d4nC3VAJT5YTzsZVYXh73XyrkPgrSfrQvZ5sOLQg3OXtH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5775606A32A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5775606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so10720932f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=W7ateiUw/FUsAdT4l8ZZDCo6yXOsUnbWw9sScsflcQXdy1sXI0letnYUT7YeUybec1
         Qis0kb6FLlE/+GAWEycv0ioDDrXdFY0UpG3LElk6bwC7910ksLvreHaubkJ/4WGte4Td
         Odj197C/Hpt3p0bbl1hkHwmizw53c9YAhaWlBfexxrbc+mCN0TimiVQC6XYxNW6c3T3m
         KFpRUSOmZPrGnMDl2hieKFxPRMsYIoDxSB3xRqAF+afmdAoyDx6aw1XYCWsra//o+154
         Oy0x559mw4xf/2Ywll3B6MnRmdW274rFzZN4jTfEZOiQyQngkcRbTRB3yD7NGRgjcaUq
         8Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=HOM2BCM5fWehI0/WyarkC56bMbJh4FwE8FhMpJ+sN9+7UvN2JQJVrvNQCRf8k0dMl3
         lyNLyVmrhandH0G4aP8LKRYfJ4r4wj4aM0XRLfeSs/iICkFxXx2kUmDVVyWzIskbkcmL
         +GdwuZPV80j5iiWEMIUYjAhZ0FT2Qzg6YKWXYx0hvdDzl2ht9iw0HLNfpZZllMnWWm+x
         vjDiBc5YgN+ME0fZocAQYqbqbPWeDCJlHTWVMnRoGOnub3H8uF3WjbaAZfS3nrktzV2w
         pogzrWxu6ifRmhRrUnE4nIkDdqV2deoyTnmNBJnDGJA7WIDMwKSQh7JNM39Uxntbbliq
         zTZQ==
X-Forwarded-Encrypted: i=1; AL+hErGWLVGg72JVG3jRHD7w1vxfZkU4U7cqOTlU68Xgdr1SYcTY3gDixUysMvFslQK7qXdgW4BgQsTT3g/pneA4Aau7wFQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Su1qscFpfWqKIkUNyWz1kaLoYTApgLWUVrTvpS1SlXGa5MWAo
	ljBxwOAku6MwNZhoADY8jJSoOb47osfF1VJnbxeZyWVHa+XiakK9YMaK
X-Gm-Gg: AZFdTZe//melqN0WeElENomyk00GaSfhXhdwlSzM0J8+4r6Qdz6RxzcPz5zzpai26LW
	ppxYo2MKa0jiJb5mygSm8NH65+RLnOqHI0mEfWkshHIl3ZS33mXMDPtqy85RjBkM7VLOXZTyDKT
	ipZrALFBSwENlU20qiAUJmxNkbUkP8HU29CXSUpTQyHEVP+MXcG2FaTvg/m4qhZQjJfqHTggMBw
	5oBLj/FGFf8E2jol967fT/nwkOvOUx8d9kdVQVbN0VhXLVwhwZOCfudNbdN/CRVf97AxLxoQJ+l
	FFywhqZAsqBUYDHm45n/JVni294ZXQoyun5oASV5zZpKoLuSPHzUMqGl5RJT31hAcP/e5qtyR8G
	9sxv3Xz3JEhIiJODRU7DPN5uS5FApH0m7Br78Z5H9Ms5VM+SLw/ZO8stg6g7xJqQKWYzRp5oLN2
	ht/3IxwPI9P53gpFqVQXwJ6d8lPbJUOPsqUtxl6o8jUDS1hsNgQlC6X0W7KlZmBodGKFPyXqdBK
	PjIEloz4Wjni34DAvlqTHkKQ18UTrJiC2YGkFjjyDjHoca2QgT56HnSpQG9Jt8bkrxFq7KtCkJl
	xs0WXzM5Q6E2CqDkEA8iTzqzdnev2ngpw9xQaoR87Uk/vKlGsby/WoWEpDUyFw2j
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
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

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe

