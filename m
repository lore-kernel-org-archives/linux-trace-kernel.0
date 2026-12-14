Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259011;
	b=uwQ21v7sJ1L9+I4cJsg6WDerSkEPFVSk1OcBhNziTD+Xpv55aqPdzvhW/uCoOY4J97DU
	 tD7pBO+gm9n7Zw8k5Rc5NASDOCxKlSUcNEAYRhipv1HNzInaG1R0f0AtkjDIsh6gwRWWT
	 JT/mcWQMJrmOdP0i/T1jXho1cqkQ+vYQDBzkvozMOQiadIiVGU0SSBCYTBwHjhfRgiIft
	 LdhyORraDGZTmBe8gPdAl4pRp9e+HCCHLGdlj3C4i8IwnzDv1dKds3xxQB7D8y6SC2kne
	 BvCylQXSzOcDUDSKMKgCgoMPmdE8KYmD5p6Hdimo95jitVrEpP+CmZpj53rtNnQHkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259011;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
	b=HVzcEMxu6MPymL5pDWoQJWlNOFvQCZsXkD1x8LMAdQXVi1FTEKjMfTFlT7CFkJ07pF0m
	 IaDex1dg095o+Z5GYHKoZvsm8M9QRDuABDZMVAf9FPUOcgXOKNadeWb9mX6SaRnVYit5t
	 IETZ0s2tcUijfsrknrEXy/sJ9h8g2mOGWiPxhA/WJrgCieCbxDr1GL/7CAg4Q8eWUv/vP
	 OXQ7GjAY+VmobaXPpuQvQmyjJTxO9KoNv5Umzb6bbfn3T1jkpgMf3sRxr6jKVAugjCw7O
	 TnHXJMDmAaf/W911Uh22ZTi8NgXxp1M4GOmwwIEh5anpWO8N2jRCnDUYoErfscfo51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z25IJe6y;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DF0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z25IJe6y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797259009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
	b=Z25IJe6yXXRw8NuNVwpR9yJy06TBYLSSIRETWvcfkqtu9DFeH9dCsor8dJnr8YHxUnKl4N
	DoEy2XpMihwybjLQYCtxvNcXED2LQCt2vndWw/jgsTHrMDz6EPIo1pJg8q+ACalcj1043R
	wPJkheLxu0nbxP16b4HsBM7aIRfgQtU=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-30gsKljiNNyDPYz4XdWNVw-1; Mon, 14 Dec 2026 14:36:46 +0000
X-MC-Unique: 30gsKljiNNyDPYz4XdWNVw-1
X-Mimecast-MFC-AGG-ID: 30gsKljiNNyDPYz4XdWNVw_1797259006
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso3885619b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:36:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259005; x=1797863805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
        b=SICmFMt3mvqdM3xj1ndcyjmr7xevNCKQq9pYyvNIxux36MXpKKEdwtQsWPcQwfenrn
         vlR4jcAgQJ0BZVXaryj9fBLXn+rAQfQkELBLFZaa3GPo1OmPOs7gUqeyVAVyjaoBSV9N
         PZMXpJwBtabuNuJrsvLaRIINLTc6g9T/7+SgM8vmiN8x5MeLJ2BqqBKEPT3Xm8M0WhJO
         Au1O2EaUk9O7yAbPnvgmJOLtpf0JUrpkTbo9nZM2FttSJAslFbGIzznR5NZEfQgk9yL/
         +MEjfwao27F8NdAYwWQZYTskxCHs6NZ+y6RQGd5LO7StXda3VjP/2tvcIFrc7G4l3zf4
         r4zg==
X-Forwarded-Encrypted: i=1; AL+hErEyx1cnf3CgY0PHllq4YnmSJSulF82fKIOOKOtz870YE7E5AGzEOWFg2W2wIEx5HlmWAz6dnBuirxQPN2WxIuBTgSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcUCb7RSpJMQks3ViCb4gZY1Z4H+235oP0b9/TusawIsRZAbTs
	YXWZERjog5l5JsENJcxGoOOHtrUTYtOh6798if3qh4EwTrbS5MQBmr3yLaeGSY1mC4QLFhNEyCR
	Xvs+e5wfWBOF//+YrOsph5AJVUTHRsxwtif4WaHagdaNEKCoG5XkoB6IxAPPWbOCS8RFj5DNprO
	1dcdTUJvBuCn7bkvTC7hYFwF8khaUXoJ6MmtOgmNIIIJt4+SSC
