Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844677;
	b=Lk9SpmuT7GZuCZ8WHx1iRiSudRbd+LIQcvztLsiqNa0J8F3YmVc8Tk6WPCYUVeS+EyGN
	 pn6D4+LX4CUacY6SdXXzsQ3SLGhEca9XYr5+S5KG4vUbqay2Q1xd2FzY9MnOtTrqHUcCh
	 5t5FZCxoxl3ILz1g06FCmmoRaLtR3ojEbhZfvk92lQERGQC2GuS+BUvp4r0bHtzAjRbHa
	 lqr8HHA47vUfzNh2ezT6r+A3ub6cSFmuuyfHCOOe9j5ojycq2MAewHAf5eN9bWMfFwPOu
	 DYJD2cjGEWFrIF7lgRdXdUNdI0Qpn2U4d0WfD3uys2OgSiSyet0NfODOzBuYbaDhk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844677;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vejoO1Z6JDEAYVgst1LCAniz8ucVnFiQEL7T0zWikEE=;
	b=jrDXvqPmywRbhrfr+62EdGVuIldBw6mrtrv3U992ryobLlfagfwfhASfaqZW4a8MUaHk
	 7+9x+SaozeKB4fX6N46CZgFok0+d3qoLtmnX3+x3qHluZ1m/7/LI4Xu2E4B6b1Vz4Gpjg
	 +lBxUqJm/B4TTvyX52SkxPoRD1JVZoGw0phR505VYW2hzjRvp4icQjLWJVH+KOAEcvduA
	 XmnuAO6PTq2yS3zv5mmwxA2fJmVIQZ6/p8e9LZiU1SIEQqo0ATGldxj9Sv8YLFaxIMwnM
	 X+fIiET4utuVa5+bnt6GQAl+fjTWFDq43Xu+ncwl/tTVnUoJOoOWucyLO3zTkWc0Hyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rostedt.org;
	spf=pass smtp.mailfrom=rostedt.org;
	dkim=temperror header.d=rostedt.org header.i=@rostedt.org header.a=rsa-sha256 header.s=fm2 header.b="RdJ/ukyk";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FqjPgVeO;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0E1606A32F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rostedt.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rostedt.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=rostedt.org header.i=@rostedt.org header.a=rsa-sha256 header.s=fm2 header.b=RdJ/ukyk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FqjPgVeO
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id BE046EC0323
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:31:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 14:31:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rostedt.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796844670;
	 x=1796931070; bh=vejoO1Z6JDEAYVgst1LCAniz8ucVnFiQEL7T0zWikEE=; b=
	RdJ/ukykZ4qolOOXYbSxv+WaWV+cIe1NYGeCAL0R0sFeGUatm17O7jy2+r7ql2fC
	IrAhMC3ofMQ8ALSvD0dUDlxXd48oCX0/2HDxl3JvpsMsw9q+qzCEHRGiBmxsCSa3
	j3IVOaM4YryhPBic0wrr0mSlKZJyTDyxuVs/rn4OcGFbivTp7sF51LKLPNsMrthw
	mj7td111vNaZaieO2j7+q9o/1eXa2qdtRUYrAqoNZf2OyQ0QWSCl5JUFtAFaCoZx
	Fpufdsdau0Sqx8h7y3Sx5wlvTxuWugoId9kqxVC7LK1wMGU5bAjWwiuqtaVNQ0Ok
	yJEPSEPCe78Dq/xoy2EaBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796844670; x=
	1796931070; bh=vejoO1Z6JDEAYVgst1LCAniz8ucVnFiQEL7T0zWikEE=; b=F
	qjPgVeOSSN446RiideQHIh31lyfuH56NQnjyNIdmRwpAHPj1o7y+UHbtn8Q4a3Xj
	Ia+QI51EFtt9Z8E3y6I9HAjZiaIEO70NvFzkFeQgs8zpbJdqKshMGjTuDwOvaMD9
	uVZPPDRx3FSHytdqK5qCGIoqiRZ6i4JK1jG4ug6VyscV/IR+Y+kuZP9Qrmp6Asn7
	ScHYOZgwsIWwZgtXNIfEGU5ga0uo0GRrERzQEUnLk6ltotlo8/Nu/9sWlS/+x79I
	vCiy33x/lYrMUIiROTjbOdkVyR2JUN5YFm+swWHsNwpKvGmLmB6TL+e8xZ356yrU
	g/G+YAIgoM7ioteBDO/5w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=rostedt.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796844670; d=rostedt.org;
	mf=PHN0ZXZlbkByb3N0ZWR0Lm9yZz4=;
	rt=PGxpbnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:S8URsmmnh1too75zqK92PR2dGGs2mfE54CQQHFzdlgIJGZh
	nMrQTScpJMW/IDwnm6mw8w5pVCJa8dyUtZTxc1tGZUAwjMXxhkEJgwZYCkWqjdU+
	pswVuNQl9+MWzZAz8q2tX1Aa6KY3sZoqj6d0ey7D1IZcvmcGXSYrySY9Lk1yHfRv
	3BlCbSM+MBwjuv0j41Wu6kL5u9DemD1E904NknGlwvMeQVTia+6nO6ZrwVwXJvlX
	yCYywL9rCACgiQMtDeqwgztA1YmFvkuv+FHR6JCJyg5kRHMc3p2Jn7y1LE7jJmgB
	IRFevL/aYUmdY4DDkSkx2dYyW1G4Zb+a7AB47BA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YdKCTrQOfvDU7/39WqguXYMNaBk4LCrmhYoN7MVGbqk=:ZMeozl+UqFgNVP06tBKlrCvRG3XQdzoCh8EOaHFgF18=;
