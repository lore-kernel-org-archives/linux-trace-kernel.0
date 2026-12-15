Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351783;
	b=QcaNQHNU/oqst5PZGR4kRxslDP9S6alAo7PHtk/4vZ4Ik7N901QGyoi6O+Aa+/uzM9uW
	 i+uYqY+HkB1U1HF27aZIDoeyPlMiNVhdUo28dfFom8juVrh4ACVtIJsxPLbpmWVAIBNoP
	 6g4LyU9C94UVXV4sv1jL1lDfNZf5GaLgpl7dcmctnLBfsRZc0XNHZXAvf8Ip1BTdVyoJK
	 0r9PFZEHssN/+U4z3vROiIImDn60TGJFJpOfgy+UxIvLxFxOfetBfppvTziUt3G5Hvr/E
	 fj+WzMa5/4vZvaud5BhBSDA/zOrqRTlKysQxFw9zuYr+je2e3uAGU63378Vsk5HpMSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351783;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SDKQ7ta4TTVGczgl/hcUAzOSy9p7Pe5BXAFAuvsb+Zo=;
	b=u9vaKOIHUkJk2ivRXNU0e0OZxjboNnclXIzS03EltKkuHxrYlBrGUwWKGFwRa2OZD0Q+
	 9xRvE12/C7pOjj1Nc7sCNO3E7ifnh9iOaaK6Hl3LA/Dk3Eq6gjTLUtG9h0nVOProQNiX+
	 pvcJ7069D+TpRlABv8Lur1GWs43j75wQVXsJBdmz++7BflzF7yeHqXlc/+L9ALOxh8DVG
	 YgFMV2BhWbbviYzQ/AvyWtcN5ZwELJcqazBGaWyS5I5f7FTBtj6AKPAv5sY6CebnypmiN
	 KO+R/cWD/Cnpjgox7SXqRLUlI7koGeydRdLiQUrdhTU8d2kD0JoBKSYUAVolzD2GMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=t3W0DIYG;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F65E606A31D;
	Tue, 15 Dec 2026 16:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F65E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=t3W0DIYG
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 11F75A83EF;
	Tue, 15 Dec 2026 16:23:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 6B2D820028;
	Tue, 15 Dec 2026 16:23:00 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:22:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: linux-kernel@vger.kernel.org, Tomas Glozar <tglozar@redhat.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] rtla/tests: Fix ldflags for unit tests
Message-ID: <20261215112259.06ebb05c@gandalf.local.home>
In-Reply-To: <20261215153748.520313-3-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
	<20261215153748.520313-3-gmonaco@redhat.com>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 6B2D820028
X-Stat-Signature: 6zewdgmxarerkqiaykzxitony7wipxwe
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/wwdwLYceLrFZigLcgETqM+1kF4Onjcdg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SDKQ7ta4TTVGczgl/hcUAzOSy9p7Pe5BXAFAuvsb+Zo=; b=t3W0DIYGUbtmfwPpU4m1qmcFN2SLFQlxAvTvwYj1DNrvcBL6jZkI0kTuqKEjw319cX1YZExW/uXEBnA1hM+DcMjfqJcUiSiVCChVOn9ZcFDXyODbHLhMpV2K7PjK4Mxg5LbBUq2fzpbF4ldRZhSlRkQ7Q81MfuRk/Q6rG4ryHuo=
X-HE-Tag: 1797351780-986562
X-HE-Meta: U2FsdGVkX18Hqh3j9Wq6cJr5723NBIR7a4ez3iiKmoQuxYVIxWulML8nw/Cn79NAh6xR0Xg7HxW6BUdDwuwYeOVzD46aVWEiLXzgu2lu4dCuqLG99eu68hDDBXiw5Dl/cnv9gwempYX+muDjQvCIjLnq/h6JsMfe6ApjNWm82SXOEkTN+EHnXDY7BvHME3kx/tK6YFovP/2UUfHeAPiMI+sFtMDA31AxTl9XNNZU6zL8tBkL7Pbo/B8oTQrXaOUv9YYNyK9p3EIIJqPe9i4PzQOMTPWsiyXvv72PsXjtimH2h+d4IElddyzur/9qNaT3hq/7d3Tx6IkeM6FC1xLT1/b5NNaF5jtF545zFTrOp8O+jwEoLAZ5u+ctQ3uxAwm7zi+UzgJv+dUIbngLOujSvdpJTmOnM4RiteLqLPfh6gg=

On Tue, 15 Dec 2026 16:37:48 +0100
Gabriele Monaco <gmonaco@redhat.com> wrote:

> The unit tests use libcheck and hardcode the -lcheck flag, this however
> doesn't work on Debian derivatives.
> 
> Set the appropriate ldflags with PKG_CONFIG like it's done for
> libtraceevent and libtracefs. Adapt lib_setup to allow libraries not
> starting with lib.
> 
> Reported-by: Steven Rostedt <rostedt@goodmis.org>

Tested-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

> Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
