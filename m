Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367375;
	b=xFAhAhtN9k2vVgjsFw3/yQYvcyWa2AtigBd4dEgrAyD1ZC7xOGb3Dk4Iz/h1aujNmgkA
	 CpzP8KtBkwr4L/XAs8my3TPFZUc4Z51Jida5uAnMyV2uikAGlSq3JGXbX1UZQVtDrrww0
	 uXbNSDpCOJeSeqHbL/WlUT1Z1p3wGzPXmHy/oZCBohGcmWEuVT8Uy+AMox4iAqh6Uu2le
	 pTHYrB0Xf2O9K0D7j1aczONpqn88Hxcczh2zl1XTqHUiaeX6k7cGvRKPo/jpIdPuau93g
	 wH9d7YoPHz+B9JlWLC7RVTLX4dN9TYDZ+m3oyW0GNq3VWnjAKFBtAdX2T7CSfneIWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	b=SlCNRz85KjMz1lfTdmF+BAgtWA/gE0t6LLVE1VpTZ1mk5biVdBJMlxo6HZ3mMFaGZOVl
	 wS2QbvqDFBIlyKLP1pNnDtX7WsPw5cxns3nFeZCYZp9sFYZ3onHav8VlqvPpQwXZ/SIMe
	 HZAYDGiZPHA35GOKeH8sd8DMQmxvlkqaRmr9dqiv3Frs/Gfzzw1fiyZDsOHXTUGAj+ZxK
	 c29SD5v7jngYCmWipyGZQTJNU7apDsmxSQ6u5Gc/M0iP1CSsmqBegiefyEXVX9BeGKpmB
	 i8Samz9rkgTqhtaYC+ODDJgZmRINVm3+SsMBQfyKCvHknDoW7SL7DS9u6NId9M3MGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE54606A31D;
	Tue, 15 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B041F00936;
	Tue, 15 Dec 2026 20:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367375;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X3r9rJq1AS6ggIt6STl26Ye1UesbbruV385vBvTkA5fHPwggtBAS+i2idT963V2bg
	 qEXdEfIAdhHCn00E7ZHL05SSc6R4zp+XmQwWUAjBjaWlkb+eROCTbSUg0A120DWxG8
	 1glT5s0QRffM+xzkKfPax3JVmywEkcm5/ebcEj+Kpnod47fAH58EpwethDISpdFikX
	 ktVemPOj6GeW9zze5RKN7rwo8iKIj5ZL3QQdBkCSBg2OgOIFnsr42dj2P9WbGHWnBJ
	 m31WG7/Im8laffufNYUQScz7LKT2lO4jNJ+CkWYiH64GUrPL0l4VohwZkSKThjRZJ+
	 B8fh2Vp45aZSA==
Date: Tue, 15 Dec 2026 14:42:53 -0600
From: Rob Herring <robh@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: PCI: Add generic PCI Endpoint Controller
Message-ID: <20261215204253.GA1340944-robh@kernel.org>
References: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
 <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>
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
In-Reply-To: <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>

On Fri, Dec 04, 2026 at 07:30:47PM +0530, Manivannan Sadhasivam wrote:
> Add a devicetree binding for PCI Endpoint Controllers that are initialised
> by firmware or provided by an emulation such as QEMU. These controllers
> need no clock, regulator or PHY as all resources are supposed to be
> initialised by the firmware. So the binding only describes the
> memory-mapped 'ctrl' region used to configure the Functions and the
> 'outbound' region used to communicate with the Root Complex.

I agree with Sashiko here.

If a device for QEMU is what you are after, then just make a QEMU 
endpoint device.

Rob