X-Gm-Gg: AZFdTZc5WiRWd1n0mBeBFbLCVLrsjGCpFtm6ktOx0wXQTp6x1KXlTm/4y+FlvNABnkp
	4Sb22zuyyzIfeNimTIx5r4ZFrFl+Jf0152RR2Io8HpRH75gAwlbOI5mdDoodZ3cJjUDoaFaJHY2
	kRcjlgxozWrN56yoF3xMX3rkGOT1ycQosJu1Jaz5d5sQWROBuAnP2qWH2qFwDfUm9TEXoAhDqbu
	QVHG6pc4VnUlX/fa3eFN7s7qA==
X-Received: by 2002:a05:6a00:1d98:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e9e9cf8257mr4259189b3a.38.1797259005416;
        Mon, 14 Dec 2026 06:36:45 -0800 (PST)
X-Received: by 2002:a05:6a00:1d98:b0:89a:19ae:10e9 with SMTP id
 d2e1a72fcca58-8e9e9cf8257mr4259173b3a.38.1797259004950; Mon, 14 Dec 2026
 06:36:44 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211125813.1140637-1-tglozar@redhat.com> <20261211102346.6101d5ae@gandalf.local.home>
In-Reply-To: <20261211102346.6101d5ae@gandalf.local.home>
From: Tomas Glozar <tglozar@redhat.com>
Date: Mon, 14 Dec 2026 15:36:33 +0100
X-Gm-Features: Aa3M54r62rMO3PcfpUguwVnycX2_B_D9VwKOF20Q5ce6ZhWFNKBg7bh21Ghdhzg
Message-ID: <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
Subject: Re: [GIT PULL] RTLA changes for 7.5
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: y6O-66FELyMBw8O_D2gzLFIEFDJFT0q6rJ639F_QaTk_1797259006
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve,

On Fri, Dec 11, 2026 at 4:24=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Fri, 11 Dec 2026 13:58:13 +0100
> Tomas Glozar <tglozar@redhat.com> wrote:
>
> > Steven,
> >
> > The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507c=
e364:
> >
> >   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> >
> > are available in the Git repository at:
> >
> >   https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git tag=
s/rtla-v7.5
> >
> > for you to fetch changes up to a3b0ecd75b4be7f21b68b1f87a8a856a361b701c=
:
> >
> >   rtla/tests: Test reset of osnoise stop tracing options (2026-12-10 16=
:27:43 +0100)
>
> Hi Tomas,
>
> Slightly off topic from this pull request, but I tried running the tests =
on
> my debian test machine and got this:
>
>  ~# make test
>

Note that the Makefile target is named "unit-tests" as written in the
readme [1].

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/tools/tracing/rtla/README.txt#n67

> Auto-detecting system features:
> ...                           libtraceevent: [ on  ]
> ...                              libtracefs: [ on  ]
> ...                             libcpupower: [ on  ]
> ...                                libcheck: [ OFF ]
> ...                                  libbpf: [ on  ]
> ...                         clang-bpf-co-re: [ on  ]
> ...                       bpftool-skeletons: [ on  ]
>
> libcheck is missing, building without unit tests support.
> Please install check-devel/check
> make: *** No rule to make target 'test'.  Stop.
>
>  ~# apt-get install check
> Reading package lists... Done
> Building dependency tree... Done
> Reading state information... Done
> check is already the newest version (0.15.2-3+b1).
> 0 upgraded, 0 newly installed, 0 to remove and 1215 not upgraded.
>
>
> I have check installed but it looks like it's not finding it. Did I do so=
mething wrong?
>

The feature test [2] needs "check.h" in the include path and to link
correctly against libcheck.so. You can check where it fails like this:

root@417a4004a6ce:/linux-7.4-rc6/tools/tracing/rtla# cat
feature/test-libcheck.make.output

In a Ubuntu 26.04 container, I get the following:

/usr/bin/x86_64-linux-gnu-ld.bfd:
/usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check=
.o):
in function `tcase_create':
(.text+0x1c6): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1d9): undefined reference to `fl=
oor'
/usr/bin/x86_64-linux-gnu-ld.bfd:
/usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check=
.o):
in function `tcase_set_timeout':
(.text+0x6ba): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x6cd): undefined reference to `fl=
oor'
collect2: error: ld returned 1 exit status

libm seems to be missing during linking, somehow, on Ubuntu only; on
Fedora, this is not an issue for some reason, for example, the rtla-ci
script builds unit tests without issue on both Fedora and CentOS
Stream containers [3].

[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/tools/build/feature/test-libcheck.c
[3] https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/rtla-ci.git/tre=
e/run.sh

> -- Steve
>

Tomas
