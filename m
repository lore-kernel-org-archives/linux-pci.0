Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862024;
	b=eehZCVm2mS7mQzqs/OQnZFuLa3X8LxoFjKynlVYO2aw+Jtga2BmlKl69AC7sJkuLGzDv
	 zCuUS2mPKakBcHZfBh+o1rCpWbz8vLiaAgY+ysWWghNrk91Px1Lhd29WXmRnXMG+tswfQ
	 UvDMDKb46obdqt9kGAQE0VEqX+LVgKfmGs2TY6iDB1sBm6cMpLP3UnQOFarsTHCZ5ZSFb
	 k9sqnQFnSXLu2ptMUq0QlhtG+UyjLsIGAAanVPBZ5QXn+JhtGKWBZyJliBflhQhz1vqfP
	 1ILxCrXkEzfVTdp4f67qmSzn3b6iKwRQUJ5E0FAR5yFza1N6kN9TUuVnGrVCKYnBSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bVnx3bu6oXmRm60vA96ZaguTHFS9KgntxR/VtqkMryQ=;
	b=x3WAKjRVpmfmTNajNqap3fagrRqgCG8zPWR7t1TU9z0hd4q8yMVp6CYydD3+PEMZt/Tx
	 Po9En0sE7CAbkq0ed63U4MbUR0Qxa+ac2Pk11S5CYCAzgiWhs6q3ln+CcthgFsTJgLyQ/
	 l5vN83WXCyPg7V7QpjCd/u5PXnsi5+oer39g+AffspFJpi2pHDcRk6cRPZ6YUuGwFU119
	 FtD74UhwpY7XVpsVwHmHMxzehuUtSFhUfYB8CXpwaHscA3Aws9p2AfcBt0a6f4NYWphHH
	 kmSZXqzefIMM22G0ZBbiDLYBFsaSU3uo5ERub7tVT+RzoEvaC4aMiwwMwU980MS+SGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hoi/Z0Tj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3752606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 14:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hoi/Z0Tj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6075E1F000D9;
	Mon, 21 Dec 2026 14:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862024;
	bh=bVnx3bu6oXmRm60vA96ZaguTHFS9KgntxR/VtqkMryQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hoi/Z0TjRD6XANmLsl6R1eXmlOe0RUckOfNlq/S7mrZnOaePFaD1ryP0jRa4sNMNT
	 gd/gjg55ni75xqoCku+FH708gCfkAv9pu1wjOFR3CPZJiY7joxmW+UAnUlPsfcya1B
	 L+8/X5TJ2rUprhpJ0HoG+DgphM/TbyOT2Ba+sWEGjGhu/LP4R1kzpPeA+Di5VKVgmx
	 T/pSd9r9CSA8IUyqIHEJii057BlQChXL1/5yL0kJ3qDmb5AGKJjKyQgNGs5+8ZRkEY
	 cHWIYu7fcTcZLlcT56F+/RGEARKxPrydmroPfPRbIui05YXfuOe4aM9ZA1U07E6Ur1
	 S4u7lV7hWTvlg==
Date: Mon, 21 Dec 2026 19:36:56 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Brian Norris <briannorris@chromium.org>, linux-pci@vger.kernel.org, venkata.kakani@oss.qualcomm.com, 
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com
Subject: Re: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Message-ID: <aykx_aivwtDUmmo9@debian>
References: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
 <20261217181840.1216631-1-rathodpriyank@google.com>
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
In-Reply-To: <20261217181840.1216631-1-rathodpriyank@google.com>

On Thu, Dec 17, 2026 at 06:18:40PM +0000, Priyank Rathod wrote:
> Hey Lokanadha,
> 
> On Thu, 17 Dec 2026 13:04:56 +0530, Lokanadha M R wrote:
> > Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
> > child services"), pcie_port_device_register() calls pci_clear_master()
> > when a port ends up with no services.
> 
> Fixing portdrv clearing Bus Master on IRQ failure makes sense, though
> snapshotting dev->is_busmaster before pci_set_master() still leaves a
> TOCTOU race with a concurrent downstream pci_enable_bridge() (e.g.,
> async probe) and misses bridges where hardware PCI_COMMAND_MASTER was
> already set before probe.
> 
> Deferring pci_set_master() until after pcie_init_service_irqs()
> succeeds — or skipping pci_clear_master() on Type 1 bridges altogether
> — would avoid the race cleanly.
> 

This is what Sashiko already reported. I presume that you are also posting the
LLM generated review. There is no problem with that, but please do not repost
what Sashiko already reported, as it adds no value.

Just imagine what would happen if everyone start doing the same.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
