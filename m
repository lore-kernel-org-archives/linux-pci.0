Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012797;
	b=j65Bm+QCD1naui6O5GwsubJ+7whKNKt08uIxSwT5HdE/LisNgf8xzr82hoBhU+MCzHfb
	 oPT1Me4c2XVB0loXLBt9qzGkydv3CNfy+QTuU/zRf24D+nBVkR4FOHVJUuru3Xoi3Ey0W
	 LP5bMiyHYhF5pzl1a9SsLU/yyOxblXMTtSoRXw//k5VjdoGbwo9PVE80rVQg6qOZD8+6f
	 QPCCuSQa6qJZL3EkdUoLTuUyrI5jUqTdcwyy0cYJ2pNAVFW0cBtzLOkWsWLLqk4Lge054
	 qcOhjhTCCLltcjZcp6DXY8b50c1+VDoy2EFQA6wcMRyc5kWJrpcKfkxn5GKA/PzAWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
	b=ivRtS/NLO0Im9U/Zh4UFwZrGzcehDXcnOvmfXANeHhklPO5zJnRZmbMzKxE2tuT0Ywx9
	 +oGJ7y5GHAUs9EAo+fTbC/E1BaGcwZw70cYqfS8/VJYd4gca6L+NnxIJeoGUoamSVEoY0
	 48IZ3DJneWNSUQID2otJb46geq8BHIhEOmGfKznya8mK7dSUI9e7QpWMpIN9f1E+lnKFR
	 N8U9o4GYD5LagbU0jp2Aw5BmXxoOBBS4guQK4I5Ax+/la5recPJoRgpVByabZmC2MO3z4
	 biQ27I1mkxxn2feuMlHZ45X2FaFs4YiCEZ0LQudC/J42cliFhGKwkVz/6wx0RvKWbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fPGfAM+M;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45590606A325
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 18:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45590606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fPGfAM+M
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f020d0169eso6309705ad.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797012797; x=1797617597; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=fPGfAM+MUhfY6YVYXKKQ/qB7GPqMXEJ53rskCclX+nTV7tARU0x1gtf4lnh4VSMmjp
         0Hlb7s3u5uRiseQL4VixQE8un63REya6dqHCDcQankBKKeNl2TYZ6YsDn5LUc1l3i6V9
         5yBNrnXdIHokjst6eo38JGSWy7msiquF5OW5Tj1k2tBkk3vO5LUQD6d5cJnOx8EoyJHQ
         YuySD2W3mTkInAqsnPEEfMSPd3qs8B1UK9LPnzoN97SWjv6/iQ7BDmoGqoCo1uFltRop
         6xgk/HunLgXRbznwpe6yjUfqxwvDkoymM3/MRIPjKEQpT7EWlfsK5MmErywn90gri7TT
         SpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012797; x=1797617597;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=SzcFqsywZGa+4ShXoRtOLPDpyy6epMio+OzYpzaxg14SGSwQt1KauAzcTrgKmZ8ZkZ
         J3l1RFVknvXdMcIQziML4uqVPXfyo0xcSEQAq98H/faI/N7GirsxRMYbxLNW7YDttvfh
         BGZRLok1XT0WkS/KXIzq+ZSEuZLz/dEBfmJPoUyFQKjdnf8GoV8J0dkk75QKyXTx05+m
         MXskVTGB6GlJMx8OsuSFXoEjy47HKBTDxA5pxy2FlczbInn6GmwB3L1lMqHUb5Of2jDk
         2890W3bHtXe05Ooi7TWKDVUVUoo3m9JsMI1QGA5nVkEgJgss2/lhW96bZZ7gHp7PYyj9
         2NgA==
X-Forwarded-Encrypted: i=1; AL+hErFB/uxjj6OmFhozyFJbka8Z5sDfi2FuZAXwCp5k8skYNtDfWRaSifw8N0EmXNQ2agOncz2AlLWii8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL+Dzu59Apw+GiSx48uwQ6Ex/NuuzkjY+zzZI+1vsu/cDU5lBg
	5gey5Kpi2iYGeYeSyHyOekkVF9wwQ7FiazmEnpXgW/RMykr08JRbPGIe8BmLgXkCGw==
X-Gm-Gg: AZFdTZeCvi80DiHCXny9hEBO+uUgOlvKMEmPyCobh4PTHpn2oRxB3CujzmHQVeSs31t
	PfHs5s2cQAS8voqIVIbJA2GgrrTQ8sTxu8ipCbtl9lqstiYAgcUY3XWdYcfOZK8Gk+eVWbEoir8
	3Q8fUw9r1vetyR2W5pAX0R0NPq+KA6u4kUhrjk/yqbdcFFc2kG4/2/K0J4ny+GE3jxrrNYPgxa1
	uUu49gkApLWevJVHudu09lICu2GlD0DwqQLj0beGlqh67O4p08MJWO0RlhMHgow4F6oVASVKzNt
	FUjWksm3fe6YoGPybjkfs0X2dHvPeMTI/oJXNUGU0q57BYnJQU6jNOKjINOQeraxevyMfuyrZxa
	sXMrPP2BTah5d74YWs6mjVOOEJCxLhUQ+88timQQQfrCbsFCjhbWdbzbA/GrD/wq2HDHR2UIrcW
	QvBL4T5B1kIYAk0cDbNYrKjMw0Y/pSrx4l6kpXc4i31QkyYahz11aHird5+fk4e9BxITE1+HSZV
	q2pu+1wY3SvpKf139k/YeWS9l/aV1y34npKg08G+plZssAwbvhd8GuBZg3npPiEakOFyXnGHI0I
	oVKuEDAISdd/oXjh4HmUsevVNx3xZaQB/LBdvc9mfSHF1dLmnPgdWtDjLVSeDVM4DhWuBC+JIdD
	MBwnmgiKCJw==
X-Received: by 2002:a17:903:2b0c:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f47bc42876mr39937765ad.45.1797012796141;
        Fri, 11 Dec 2026 10:13:16 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm23776465ad.5.2026.12.11.10.13.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:13:15 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:13:14 -0800
Message-Id: <DNI3VD8KKTYH.OUB0S41QAKTU@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>

On Fri Dec 11, 2026 at 8:09 AM PST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been par=
t
>> > of the series) this looks dangerous enough to not be exported globally=
.
>>=20
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

For this series, I'll drop this patch in v2 and make the test driver
built-in instead, as drivers/pci/liveupdate_test.c behind a new
CONFIG_PCI_LIVEUPDATE_TEST option, so the selftests won't need any new
exports.

This patch is also part of the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports. Is your
preference to use EXPORT_SYMBOL_FOR_MODULES() there?

On the concern itself, couldn't a malicious module that is already
loaded corrupt the next kernel with or without Live Update, e.g. by
modifying the kexec image in memory? And that is a broader attack
surface since it affects normal kexec (withou Live Update) as well.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com=
/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@g=
oogle.com/
