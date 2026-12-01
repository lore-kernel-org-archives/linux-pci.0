Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123487;
	b=oi+Gx9SemY25KIR8JxElbiggJuAsNmm60AWIGsN7Ev8koWPVCAYy5JjAAk8IR+GQmegN
	 z38Rj4qWe589xObd+7cb4vMMmGm1YRI28GXpybdQ87TQeQeeNj0taq499OBSZXflW0k7r
	 iOTn3TE1/STNyRt2SmePEPieMoK0+xmBEeeJ2q6qjFGYE9V9FaTh2BHgznB7yeIOAcgYd
	 D0cRB1ay2MxqzO0/8Qvp6yk6P40lKb5Y4g9wpDMG+XXXtzZ0grDa8w+6VIOcWm5UjbBbQ
	 ahHdN4/2n11hElCyN8erlhVNenWHOgyLg4W53vQlSKMJTSO/joGvBBFN4atkrKV1hbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123487;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hWkMxKEzUAePcwNmonBRUZTaJP0twHJINLSKCTjQMDk=;
	b=neTpKIrizx/829799tcYvN/Q+rY1iDVEagu/GjG59To8RS2y0mJEZ9opG2p5ILtCuL8I
	 aH2xk0qhYQgTfBLwR4SP224hNpY68i8DFXzICy5nemtLSWlZNrLq5Udxj22idAX3LiKUf
	 K4h6AwBKQxcP6ApKE+vk76TTqajSn0Dntr+0o4YITCM74PHRJra2SBXzBamUjdmsiRTTM
	 l7twZt5XQrHJAGGiHN/Zr/K9Vf103TP9NwmKJrUb1FEMr5VBIFY6UGnVhks5NOupIQ2s9
	 zGyMFCH3ktQnu1BhAoFZjPCO9tkr2R67METuHBwcmHDtPiVw6+BfcM/ihKJ8mFzgGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29F5606A31A;
	Tue,  1 Dec 2026 11:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id A394A1060D;
	Tue, 01 Dec 2026 12:11:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 883A9601CACB; Tue,  1 Dec 2026 12:11:17 +0100 (CET)
Date: Tue, 1 Dec 2026 12:11:17 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Fix root port reset lock ordering issue
Message-ID: <aw6rVY004faf02mT@wunner.de>
References: <20261201110130.87336-1-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261201110130.87336-1-paul.cercueil@bootlin.com>

On Tue, Dec 01, 2026 at 12:01:30PM +0100, Paul Cercueil wrote:
> Currently, pci_host_reset_root_port() calls pci_lock_rescan_remove(),
> to protect pci_bus_error_reset() racing against
> pciehp_unconfigure_device().

Per Qiang, this is necessary to avoid NOC errors when accessing devices
during reset, not because of a race with pciehp:

https://lore.kernel.org/r/aw6he+%2FVplrh036p@hu-qianyu-lv.qualcomm.com/
