Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078176;
	b=nrtzPIFc/lBr0zMa29zkA4WDMEji6CitVenJQC4Q71gjYi1JyCDauAeV/10p7ULHVJAP
	 jTLys1yc6Dk0DBkKdsAhh+qYYBb3fuTiXM/ODSNJC4qVmDFDdhQwVytzF5mHB4KCMqcLC
	 mNRgNJL1Iq93mOu5qCF9pLvJ4szu2GfB/GTZMtGe+KlxL1ql6RN0rWQrC9Gqo3GslLgxy
	 oE1mKvLFJm5dpPcLVUvamIghExKZLx3jjJWDViQBry9Ho0qoBlFEIP45Cp526fRUG3tzx
	 fWfOYku0KioiUBELV5b2KV3IYiivkf/hlnKbgYiCFQbQZk8sVP8qu57nG0gsPPABWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
	b=goj7iIqtGFh2fMga00WYYwOXaehFfHyNu6EsvPg8aOtUsn+0wC+4an80eQZNZO6vlp1+
	 bo88ogY8HjXHJ89TbZgnXXDaAfKqSNxYAbrqq13Ftg6+DN8ehlzx4sLIsaev820DSbOJ7
	 PShA2gE/eiGI1IqOfxarAv1Ucu4AX5B8kSuan1FZG67UZxnsGJXkbqO1NSeaktnfQaFjo
	 I3Lz815K/M70cOZ8z6TzUxkJvOLryU7UDcv9hQtcJKZBwJZBim14U/YHBI7qkIrJA+OTA
	 euKBxyZzzHwGHtFsTsmqpG0CykvEi9KBKnZ939PtbsF+wG350Yf7tQv7CbRLjBDZucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0754606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0754606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so989494b3a.1
        for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 04:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078175; x=1797682975; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=ULJ7QSi5NfGdJbFJitdVStPI3tEX8VGeSdeEEEffSo5NKr+jNlS3bExYh+tmPdon/E
         fEfMPm+8VEqUjT/zvy9nndKyYw34sLoXsgogHvjeQO6jzMvvOLJudmPPzzCkznizpIJ+
         Kug0GVfs1m1Z+x9Bn40rPHCVaK/nLk66sYR3GH9hwwQSNfTgTdzv2LxrLVqFRrF4rxrl
         XjH2hPEcY0lSZVhQxD49Z8xN0JCwExZVBcaHfdAua3VB7gJ+ToBgwCgjwc/WGIsaGNVh
         5hQWk6g032qk48V7HLUDCwfVL9WrZ2ozzSLoKuTkDcUYGEHfgnjRAxbGmlFDIVWFikQU
         iL+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078175; x=1797682975;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=pIHuqKQYQkwYvQIXMuw7MZsTKE000y7q6JgTRoACn5+mOVKKAFiT7TKoBj5LdfECro
         aTmMb1E/ofJax2eM/KleiUeGaB4G4XdVu3uptqm/avaD0CyKzl3etq1VQDYfuFjd4lT5
         lOh+zOzgNlT9bXmJsjhfOazx0CeoTusPexQNR5NQQzxdwqzit/KXqV7nRcIbICsPUyWD
         8LQuOYJ6H7aq4BK0W3BofdIfCn2NPe0NnO6bPKIFjMavHeB4X0q76o5R+CI2oHdiCPTN
         JItVXPjIxcnImhSV94hfDSgN0+LHHpjvoiB/A6/VnzefDU6RtZ2aonB8B+w1Ps7b3Kt9
         /cag==
X-Forwarded-Encrypted: i=1; AL+hErHDt5FW2AP23ECbX6sQZH/cDSgpnqQTnrUKogwrqgXqZIMaOeU1CCtEiatO2HV0sDm5j3J1XANXKro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl6RsDDf39d5Fx+bxBZDVzWmG13RqrwgShvyx8TclyHeNc6gHY
	szKwfNM26joUK7iSqV8Zaw0BMh1ZC02+BhjmQel2gJO13pGj5suls1jL
X-Gm-Gg: AZFdTZf64yF3jT5l9SVbaj5U1eUBjPzKAvOAR2HhuuE2eG54EPBdXbCdcFwwvyv2mAT
	cVfbwDA2EexLydYrS8t4wA6HEtKMOft7i+hY177qhiIeFpxv56ZvKNZlTt4icqpSMcJaIxG099M
	UyQPsRaCgZOjIO3lCTq7o/l12ULwIU/SB0x/JnEMLY0LrpyA3/ZUBn6bFDIqBXzc/WQ1qv92Lbd
	j+csGROnL4ViAlnOCtWBy13YtUZQbONaf5zeZmwo0zu+Se5GgMDc6H4Y+BQAk58Sa5HI+QS/wBd
	SPIqFwOlUvmfLXjZ9dyFVFub62anbHe9A4B0A8dDcjQ7n7nceB3GPflq+Sd+ifz4+o6IWlREiaU
	sFEURJ66eCQKp+KDrpvo9XbkTvF0pkJYzK14Xz30KSRroFHSLY75JZIgyg3tDFRmnKCdv5g6Lae
	VMIIY0YjfcDAEEuV/yZDQp7N4E9lAgJXPXCqt0mmRZeNhfsUIU7liQSC6Naz1oaZU20aV3o9e2m
	XnAYJF55oe0n7Shh41sKEiGjx7NkdoEfxyXS1ynKhVI9M8ynRhiYEmige3Xl0B9+3IGEf3kRQBc
	vo4cCTmPnhoSFDmZhtBWka6T2WbcWYAcv2K7KaxXK2AkoyUj
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr1322075a91.53.1797078175319;
        Sat, 12 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm8414395a91.6.2026.12.12.04.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:22:54 -0800 (PST)
Date: Sat, 12 Dec 2026 20:22:38 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
Message-ID: <ax08bI874Ay4LxMT@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <179683476550.82809.2664220943021474413.b4-reply@b4>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683476550.82809.2664220943021474413.b4-reply@b4>

On Wed, Dec 09, 2026 at 10:16:05PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > Designware PCIe IP with extra control and external MSI controller
> > (IMSIC).
> > 
> > Add binding and driver support for PCIe RC controller support on K3.
> > 
> > Since v5, multiple vendor fix are included in this series, you can find
> > in [1]. And this version required [2] for phy bulk data support.
> > 
> > [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> > 
> 
> Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
> Since Bjorn doesn't do immutable branch often, it would be better to get PHY
> changes merged first and then we can apply PCI series for the next release.
> 
> - Mani
> 
> 

Thanks for confirm, Let's wait for the PHY patches.

Regards,
Inochi
