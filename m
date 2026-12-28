Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434542;
	b=or3nwqvZptJM1NHF6sTKwmLY+NYwSLGD/IVrwU4X764SLfkk67cL4Bn+fZ3noGI4GcrN
	 0Bzcvq8j5T77OWzDHIFoZNYLcswZ51Z/gXxKhUrCiAKo1LgLr7+GfMGCgvd5PoeAMXwKO
	 XOXqHakwTc1FcUYqdEvjejkD5rfdGG6yRPwj9a9SxmW5vx053BU133MwVndwnw+bjTt8z
	 jVhjO2HAvbqsqY7gycvqc6P0t2vAlp0vCco9Em9+vahuy99kM770nE2AeoLYFOpgwYyWl
	 jyeGQL4jygDedIeGAfR32+euiNfruj3kZ5LvtUZ8X2LzkDE3cho71Umt+xDeGxSC0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4A+SpTyVu+KyMzPVSdq1yYi7NltB7VJB0Ux56vBBSo8=;
	b=DZV20K1k1M+PRiYVJWiU4azBiYbW42xpH0oD8snPCG1FtCw4P3JHoyN+NgE2ABLDo+kI
	 uCwmsprLOoVmnzaz1g7RJQFY47+3GRoOV+1Iei+YTbeLBFlJBVTXAOS3limPAKxAEtXQX
	 WopqCEv38DszvS0FpRUKsgLRs1utATzFhV1rkVmEXnGP5gk9oA+sGQqLB1CYLreUhMEia
	 WI0gsyc2eAKhDnxDnKT5QgJiaD5AXOiRWT7HaS5u9extP9RoxUt2mzqBCRtaFvoNxxvPO
	 inYryhLgaKhKasQS+UXW2NtQoHzqqnhKytXXQRdZtB4T56SRGk1dfVRqxwzD9OJfLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2gjgdZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4015606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2gjgdZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A8F1F000DA;
	Mon, 28 Dec 2026 05:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798434542;
	bh=4A+SpTyVu+KyMzPVSdq1yYi7NltB7VJB0Ux56vBBSo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C2gjgdZeQmpxjw9PO7+amPT6v87BYgC9i6T0O29vy1IgqZ0XJ69utyJdTQZchHvX8
	 TS5JNSaPYGu5fCHGwe1NC/6W5oZZdMt7UkLByno42OA/02jtxVZZht+ZXSDX0byM65
	 kEXA0aO1muBo8KrqMBvesCmtqDN6UK4wGgdwOrJkHCPTEY3AWSVBRUbz3+itdJYadi
	 BGE9ssYn9Nb3DRDtlIo3+RGly5CPCHgM3/1XTwEua0j1kPZnejzj+4rzJkHnEzuFuz
	 IcBEoRLF47neSG51KVPpQns2Ns5nEiWWFJ0TlJ+jvXDR0Q4x+7a+4/6hARViFX5WNg
	 bccuw1/r23p6g==
Message-ID: <sashiko-outbox-289989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/portdrv: Don't clear bus mastering enabled
 before probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lokanadha M R" <lokanadha.r@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
References: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:09:01 +0000

> Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
> child services"), pcie_port_device_register() calls pci_clear_master()
> when a port ends up with no services.  Before that commit, the same path
> called pci_disable_device() and failed the probe.  pci_disable_device()
> clears Bus Master only when the enable count drops to zero.
>=20
> On a Root Port or Switch Downstream Port, Bus Master Enable controls
> forwarding of Memory Requests from the secondary side upstream.  When it
> is clear, the port handles them as Unsupported Requests.  Clearing it
> breaks DMA for every device below the port, not only MSI from the port
> itself.
>=20
> Bus mastering may already be enabled when portdrv probes the port.
> pci_enable_device() on a downstream device calls pci_enable_bridge() for
> the bridges above it, which enables each bridge and sets Bus Master.
> [ ... ]
> not, so the port undoes only what it set itself.
>=20
> Fixes: 834171efeeff ("PCI/portdrv: Allow probing even without child servi=
ces")
> Suggested-by: Manivannan Sadhasivam <mani@kernel.org>
> Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-portdrv-ke=
ep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com?part=3D1
