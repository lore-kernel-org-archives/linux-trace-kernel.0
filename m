Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797156686;
	b=VtXr7ryvHNP60ZVe9Jqvx+m9mzND85a5iArgVMnMWde55fedJ2GOThqg5nxG5kb35IRN
	 Hq6MVRsy5becfIU3b79i/pwNoAWPBxVQvmh0nYHhs3YW/x0MPYeKkMr3HzReTcApEViUY
	 7IMm2WfssDeVoDJoiHM0VOOPtA5vNBeN5kxpgYYTS75+3smUbE1En5PQSiuR6RJc861Zy
	 vs4oh6PpW00lneXEAPxtqO531qJB4WCSwinebbV329ar3lB9t/EPiO4Isq6tLa1sAAxcN
	 ZjMJXlTairKOcH8F9oirL5v3xV/ocUyFLSn2xyOGy9yqHkDdm3myLq6RC8HDjoBYQ7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156686;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gFOhNW8SqaZauROcxVLv/QRnzECtN/VZLsTAnh8mS/g=;
	b=37uJ3fJ6diqpVSyqjHwFRDqn2O3AXKEjNFUh5uzFu8tWFVRu9PM+nv4xs8bljmOdFUMJ
	 lpSLu9VuVefaZMuT4jG/T/MUZBLzw7fKEtrk+4aUC6ezT7BRr67d1iReJ20nBg8BlMiOa
	 2oUAxM91LJu7jVq2BHvAoKaUCbxZtFvA+1PpfZmHiII7iAlaXdxwj6MnzlXE8JSoC1vrk
	 57U9mEg0IknyuadfNVb+bf2lmesg5XO/EurR58/qUe1+fPTCPc8K8LOXiC969TRm0Lxag
	 aGIT/uSMW0+VZ6VfVn41XGJ4wf1gZTD5GX4fJ0xHJNGOoRGhtU9V6+CQlP9TJCK4qpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=s.mail.nagoya-u.ac.jp;
	spf=pass smtp.mailfrom=s.mail.nagoya-u.ac.jp;
	dkim=pass header.d=s.mail.nagoya-u.ac.jp header.i=@s.mail.nagoya-u.ac.jp header.a=rsa-sha256 header.s=selector1 header.b=WeDCzBNM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.129
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021129.outbound.protection.outlook.com [52.101.125.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C839D606A6A2;
	Sun, 13 Dec 2026 10:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C839D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=s.mail.nagoya-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=s.mail.nagoya-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=s.mail.nagoya-u.ac.jp header.i=@s.mail.nagoya-u.ac.jp header.a=rsa-sha256 header.s=selector1 header.b=WeDCzBNM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qVMiHeST6tLOLsb6KbI2z+D1cZC9nPperRn8SjiW6vDlibTY1vmlbXwqcGDzC/LKc+4DVhDKf/9OJrTIfXiD3UhXHWAw+41xc44u48Y69POqbDx4eg/6PvAAJ1ESdujYvgOusEM5rjobdSyjCYKbmU2PD9NiVi4rGmCHlzzNYThSTHwvWgk3Ag17ct+t35K150JkHfDOPDbbZwFjK7KuSkJD6dD6dhqwuRDFA3vLhQcZu4Xb8IyBUBUms+QPV1HSJz1cKV3BvoQnx7Q/ES5pgRSRcjP6DnFKk4cZXRo8G2QbeShBfgGJeZsQa8jTs9Wvq5nSxCB4EmfiEGgz5KHHTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gFOhNW8SqaZauROcxVLv/QRnzECtN/VZLsTAnh8mS/g=;
 b=ezqdv16Q1OrmKSXpdkjB//IBNqP85C2o0UMlT2wDhpbHbIO45BqpkBujSfFW/HhFiZpwEUhmyl1Ht+tFQcJ1uLYWvRJRj2kleB3VmVE9PD0cY0Wv3mvplCfkhbbj/fChabbSyUQbP+27ZJqOoJQKzJyfvinzvtkDbsjxx4h27lXd5ua/dzyoLLUiMRYUr6yDCkEa3zTRRmVUTiXdic/S9xq7KVV+Qqkclcyu2SIfglLJ7BECsCNfcRLLC1Pv0ozABjJAInfNJqc4ORUSPTM5MGzTOesdMLommx32R3J7tff/bvA1W2Dld4QVGh9REAAX6dxcWzz1Nr7WNhuosX69pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=s.mail.nagoya-u.ac.jp; dmarc=pass action=none
 header.from=s.mail.nagoya-u.ac.jp; dkim=pass header.d=s.mail.nagoya-u.ac.jp;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=s.mail.nagoya-u.ac.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gFOhNW8SqaZauROcxVLv/QRnzECtN/VZLsTAnh8mS/g=;
 b=WeDCzBNM8GItszZuz3ZMxniIpPSHQmRqugWX1jfmTSAuhxcjU40UolP2A1Y0YKTt2Jtmx+lSC8u0a7hO4mLWKrZyzWlQSWOw/ZnnA1P7PPsG7/IMwD6m7WFMhtY80CK3RdVWOXBfbuckVuy//bFQb+3sBm4AE0yIYr5XwhdA9C1+7tmXywufwG0yGeiZ8zZEwGHO2pk2B9N0KSVRoi2St0th7CkCTY9s2C+bdZn6lwVRSWcU1ETDaudCn/AFBmH4MZjpMByDQfosIK5XE+Pbnjz2lkcPTKPPnLvB8pP67gkI/7fuRdc/BIWM8KPs3SfGdkxSQ6X82gUWEYCIFoGHtA==
Received: from OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:463::5)
 by TY7P286MB5449.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:1f3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 10:11:21 +0000
