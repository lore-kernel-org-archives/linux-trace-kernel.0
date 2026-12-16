Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430900;
	b=viVIw4DDWK4ZQubyFPzYkhFLxG5T3GGzHCTjRseDUgcf3sUyXikWYz1xvsgkVqcdvhfS
	 O2G+BzNWg8+LSD1sC88HFYtkufXfMp9LpNtOMps7FxGFzay2Kxak1kXe19LQUU9MnIG11
	 MaEmUucQpF9MzShNfg4TIi6J575/stmPDxyu7FqOypQQWnj+6PhCdzIZO8TUkjVUJr/x/
	 Foks/wpS8aR8JOV+zuI8+NlclHv/TefgVDhyfykLjFopvasgq0ycBC4hEWXyBvd+8TaBY
	 s7wB+P2sTxkBnwX0UmGthpEnEujxs/VKTRwjcJd7WijhZEHIS4wivNS7dxh91SLnfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430900;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=w+mFEk6e8DPtSVbdMh21iUGfUtbSDLgl8sD6a+3QvNw=;
	b=nfpvoijWAHFvlGEM4TFiPdWdr6Y/uZwUMrGtBU18R8tc917WKOvzJJXVBzk4X7K8WZmb
	 dmviufWq2BWvohy9om7Q5Sf1si/tzTD7AJhaJJym0OUmm1UO4BJ+45kxg5viaB0qtqd2R
	 PW+p/qao110VT90OMme6VKuV4mmC+VVQSf8zmMR4ZJseDjGgxFsLatWfUccvGppRY3L2m
	 tVp1gu51IEq7v+SBQDG34f2vzJd6OstRVVsKFK2F49DQZuDupl5QmQ8+Io2UDFNhYWG4f
	 1arcKHS/3n0DPoAY3Eq7T5ZnvRlquvOh0GvwJXFeB27sZ5bNEcSNqOznxdVV9UMdZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WaNmfgaX;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B135606A31D;
	Wed, 16 Dec 2026 14:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B135606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WaNmfgaX
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3D91F14057D;
	Wed, 16 Dec 2026 14:21:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 10A6D2000F;
	Wed, 16 Dec 2026 14:21:31 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:21:30 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216092130.58e4b857@gandalf.local.home>
In-Reply-To: <20261215222547.2715a8a8@pumpkin>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 10A6D2000F
X-Stat-Signature: f55pad4gfsmjp3cabbup7rpj55omjmxb
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19NmrCwehhbxvBjPMgpCR9LTBpF+8VDzLU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=w+mFEk6e8DPtSVbdMh21iUGfUtbSDLgl8sD6a+3QvNw=; b=WaNmfgaXPwXg7oA8E3yI6n/tjUEET6E3id5q5oonZL15EDBrVWPfx2IaF1/Oz5AGqzVyN7oqFmtIskGRRg2rpZ/QtTw4/K3KF2A9j3jxZH+T7+Ox279AEoi0+rvIvqcOinBX9ZiM/18OOEMVYJk/ApU2fdCxQi7hrb3w1IrjWcc=
X-HE-Tag: 1797430891-514822
X-HE-Meta: U2FsdGVkX197cc7obMmUSyA/cmiqSl14uHR+vqHiZuYCldDLVpk4DATR++0FBrdhpsq+yWgxfuEjujxhozIOmc9psMGNnT1+kPkphKGC1T+zv4hs2RGs0Ss1kZnbNycTjxkvqtq/1LI2cq5h9Olkb6/Z+aZlQQ62e/YPSAPGwH7fAuae9bnEI2Ef4EUpYpE8eA2pF0HEsfNCbJoZZyXIONeI+Qt8AtTi12MjJUwaWiqNjt4Unj7giWZqGucU7DI2eDAG/oGPjeLNBnUQ2afY6Eir7k2Y3d1K48RzaFPd11zacA1Yubu2On3Q1XbGckzoqS39fLGeaSVPOxQ6naKf2rSxOcSreDi0

On Tue, 15 Dec 2026 22:25:47 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> Is it worth putting that code into the module loader?
> It processes the symbol table, elf sections and relocation information
> while the module code is still writeable.
> It could probably use the relocation info from the mcount section to
> directly patch out the calls as well as determining which symbols
> (if any) they apply to.

You mean on the user space side of the module loader?

-- Steve

