Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797880264;
	b=ESZhRoZFB//AZq1d4LNCu1flHo5ELQrO5gDaxWXPsS8Yt4IK6yIR5krPbigLIprtZ+3y
	 OtY9EZ12F4Xa4XnlItVTBqpJ92B31YmVktBWd0zOkRKeHMMopbMLAPpms2JzGJreiwr8j
	 TuVisySGcO4EoLFyIclImFf9s2l2KNbBwz5miBXC0ZQk6dhMbnES88kDyRlA+Z8gwZ/Ex
	 +NFu4o9YArjGIruw1v7VcBMw37ovgrnQgxdnIfqZrcsao9tu+GRV7StocIKSFoS7M4FfM
	 TVxL+NLx7Je1IECbgrUjDwQBqX9AkPC9fONHfmt1l9etlpkDKmufdYVd/C/tLGdlfsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880264;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=;
	b=sme/ck3i2Yc2cFZyZ7VhRexS5rVG81gRrDrCmMiwjDYNkrZFmRQAXryZTmksbMWWD/ZD
	 IFIkrtFxUXuVW+3m5u1SVkq/9pgT9Gnb0dEkYHwSOFnWZUH2QNdCDYC4fNJFALKPcXQQr
	 OJacMqYrZTSIVwwkgdr+8ReE1ajs6YheywrSY4qlbRZCnXL0gknhGOzLppGVcAdE8+Xem
	 QhMddrvnKZXSlpIUybjr6sIWnNPnT1TgwtHnLPAgjbQWNrB5DueJFQRp0jLqldkvdJPWT
	 zRvYyUIhIib9t0Uoq94dXL/EenqdvVwngCHRVD5w7Tx9Q8q3Fnyg1u3jPulXknLNi2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="ct7x/Ze7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.114
Received: from sender-pp-f114.zoho.eu (sender-pp-f114.zoho.eu [136.143.169.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA9F606A330;
	Mon, 21 Dec 2026 19:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA9F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ct7x/Ze7
ARC-Seal: i=1; a=rsa-sha256; t=1797880232; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=gJA/RkJYpUf0VfguP4XXBgHKOLkDCpj1pNIs9sjs0USRLfHAF9EPf06pYb2CqKuArcvELVvjsEYumzAowET6WEiS2vyrh+YMBQ9wV66rmqEN4JzraQqxBAvKJf9aN9l8E4sMb5JtRvF3PxMUI3conbbfaAPW6CcwTHwAznGtMWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797880232; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=; 
	b=Ve/1Mta2HJFcRC+tjKrx2iU0revGZWE+Mp6d7ZU3dN/bmOeZI43L+VCdjIcv9WsiyO1XvExiG+JIMWJ5IA46gXho6ecaosVYCOIslptpyjW+ML3e6D1GHGVMf6dAff8YtxRcGrxcN//EkZCJCTNiopll8JkOE3G4LK9z+088JWE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ct7x/Ze7dvopnELR1CTaNvPECS5OV9t9ct9xuZl4csJcse7XMc+eaacs3EsIA9Dj0nb1oyxvzIbCQWdmwYC4M0GzsrAKXOAHQ+jIBnz7Z9FM7SRLRm7gJ4hxWkr1rPuDEI7J8tN1L0SdwOd6Adhd8lp2K+otBjHHD7MQKKF9vLc=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797880230393190.34676116913874;
	Mon, 21 Dec 2026 20:10:30 +0100 (CET)
Date: Mon, 21 Dec 2026 21:10:28 +0200
From: Igor Velkov <iav@iav.lv>
To: Lucas Tanure <tanure@linux.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261221-210425-re-10be943b@iav.lv>
In-Reply-To: <20261221182105.634263-1-tanure@linux.com>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv> <20261221182105.634263-1-tanure@linux.com>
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

On Mon, Dec 21, 2026 at 18:21 +0000, Lucas Tanure wrote:
> Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
> These numbers are from one board and one drive, so I would not use a fixed
> 2 ms. I can test v4 here.

Yes, v4 will hold it until L2 idle, for at most the 10 ms that
dw_pcie_suspend_noirq() already allows. Patch 2 changes again, so I
will carry your Tested-by on patch 1 only; a test of v4 would help.

Thanks for the hold-time numbers.

Igor