X-ME-Sender: <xms:fqwZaxtNgi8yOxyOlATMEdrADRvJa0S6HC-nyGSTQlLZ7z6UbHTfKw>
    <xme:fqwZa79ARlD4tpEUglQX3Xnub7NgeDeXvAq29ajSEgqipjhUKjfEga-pCNT2fSuy7
    vlpxmB0HWC511WA_B_BbivRx2SxzEaJ5EUf_mAPTDCrEuglyd-_Ucx6>
X-ME-Received: <xmr:fqwZa03oPtMhf7m9XwG8s65Ye2_ykp-HMMDSrWGq6E0uE67sIsGITBGLUesSbM_dIXXZ_7qr>
X-ME-Proxy-Cause: dmFkZTGPNsaCA8OKlmvy1xHAOxfLHib+CfUU9Q9TfTcJTLeeLKMgmlfhCGRNHCHE7tIeh4
    gG/14qLflmPOT8grKEK4p//D3zHN4uIiSPxdWxB+wpsW1E27wwdAjQ736Ef5iQ5NI3VYdx
    KdSnPcGc8qZYDtoVErD0an58clxe0uEAt0HnZuowHrOxBggdCcohFHir9zNTtdM3TZ8P1v
    oQRo3jkKDZ812sLFXGVJUe+SUl/CJStIIL3JGLHF9X+QvTMI+Vjs8YhbBPliz9F2sO+pA8
    ELvyOk4mLBzLzidOnYoTQAb0SKJ/F7TsbYTTOkIJeIEuum5HCLvp9tC8PKgj122vliZLBQ
    M3//CROPaGo1o5/pmVopSwfTA0YYZnk2l4Zum0z/gOl8UxYflMa2326JwD1rvq0QIvDEP3
    88SudDJGvo5G+SHBoY2fYguXabwNNbZ2lCQCuWfGO4M4CWu+i5AenaQzJqZgyWzbJ8N60k
    A30LFKNe+NaFx+xQPnl6A+h5DeXt/o19VEz0ivNmJB6vzKChU0UrK4fHVQnIMOEUBVDOCm
    vBNzZxR+CumuL+yZi4oHpKtUiN0Q0cnGHuk2b0YMfH80BLUumKhF45iHQM+2/iP/XvGnbw
    Tdm3AQg7+So+/HyiH88gYxJXy+SpPki9q9JGeGCdlw4NZSWU6yC7IN1EkVUQ
X-ME-Proxy: <xmx:fqwZa4BwdmdEi-rkmygdernLXIkpazh8tlNR4dRuiOjvBMrXdrmshQ>
    <xmx:fqwZa4cuuoK6hLIR6_oXZj32VGGj6TbBxymTLxtZV51_SD_JuKgZ5Q>
    <xmx:fqwZa95a-NxCShj-M_roIZ37t7yaSBTU8p-lRyh_-YJljyKEZipwsQ>
    <xmx:fqwZazV_zcjZZW0QG1tBqYPS1BTXfzG7mb2V2N_aykiXCyXZwpg75Q>
    <xmx:fqwZa84hzzssUPVj9KoqApqIwLxV2wr031qapLlHb5v9-5HTc1R7PkMl>
Feedback-ID: id06e481b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 14:31:09 -0500 (EST)
Date: Wed, 9 Dec 2026 14:31:08 -0500
From: Steven Rostedt <steven@rostedt.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Antoine Tenart
 <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: Guard kprobe and fprobe dispatchers
 with tracepoint_srcu
Message-ID: <20261209143108.6bb9688c@gandalf.local.home>
In-Reply-To: <undine-1796462574527977604-0da2a90da49a73cd@undined.local>
References: <20261204161150.21170-1-mhiramat@kernel.org>
 <undine-1796462574527977604-0da2a90da49a73cd@undined.local>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 05 Dec 2026 18:22:54 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Hi Steve,
> 
> Since this patch depends on the fixes in tracing/fixes branch: 
> 
> >    https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
> >    https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org  
> 
> I think this should also be picked with those in the same branch.

Hmm, this patch doesn't apply cleanly to the fixes branch (which has also
been pulled into Linus's tree). Can you rebase off of v7.4-rc6?

-- Steve