Received: from OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
 ([fe80::25b0:dd4b:173f:84ce]) by OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
 ([fe80::25b0:dd4b:173f:84ce%5]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 10:11:21 +0000
From: ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
To: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>, "H. Peter
 Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman
	<eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan
	<shuah@kernel.org>, ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Thread-Topic: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Thread-Index: AQHdiowvh57zP+yBuECKqAZr/odIErdavtpx
Date: Sun, 13 Dec 2026 10:11:21 +0000
Message-ID:
 <OS7P286MB77628F88BD112B5F07D1558398512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
References: <20261213-uprobe-endbr-v1-0-ec0c9b2a0183@s.mail.nagoya-u.ac.jp>
In-Reply-To: <20261213-uprobe-endbr-v1-0-ec0c9b2a0183@s.mail.nagoya-u.ac.jp>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=s.mail.nagoya-u.ac.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7P286MB7762:EE_|TY7P286MB5449:EE_
x-ms-office365-filtering-correlation-id: b86b5187-ef18-470e-3806-08df59016fe7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|786006|23010399003|376014|7416014|366016|18002099003|22082099003|38070700021|921020|10067099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 +BuWADo/gMobYJNcwf0c7JEchLaYudkXSrUWRAQoBDiQ08kvqu/wEt9LH7xn7CFM6Tq1s+iEp7lRnZJmy6AWXf3v9rZu724UabnLN5t3qSX1+lOmEoGaCDZ0YS36cd8FcYmYvYmmH6dWxDsmKTvyaCIDdp4SS/OkOVApWT8ixuWNr0NhbXGSSGItmgQ1f2d2bhudllbXSMwL33RxVp9Ijud8xPGIpXh8BFzNErPGLL8byK6ZuGG5OmUA0fkh4Mk1L6NLuA8wMm00OVVjXKjZkWSeKI+Z0y15qKsEKFpwcG/2q8JwBj2w6vexcNuX4LMzNvqO0zfIyjf5SKp8bHhBgj0phiaQEGaPp4RskrO5G4f306ug6gLF83jfvHnj8mWG+5GYPBOK+hRPkKd7Iz68ne50StbvPVWU5ynCQ4yRSEGV4yxifBupCJdCM6smcQ0u5YAt4dHpWaG8q06Md4lrJBzABHvoB0ldbl8Q2kKOaiA1Jwdboak2v0NX/+Lxf8kiCMQW7giz4Y0ibPAFHGT2ignfxN9GVDI6ADJiWvSPi+F/1lnUfIcANkOWOLKA2Bczk3PrgTLEt9rjDD7xFXl4hl9wrKFoLvR+/JKqSYW6O/SMWSKvQlnf3m+jsEIc+Ew8cJAUuozoyt8tFtqUO2Levz/kkbGDdLAT0nqnct64NueUnf0yc2eN89rufXeYsN40
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(38070700021)(921020)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?ekl1Y2t6NzhJRTJhNUUwWStWUGJPcGh2QzdHV1pKZ050WlhtSFZ0RFdXUHRi?=
 =?gb2312?B?c01vWE5TbHFadEVkaFVLYnB3NjZ1Qjhnell3MnNmQmZHa1VJN1lobDJYOWpI?=
 =?gb2312?B?KzVsYzJDQ016WVRBRmc1TVBLRnc0NjZpM28wN3RoWUVhV2lPM3g2TTE5aHRa?=
 =?gb2312?B?KzdOSXp0U3JQNVhnbmRoSFZJMm80NU9QVUswenhRNWR4b1JGTWlTU2RBbkVC?=
 =?gb2312?B?SEZBYmhXL1hIRU5nYncrbGJkQ3ZkQXZCYTdVZzdpMlpRajJaTEdqVVgzN2Qv?=
 =?gb2312?B?ZndBV2FGMy9pZDg2NmxyUnJ4bkExL1c3MmVmeXRkY0d6Z0xiRDZwajI2M0w2?=
 =?gb2312?B?czlZVDlxeWZzdy9oaXRWUmtEcVBkZUwrZ0NYT2FWZ2trQkd0SEJNTUlxSXh6?=
 =?gb2312?B?ankxRUN4Tm13RHdLaEF5Y1NSd2J5Z1d6M3JuVHBmcVNudFl6UDBHeEEwQTNL?=
 =?gb2312?B?dDVFQkVrOGZ1c3lSalRCOFFjcEcyZU41aGVWSjlDbGk0WGxKTVpXYnhValJi?=
 =?gb2312?B?Y0MyN3FoUm5pTU1oVFlnZnlBc3hMbUMxU29MMVIvRVJvdjhlREl1U0VUNVhH?=
 =?gb2312?B?WkV0MGhJSUFIbkU4dGYxeFE4ZHlUb0dZeXovRVhreEZmL2xiNkRFdGhXM0hM?=
 =?gb2312?B?UDBYTkZvU2F1Rit6NnFJY3FmVnBycXV0WDZWd1FicEZtODRRM052dTJURUpk?=
 =?gb2312?B?NEJYSnc5VCswMEw5T0R6RW1mVzZBRGdJNlAxc1dRUmpIcmI5dzYwSmhxb2NN?=
 =?gb2312?B?Sm1rS0VXL0dxNUlFelNTODl0ZElJdkZvaWhaK3RhSWg3MDNsS0RYeXJiRElV?=
 =?gb2312?B?cFkwUjl2SzVLVFdNQ3VBVEt0NHBZM2xqcVBKVXFXV0tYalR3WFFlbEpXa0RN?=
 =?gb2312?B?MTN0SVUyOTZRUzRIQmp4dTFROW03WmpyYUpJQzBKakM4Mnd0cjJuWWhSa1Fw?=
 =?gb2312?B?MFN3b0J2bWNyREY5UEZUSllCc2JDamRtditKcXdGWXNzdERrcjYvYTZTbzB0?=
 =?gb2312?B?M3VrSCtEOFdhNFdaV2lFNU1FOE9XRUxDekN1NHhtMmw0SE4wVWk1a3lGcDN5?=
 =?gb2312?B?ZXpFM0w3L3dxRW1BQXMyaEZnMW5nZTk0Z3REV0hnc3ordEozUis2c3ZCSVMy?=
 =?gb2312?B?ZU1SbE5FQXJXR01IaXg5Y0h5a3c0TVFWTzRBMXZSbEJSRWs5N0VTWmoxRTBM?=
 =?gb2312?B?bTl5TDMyODV5UkJPQTEvZllKSnhnQmtxcHE4QWVERGxsUWsySEd0K0JUUDBE?=
 =?gb2312?B?TFd3eHpxMEFCMlhwN2dUUCtobUUzbG5LYXpoaTNhN3RzeXVaRkZVS3BUdEZD?=
 =?gb2312?B?MHRUZnI0YmIzczIvbDBubStLZDE2aG5Pc3ZFdUphYnhnQzhuZU91TFA3MXZh?=
 =?gb2312?B?N1NvYnBsVWJOa29SM3RvU0lvMDIvYWZ4cjg2YWZ2VVlhVXhERkRTL1ZmOTl4?=
 =?gb2312?B?VVZXYndoRXVqV2F0NlVodis2NzZaZEs1UUUxUWQrQTlnc3FKRFNDNFRuN0JN?=
 =?gb2312?B?UE9CZE9mblM5b0h6TDZUVHdtK3Z3cUxCRG1ROUVoelpSUEdYRUtiQnNHWUNr?=
 =?gb2312?B?ZHJ6SXplZlpQQzhnM1lSNWVkdFQ3czhWa3FZbzltVUc4TTZpZWxzakVWeUdD?=
 =?gb2312?B?a2w2VFc1MnB3RWtnK2twWStPOHlCU0hJSWNoT3NiK2FNOFJkZlFraTZmeWpE?=
 =?gb2312?B?WmtObU1tcVZ2N1Bzc3drbE1acGxqYk4xRUl1MXdmbU9QQSthTHJpRFBYcE1Q?=
 =?gb2312?B?R3RTQUFndUVlVy8rUVlsR0hNa2dEa0VrcXJVVlRqYUxYM0FYd2JRN2pmRGF1?=
 =?gb2312?B?M2JMQWdSekJOR0c0T2c3bkVqT1RZQlRnMUpWbTBKS1pKUDcvbXdMSmttUjg2?=
 =?gb2312?B?cmQ3L2lvMmE1MjlQRTg4K2hqdVdCNkhtSllIU1Z2K0FkWDExQTBVYVRsYUxJ?=
 =?gb2312?B?QXN0bGhSVGkrYndvMzFuR3Z0ak1RUHQ0b2FrdWlZb1Q1emlSQVAvZmcxQjFX?=
 =?gb2312?B?U2dkK1ptUmhIRTQzNHhqM1VaaC91VDJVblVMREh2ZXhMMnVQNU1aSEppdXpx?=
 =?gb2312?B?VjI4dXZaNFhZSUhDSWdmcVArMmpIaDZNS25QMFZqRlBkRCsxQjJYL0JSdFBq?=
 =?gb2312?B?T1VNWEk1U0JwZWhJa2Y2ZVVtaDZ5VzZqakFYUG05QjkrU3I0YWR2dG0yQ2E4?=
 =?gb2312?B?d1JObmplZU0yU1ZDZEpGU2dVNWU5eUlTN1V2TnFDRlZycWE4UHRGUi9HTzdZ?=
 =?gb2312?B?cWNRemhVWTNGREUrVEV0ZytJVGI2MlA5TGlJaUExWnFEaG9ncVkwT2JQS25F?=
 =?gb2312?B?RTJwR2UyaG42ZnFjOGhzTGF4RTJ0dUMxcHBkM21PNy9xQ0ZKc3ZZZz09?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: s.mail.nagoya-u.ac.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b86b5187-ef18-470e-3806-08df59016fe7
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 10:11:21.6958
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f54b283-22ed-4a3c-a944-75f755e58306
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: y2ubN9jHy/tSFOQD510H2Sjj/ZTwzjLhI7UcjNB4Tc1EYe/Kvcvd4o9xzzLz+san//o95voPkpPyVy5QP4yxkSRvrbc6olWaZy0CNpI9YRk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB5449

SGkgYWxsLAoKSSBqdXN0IG5vdGljZWQgdGhhdCBhIG5lYXJseSBpZGVudGljYWwgcGF0Y2ggd2Fz
IGFscmVhZHkgcG9zdGVkIGxhc3QKbW9udGggYW5kIE5BS2VkIGJ5IFBldGVyIGR1ZSB0byB1cGNv
bWluZyB1c2Vyc3BhY2UgSUJUIHN1cHBvcnQgWzFdLgoKUGxlYXNlIGlnbm9yZSBhbmQgZHJvcCB0
aGlzIHNlcmllcy4gU29ycnkgZm9yIHRoZSBub2lzZSEKCk91dCBvZiBjdXJpb3NpdHksIHdpdGgg
dXNlcnNwYWNlIElCVCBpbiBtaW5kLCBpcyB0aGUgZXhwZWN0ZWQgZGlyZWN0aW9uCmZvciB1c2Vy
c3BhY2UgdHJhY2VycyAocGVyZiwgbGliYnBmLCBldGMuKSB0byBwbGFjZSBmdW5jdGlvbi1lbnRy
eQp1cHJvYmVzIHBhc3QgRU5EQlIgKCs0KSwgb3IgZm9yIHRoZSBrZXJuZWwgdG8gZXZlbnR1YWxs
eSByZWplY3QvYWRqdXN0CnByb2JlcyBvbiBFTkRCUiAoc2ltaWxhciB0byBrcHJvYmVzKT8KClsx
XSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMTItdXByb2JlLWVuZGJyLXYxLTEt
Mjg0YTQ3YTVhZTNlQGdtYWlsLmNvbS8KClRoYW5rcywKWmhlbmd5aQ==
