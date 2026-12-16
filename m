Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445727;
	b=Rcc7aNFCTbT/VvPkzIBoupOPSxTSWhg01dwzqIvve2Jcj6OZHLMHxKM0k6OF4X7QtNXJ
	 iWyQbUDYi2EVNS/tFWtNMAZjTZy+2oWzH19znSprJ+o8hiOoUnWC8cW1uvZ1Awzx0V+qU
	 Nh3VtpWqXMh4gRhsGsmTNBrjCfYPYLN7yd2pupwkwsKhLh8eMH+YIQC7hCzhYmZ1HS1cY
	 YN4HmGvnineNXNHlZ922yMxhgS7AHBG/lr66pxH1naG+DMm6Q2HoLRM3FK058VFm1Q+HG
	 4qtEtZlifaR9mDoQK0nL51na3kySsUROgM2v4xBEe9KiZ/6ZyxXEzBb5HEdCU/T4rWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445727;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oOLAP1jXLyS7XCfS/GBImJvKmW0f11Wyg9VGji22r4E=;
	b=N03WiSzuVO4Mg+G1czx4kJ13tq3u+e6eFJMrqwynU8hYyZnb0veacwKiLgLcYEFcyXo8
	 iI5s8wOIaVKWs5Vz9oKiGuM6HMypXCBsVbPI8Uu5Sacp2YkeQwYsTEXSl5RnscC6SfoEg
	 9oUBsuJwI9X/pxmT+3TTcEOMsEZwFqZowSHa8RfrY8PbdmBg0tw5DGbf1l8yhc6ASeY1x
	 pqMTvBR+dSVsi69cWx7m3vgtm2I7Kil6gXW721453TZXaan90fd0fLhL/bwohj38GX9NU
	 ZvYQNVEmrt7TN4L8i3X8bYD/KRyK0eQS8IVQVKsU2I4UB9E4R7YGO/GCnbpX0PJmctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED85606A324;
	Wed, 16 Dec 2026 18:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED85606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 35AF310605;
	Wed, 16 Dec 2026 19:28:45 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1E2D0603E03F; Wed, 16 Dec 2026 19:28:45 +0100 (CET)
Date: Wed, 16 Dec 2026 19:28:45 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Aviv Bakal <avivb@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Bjoern Doebel <doebel@amazon.de>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, Zeev Zilberman <zeev@amazon.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] PCI/PM: Let EARLY fixups mark PME from
 D3hot/D3cold as broken
Message-ID: <ayLYXZGcceXwQGdg@wunner.de>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261216120436.3025160-3-avivb@amazon.com>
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
In-Reply-To: <20261216120436.3025160-3-avivb@amazon.com>

On Wed, Dec 16, 2026 at 02:04:35PM +0200, Aviv Bakal wrote:
> Some devices advertise PME from D3hot or D3cold but do not send it.
> pci_pm_init() reads PME_Support after the EARLY fixups and computes
> bridge_d3 from it, so a FINAL fixup that clears pme_support comes too
> late: bridge_d3 has already been computed from the advertised value.
> 
> Add a no_pme_d3 bit that an EARLY fixup can set, and have
> pci_pm_init() drop the D3hot and D3cold bits when it reads PME_Support
> for a device that has it set.

Could you try using a final fixup and recompute bridge_d3 either with

	pdev->bridge_d3 = pci_bridge_d3_possible(pdev);

or maybe pci_bridge_d3_update().  (The latter is actually called for
Endpoints below the bridge.)

That would avoid the need for the no_pme_d3 flag.

Thanks,

Lukas
