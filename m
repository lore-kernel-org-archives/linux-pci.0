Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857768;
	b=AW2o1DpTq6Mi8I7wZDPX9nwUrEHzYq6U+BExEl6wnFms2ChJ/1Iddb6QXUL3gVgOgb/H
	 zXQjmxFw4Ta76jcdsvj9kr15WcmQWy9gabaFBM0ESS1VCpgQzfeBON0thnITqzgQFV3VR
	 Pis7p4ebckkZG/n+AY6b3zCDrLhhGABSslTpucjolEW0STKEzGziISO7SON0VulZPnRry
	 S8hJHSvQhRZaC6smGki6TgMdMijsnl8G5dfclVn4o1nL6Lo17vzq4VO23NEqGUaWYryEu
	 jty+/7w26/ERSD6Q/wA9N1b6BIk1kQgyhir1rChW/IsmNsLZJvbdZWXhXsDbphrGVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857768;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jAB+rq9wXdYs/i74o87tr/JuGJn5lTH+HnHMYyFA2vc=;
	b=2zt1gNwntk8p2CocuSSqRJ3AQBiQblZ3R7JtNkblnaDWiFo6znqZvtY6eyff251WNstX
	 JBL43JcD10xeDxvkLDj65+y2SSykTJVaGIUVAL+r51cI/OPxQbOyOxhQLrn0kvoeVykx4
	 v5DrvL5CwCIXiHrmYce+WxOWaQh6DAzlFDonO7SPiioBLVVcA8Pj+SCS9NqTupbwrBlm9
	 D1rmm1GTSIjYmo2rWzQWTrBE9Teag2jpnc4wkxRXAJyVirFSGaTg+kk9AW6mdhzvFkHtJ
	 Q+N4NlIZAVfeimoCpNKMPt2/evNVPeQX0lVmD98wUFDuoPt0k8BfwVFBAPGpN2BgNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWNMae7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0DD606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 23:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWNMae7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C521F00936;
	Wed,  9 Dec 2026 23:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857768;
	bh=jAB+rq9wXdYs/i74o87tr/JuGJn5lTH+HnHMYyFA2vc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=BWNMae7zZzur00GcPDHedKXJ+OC9atuYPVd9Td4hORV9kBKnB4G5LaZYB+yGmcxig
	 +bMoGFJKI68D5E6qZPvcSVO/DINSdz1mdXEmFVbbsc698WbWIs7Onyu+websNxcro5
	 UDgewMbQvP9jF8wDQB54/azt6M74Us4QP8K+yUJItPASPlHh95+xGyOvhWZmjbbKvi
	 vUzk6UlscCNDXehmLBscHrYFaxuMxaR7odfxrwseGdBjZHeQqoF6yzy7krtoZvNdoU
	 liXPI88Wdh9yfgIaZaHWMWxLlequ6gFDCoobUPN86GRgSzy5+wmxyaS/FBO4dnKIqp
	 SfmOiVN0KNufA==
Date: Wed, 9 Dec 2026 17:09:26 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Shawn Lin <shawn.lin@rock-chips.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH] PCI: Update saved Max Read Request Size in
 pcie_set_readrq()
Message-ID: <20261209230926.GA1687958@bhelgaas>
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
In-Reply-To: <20261013195307.181647-2-cassel@kernel.org>

On Tue, Oct 13, 2026 at 09:53:08PM +0200, Niklas Cassel wrote:
> pcie_set_readrq() changes the Max Read Request Size (MRRS) in the Device
> Control register but leaves the copy saved by pci_save_state() alone, so
> a pci_restore_state() that is not preceded by pci_save_state() puts back
> the old value.
> 
> Since commit a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all
> times"), the PCI core saves the state of a device when the device is
> added, before a driver is bound.  The MRRS is usually set after that, by
> the driver or by an enable fixup, some of which limit the MRRS to what
> the hardware can handle, e.g. quirk_brcm_5719_limit_mrrs() and the
> keystone and Loongson fixups.  Unless the state is saved again, a
> pci_restore_state() after a reset, e.g. in the driver's ->slot_reset()
> during error recovery, puts back the MRRS that the device had when it
> was added.
> 
> Update the saved copy of Device Control when pcie_set_readrq() changes
> the MRRS, like pcie_set_mps() does for the Max Payload Size.
> 
> Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
> Assisted-by: LLM
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Applied to pci/mps for v7.5, thank you!

> ---
>  drivers/pci/pci.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 5b126cd342ca..30a583aeea65 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5944,8 +5944,12 @@ int pcie_set_readrq(struct pci_dev *dev, int rq)
>  
>  	ret = pcie_capability_clear_and_set_word(dev, PCI_EXP_DEVCTL,
>  						  PCI_EXP_DEVCTL_READRQ, v);
> +	if (ret)
> +		return pcibios_err_to_errno(ret);
>  
> -	return pcibios_err_to_errno(ret);
> +	pcie_update_saved_devctl(dev, PCI_EXP_DEVCTL_READRQ, v);
> +
> +	return 0;
>  }
>  EXPORT_SYMBOL(pcie_set_readrq);
>  
> 
> base-commit: 581cf67cb6f66eabc6bcd7f61dd64b2559270507
> -- 
> 2.56.0
> 
