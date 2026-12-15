Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368408;
	b=dl8yM4/Jwsm+o7j6iAuCbHH2JLG1W3F5kn0lI9fat4bdQrMgMOp9dvAtYFfJDJezSQb1
	 QCURV50G23dvboCw2N7L/QekR1tm5y0/KR8GBZJgnZATqLjAHGUWqhSsAtvRe1uh38aTX
	 NBnHffY4CDPvyXmToDAlUlDXSbXA7TyIxC9XVxuXQd0aoLi97UFC/YlwBd8cn70bQ2u8e
	 795tnPQDIwCDqBN1lCi1tjTS3c0UmiVlPd2VypHAbzAIfRq9mcmjSq6pibL9K0/uZfX+b
	 2zG5MTSSreJQqvEHWZNro2tGMIcjvmmEHw4L8Cq3F9q23MyCwxwtxtpJouLrKyw+ung==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368408;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=AX3IlBZ8gIbqJcbvoWRD72trkYGs0Z2C3CE7oNPX/Xk=;
	b=ws/XPszZBUzZk2U+zepBMo1IVkVGr8vP7peeajQsaNAr0cbQBUkjqDOsGqoL9NB76Vii
	 9Vbgou3MZKRRJjNEwyt51yTOVeRkz7DUtDfaGukDjIPDP07q7wK7TKevV5z613BsfyInr
	 MIc+uBkMLPFFucu5PSqN9yo2c0JK3g8W2X4Hwo4grOyKIyTlIfT46p6WOkcOOqQQxLixW
	 KBmlpgEX5yJZj1YMYQ2QZN5syefiDcJLRpQfL1h1d6f5+kpiqlmbhrlOrK3VFEUm3T8VS
	 fAaYU+bsRDqacRBG2GWF0L/MVYonxrndyk2RJ8/QQ3/74CoCHTd8KwAuP6xYp/D/TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6DGzVFC4;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CC2606A31D;
	Tue, 15 Dec 2026 21:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6DGzVFC4
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4AD4D40823;
	Tue, 15 Dec 2026 20:59:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id DCC142002C;
	Tue, 15 Dec 2026 20:59:53 +0000 (UTC)
Date: Tue, 15 Dec 2026 15:59:52 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Cc: deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, David Laight <david.laight.linux@gmail.com>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong
 Tian <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch
 Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261215155952.40471032@gandalf.local.home>
In-Reply-To: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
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
X-Stat-Signature: 6motjxs9g3yowy4qit3zihzohiwr47xc
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: DCC142002C
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/e8AJREgYgVh2baixN48MLQkVP3S+fxy8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=AX3IlBZ8gIbqJcbvoWRD72trkYGs0Z2C3CE7oNPX/Xk=; b=6DGzVFC4GpI3dg8kpbeFpVVgLh+XY9CUT69xcXnJ18ODm60u/+b9avw3HUuiJtLWgGgSXwTVf3z2J0rHhz3U9/+i3yXd67k0zEgxbZW8FG7Ve8ipLRBQ1vDRnle7R396qT0lzEG1org6St6ZOXkBl8nf7vAxhvbC1a8P7WMsib8=
X-HE-Tag: 1797368393-86193
X-HE-Meta: U2FsdGVkX188dEp9pSxXPCaM1pKtjGuRnjVR+KC5UxbLiTe/fPIf1Ih0wcLuTd6jQzRgoTNKXoyjAD9+8dlZtv+AhoyI1i+qkfoNpOXdGJer3RHqqLvqfRCMR3slznxU2KR1ZO2++97Sjorkd9oxoXmLT6KWSVePtGX+cLfnzgWiOLRJm0/4GSBJ4T9Pr9VKu/o/ooHczykFnheyDG01a54xys9ENxyXE0ghd222061M0E0oZAn6p8P1q/nAq6of5xz6hEGZsNTl9qYTMiZV181vjH9nzUOf3C+w+eaOlRcqY3dyOMTCgDIHDlFMiMd5klSjr2AXnhoxn1G/j2fvMAhFlCoEf3U+

On Sat, 12 Dec 2026 22:35:43 -0600
Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org> wrote:

> What is not solved:
> 
> - Patch 2 breaks modules whose local symbols were removed, as with
>   INSTALL_MOD_STRIP=--strip-unneeded. kvm.ko stripped that way has no
>   symbol for 629 of its functions. for-next and patch 1 disable those
>   records. With patch 2 they are no longer disabled, and reading
>   available_filter_functions hits the WARN_ON_ONCE() in t_show(). The
>   build step cannot help here, as the symbols are removed after it. If
>   ftrace_module_enable() has to keep a check for records without a
>   symbol, it is back to what it costs in for-next, and patch 1 only
>   removes the placeholder lines.
> 
> - As in vmlinux, the call to __fentry__ in a dropped weak function is
>   no longer turned into a nop, as there is no record for it. Nothing can
>   reach that code [3].
> 
> - x86_64 only. The tool reads ELF64 files of the byte order of the host
>   with RELA relocations, and does not handle entries that are in front
>   of the function, as on arm64 and riscv. Petr suggested to do this in
>   scripts/sorttable.c, next to the code for vmlinux [4]; this is a
>   separate tool only because that was the quickest way to try it.
> 

What I am thinking is to not zero them out at build time but instead make a
new section of ones that we would drop (in sorted order). Then change the
ftrace_mod_rec_is_valid() to simply search the list of functions in this
new section. If it's found, then do the full search of kallsyms. If not,
consider it valid.

This would keep the same updates as exists today but would make the search
(and module load) much faster.

-- Steve
