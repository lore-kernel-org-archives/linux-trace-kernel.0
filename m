Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740352;
	b=xMeDjgOEM/h/kHtqIyaewrWHDU3jtMh+eGDxlcNvlepAyCfylcM9PoMBQo9EU9/n9Llk
	 oM5az/nw0MciBcNAA87OWC48LLjfX3tJfkbIT20t4u5Jog75g4hqj5TxzAmTHiBhYJRZO
	 vch7CEbMYzPgEX58otCWMk7Rnmvs6gSofy48EO1P6UmVOaRSDRR/4C6IK07FbqMD1Gfdq
	 wvhv5QR2s/ox+/smxRWEnZ1j9Ia5/PsiqnnxkCjSFykRrSnA6Nu/8Ww714dV3Z2ZV1PY4
	 d+tx/ugoLYJ9SpmRFFDjdX/I/J6fMY7MtPsOvBnY/wmk24HhlHiaGs+Q02zOzlwcBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740352;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=KtJwhyYIDD2cypQh4pYvRsC2Ayh8JAORPxwpFOFzykM=;
	b=qb3X48vbioSZvnsw85xtKv1tk4seuVoJ8ZXL3dmi1D+gNHhCCVXJK95Q2jkWMIXEC1Oo
	 fcJac5WnSTrvJfWiWN338YwtyDjVN2O6lW1PinqYVlVS8suCf3YlliBT3XKmzMC9cbN9A
	 fC2+cyjuyC/mLKoGpicHtW++SZf1jts0KEwQYFpC8U2l9p02J41Q/E44Vqf7upyLMVN9A
	 XV3x6VFAlSI1k/HiDEWBgpC0XiOPi6CJnTas47vcXh/oLyeed4iBEBCaj9+PFmOFbJ4wV
	 teQJib4T8Ys31P2vCh6+Xp1pNYplhlYITnDaRkyJw9C5M2sthCTovWJ8fTxpsaSeSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cMog0Z8g;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C16606A31D;
	Tue,  8 Dec 2026 14:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cMog0Z8g
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DF8FDC0C78;
	Tue,  8 Dec 2026 14:32:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 343BA20015;
	Tue,  8 Dec 2026 14:32:19 +0000 (UTC)
Date: Tue, 8 Dec 2026 09:32:17 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: David Laight <david.laight.linux@gmail.com>, deduce@gmail.com, Masami
 Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261208093217.78d9ac07@gandalf.local.home>
In-Reply-To: <axf6aCvtRMOljYGi@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
	<20261208112914.689f047c@pumpkin>
	<axf6aCvtRMOljYGi@wp.pl>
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
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 343BA20015
X-Stat-Signature: nsh8ordhhdsish4cgx64pwhuhdcjw116
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19MpUTsLAbCyGPGuUkw3hkFw2KtCILt+0Q=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=KtJwhyYIDD2cypQh4pYvRsC2Ayh8JAORPxwpFOFzykM=; b=cMog0Z8gz7pRlyWiP4wttKDvSWT66bAevXfFgqH4aEuJzZn7Y5emOdqXmfTa1K7YzKX5oY/3dJs1hqZ201AcRaextvhAGcP2Cj81ZaeGwZZWuK59N29AO2lN7rg8043nz2YHswdOP4/p15eUTjxfNEXa+hx/gM2RiAR0J5SvA+g=
X-HE-Tag: 1796740339-431474
X-HE-Meta: U2FsdGVkX18K4E2ma7d/yiDmBhOxi2HpbmS2TeoBTossNNMwuh3Ve0cKOv/S3TW3hsmQxIhTEmtzLEXmJxBuFsWs2S0OetAbSYbq4BLYAprLwTSuDYMH9Z72MF8vD8uxWPKtS0DrFNtteikE2HTO5VavvRaLgZZ/7qltyUAvBswAhkuDfOdRL1ZAoc84wsz8BmhAN42tppRacU+2g+wO4DLwhyrrPpdYQUYz/yp+Yja9tUbOcIaFbqnKqG0lZ1ub/YRbvyJU1o42Y7V0OOILfz6V1Uj+dXvAW60MpoQGvwdfGjANErMRI2q/XbsyqqXC

On Tue, 8 Dec 2026 13:39:04 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> I haven't looked at the patches yet. The idea of storing traceability
> information in kallsyms sounds reasonable to me, but it would also
> require quite amout of rework. I think Steven should comment on that.

The thing is, the tables have to be ordered by address not name. The
setting of the events are done by name but that's the slow path as it's
human controlled. Finding ftrace locations is done at run time by kprobes
and other functions at execution time (hot path) based on the address of
the function so the way the data is stored is optimized for that.

I really do not see the advantage of storing tracing data with kallsyms
especially as a lot of symbols are not traced.

-- Steve
