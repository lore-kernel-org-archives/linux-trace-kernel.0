Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097296;
	b=JK+fh1PWspPy2jZz1Ak6NCiXogihRB69b55dnFBXcCHEfIm+0G8QWUn8M5gPjlCHkCpS
	 /G3GngLiGTmqt3oIJWJO87w2rKdnIuuzmiF5T3mouCwtT5VXoe4Qhd8TAbQvajmB3KA2g
	 D4z5+2M4D1RRDwrIrelZSMe4ByucgRIpW0GelEmU4/ws6y/SEQuRVTVkz5MWFvLVwnmLG
	 jQDVYagjZeKCdGWEOhUW9F+yas/k8WoYWlQSFPkkx+MbAaJBOEHCN5wF3KnRjdDGu4XS9
	 DvtgM7AbQSbCtAxTuVkYyCFmmjoKrGMzB8mAZ/7G1CGqlmhCh0pRux0Y0v4xefQYD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
	b=vCZzqmGIcYWiLyT8FDh07nuRn1dV1IlLZegsVehVey/90EEWHJ7OHBXj+YAqnm87XD1w
	 eNDXjL3yk2VF77F5rNxUl21TCSqMV3yyJqeucfv7oCpHfpCkpmaGqar5jEI8xqrK0w6u5
	 Re4yvDty0CHjEqblh6LPFDK+nZgvQS/LR9h9W75MO6W+7jtSLbj58RDdvz/REdn9MRRa1
	 iPYXELe8LRIlWXPlc44skBOmHLv524Yh8DGCO1a8oKHSAYgOLNx87jwHQLPsqUBpXOlz3
	 rUheTAIi75CNv2mgI1uxzMoN6GbANYrpNLEw3AWT4XQr+qZREoFNELgWPu8BsW+jR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97D6606A320
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1860469a12.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097295; x=1796702095; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=vwYCY2ZviTkfC8rG2GARMGaYmqOCDVLQ6cK6PSkHPyAld+VGT3t0fQuMf97RTCQU6V
         BxXP7OmEQvddUqPKmwYS9S3p4/1Vp+ZhT0M21L1cjG1SCrSawpTFub+p2wtETy+H0DE6
         LILaBcyR44p/mGkTtxMp4v6ZS0UGVuMGaKq1eKrjr8s5M7cqX4XDKFQyFdgRkG9yOQsV
         lTeFWLHm88VEZEWcCPY8x2nV3kKsltdwdLFVvAj5ppxWrp1RSa7mw9xvnBH4uSRpAs5z
         kFnaBhk8qw/mPqvxKmN9CCohkMVZmSN365ksTxkKIrQQinAizjQyvQOVFFJtYMuB+1Yi
         UbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097295; x=1796702095;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=QxSSxFV2L1PRFbYtPIn9uhWtBmD0tBSgqqWxjOcaqCDqcTdcLTnhmlUdOOIwdzJwof
         qp55yt2huFbI5MiV6Al644VVgOBeInsgw9IdgB5Br8o5WR/45td6SMt+yBKzOnAJcSFR
         /FtOwCH4ux5JbLUNJ0/GA3J24qQLp0F44p9sPikA9Yak0nWc6l2hqJ0KFMT85W+xEsll
         4ul3dJGZfZwgwnJQ1SCETKaTF6pxS0FtTvWrSvF1af9VY8emHAAAzSPHVm+YUyWQdCir
         FdDs1Rnr4s4No5IQZSxXxKXt/Zw5L4dXltzjypOAmxhhxiTxKqofe6L5H6srNmQs0V8u
         6iPw==
X-Forwarded-Encrypted: i=1; AL+hErHIptoR6y/Fw4Zw5KBJk2D8TN6ohvcq89GfA/m0+r0PobwyQ7fUpu3CVS7JhjuK/1FH38Mb/UV/Zg4exC/47rC9OHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kqffy+x+x/d9wpJGuLKUq5L4Bw8y52gv8dX3CLSADM4XMBR0J
	l0SmOVZA0TL+OYtLEkZ1TZhIEjy8LmT3zJTpv/nUedbElXz/DZ0QFSFA
X-Gm-Gg: AZFdTZdxWg6CHw+xZC8lI3BUPCd0e1zh12du7eVS0gd89gwqRPgtBBRuOe+GCYLY/ZC
	8Yu7s+ISSmtR0wbkSfTr1Z3jt7tEbeaNfkWNoeIHcxRrQIU9bIDT88O78wYCeLZ2kLum4SXnpT6
	DspuU1+fGrzeXKINRim6gvGxTLFHvv7FM+OdsDJIROjWVeWoR/CoAsjC5xmdHwc/THwKQKBgSTF
	g3g+LrYNmIiGiz6tC0qNWLEFYCY6yBzZUaAl4goQYjqLVzCkYnIqKwGa0L46UwryR6n1gbnl+a8
	UZKgs2ek6+jsuU7wQR+jSPd9PN4LiA+79RKmHrXjwpIZcCYkeRqKpWe53yvKYuRN2vm7GDx/xKb
	FFRZjIO6cYfbpiP8pr6CjHBe0HNVKZMkL1IPCtoqnpFyOjp9hG6y9e75Eywifi+py5MOaSzay4+
	ffWsTDUUawNx8lDgbdEefO1ePzhoTN8l3WHzP1YfqlHVxSr3rLWn6ntdobnx+3CLYXyLrYHdp/2
	1JaRtGgumMyhVA1JXVzo83KTb0kNnUE/HbbhotEKJQQb57B2BnqXEWHKrfzjKJeQsDge7GwM1s9
	pZJgJ92qfKSjg52iwKEj02yjkt04F1AGLr6S+Ymf1U2H8jl+EWoyGuNsLsQoWkW8MmoT5yUudzK
	Fn9PydScLaJKKOqGA9ESq3MpA3pLxooouKg==
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b41c93fac6mr24330436a91.30.1796097294811;
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58481237a91.10.2026.11.30.19.54.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:54:54 +0000
Message-Id: <DN93CQ1BUYT4.1FBJXXYBIUJTR@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/6] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "John Fastabend" <john.fastabend@gmail.com>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "JP Kobryn" <jp.kobryn@linux.dev>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 03:54 AM Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org> wrote:

> fentry and fexit lose their gain, and trig-rawtp another 3.5%. Should
> the bench programs stop calling the helper?

I would keep it as-is. Can be a follow up if necessary.
