Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862259;
	b=X8vkV+MV7VrDh7drb/oSd0Sf9airv2xr0piJn64W4y1f88FN3yVMY43KkOip+58zanRU
	 ZQ0icDPwG+ec2SgVnjtbucMuQ77PX/j5VNcdlOzmoKyAOtfFsH6CMgNLjJ0XXqUFGnRA6
	 NOwvJLYJ07YzZKQoZf3PdnQzuwixHLMDRAmH3A2R0sBzTXzetnulx7UMbTurEsSrgV+Yn
	 FwTWit7EF+HJSxT/l3iBe1PbS/xe9X5sfpXxUJqBsBiZE4yIQsh84XJ9XwIy34OS/13LU
	 vfcbp7mro1mR5E9dNO+AG6Fq4Pe0oOehnIUPMFpTbbceWwFkUi+F5MBCZAvTjDN9t5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862259;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=;
	b=nbxldQkpgyu2JfEWmDtZO9pDNc+FH8TZvkbpd5lkEPuispn8EIUoBTaGnM0j4KOJG6rQ
	 L8RZdWpxoA+jF1ffzR89sE3k/LhocEKM3LA8Zdkukcfle0iJYbiHWnAZHuiKOjAx4oqKr
	 A/Ifac1kgynQDyjzFDnfoWkuGCcLrloGl+hDVU3dXTwHDmEUCtWnwC4ZCPLQ5NEOQ0GHa
	 MqXBS7p87kY8GliW2v3VH5ERBq7+rFGJZ4kzExNWtSYtoQ+vElBbzFppqWklgvMGg4QYi
	 xQeOVxZlZwnSWpKkjAUDHxN8o76FCo7opAEBRpWB+ENHkJAYgU4caLe0gVQoSPx7Bqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=BOP+XHyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2AE606A31A;
	Thu, 10 Dec 2026 00:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=BOP+XHyB
ARC-Seal: i=1; a=rsa-sha256; t=1796862228; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=SpRUCAqcGlPRx4dJMAdnOZ71Wo9H+uCY+pU/DmwfP1rGym703+nv0PimaJ/emGbo9Hd1AwLFzArV1af/ajrS4qLh+wZekfcdO29X06qprvnz89vNkD4q2o/sv8CguCia2znVV8ZAeek7yl1fbAFQf5xNnzJL3TodWk4Bc5EGQag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796862228; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=; 
	b=Kdx9t4S4j4j9acwqrvvvqEFUIrswmKuKoLIQCYbWrDdpjdRYOg/hkxhZ8yYUe0Fa6TcPuWPzfrG1vQhwwShfq4vkoawC1cgobDZOvxpjnXAfC6hEGYHYOl3GPXPEwgDu9o7E2sCCBoJav9Ml+hOSQQE8qJhSu2godmNPSCyl4gQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=BOP+XHyBxU6kab+PWfOPsbDUvvpcx+cqmvXCQP+mwrcJ2cUak8xDKxldWG7Q0FqPBG0oXcEd7xyN915QRTycemvHfVjpCZetBMtHz2iFYRVAkP4CiC+A716RW6SrmwaoMhY98BUUr8FfsrJnjCKruS0DfMZC28eH6P+fadpPnnc=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796862225641864.8776258160626;
	Thu, 10 Dec 2026 01:23:45 +0100 (CET)
Date: Thu, 10 Dec 2026 02:23:41 +0200
From: Igor Velkov <iav@iav.lv>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261210-re-mani-meson-pd-1@iav.lv>
In-Reply-To: <179682183969.82809.15287481215543039766.b4-reply@b4>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
 <179682183969.82809.15287481215543039766.b4-reply@b4>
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

On Wed, 09 Dec 2026 18:40:39 +0530, Manivannan Sadhasivam wrote:
> This dance is not needed with this patch:
> https://lore.kernel.org/linux-pci/20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com/

Agreed, v2 drops the flag and goes on top of your patch.

> Why does the driver need to care if the power-domain is present or not? It can
> invoke suspend/resume without it too.

It can, but I can only test SM1 (ODROID-HC4). The other boards with PCIe
enabled are all G12B (Khadas VIM3, Banana Pi M2S/CM4, MNT Reform 2); I have
none of them, and without the check they would enter L2 and power the PHY
off in suspend untested. A device allowed to wake the system from D3cold
would then be left without a wake path: the meson binding has no WAKE#
line. If someone with such a board can test it, I'll drop the check;
otherwise I'd keep the change to what I can run.
