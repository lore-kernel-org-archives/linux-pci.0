Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853609;
	b=GsqERONA4z+u7DXNNzgbunVbNmstZwCc4QwJuzoQ6Ok3zASZzxLk3Rkon8HAOiFNNv2I
	 I9kjWKEX+53jMk9UbOGL2HkQIxSOjELBbdYKVv41kvkhTnxiiTg4DgRBjkm1MRS+tlFKD
	 SlIaW3f4P0tYIAvp54+WNpvcFdJL64RKgXr4wUe3lIjRCMpHzbgMw4hbZEvO6AZ0Q83Fg
	 mEYFvPIHSDp2mC9ofMRnbdxbY26ZGJ7/eLJGia0zHuoyfNfJCxcoAsBPrwVHBIZRfH4PJ
	 9qTrj6KY0fgjo0EEXN2/Uyt1ksgZCO08a2yUWiE523oZjxt0ZZYmR/m78GjeVb4TQcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yxLYZlUnV1WuZZQBlweLEfet+2TvObhIAOlKiML/iRI=;
	b=F/q+2qmXmtSWvTy+uCL1scq61sGn0tFaFw+jNL/Cy7ybAQfOaEiAeMjprp4OqPGA6SNT
	 Y8Fao4ws8vdwkYXNRlQAxh3ZdG1KBycUSto1dQV1A8ZqUYX+7HEtCKBzh2RRt1XX11m63
	 sWzzB9eyj08SJtZpc44RaWJ9JzqoqnmBh6QLAiWjNlAMsMgpIwCpI3u9d/+oS/qv19wkV
	 sqFmKE/afFOjaehJM9tWZx/Ejj+M9ICjDzAtigcN6vH6QtJRL2mNucLPZJ127vWKgdD8I
	 B0O02UfpFXM0aPW6UP9wpyeSyThIyoV2fcsVUsUjEyIC6IC/IRAM63VC6oSUvrqH3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQehtWKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CE6606A334;
	Wed,  9 Dec 2026 22:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQehtWKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C620E1F00A07;
	Wed,  9 Dec 2026 22:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853609;
	bh=yxLYZlUnV1WuZZQBlweLEfet+2TvObhIAOlKiML/iRI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NQehtWKhzGS4Pre1TmYPkbjUKuSwlrL7sqq0JC6ESHHh5jVO7NaonQuBRtTgnIVMX
	 XirNq1Ta6kB2JHUkFFNkyaplP3IfTDh/7bbtk9dDumCa8LwwE7TZO/jfYBK5zxQ6xC
	 M/kc5Qyf7Xa78MCRI2oXPO2TL1DGffrP6OJiceVQDaocUtHZWFDPVLf9zCso0M2ZDU
	 bIcNoeKewYrp4mkNmAxCGo36TfL65JCP+tnx5t2yxhom66Dpf/vHpXJxHuSLgVlJ7n
	 eeA9vx9tvLT3cCGHWYDcX3BH7V+t1t5TIzeeocjwr/UKJlMJ8eixs64akmezm2RYxM
	 YNkbZFbf5w5wg==
Date: Wed, 9 Dec 2026 23:00:06 +0100
From: Niklas Cassel <cassel@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Subject: Re: [PATCH] PCI: Limit MRRS of devices that can't match their
 upstream MPS
Message-ID: <axnPZuaMInwvrOWT@ryzen>
References: <20261209212528.3968087-2-cassel@kernel.org>
 <sashiko-outbox-259760@kernel.org>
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
In-Reply-To: <sashiko-outbox-259760@kernel.org>

On Wed, Dec 09, 2026 at 09:41:19PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: MRRS clamping misses endpoints below mismatched switches
> --

(snip)

> > @@ -5926,6 +5926,22 @@ int pcie_get_readrq(struct pci_dev *dev)
> >  }
> >  EXPORT_SYMBOL(pcie_get_readrq);
> >
> > +/*
> > + * Return true if the MPS of @dev is smaller than that of its upstream bridge,
> > + * which may then forward TLPs larger than @dev accepts. pci_configure_mps()
> > + * leaves a device like this when it can't lower a hierarchy that is in use.
> > + */
> > +bool pcie_mps_smaller_than_upstream(struct pci_dev *dev)
> > +{
> > +	struct pci_dev *bridge = pci_upstream_bridge(dev);
> > +
> > +	/* MPS and MRRS are of type 'RsvdP' for VFs */
> > +	if (!pci_is_pcie(dev) || dev->is_virtfn || !bridge || !pci_is_pcie(bridge))
> > +		return false;
> > +
> > +	return pcie_get_mps(dev) < pcie_get_mps(bridge);
> > +}
>
> [Severity: Medium]
> Does pcie_mps_smaller_than_upstream() miss endpoints behind a PCIe switch
> whose upstream port could not match an ancestor bridge's MPS?

Note that this patch is an optional improvement.

Note that this patch is an optional improvement. Since 27d868b5e6cf ("PCI:
Set MPS to match upstream bridge"), when pcie_set_mps() fails with the
default strategy, the kernel only warns, and leaves the MPS and MRRS of
the device unchanged.

So the case Sashiko describes is not a regression, but I will try to
address it in v2.


Kind regards,
Niklas
