Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026542;
	b=PSNOfKI9ZsOAi7+93mGlhT/ValZmWJrECFBZlPLuXhsutnhjsziHa9mLrnL5P1zowidP
	 b4CADs3Lvl5Ey/jbp4/bZz/CBOLORck3y73fDhiZUBj+I+3kq6bnOdo0/5GLseMTdecwm
	 trLg6HKYX0SmkDXEKI0oMUCvCUBkLivMJANyrQFhnsxRRo+Ot01FhjY7XYDSnqHFZfddE
	 nYql9E0HiHm7wy49ICdRiHvPi2IbPW6QQk8iO8ynVcLlpEEE2sR+oeq22mzGORQfSAi5V
	 YbJkdN6I+VRBIB51RaxoQPOFi9Tg2oxBhWORyh6zo7GO3qVt/+oNVijt8r69tJ6LcpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026542;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=;
	b=pyEA/9Kk7o36qIFraAfs97qoq5W/iwnHZKjETr5yl19RFWpvCqCr3PGTRWAA6/AwjSTf
	 mox6euJCOd8x1eXznHtY5oPF9AynvmehGw20ty5qc2wWIJXcjc2dzir5SWI832bqJgGLg
	 HkMplcQXhVk5cmamMfBBSNedtP9DdyV0kxVWSF0XoLrPHPETu5MxD3KCNxSf0Miwo7PBs
	 wYwzZyq6O7Vy0qP6VSVap/4JtfXYYGMca4Cba/iMVTQnbMfqM8UsVQFvUf5W4udZ9EavU
	 FMiyJN8vq2pNYiTJb53oQSN+aDjLoV2H2noiSMR9RQS2kPJLt12mKBPw+X5u2iaBO4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="gEro2H/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8215C606A31A;
	Fri, 11 Dec 2026 22:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8215C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=gEro2H/f
ARC-Seal: i=1; a=rsa-sha256; t=1797026522; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Gi/+p0w4YgP0c+RUMgKgLaJjPJlq2t6iHYEjj7jIIovvqYpVmw37ugnBxxDDum0nZUJsMu4G/jRD4ZW1m9cbm+Zd6lMAQC3eVgURxwE+fqFjPT8EX29pAHsNzJrtoXHMqIxrtCDOhUAxRMfy2HQYT2sTn4zZrUFz2anTmBwInnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797026522; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; 
	b=QQ7EOYyNAiNfaNbpoGrqdd1QbykVBZR0AAnDF6jfLHXxOLtCHB8ie81foO4YLp3GexnWzCOtQYG6A3oHLGMkYxmSghMzhltqgfOAzGAJrX63lEH0Z6xtBCpilldpfJqarEyTvEvgvmWCR4RB01rBIuDeYe7vPaa9LAvJtS2YyZo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=gEro2H/fUv6gfNCqetszqTicATeTJtVYwGIsQTz2xiVvPFmYJUWPC8D+EAlnWrtHlUBLAbDkXoimkjAJc4dGUZy0LyiUQOZWUnCQG83E4PlJYhaVZQQQREXUBsHAC2synV08ZlbLsEtQVg1fyNHZyTwcjaybqUH9LUA7ImUzh1M=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797026518010657.0078253553837;
	Fri, 11 Dec 2026 23:01:58 +0100 (CET)
Date: Sat, 12 Dec 2026 00:01:56 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261211-re-sashiko-meson-pm-v2@iav.lv>
In-Reply-To: <sashiko-outbox-264487@kernel.org>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <sashiko-outbox-264487@kernel.org>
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

Thanks. The broken_l1ss_resume, freeze_noirq with force and the
readback after the bit 12 pulse are real; fixed in v3, which will also
use dev->pm_domain.

The shared PHY reset on resume is real for a dual-port AXG (S400). I
have no AXG board; I'll look at keeping that reset out of the resume
path.

The double deinit after a failed resume is in dw_pcie_host_deinit(),
common to DWC drivers; not addressed in this series.
