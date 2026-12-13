Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127579;
	b=GnOFNRV5NgVTyvM1OYnFK6+E4CG3wbrQeSyE2iZT0t8ggE7U0GeF0kT0sA/E8Jeq28uW
	 3jR3F6Jnpdxd9TS1Dix6jejxdB96m7CAUPAqPHifBGZJfhspSwbyedS30SM+Su6zQY0M/
	 6qqRobc6CqnZkH+PlaLiNFjhWobMRqU7Tos7vV/AGdJ+OYMEU9oufhmn3Jrdd6fqd3tyA
	 eYp0/MD2v9TlNtqVdcvP7cmeDxkDIlaSR24uMf1/tpDMDjpcrgljHH0No6Z8oAq3MnWwS
	 a4+3TyEe6laeWwgnF5SvBX+0il89bQnkXwyZADGh9wlx752/Q+B6BdQs5ZUYnJ1P0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127579;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=kinG3oRRrOliVlyBkcvD1uhTH8dF0yD52HbR8H09TMM=;
	b=B+rmpte9YB34A77UMM2r317NR2UOd7Y1Ulh6T2jpHkITsy8kFgqlzBED6N6cQp8W0YmC
	 o+zMVbTBqib45KvY9Duygx9AQ4qgOB0ougUSmLI8xRQJoLhud6UwRFK9V4kh9anR4H3eA
	 is2+Yg8n0woeLeq0XySfKyvvqF+ps8/CzbwjT8gutgaexssXh+IVsMKV8xfjS+zQJzs1R
	 c/h4Mq2TSjx1V2jE/dDZ1vNGTzv+uzCs5YPkHphQaPQb7vG//x10+aoJuRyvWESViuT9d
	 UEX4dSHmGaKengyks4lzgLYY+Z5NJbjFWKDbILpvmWLrBvK8+b1ymeF+VfZwg620g7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vnp07yGQ;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DAD606A31A;
	Sun, 13 Dec 2026 02:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vnp07yGQ
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3449F1C4831;
	Sun, 13 Dec 2026 02:06:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 3274317;
	Sun, 13 Dec 2026 02:06:06 +0000 (UTC)
Date: Sat, 12 Dec 2026 21:06:01 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Lawrence Lin <deduce@gmail.com>
Cc: David Laight <david.laight.linux@gmail.com>, Petr Pavlu
 <petr.pavlu@suse.com>, Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261212210601.6f28eb62@robin>
In-Reply-To: <20261212181138.596259-1-deduce@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
	<20261211093604.7a207671@pumpkin>
	<20261211170315.3a0fc351@gandalf.local.home>
	<20261212090645.7087d6d2@pumpkin>
	<20261212091029.71b89c3f@robin>
	<20261212181138.596259-1-deduce@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 3274317
X-Stat-Signature: mipy4xogyuypdzr17j8mu7zfyyerdek1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+nxQhCRGn9uIydhS5N1xkcECWfoupqZqY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=kinG3oRRrOliVlyBkcvD1uhTH8dF0yD52HbR8H09TMM=; b=vnp07yGQtWRBDXHkW36IcMAhjg4Bt9za3T/5EzMy+PEyBK/pTf8mQotq4X6zepxrrGci3xROQb88/PmfS+qsrdvgjVHUR9mPir00u/WBQs65bzszQsK2d5V0rDBww9wM9GSBGi8krCgVKTxM+9zPjkQLFNT9bEQeVk2kX2ey0H0=
X-HE-Tag: 1797127566-493282
X-HE-Meta: U2FsdGVkX19e7DYAE0SCcGDjTFZ1sNXBu9EIqRZPkIX+wbJTAmMMq39yhEMFZXdzpgF067PHdCBRXDed7VBS6JGl1kM8bYiXDy/zTKBHnxdCLTrAdLDfwUNju6yIMRRp0DrovBNa5s9emsNdHrHjFgTqYp4FAN0XsZzBiQ7Kt+sswLELcmnvY/TH5u4R2Bfy2WJv2PXRZa3ra5OaHnuav/5GIjxjOn9i1ZuSvgwea86FFrP5gXbpG4r6x+sz5zAQopEjnnUJuooR2p5y/Rb8yvD6iUyKogexI5HMr8or3gyTF1hsjPf5GdfR10+1s2JBm6czQ2sD9ZFOh91ZoAnUoWFtt87DiDtR

On Sat, 12 Dec 2026 12:11:38 -0600
Lawrence Lin <deduce@gmail.com> wrote:

> The build-time prototype still has the problem from my earlier mail
> with those 629: it took out the check in ftrace_module_enable(), so
> they are not disabled, and reading available_filter_functions hits the
> WARN_ON_ONCE() in t_show() when it finds no name for them. That part
> would need the check kept in some form for records without a symbol.

I'd be interested in seeing what you have and perhaps I could help
figure out a solution here.

-- Steve
