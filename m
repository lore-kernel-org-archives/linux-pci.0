Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796963413;
	b=D/XEKCed+3oFL+Fy1aSyrMIJ75F4knZcMwFMXirKjsxC6o+4AXlh/CGBIg0JG4+RMUwY
	 KL3AR0lhb+MYc+wuMqC/s3rjlZp5KnItuTCthYicaZn/GRB3qTY/vkQZ8a6TUS6wffsHb
	 Xzf6Hn1BYZ5wPIaDiVunl9CTWjS4wQZu9Vq1mwPy8HIphzHcRZPHdVW71ivpLP/KO/Ej1
	 zRyHNGz43CilZDxGUux90NjjYldaAN3N1EzB/G041SHmPWEkoQ/zah34Xroi1hQuj/+vg
	 4hrCNDIWSq3s6O9mnqIO3SvmTawUGCY7gsLACyS9kd/C8tWH/kHwvh4HooFVRugR4Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963413;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=;
	b=Sy2sTIRLOr8gvJtGlVgQMno+Umga9psbKY+/isYM5xcF9hicq6XqWWWsRttF4nL+qrif
	 cqpGwF4XgG8RUVHhpDbGfmiImTiGs8xJ2mwOrfwyKQL1mLuZW4EKRq2peCfUCywH39rGp
	 Bt5hLzypREIbOdhsO0odOGScCM5qhSx6eUhjMZb4xi6y64mJKyEHz91ZdZAH7v1w1eDws
	 HWItbY3/sDOiE09h9HVd8iDzIFwgmrQZa2zxbPvzGUSLPhr0Z4g/M3BjYvZ2eGZKVvLKv
	 o8XO8+cmUjgAPydb2/kMS6pTdMK6gVKJQbY2r+910xtq9riJAbxCcG4xLS3eE2q4rUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=GVazz3fk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E25606A327;
	Fri, 11 Dec 2026 04:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=GVazz3fk
ARC-Seal: i=1; a=rsa-sha256; t=1796963375; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=WFrnUhjDGygQt8Jim4PbwWkEO/2me39+EBIBRpk7gGpS/Sswn8DgANkZZ9nRkA8OKTpCvrfAeu41yOJzgvQico3HFbc/Cwy0C0Y5omAkolX0ANZJTFI2VPBwDMER1k6vU1RPqO0Gnbny6YoFOhEcyW0EfH0tSchoBrtvSVyDfpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796963375; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; 
	b=MC31jatjFbvnuSG8IQEZkunLzNpod/3z77evX4mLLVCDIQ7AxDt9oe1lOE4tWijdIdvMaoQdDztSZSsh4xGurFyNIA4I7W1nuS3jXo+H6u6W0qMj+EUECDioDMr7zI3wvqUT1efTHCvnThS2SmjzPdGRndshlzEDGOPyCiLAXNI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=GVazz3fkMm/xHn2Z8duY54hGg1/giAykU4Iw/UrpkVOW6FtquLX4PzON3E8VMD/zKS3nWTeWRkW199bDiLoa3tKMWrrvQepqvS/EPJf1CDHSglNpkh6JL9AT9ae3UTRZZjgOfD6VrSXkGy07s19UrLzo97Y3c25sSctwu7LkeUg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17969633725641017.2844883964166;
	Fri, 11 Dec 2026 05:29:32 +0100 (CET)
Date: Fri, 11 Dec 2026 06:29:30 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Brian Norris <briannorris@chromium.org>, Anand Moon <linux.amoon@gmail.com>, linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261211-re-sashiko-rockchip-hib-v2@iav.lv>
In-Reply-To: <sashiko-outbox-262559@kernel.org>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv> <sashiko-outbox-262559@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 (other rails on restore): restore leaves vpcie12v/3v3/1v8 alone, as
resume always did in v1 and in mainline. Cycling them is what Anand's
diff did on suspend; on Kobol Helios64 that failed 2 of 2 resumes with a
gen1 training timeout, as the JMB585 got power back while PERST# was
still asserted. Not changed here.

2 (unbound endpoint in D0): mainline sends PME_Turn_Off unconditionally
and fails the same way. Making the L2 timeout non-fatal is a separate
change.

3 (chained INTx during restore): right, the restore teardown opens this
window. v3 will disable the parent interrupt before the teardown and
enable it after resume.
