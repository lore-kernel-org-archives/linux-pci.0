Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865290;
	b=spUbOQVlrr9bWrfaZPuahwdqBJkvGgz68AdPqRX0MeytHjyaAZrD4R8ejN2P48LtTbci
	 I093dDHGihanDe2++dalvpUS8Z9ubJwnYenBWaw81czDBZHgBeuocgsQqRhWoOmFNX8X7
	 hObo2TcKY8hRFcvv0qyiAaeCyLtkbNtJz/8vjeoy/vvRa6ZeoNRwJUa4Zzo9L0/3Ccc+8
	 vsmlW2jhfvdnGRZ5K8VnLDrRKgVSCh5PsProOMLsVPBxrISFswZR7HEmbue4TwG5VycBy
	 2OKAReqX96bnxNJWAyXcKVLiHDzXcg1ZpqGLJA+vHODhJsELE8Zx3J96f7t3afNhDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
	b=RAcuzJLwuN4JlE7PN3GSfymY5/rgij3BlbgWn+9Xm3/iBNKJKXL8YCZZzKGA5AlWMaq8
	 qanwCJp7iWkGCy1GppyJDEv+RhW1ES75MPJHIE5WM4wu3tJkl4mNXaC9U8GJVwpNV9gWv
	 z218LOK4A354sl5SpHQ6OqcOIRq4xEnJ+BNwCr9W24jFw/kcd3AT1uKsJNapLLfhlLnOM
	 RF11u3Os66lnz+juItMTWf4sxGd19FrlXKFVldB6lY+MtNwHiQo9wEcnBOXVkIN8z0tof
	 K3sVM1RupiHtcV8UJQ4bKYpX4auYFHH04b9bI6gBc3a40LK9d6ugpN1lzrwhBpMSdOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcamfGEi;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51952606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 01:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51952606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcamfGEi
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so1820776d6.3
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 17:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796865289; x=1797470089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=KcamfGEi7B+yGQMSXdGw6qUNoRBQQufa6Nx3sGPo7GWH/5qWWy5wKjL+7WJpDg6sFX
         a/rumzJ53gGq25WLpuNi8PPkJA0rL0ZnfB26XvYzuFM3jt059xljdkvC956IwEzxNv9W
         a1pprVpHzDYqNrlgnyMvOoRWA3FX7mp2qxghHMumE4yFimTl/QLINEsoUjs+V+r+w9mV
         Ci2BXxNIm94ORlaMvo8vFyCkLzbV0KGt5v6Dge/WFAY1R2KxpD1V7qsEBRvzuIpgRWgC
         pJJtzBtfIz4OPXiBthZtYybgw+q3EaMAcNzN+GPfUEs49Mj1kdnJAjCPB4hzIVg2m5zI
         bVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865289; x=1797470089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=EtE5WfsqVFNABVgFi+vLbrEnIFJHeajl5qwor2TjqmnxOhC9xabB1Ijzut0llGp5dF
         vut8/Q0LnbzTNPDPLup0HiiCc7eoGjf3D90bl7yp7f5eoaoYTwnfXeULcM3v9A0FjuMO
         eUe3KumdSdvcTFOuk+jENTrcBwn+uIlXbRgbZb/OBprLLUbS7qDkZiz8rCgBh1pqUIP2
         JfPs1xzAhEy5N6a0D9+lkekUjRwxHIwaQKlboJgiVfIV+WoDYu6mAtNPSYotwm3M3E6f
         oFjlTXLaXuXesNdVGdURpGmVyC1hQ31wFz59SJFYHeYRuxOLSk+vxJMCUwVInOWTaSMZ
         FZqA==
X-Forwarded-Encrypted: i=1; AL+hErEw/SAhSI8vtaKTyUi+fglF9hWnrBarjqxIPtf4zYdNGL4ZhH3NFY97lMLIC6ZaWew+L9Ost7IUNA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsdWLLWbslYv0KKpuK6q+tmP6YrhPIZaIFz1DAfc61GfnXhjpc
	YXLT4IQB7IkNUcc6xS/dd/72OcqmFBb/oQZx98VtA2n1UCj2Chdtf8UV+0fHK5pyJc1WlZvTlXN
	Nr1qiLlKAuw==
X-Received: from qvbiw9.prod.google.com ([2002:a05:6214:f29:b0:921:3237:5413])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae9:0:b0:921:d456:2999
 with SMTP id 6a1803df08f44-923c36e5799mr74119986d6.11.1796865288989; Wed, 09
 Dec 2026 17:14:48 -0800 (PST)
Date: Wed, 09 Dec 2026 20:14:47 -0500
In-Reply-To: <20261203160717.GA811382@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae> <20261203160717.GA811382@bhelgaas>
Message-ID: <willemb.3659193a1ced8@google.com>
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
From: Willem de Bruijn <willemb@google.com>
To: Bjorn Helgaas <helgaas@kernel.org>, arina.kharlamova@mbzuai.ac.ae
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?=" <kwilczynski@kernel.org>, Philipp Stanner <phasta@kernel.org>, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org, 
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Content-Type: text/plain; charset="utf-8"

Bjorn Helgaas wrote:
> [+cc Vaibhav]
> 
> On Tue, Dec 01, 2026 at 11:14:13PM +0400, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > 
> > intel_eth_pci_resume() calls pcim_enable_device() although the device
> > is enabled in probe and intel_eth_pci_suspend() does not disable it.
> > Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> > status bit") each call raises the enable count. Since commit
> > f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> > a pcim_disable_device() devres action. Both pile up with every
> > suspend and resume until the device is unbound. The call does not
> > touch the hardware, because the enable count is already above zero
> > there.
> > 
> > The device stays enabled across suspend, so drop the call.
> > 
> > Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
> > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > I found this while checking the other drivers that call
> > pcim_enable_device() again on resume, after the discussion of the t7xx
> > fix:
> > https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/
> > 
> > With the help of an AI coding assistant (Claude); I reviewed the
> > analysis and the fix. Not triggered at runtime. Compile-tested only,
> > not tested on hardware.
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
> >  1 file changed, 6 deletions(-)
> > 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > index fcd8008545c2..d624f61a35d9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
> >  static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
> >  {
> >  	struct pci_dev *pdev = to_pci_dev(dev);
> > -	int ret;
> >  
> >  	pci_restore_state(pdev);
> >  	pci_set_power_state(pdev, PCI_D0);
> > -
> > -	ret = pcim_enable_device(pdev);
> > -	if (ret)
> > -		return ret;
> > -
> >  	pci_set_master(pdev);
> >  
> >  	return 0;
> 
> This looks like another candidate for simplification.
> intel_eth_pci_driver already uses generic power management via
> stmmac_simple_pm_ops, but that ends up in intel_eth_pci_suspend() and
> intel_eth_pci_resume().  Both of those look like they're probably
> redundant and could be completely removed because the PCI core power
> management should take care of what they do.

Arina, is that a better approach and skip the current fix entirely?

This late in the cycle, either is net-next material.
