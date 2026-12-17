Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492165;
	b=G2AjTvmEpQycMKXcZogp+ZD1TPRY6xc5AaSc2xQxUqYwKvkYPQ/c7vLFpPfpkgCrgt6d
	 OfSK/IJe6v+byfMCk5nmhaC8ktR0F/MfciKW1BVFwn+Qw6VxIei8tYf7JOTG1VBq9WDUB
	 zLIKKXENdNWT7p18YCZROc2DKyCUgmWcN5gl4fsh4BTEJvd48y79WCTzJn4QLIA6rmx6f
	 7HbWwid5s+adtqqe7w3Oq9NFRB1WLYVyIp961bMKI982442KFsOI9IM5TfCRx2rS/b8ni
	 eUaI/1FbnU7mbR2WktCFaOh+KbX4Kv/axLiwz4tIx5WL8UmxV2AjBpkfHhgJmLmkowg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492165;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=;
	b=uhisXO9ouTtLTjehfdcxa2nGcFIai0S+LlqYT9fhSfS60kUvjui7kKL5xLokWhrC7toU
	 9PwsQuSY41f08RWMnZH7kxCyNbCy7pDpyM7clIiqAl0zi5UuxTi8/8c989rKQ2pyk/NtI
	 Vhu70Uf32F5HVcJvpgcmV2U/vgDaIpFDAwvVzqKBuHcpgJb6wZS5HYh1RxmWfVzQ2EpGD
	 9dN6dulgPJXFlizUbEALP4LEUWYRE8TSQqz4or9kLiXsxtItpvQ4s3hXq3T/2/UR/GaOI
	 az/fDXOyvAy0jRFLDFLzAu0kK5S3OgVgKpoC6nATp/AkYr8/WmkqsicFO/i4k0WJ2cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=bOg1qTj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E12606A329;
	Thu, 17 Dec 2026 07:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E12606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=bOg1qTj8
ARC-Seal: i=1; a=rsa-sha256; t=1797492147; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=M+n/urD0cnb+EV6o0ahoDfc4W4gYuZqq4sYarKKakczUnLLIJZHQcKikZOvt4NuUlYS7uEc889geEtVXDQ6O7+IQFh2i8eglg1xNAO7ndSz+GQxPpgp8ghczK/fNL5W+42vp6kimbcvgWavSkSMd8c1dWSQTw8wbBi6r2BZb2k8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797492147; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=; 
	b=Lsjhsjl5jSDDfI8jgcS/w/m77kCYswGhKP2kDGnAVwfgmUyy+vCBro8xWstXsDxI9Zx2KUDOR/ePLwXO9HpEGH5d487L+LR/DjhzicOKUb1BBzMEsjSESyWNxZhS2fj/7r/uhsKST2BMsiSfBVa1XBooUE+tRs3UGG0qsYOq8n4=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=bOg1qTj8PsUJf/56VzSLprJuegijqoHR9IPZGmj1LhXnGbUzz5jPrpk99uLr4QIEr0+NOzxNWzWHyaQbRvzrl4ndLWfKmTtGWpwnlRWBolm2q7xuYYDKcbQGpeHlfxs8DZCFPyqq5kevXJaniSWB1AS3SRRUq3tSFlhfP6OBiBw=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797492143864845.619122922789;
	Thu, 17 Dec 2026 08:22:23 +0100 (CET)
Date: Thu, 17 Dec 2026 09:22:22 +0200
From: Igor Velkov <iav@iav.lv>
To: Lucas Tanure <tanure@linux.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261217-090733-re-e9718c38@iav.lv>
In-Reply-To: <20261215225803.459886-1-tanure@linux.com>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <20261215225803.459886-1-tanure@linux.com>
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

On Tue, Dec 15, 2026 at 22:58 +0000, Lucas Tanure wrote:
> 0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
> of PCIE_CFG0 does not take the link to L2 here

On ODROID-HC4 (S905X3), v2 backported to v7.4-rc6 (plus N_FTS 255 on the
Root Port), the same pulse takes the link from L1 to L2: with the
ASM1061 unbound from its driver, LTSSM is 0x14 on entry to
meson_pcie_pme_turn_off() and 0x15 (L2_IDLE) on entry to
meson_pcie_stop_link(), 4 of 4 suspends, no timeout. So L1 itself is not
the obstacle on SM1. That leaves what differs on your side: the T7 glue
(bit 12) or the NVMe; I can test neither here.

Thanks for testing.

Igor
