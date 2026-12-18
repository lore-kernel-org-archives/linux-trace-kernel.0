Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585540;
	b=tt0wennCqFge59H+zpB9NtcesvQiCfHMEA+sr0MgVweYdY4+A/xxOLJKjKvrV14zyrB/
	 Ghb3qhHBZh1JV0Unj5qmSmyEp5dCAJaNWtNcHA/kJr54H8YFCCd+ObVxb13vCFzoU80oy
	 eIbu5rmShWFeT6n4iZs+uHU4CyTLXpYoiVDttejx3BmZ5QkcgoPqdO86rQtOaVvpkUaqM
	 ZbHqxovsbIXd9MUDUZx40hYd2QojU8tCNO1HO6glBNw5DjuOJbLzxeu5gtfVFNxp90duj
	 LGTKL1r3pUY7DjEceXBzxgQYO4WJr5Gw+pbtcWyrWrc3/QMTl/8MdI4gDVLTPkiugJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585540;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
	b=NuaRL3N9VyvnpCdFtETzNtXunMC5imz+IGRgjDZkCJXuER9ax9xiL1KFzIKoCEzbuc3U
	 PgzFcKjR2gmkKML/do3tS4pO5oOfLKvfSt/rj2DECq5E5nqccCKNlLUg6xBDS9O6hJHAf
	 P+HRu6Z2Z2iElbgPHKVvzNtpcK+vYYAzIYh92iuJJTpPB+McsbUIzVueR+tPTx6S+9o15
	 O5Mqu0znLgAOh9alK4C+vHifOvakJF2Y3SH9ZQpp5j2FTXHzHlYmauR6XIwKEQ9r1jNSF
	 8UL6lqxETbEo+hZ50FyHH/Im2dMMjPr65MyxLw7BwA8gVe6EyeR2Lx0CA+NQ8A35irQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cu3I8sFV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17798606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17798606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cu3I8sFV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
	b=cu3I8sFVroEb+ObTqSnJv5XhEI0AWPRpflk7gArten3/7zJt9t2XLTgT/CROQ7UNzmLPnj
	jdxHf1KP3gURNlwKZFbpULZAU3X/eauyxN0Afbw+tf8ab1GRxj7ZMBDi+MjyA2qw3P01wC
	630rGYWupmVEDsL8EA72+5MK8kU4ZDo=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-Z2Wvs_GXO0a-hIsri_k9wQ-1; Fri, 18 Dec 2026 09:18:57 +0000
X-MC-Unique: Z2Wvs_GXO0a-hIsri_k9wQ-1
X-Mimecast-MFC-AGG-ID: Z2Wvs_GXO0a-hIsri_k9wQ_1797585536
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso13010025e9.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:18:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585536; x=1798190336;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
        b=O7teoU08JXUVFy9hsjXG1H+eGF4EqonQykKqN/2dX2jYST5unn33/aD6rX7gNHyTTy
         2d4ttYZThsLimiMav8oyQ5uMtEiMPCMbPklyVpH0qWP6vkYifoT3cfA/wizFpXd7a74X
         N8yBz0G2r20B1egRFO4QpkcXqrFe/Qmrrv2ACS+JYAKExJclL3/vzqr9DwQmz8UwtBNu
         WLX3mwh8mh5HuCgKV2j+15Tx5kon30MaVXKTQ11amO+jMNRGlxpu1WmHZHZwU/yd2YJq
         AmjYFBvcrOqHMRoaV+wqYTb9rTiD5IM1hbS6tjAiZcX5zaSSvYoaF4+Mgjw8BpAp+vrp
         u+tw==
X-Forwarded-Encrypted: i=1; AL+hErEvunPyGoC8jmkdqgHwnUS73tC/KDFoXHOsahYlkG0+6REmq14PKZE1/pQGpOXZEYQEvchg1ez7dz88qrjpobBwi6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs+KbxuWAvA1pp0Fc+JePLElEjk9Ot8AAnoRrgS18Ib3Ooe3Pf
	2WoVb3GzO8Fbnvst5OT+Z7oe9l55c/M3yUj/aDpTuiiPTZR676xwHK4tJkyt5/5sbYzOha93z4X
	qbj8uFqZSsWpF6N3MFzBPJLkWZCSvSR0Eh8hyAThhuQ+8CHpYq5LjZ1yyDg/j+4PdfkkocIdrIg
	==
X-Gm-Gg: AZFdTZcYuBBDLf35FERM8+qQQ5TJSQY4NapiW5DoZ1ktEMRuhxvi77XLeO3Q+BqmSrw
	UizG5oH1bFIP55O1ZYRnfR2ewfEjbhqrTLTdHflLO8eOAXQNaF5Nu+O7ti9qYqGWgxYhupd37w0
	cfb5fNs+g2bEDStcbUcDzqaOf2pdr2VikkgRiTEJjeZ9N5nTQS8UlLqa9c+pRXNvQ3KAfd+uyHZ
	tX5uiExSuqJbP8RW1oRBjxKRQm+Pde/EykdkE/K9IfUykogvUxutdOu5bBpc8V2C8rP5ndLZm4q
	enog3jN9bhVQ+NO3R2beCq59RMGeSCcFP7jnpDRud4pBL39awp0MhJSAgT3xQHwfNF1F54DugRM
	/htwrmMyyqqqo10Dn1MWFrWqmPSPIchKPUrltDA7kChqB5NR+N0bag8JO+A==
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr76261615e9.1.1797585536255;
        Fri, 18 Dec 2026 01:18:56 -0800 (PST)
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr76261205e9.1.1797585535851;
        Fri, 18 Dec 2026 01:18:55 -0800 (PST)
Received: from [127.0.0.1] ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm17478115f8f.27.2026.12.18.01.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:18:55 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: namcao@linutronix.de
Cc: linux-kernel@vger.kernel.org, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, kmehltretter@gmail.com, wen.yang@linux.dev
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
Message-ID: <hylki-zuAogQgDO5R6Bvxmyk@redhat.com>
In-Reply-To: <87cxrek5t2.fsf@yellow.woof>
References: <20261201073453.56226-2-gmonaco@redhat.com>
 <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
 <87cxrek5t2.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:18:54 +0000
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jNrrkb1Dyk85dA6d98rukhq0cn4rc_HTEjMB0jOQKeE_1797585536
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 6 Dec 2026 at 12:27, Nam Cao wrote:

> Gabriele Monaco <gmonaco@redhat.com> writes:
>> This approach is yet again opening a can of worms..
>
> Agree. I feel these three flags will create a maze to maintain. And
> likely they are introducing new issues.

I'm afraid we cannot avoid the maze.
Essentially the /easy/ way to do this is to attach a newtask handler=20
and keep on initialising old tasks with a scan holding the tasklist=20
read lock.

Problem is, the tracepoint handler is fired without such lock. so:
  * timer initialisation could race and corrupt things
  * timer reset on destruction could run before the task initialised

So essentially we'd need locks/flags for both initialisation=20
reservation (some cmpxghg) and completed. Back at square one.

Initialise in the rv_task_fork() hook would probably avoid that, but=20
requires a heavy redesign, it's kernel-only, and would essentially=20
allow some arbitrary code to run in the scheduler hot path. I don't=20
quite like that.

Note that this race is possible also for LTL, though in the worst case=20
you get a corrupted but valid monitor state, and you don't even need a=20
cleanup hook.

Also, these races can happen, but are obviously rare.

I'm kinda running out of ideas and am again leaning towards the lazy=20
initialisation with flags introduced in this patch.

What do you guys think?
Gabriele
