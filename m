Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353125;
	b=vi92NQTSgVsUTuej3k6g7N+XhXBnFFqvkNKmus6HKejWMlnWJro2ebc3wRp6h5k89tVE
	 46lY9tKDkAvY6LNmUaIovGy3bIs7ppGFJkdjCoFrzgH87FpnpILJ67RuEBq+YSujzB5hT
	 lGpP7xCNAH6r/7p79JKvv6EGCF3jdcJUSOXEquU8Lw4PgvJwD6Cb2nDNfLztITF+czShp
	 bAIYfo+fjx3rQdlfrPPLnNl2rCGWJrmqV5q1IPT17PfFixOL5nbnQOwotb3NBN284zXKE
	 V+bfgGKflooekFeFPrqjJZGrF3j4F0DpUZlARl2EQr1FE3kn9utbanAhRqCZo886cFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zk6om7NXpSqwoMfwJ8dKFpnDBTNF+5jo/ezWiuZiWVg=;
	b=b7j3pr1w8ep2thxdKHUZkBRjFRinQ1mAIbepkAVadFcpC90FCeUTc8iwceSogGWcQQMj
	 XHQDFpi4CqrMXhxopuehcjIXIhZDVzH+43YtpyLytj9B3PMioTZlqPB1lp1MNEFuVkStv
	 5aHOzHDo8iE9S/UdMgd3yaYRCiIvOU+IElnfhrNViw0I9VwHjByDYGKWlyDnPjibXOu1q
	 YJ0mKJczqqRwXKaNRfOT9kuEI6vf7vxFZRMZBpiTdZgtitf9Rg4XVf9/kVWdYWdS4EtHG
	 9WUgAeaYwQ7Wd2pMKyTqgnoAr3RFbFjLNwHDXADW36VjhsdB2kjqC6g/zVNSkIpoFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk9GuUKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649B4606A322;
	Fri,  4 Dec 2026 02:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk9GuUKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A181F000C2;
	Fri,  4 Dec 2026 02:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353125;
	bh=zk6om7NXpSqwoMfwJ8dKFpnDBTNF+5jo/ezWiuZiWVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bk9GuUKuZ/IeSfJ8AI7w4mV9JRsz/i3ayubeycnvxiMhyhqsHbCI/fpKoQc9/x1M6
	 MwgBxO7NbXKiHJCSxUK9NHgjcgRD1/xJG7dsOb3N75NgD8OeMZldlv6IN/n/EvPsr1
	 jSmhX2GHWi++l9xz5/mQGREZSqawGTrHDhhQTJP2Bu4wuApx583MaHUSbo7yTecCDS
	 0irUV2VVQD9lV3ViGZqCK1WOd9xs4D6IckpE1Ku8R3rJOe/l+9ENmmlNZ3HJTM/Hf1
	 QqhMcDrkSXkqgooLzRZHtIShPtwI0Ic1C+CMydGi+nMSSDE8Hb12VK+/s+8Cqfu9lG
	 2XKn+eD0vnQ7w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: Shuah Khan <shuah@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 13/15] tracing/filters: Fix error positions for CPUS mask parsing
Date: Fri, 04 Dec 2026 11:58:42 +0900
Message-ID: <undine-1796353122157410797-f8b043df2c70178c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261124194434.21d76102@robin>
References: <179323784538.740114.15323117974242744566.stgit@devnote2> <179323796570.740114.12151091552524337676.stgit@devnote2> <20261124194434.21d76102@robin>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 24 Nov 2026 19:44:34 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu, 29 Oct 2026 10:39:25 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
[...]
> >  		/* Skip CPUS */
> >  		i += 4;
> > -		if (str[i++] != '{') {
> > +		if (str[i] != '{') {
> >  			parse_error(pe, FILT_ERR_MISSING_BRACE_OPEN, pos + i);
> 
> Instead of moving the i++ to below, couldn't you just make the above:
> 
>   			parse_error(pe, FILT_ERR_MISSING_BRACE_OPEN, pos + i - 1);
> 
> ?

OK, that seems cleaner.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

