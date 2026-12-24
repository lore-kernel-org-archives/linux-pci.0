Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118033;
	b=C/9l3fAjTH5/SBWQouAhHfmH1cKGfgkEwM7epQWbYHhOv/th1UbvYs4hdOr9cuJVyiJV
	 Z7ZxA3YqlPNKooCQTUKki/ZY/BC5c1ytbuGeGig1TqZL7W5QGV8umVLcWtOtdHXhSBY6C
	 5M6d1bnLdiXUDCa2FF6E7g5DL0rqP8b84WEIPtZ5V4f7MmL8abFAl01XUnPgoYKwltV1m
	 SXbX3zSVSKF5Dv3r4SgHNUR+o2DsQ6O73esAuPGSFmt0U1H3u7RknocrscCDXwULUdVOf
	 xY+RooNSpbSjwAAgtWROZtLysPTl/Y3CdFvgGt3dAEw82peEM2yhA9qoMfk9JTlDayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zQQzdERUvrEhwDznaoPHeuNyFWBPR9gQMF2Xu1dxbLg=;
	b=wCrmBEcPLLledmP63VvYhvliIaJ+SKdjPxKTLP1zjbMur23baiX8ppJ7Xmo8qcW53xhz
	 BAuU8o1Sh1uxLuxbG6b3hRQ2FcZ5ezC3R3i2YYxAnk0P/pqdOkKy1lQVqEiu5PplbUiUx
	 +D9bzhX4ZYHoOecZw0mPiLiXO7MvmNBYph5MBF1DW2VHFuQPALND1b9T7n1qDfHHV8pUW
	 j46uLQjuq1J4xJ6Uyj3AZ7XBz+jdKQkyIn0nBReVoYBPFp4ue+kBLhi3sT+GqxfWVO8F8
	 wNOkrb9hWcCHpdUzakbPEfEu9ueJZ14WJZK9fC6xqvKogpvbWVMyul2Qc0hy3T7J73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlJQ6woL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D0606A31A;
	Thu, 24 Dec 2026 13:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlJQ6woL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF961F000DA;
	Thu, 24 Dec 2026 13:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118032;
	bh=zQQzdERUvrEhwDznaoPHeuNyFWBPR9gQMF2Xu1dxbLg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LlJQ6woLfVDkEMXqYqqNb4i4qVtfr5oWZ5qxgN4A4w9gzdX1RDwTHwdGucqVFA2l6
	 wO1NhI2dKA57zAPS/+M0xp2gldeHWykwVWScGtIt2hD9W5scK4y4AfwZLr0MenkUlK
	 Cv7S/xGgtTU696xHfP4CfQlKFN6k3TKQrDZK7JUFF9YlyRX4rbFWwD0Kzc1KQYD8rH
	 6E4M4iJKs2fexyjkhLn9M3WhLyMpBkSTUREg8l7V9/GbHZaqq+nE2OO4pS+cAKWyVZ
	 oj2IRJNN1cwiauxHRhWPA3swK9Szg5p4Bf0phFpKtXhZCm6RY7wfGjIeqMVEmzt3Hw
	 K/VnQhFiKfHfA==
Date: Thu, 24 Dec 2026 18:43:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: PCI: Add generic PCI Endpoint Controller
Message-ID: <ay0aLIUUnTD_2q7e@debian>
References: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
 <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>
 <20261215204253.GA1340944-robh@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215204253.GA1340944-robh@kernel.org>

On Tue, Dec 15, 2026 at 02:42:53PM -0600, Rob Herring wrote:
> On Fri, Dec 04, 2026 at 07:30:47PM +0530, Manivannan Sadhasivam wrote:
> > Add a devicetree binding for PCI Endpoint Controllers that are initialised
> > by firmware or provided by an emulation such as QEMU. These controllers
> > need no clock, regulator or PHY as all resources are supposed to be
> > initialised by the firmware. So the binding only describes the
> > memory-mapped 'ctrl' region used to configure the Functions and the
> > 'outbound' region used to communicate with the Root Complex.
> 
> I agree with Sashiko here.
> 
> If a device for QEMU is what you are after, then just make a QEMU 
> endpoint device.
> 

QEMU is one of the users of this driver. Qcom is also planning for a firmware
initialized Endpoint controller which will make use of this driver in the
coming days.

This driver is very similar to the Firmware initialized Root Complex driver we
have for both QEMU and firmware initialized RCs.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
