Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373872;
	b=ghC2G+GNB0K8B7zgFecHa6DPk3+kzVYWrtCVzCme4LMTJp6NCmp/taIujijB4RDCnvcw
	 2CYiItoug5oJxApKYGeToHzeQhRZjizitasjWryiMFHJtwoMIegaxzlC44Hp03m9p8qwv
	 XRca56CrgkwflULpNq/ToSIb52YT7Gg2DbymmcKrmpDYs3aWIL6JNaDLxnHogmuJzoDtC
	 v/2oRhAMZkABYb9E6AEgbHkzX/bPSoyv3nBPjG7kwXAru3/1soDD0DbAVlyClK6KEk5Op
	 4vuOrJqY0s5hx8u/0cKBtBZPpcXhrvPuuBXiCLaF/V4uVWx2NwELWbXrAYjSNl36F2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373872;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y/i+K/9K978GCZROOkcZBVTFl1BbzbCcD9bmxRAWiIU=;
	b=jg/vzIYHdUUtZNE4jNahrCq4S7Wy8IRD2rbYimM0HUikTcYzbnO6nZnbdfVWs80r8NSQ
	 ND5Iin4vxBnNP+3zoJZMz02xj/kSohI/ZPVTXlEUS3rxLxncBwnh1s4DSHPhIYd70+Cjg
	 oegQ7WgEhGUx0thExpDc7Lmw8xG+c42STrFIfde3pr2xMAfdbueqOXLtiFYuRH5XJZYuh
	 3GC6iCsV7x6499XXxhsDhmeAJhb16K2LCmAyk59qnN+q0mGUqpWZHMdjs8jOFzmZFscpI
	 8gRg/gg6N8nhWfqfIpKvXW9afxe/4gx+h9PaHupMFZbqUlULCdQvi6GhhGhZQSozkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV+RsM5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14880606A31D;
	Tue, 15 Dec 2026 22:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV+RsM5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E731F00936;
	Tue, 15 Dec 2026 22:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373871;
	bh=y/i+K/9K978GCZROOkcZBVTFl1BbzbCcD9bmxRAWiIU=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=lV+RsM5Ks7KEcruY5qEU6Fhsww61FW2k6lOWsIwz/6L1BIBy5PhPpfMlhnFp4wMNP
	 pEPAhx/F9y219sSBRC5ZxS8X96Cs+wjOdac9G4Gh7iWyUnPoFQYpu2RLT6RIJ7WK9U
	 h70iI+q/xVLbObfcc0XCrG3N3iMpdNUvkVFT0MFAdZglac1nwvUJI0u9lf6u5xh+fw
	 mb3p5OV4z2ySaEbjdgfZzxp4mmZ3ngV8bukiK9DR6ghXbzPdGIvFP3Ir8CrYt06/LS
	 TRKCD0gCXh5Sa5ocbh4CZ9msU7SZIqT5oYPM6oVdxqg6n3eagHclFml0NWVOpJ+LIo
	 pmlvhShLZuUsQ==
Date: Tue, 15 Dec 2026 16:31:10 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Kartik Panesar <kartikpanesar@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Logan Odell <loganodell@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Fix unused variable warning in pci_class() with
 CONFIG_PCI_IOV=n
Message-ID: <20261215223110.GA2617130@bhelgaas>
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
In-Reply-To: <20261215135626.83592-1-kartikpanesar@gmail.com>

On Tue, Dec 15, 2026 at 07:26:26PM +0530, Kartik Panesar wrote:
> Commit <ae43799529c4> ("PCI/IOV: Read VF config values that need not
> match PF") added a 'rev' variable in function scope in pci_class(), but
> it is only used inside the CONFIG_PCI_IOV block. Witch CONFIG_PCI_IOV
> disabled, this triggers -Wunused-variable, which fails the build when
> CONFIG_WERROR=y.
> 
> Move the decleration into the block that uses it.
> 
> Fixes: ae43799529c4 ("PCI/IOV: Read VF config values that need not match PF")
> Signed-off-by: Kartik Panesar <kartikpanesar@gmail.com>

I'm confused.  Doesn't ae43799529c4 already include the change you
propose?

https://git.kernel.org/linus/ae43799529c4

> ---
>  drivers/pci/probe.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 833ce364f880..ee35d83bba6f 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -1899,10 +1899,11 @@ int pci_cfg_space_size(struct pci_dev *dev)
>  static u32 pci_class(struct pci_dev *dev)
>  {
>  	u32 class;
> -	u8 rev;
>  
>  #ifdef CONFIG_PCI_IOV
>  	if (dev->is_virtfn) {
> +		u8 rev;
> +
>  		if (pci_read_config_byte(dev, PCI_REVISION_ID, &rev))
>  			rev = 0;
>  		return (dev->physfn->class << 8) | rev;
> -- 
> 2.56.1
> 
