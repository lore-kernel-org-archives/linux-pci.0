Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447851;
	b=5XbDFp4xHs5N6Gu0jc5z1wUQP/oz3qPAMyFHs74Cx09zBq/11+OWN0oVHNxEEQQo9Oko
	 wAkWac+WwhGa9K0snnssCHJvZs7gU/Me4zpfcGVJ65mxSUQpldEtyEdQqTkbQrPi1wOGO
	 k+sThwHusHV4K/l4hGGV/N/YjM8lFujrlFGHN9hXzWBkjt/leBTWcNSnHAF/vksWNrC4h
	 X7jzMare7DE6KIJKnYN8pUlhEHXKKKuh9r15RVIKvN6aTEF46Ii9evM+D3rCaE1bmmksR
	 LzB7fXFBH0boC4WiaHiXn2/orvEHNGPho6zi7QAXUSjl3WTQlW8iTQG2f67vD+zHdBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447851;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=;
	b=W+xZiAaPqdGhlNXzwGNIP3W/VUb5MHdmVuPsc0duXAVEb+w1usRYHcqzGCib2FFePQ94
	 sCkRfp2ddIPziQG7IYHDJcnewjOwFjxo/U8wjn9M7YCmQXGC9K2GaeBkGWkRKL24G5dKB
	 krUxnQx5JojEzZauMweXxdd0ZDab392pH+iC/6moiQMSi1yZbxwncQVx1nEvd5fSvSVJG
	 j5q8nShGZU7oiZF2xFg/x7Jl9Y6yz2V649y/JEBG9gJVpJC8O85Mf+OLpRiCfcr1nCc//
	 DH3MRL3KKbik0GqHY00M1epaTXNWZx7KzFTQIytnrqN57MLwAv2DzOr7EY9xcfN/2sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=C0VVpoyn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38922606A320;
	Wed, 16 Dec 2026 19:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38922606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=C0VVpoyn
ARC-Seal: i=1; a=rsa-sha256; t=1797447821; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=MaMob3mFEWqJB34lcfuzrxc5GqE6nxqO64NFk7aRjsH2hRLfjxqVUnnVja/MjUaexpAWTzuGHV3vsIF/7VbTxu14oleOmiUQKsYYOXTuG5LITQwUHQ+oAFx1ARoD/BaCLM/BNIZzefHa/BwE7r2oecHkdjE8MGiUaacv3yItcFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797447821; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=; 
	b=AJu7wDTD+QuNBbiQEqhlAfun4G2yEMN/RxNSHFiDuouDRgpF6TjSGWHSRFwF4zX1qNkU7IeCZGeR8Y37udHHE/MtSz5gcU4YdZJaFz3T56YcLpFtnAx+CRDpQwlMsqVIk9x/0Hbf1ZAsBevaS0y7rVQfHo7uvCP9E+UfrwJt+KE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=C0VVpoynOUiKc8zSyZLykyCCCjlDgOymqyv7hWelvt9mwXCCgXa8/tMMGWQNyf5hQ/7pu18vTeqIPlC9tPnfCt91ohtn0H/HcYluue5hlICN5o1fbPsvEtShAEfmQWzsj0iVKf96unq8lCja/xlgSiL/7syNiVUP68tjmqJBTTk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797447819036462.3069709941617;
	Wed, 16 Dec 2026 20:03:39 +0100 (CET)
Date: Wed, 16 Dec 2026 21:03:37 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261216-205045-re-4fed118c@iav.lv>
In-Reply-To: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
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

On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> > On SM1 the controller sits in the PCIE power domain, which genpd
> > switches off in the noirq suspend phase.  The driver has no PM
> > callbacks, so the controller comes back unprogrammed and the first
> > config access to the Root Port after resume hangs the CPU.
> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
> domain.

The flag is per domain. genpd requires an always-on domain to be on at
init, so meson-ee-pwrc would have to power the PCIE domain at probe on
every SM1 board, also where PCIe is disabled, and genpd would never
switch it off. Setting the flag only when the bootloader left the
domain on, as the driver does for VPU, makes the fix depend on the
bootloader.

Hibernation would then rely on the boot kernel: the board is powered
off or reset after the image is written, and on restore the controller
is as the boot kernel left it. On SM1 these callbacks handle both.

Igor
