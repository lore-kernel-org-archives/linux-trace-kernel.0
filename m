Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257043;
	b=ZHd9+yyEynoiRVfoyf2wq3Gjb1r5653DzU9gjf+oB3nW3VrJVupdWWxDc4DxUxgPK0S7
	 +uJC+X9uPZ7bfbtCPP23hPYoWXVBjab/HeUvGTGWZredSLP0yxdorw4tZk3BTIeXR34CK
	 j2Nbqhy246HwjQWw0F9iI09LVp40G6iu8YnrPVKlvBLYrCg5A4dsMEnIYnFXaaFlwe1cD
	 aBkvqfWj0LsGa3Sw76xucFCahcygj3as/otNrCAtOrFHlPE4656kFv9QRetlB6kQlkuak
	 +0/lzhOHBhLDBvMJZPK5feF6w399jgNTcI0we0+SmINNiU4hWA1E716S8+3mIfZlSgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257043;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=E2ogpMpDghb5KN+DVB8cSKkG6jI4VR6CwexzzZkUVfs=;
	b=BuTjnu+i4/VWY90Cwj2gQxa3xuK5quMe1DCNjrF3IKO+PSwI1HVsmjc8CnFMO9ybnIWH
	 t2wZVNDGBu7JT7rUDh7cH0aBUJNwPP6wBjniYcwHzb9hAoWMcb0YVx76IG5x/mOxt0FIp
	 0/UmYdF7+XGmKwaM7crz72FvWSeCpj2FX3+4lzCcKq9p85XtWY5jUWvqmekNdbTVuMqNg
	 KlM2Fs0B077GmohDfDGjVK1fpa2u26bHuu1zugS14me/QsuOPZGHN6W1eyn2fsxrzrGkA
	 Pp42/OYL3gl9fGbzbnAm7PoB5I/RLhWDUilEZmubuiiBD5szNw5EcY2yMlgOuaWZcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=tq3oupg8;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0E9606A31D;
	Mon, 14 Dec 2026 14:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=tq3oupg8
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B5CC01C1D90;
	Mon, 14 Dec 2026 14:03:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id 114B43C;
	Mon, 14 Dec 2026 14:03:46 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:03:40 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, ZHANG Zhengyi
 <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>, David Laight
 <david.laight.linux@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "x86@kernel.org" <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan
 <shuah@kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-trace-kernel@vger.kernel.org"
 <linux-trace-kernel@vger.kernel.org>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>, "linux-kselftest@vger.kernel.org"
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <20261214090340.10fe8f2a@gandalf.local.home>
In-Reply-To: <ax70Xfpy41pA5Iom@redhat.com>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
	<20261213102315.73cf36b3@pumpkin>
	<OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
	<undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
	<ax70Xfpy41pA5Iom@redhat.com>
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
X-Rspamd-Queue-Id: 114B43C
X-Stat-Signature: aaus1htje383rpodba78gk4ww85kc86h
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18vNZxVLRt3zkgtInbdeMouBHHrrhJYRA4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=E2ogpMpDghb5KN+DVB8cSKkG6jI4VR6CwexzzZkUVfs=; b=tq3oupg8k7PI5TuYfvk6a6J6BTp3+xpjobgPw8dUtQcv5l8LrLJc5fQf9uLLZmOKNsU3OoZs7r2AlLdjN5TkwGuwIYDMPDrihfvlWOkv1QIIzEZQmijc27xMeX99cMiax8LuquMNIm7qfTj95vwe338alobaECwFsY7XS5zF/W4=
X-HE-Tag: 1797257026-194651
X-HE-Meta: U2FsdGVkX1902zb29LObxMgb8JVb7H1gKYVmq6M5wm/0awKpxncVq6fBHa/8SwpA05pBci6k9SjADI8FNmG2tKyE+UqrdeHJ9Oxi73bw9UzepaXQdtFCkhRdaLD0waPyq2YzhOIvuKs7TA4G9dsFH6rM993NVXfvM6JShuaSK3Vz6lTOnsxasEKds7Om0jBuUjFMKuVVXkbaAQXPYg5X6jWF02jAQarkZQKTxOPHse0vw7Vf7zJ4dBPkfn6OoKNSZwtxe6ANcWtMNvK1ST+7HBBSV9UO+vscOPHOq6OoHv1RSyLPOWDTJcVxkCc7QExMiF30NVIaE38ZtnvGk5KwuZOldRuzzc0I

On Sun, 13 Dec 2026 20:39:09 +0100
Oleg Nesterov <oleg@redhat.com> wrote:

> On 12/14, Masami Hiramatsu (Google) wrote:
> >
> > We can just reject probing on ENDBR, and improve userspace tools to point
> > it to the next instruction. That is another way. Note that the reason why
> > I made kprobes to move the probe address automatically, is that the kernel
> > already knows the function boundary. In uprobes, we don't know actual
> > function boundary in the kernel, this means we are not sure where is the
> > actual next instruction. So it seems better here to make the user-space
> > analysis tools smarter.  
> 
> IMO, this seems like the only sane option.
> 

Ack

-- Steve
