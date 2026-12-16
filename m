Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440996;
	b=JcLBS7fth2rcaxuXor99/qP3LMMY5lhAEYuFcGp0zEQt5OYK0Vt9xK0RLI8eWsxgErKI
	 7+P1joSvlEUAdnc4IwC70qJJakRIA7JvGIrWtxk/vK/0XXLfjHaYJa6j8Y9yUc/IeTvRv
	 RxZIobrJkn1LiYd8G5YcN92lvY7xxU7d+RNMgp4dER8X40v8t1Gp/LenvMDNb2YK1kyHR
	 EdtHnrwNEb9YAnno/KJBCx1aZWyIUbwQJY+8nccSVRrV1UUGfzyHqKSYzkJLWSQlnl04B
	 zjrz/RREgz8e+TEOWcx+RnPsXZ+4apemJLV8YqfoW1U+olU31qjYpx/92VG0J9QOPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440996;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=NlOtbo/kL0N2E/w9gXYhXb8d7lNP1rETknWwgnhXPD0=;
	b=lrVxx1j9Brd5NIHMB+WfAtpPFW5QCaI8y9GtHaDUBz+PxQHuxye7u9RZFcnqv7eP31cx
	 VwLofoaDowLQsG1sqz+hpuDAUM1YWq3j2bdCVD3ibcWnqTeZMy4pM+seb33Uc1GVPFCIy
	 fYRoMy/rbGi2vMSAaiYso9AI6nYbVB+DGnnIPGoa1p3LUBz4vCTZnF/PNd0qjPmxDXxTe
	 wE2CXYm2l5DkS5O5kX5zBpLIue+2odWoQKidNPk2g4oDUuuBDd5rCpR9da3RkvDYwhdr/
	 2Acml5axXe6UqTAO9J5O4wQ9VH7HOJec0cJl6UZWSN7QdSJ+6qpQ7EZKqBYNpMp1Wgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WxPtUV6n;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC63B606A322;
	Wed, 16 Dec 2026 17:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC63B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WxPtUV6n
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C6043C0A95;
	Wed, 16 Dec 2026 17:09:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id F3DBC32;
	Wed, 16 Dec 2026 17:09:46 +0000 (UTC)
Date: Wed, 16 Dec 2026 12:09:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "mhiramat@kernel.org" <mhiramat@kernel.org>,
 "mathieu.desnoyers@efficios.com" <mathieu.desnoyers@efficios.com>,
 "mason@kernel.org" <mason@kernel.org>, "linux-trace-kernel@vger.kernel.org"
 <linux-trace-kernel@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] tracing: fprobe: Skip coming modules in
 filter_match_callback()
Message-ID: <20261216120945.536bd474@gandalf.local.home>
In-Reply-To: <DM5PR20MB2134ECD8B34B65BA4E7DCB3DD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134ECD8B34B65BA4E7DCB3DD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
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
X-Rspamd-Queue-Id: F3DBC32
X-Rspamd-Server: rspamout08
X-Stat-Signature: kuu4amas4e93yr6fsq4ee73jozstymto
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19ddLYbTsd+Z3HECTx22ptCBg3UsUxwJbg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=NlOtbo/kL0N2E/w9gXYhXb8d7lNP1rETknWwgnhXPD0=; b=WxPtUV6nug1qZtVWhmDoEFTfJnqLVq5JMhv5H3o6ySwdxempIh6dZTnuUkQ2IX0/N7FOL2X65q5TanpHgAhTKmgnrwoUHjjQ1xgBTEHtsQwaXa8KOQoES0x6YjJbz0NUYtNhzQjQREz5G3ISv1NzWC4AtNTiaktLrgnVxJUMCko=
X-HE-Tag: 1797440986-206345
X-HE-Meta: U2FsdGVkX1/jV4QMEw8/A8DNpxvACMR4F0mC/TN1j3nvYIqKDWqknxYdQ/IwPqvK562iLcJGiVXNrAdXMaXlFSBgLKbq4ymW1GJH/wLFYpciP2CPJSYqzHvHn/LadOQU+n4+K2cnQBao94AT7j+jeZUwUgJxPN2PtDuCnT1cWBn9OUxE14txvVeayWuvV5d4m1wERPOUbeExeDW3Xvo8LDCqjswHxYjSzkQV7Gu0unYQpE4lIrRQMZSTSOI6SL6rKn2jtsehzXiUpWMm2COC9j3dGTvM/st0lw//9p3Zd1wLXfy2Nw0slEOt+NMDeuzElgH1E+Rl8aZlz1g+hec/89aN4u949JRi

On Wed, 16 Dec 2026 11:28:46 +0000
lite luna <NicoleBarnes6102@outlook.com> wrote:

> The Dec 7 review of related trace-event and module-core proposals flagged
> filter_match_callback() among unfixed callers. If Chris Mason's proposed
> strong_try_module_get() helper [1] lands first, this check can switch to
> strong_try_module_get(mod).

This can wait until Chris Mason's work lands.

-- Steve
