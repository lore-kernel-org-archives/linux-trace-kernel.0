Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671837;
	b=chb44EEvfprJ/FYTSxCTwVYkYoS6Azkuize9WRS1bp1i9607C/YF/mE8qf7cS0cJ0gHT
	 kIDacML9Ztf7kYFB2kg8rxibI1OdlA2RMLRVtPFkQLIG17IW/RNTA1sfFend9PYmJH7ev
	 +HWTl0ElprIycZPN9U/bQHq3FJZCjxGWe+gt7/eDbSy1LCeeoelSoHKEe7bWHjda9r6fW
	 gyl8dal9OyZvPtkpnqdESU5Z7CX50N0rO4x/El3ByaHW2gHowPwesAKk5N5dJBHMf287l
	 UsHGP+gwlKjFWP0QZSAO52/BQO90KJh4+R2z/yyxzBSl0cd1szH0A3Qx0tTm/K9VZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671837;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=I5SWhdD+75pfyEXSVlO2Gzttu5YzpQV7O/9kdXZK25A=;
	b=VwhXGb1KdYHVczz628qbPW/lTEdY9dxkyoIVHWd2q6b28vFYn3Ak7ja/OlMZ7Ffs7aR+
	 qOJzWuLzCkCpaBOQXHEUqgD3foevDyhDaJ4TKtfuGEHxrjjd2Kwpu0P5xxawubRJ0bIFt
	 TYJjRfWBpGc4JU1b5FjqupWMiquVZjuWiz949iujRLiBKBTpPm6BL2zuByKL1ShC65g74
	 o7K4LM6j8G+PmQkEB7VGvwJuCxIRFOvG7rQvQt6WM5whxS6XEF00AX0TmAJh9ELHmZkQZ
	 taHSdxQ89A7k5lEdte54zGiQBnaPvCXso9wb9a/a/LtUeRRFNVGxPIMDIA1qf6vcfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=isGyuKh7;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7EC606A31D;
	Mon,  7 Dec 2026 19:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=isGyuKh7
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EA5B0C06BC;
	Mon,  7 Dec 2026 19:30:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 09A6431;
	Mon,  7 Dec 2026 19:30:32 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:30:31 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call
 tracepoints
Message-ID: <20261207143031.313818a7@gandalf.local.home>
In-Reply-To: <20261204155131.24670-1-parri.andrea@gmail.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com>
	<e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
	<20261204155131.24670-1-parri.andrea@gmail.com>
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
X-Stat-Signature: 9r1uo67gqn93p68pz6wusyy5nh9dtpxh
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 09A6431
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19X527yP14xSdTprD0bpd+db47YZuUQnMQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=I5SWhdD+75pfyEXSVlO2Gzttu5YzpQV7O/9kdXZK25A=; b=isGyuKh7oUZfBPLa3AP6B8n8B49GgR5zGqC8wZboHIM/rr3NEC1+nzO9IHOpe4MRK3JSeqAWBDgZOqBl8J53BQxvHJfNjG0evz3azeGDxvadNixFiJmGpQmHKHCVDKBX432cjTO/WznDoxErc1EN1NyfETVEIk/aEfA6QeNKyI8=
X-HE-Tag: 1796671832-508965
X-HE-Meta: U2FsdGVkX1+39ZlT8DlQABYAIZrslvNVvjZNfDGjU4vRYwX5E+vWFeFeH5Lk40BbReaFIWlGMDW4DtK+dfmEXXb91xNOA9v6W5P0EzP4yYZkDlXBPlqLaUR3zcfyF2GBR54RoCRNqZHrUtBk24U9KGQoAXlExGBhongWOY8HFp+Qr8F4QeM5GO+JZIgGBXXhsuBvJpswg17uXxO7CvZ4v425ILRyeYMRIhb2cUVPUZmiaBO7E7LVVZJ++s/Zg56HC/zUo3KPe5s77ISCoQLw33ZiWpN0dOdGs4WL8TgH3aUNb34gDSZVXNP5+U7KymFyNAjEtUrTXFHDM4+F7HTj2aQupnwcuXX3

On Fri,  4 Dec 2026 16:51:29 +0100
Andrea Parri <parri.andrea@gmail.com> wrote:

> 
> Keeping the iterator for faultable tracepoints removes the need for
> that wait, at the cost of an indirect call while the tracepoint has a
> single probe.

And that's a common case. Tracing system calls is something that can be
done in production. I would like to see benchmarks on baremetal with the
latest intel and arm processors with a distro config to see if it's in the
noise.

-- Steve

