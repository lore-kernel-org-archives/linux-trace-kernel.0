Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190769;
	b=MaChkcQ81Qepx7V+m5BIaXlBgu75WmRnzGoEFJb/NfuPOYIBOs6vlQq5yI3FT4UiQ5YC
	 5uInJv+fWas8BI+LVgwE5+9rs7bi+uOsu6F328IrTobhDE+nSy13Fw9Pdfhoa2QS47fDd
	 MezXLY9ogJTbXtnFDA78WqD3K6xk/An30mGLgProShSkDq4qkV04ITLhoX3pkY3U7f0U7
	 ZajcYtkDBp66v0z5ioo2UO8SXNvZX65x9en5qWMgDCTVefEqY4yUBHhDXHNqtVnSP16bc
	 /SQ1YVzo0eOEJRylC4zerdomGRc7RZNCgTM9MSDevTUlunQl7XhTeNIJSi0gQ5CtFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190769;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=5CNVqJaNFgqyZKoENF6vsSMT0l8PKOuvffTWwzdVD8k=;
	b=rFY5BuAcSXZwEoq6w01XsgP2Urpj5sbHKgqb19j6GWTOdi9m7DuN6QDDZOhLFbe3U3p3
	 5vML33qJIdp1sXU8hOm7OBe5lU5IFfUNGA9804hp2NJBZz1+faJy+izTjzmycZDA9XeTk
	 3e+Up3E9EwPyrCBPGXQFDaazhLK9d38FjZRe0vwfP1dLPSQqaWW1a0GEnE2TP6NKnuj60
	 hjUTrLoyAlM3bF+nbhQ8WeJf2CyA4NRGf+6Y2zP8zlnRCwoW5c95ldb2QhLxeqL2cMqfJ
	 S6oLXSzWYz2hTeaT8aDLK6vs9r8Y7vtBrESBaPCsZ7wrIDHchApK9JgMr7ASVsGPzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VB1NOpQD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBDF606A32C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VB1NOpQD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797190767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5CNVqJaNFgqyZKoENF6vsSMT0l8PKOuvffTWwzdVD8k=;
	b=VB1NOpQDe4BGaP3Thf9JC+lAhM9WDTTjD7yocv91mLiDv5V/wgypqQ5CTQ2F80tKpf6SL7
	QYNcgZjB4R31hzSus6m7tZzELx54P7cyTB3FtCPrW7xlARHaxaqw4rlJ7co+wkaOqTeBI8
	FTSZPuqR8V5uBrT3AtXvgJvEoFyGbTk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-650-OECL14ESMBuvIB9v2vCxGw-1; Sun,
 13 Dec 2026 19:39:22 +0000
X-MC-Unique: OECL14ESMBuvIB9v2vCxGw-1
X-Mimecast-MFC-AGG-ID: OECL14ESMBuvIB9v2vCxGw_1797190760
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 507671800473;
	Sun, 13 Dec 2026 19:39:18 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B89B7421;
	Sun, 13 Dec 2026 19:39:10 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun, 13 Dec 2026 20:39:18 +0100 (CET)
Date: Sun, 13 Dec 2026 20:39:09 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>,
	David Laight <david.laight.linux@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <ax70Xfpy41pA5Iom@redhat.com>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
 <20261213102315.73cf36b3@pumpkin>
 <OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
 <undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: 17hK7V3g1-aiR7fmC3WPr0kJ8bkTfThj6AHMnxxdquo_1797190760
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/14, Masami Hiramatsu (Google) wrote:
>
> We can just reject probing on ENDBR, and improve userspace tools to point
> it to the next instruction. That is another way. Note that the reason why
> I made kprobes to move the probe address automatically, is that the kernel
> already knows the function boundary. In uprobes, we don't know actual
> function boundary in the kernel, this means we are not sure where is the
> actual next instruction. So it seems better here to make the user-space
> analysis tools smarter.

IMO, this seems like the only sane option.

Oleg.

